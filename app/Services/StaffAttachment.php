<?php
final class AttachmentError extends RuntimeException {}

final class StaffAttachment
{
    // Call before opening the workflow transaction. DDL implicitly commits on MySQL.
    public static function prepare(array $user): array
    {
        $input = $_FILES['staff_files'] ?? null;
        if (!$input) return [];
        $invalid = new AttachmentError(current_language() === 'vi'
            ? 'Vui lòng chọn tối đa 3 tệp PDF, PNG, JPG hoặc DOCX hợp lệ, mỗi tệp tối đa 2 MB.'
            : 'Select up to 3 valid PDF, PNG, JPG or DOCX files of at most 2 MB each.');
        if ($user['role'] !== 'staff' || !is_array($input['error'] ?? null)) throw $invalid;
        $files = [];
        foreach ($input['error'] as $i => $error) {
            if ($error === UPLOAD_ERR_NO_FILE) continue;
            $tmp = $input['tmp_name'][$i] ?? '';
            $name = basename(str_replace('\\', '/', $input['name'][$i] ?? ''));
            if ($error !== UPLOAD_ERR_OK || count($files) >= 3 || !is_uploaded_file($tmp)
                || filesize($tmp) > 2097152 || !filesize($tmp) || strlen($name) > 180
                || !preg_match('/^[^\p{C}]+$/uD', $name)) throw $invalid;
            $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));
            $mime = (new finfo(FILEINFO_MIME_TYPE))->file($tmp);
            $valid = match ($ext) {
                'pdf' => $mime === 'application/pdf' && file_get_contents($tmp,false,null,0,5) === '%PDF-',
                'jpg','jpeg','png' => $mime === ($ext === 'png' ? 'image/png' : 'image/jpeg') && @getimagesize($tmp),
                'docx' => class_exists(ZipArchive::class) && ($zip = new ZipArchive())->open($tmp) === true
                    && $zip->locateName('word/document.xml') !== false
                    && $zip->locateName('[Content_Types].xml') !== false
                    && $zip->locateName('word/vbaProject.bin') === false,
                default => false,
            };
            if (!$valid) throw $invalid;
            $files[] = [$name, $tmp, (int)$user['account_id']];
        }
        if ($files && !db_table_exists('StaffAttachment')) {
            db_query("CREATE TABLE IF NOT EXISTS StaffAttachment (
                AttachmentID BIGINT PRIMARY KEY AUTO_INCREMENT,
                ProposalID INT NULL, RequestVersion INT NULL, DocumentID INT NULL UNIQUE,
                OriginalName VARCHAR(180) NOT NULL, UploadedBy INT NOT NULL,
                BytesCount INT NOT NULL, Digest CHAR(64) NOT NULL, Payload MEDIUMBLOB NOT NULL,
                INDEX proposal_files (ProposalID, RequestVersion)
            )");
        }
        return $files;
    }

    public static function save(array $files, ?int $proposal, ?int $version, ?int $contract = null): void
    {
        foreach ($files as [$name,$tmp,$actor]) {
            $bytes = file_get_contents($tmp);
            if (!$bytes || strlen($bytes) !== filesize($tmp)) throw new AttachmentError('Upload failed.');
            $hash = hash('sha256',$bytes);
            db_query('INSERT INTO StaffAttachment
                (ProposalID,RequestVersion,OriginalName,UploadedBy,BytesCount,Digest,Payload)
                VALUES (?,?,?,?,?,?,?)', [$proposal,$version,$name,$actor,strlen($bytes),$hash,base64_encode($bytes)]);
            $id = (int)get_db()->lastInsertId();
            if ($contract) self::link($contract,$id,$name,$actor,strlen($bytes),$hash,0);
        }
    }

    private static function link(int $contract,int $id,string $name,int $actor,int $size,string $hash,int $visible): void
    {
        db_query("INSERT INTO Document (ContractID,DocumentType,DocumentName,IsVisibleToPartner)
                  VALUES (?,'Other',?,?)",[$contract,$name,$visible]);
        $doc = (int)get_db()->lastInsertId();
        db_query("INSERT INTO ContractVersion
            (DocumentID,VersionNumber,FilePath,FileSize,FileHash,UploadedBy,ChangeSummary,IsCurrent,UploadedAt)
            VALUES (?,1,?,?,?,?,'Staff attachment',1,NOW())",[$doc,"attachment:$id",$size,$hash,$actor]);
        db_query('UPDATE StaffAttachment SET DocumentID=? WHERE AttachmentID=?',[$doc,$id]);
    }

    public static function listing(int $proposal,int $version): array
    {
        if (!db_table_exists('StaffAttachment')) return [];
        return db_query('SELECT AttachmentID,OriginalName,UploadedBy,BytesCount,Digest FROM StaffAttachment
            WHERE ProposalID=? AND RequestVersion=? ORDER BY AttachmentID',[$proposal,$version])->fetchAll();
    }

    public static function carry(int $proposal,int $version,int $contract): void
    {
        foreach (self::listing($proposal,$version) as $f) {
            self::link($contract,$f['AttachmentID'],$f['OriginalName'],$f['UploadedBy'],$f['BytesCount'],$f['Digest'],1);
        }
    }

    // Call only after the parent proposal or document access check.
    public static function download(int $id, ?int $doc, ?int $proposal = null, ?int $version = null): never
    {
        $row = db_query('SELECT OriginalName,Digest,Payload FROM StaffAttachment WHERE AttachmentID=? AND '
            . ($doc ? 'DocumentID=?' : 'ProposalID=? AND RequestVersion=?'),
            $doc ? [$id,$doc] : [$id,$proposal,$version])->fetch();
        if (!$row) { http_response_code(404); exit; }
        $bytes = base64_decode($row['Payload'],true);
        if (!$bytes || !hash_equals($row['Digest'],hash('sha256',$bytes))) { http_response_code(500); exit; }
        header('Cache-Control: private, no-store');
        header('X-Content-Type-Options: nosniff');
        header('Content-Type: application/octet-stream');
        header("Content-Disposition: attachment; filename*=UTF-8''".rawurlencode($row['OriginalName']));
        echo $bytes;
        exit;
    }
}

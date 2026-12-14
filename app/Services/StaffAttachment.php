<?php
final class AttachmentError extends RuntimeException {}

final class StaffAttachment
{
    // Call before opening the workflow transaction. DDL implicitly commits on MySQL.
    public static function prepare(array $user): array
    {
        $input = $_FILES['staff_files'] ?? null;
        if (!$input) return [];
        $vi = current_language() === 'vi';
        if ($user['role'] !== 'staff' || !is_array($input['error'] ?? null)) {
            throw new AttachmentError($vi ? 'Yêu cầu tải lên không hợp lệ.' : 'Invalid upload request.');
        }
        $files = [];
        foreach ($input['error'] as $i => $error) {
            if ($error === UPLOAD_ERR_NO_FILE) continue;
            if (count($files) >= 3) {
                throw new AttachmentError($vi ? 'Chỉ chọn tối đa 3 tệp.' : 'Select up to 3 files.');
            }
            $tmp = $input['tmp_name'][$i] ?? '';
            $name = trim(basename(str_replace(chr(92), '/', $input['name'][$i] ?? '')));
            if (in_array($error, [UPLOAD_ERR_INI_SIZE, UPLOAD_ERR_FORM_SIZE], true)
                || ($error === UPLOAD_ERR_OK && is_uploaded_file($tmp) && filesize($tmp) > 4194304)) {
                throw new AttachmentError($vi ? "$name vượt giới hạn 4 MB." : "$name exceeds 4 MB.");
            }
            if ($error !== UPLOAD_ERR_OK || !is_uploaded_file($tmp) || !filesize($tmp)) {
                throw new AttachmentError($vi ? "Tệp $name trống hoặc tải chưa xong. Vui lòng chọn lại." : "$name is empty or incomplete. Please reselect it.");
            }
            if (mb_strlen($name, 'UTF-8') > 180 || !preg_match('/^[^\p{C}]+$/uD', $name)) {
                throw new AttachmentError($vi ? 'Hãy đổi tên tệp, tối đa 180 ký tự và không có ký tự điều khiển.' : 'Use up to 180 characters without control characters.');
            }
            $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));
            $mime = (new finfo(FILEINFO_MIME_TYPE))->file($tmp);
            $valid = match ($ext) {
                'pdf' => $mime === 'application/pdf' && file_get_contents($tmp,false,null,0,5) === '%PDF-',
                'jpg','jpeg','png','webp' => $mime === 'image/'.($ext === 'jpg' ? 'jpeg' : $ext)
                    && @getimagesize($tmp),
                'docx','xlsx' => class_exists(ZipArchive::class) && ($zip = new ZipArchive())->open($tmp) === true
                    && $zip->locateName($ext === 'docx' ? 'word/document.xml' : 'xl/workbook.xml') !== false
                    && $zip->locateName('[Content_Types].xml') !== false
                    && $zip->locateName('vbaProject.bin', ZipArchive::FL_NODIR | ZipArchive::FL_NOCASE) === false,
                default => false,
            };
            if (!$valid) {
                throw new AttachmentError($vi
                    ? "Không đọc được $name. Hãy xuất lại dưới dạng PDF, PNG, JPG, WebP, DOCX hoặc XLSX không có macro."
                    : "Cannot read $name. Export as PDF, PNG, JPG, WebP, DOCX or XLSX without macros.");
            }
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

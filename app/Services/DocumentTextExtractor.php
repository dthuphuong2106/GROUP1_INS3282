<?php
/**
 * DocumentTextExtractor
 * Extracts text from various document formats (PDF, DOCX, etc.)
 */

class DocumentTextExtractor
{
    /**
     * Extract text from a document file
     */
    public static function extractText(string $filePath, string $mimeType): array
    {
        if (!file_exists($filePath)) {
            throw new Exception("File not found: $filePath");
        }
        
        $fileSize = filesize($filePath);
        if ($fileSize === 0) {
            throw new Exception("File is empty");
        }
        
        // Check file size limit (default 10MB)
        $maxSize = 10 * 1024 * 1024; // 10MB
        if ($fileSize > $maxSize) {
            throw new Exception("File too large. Maximum size is 10MB");
        }
        
        $extension = strtolower(pathinfo($filePath, PATHINFO_EXTENSION));
        
        try {
            switch (true) {
                case $mimeType === 'application/pdf' || $extension === 'pdf':
                    return self::extractFromPDF($filePath);
                    
                case $mimeType === 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' || 
                     $extension === 'docx':
                    return self::extractFromDOCX($filePath);
                    
                case $mimeType === 'application/msword' || $extension === 'doc':
                    return self::extractFromDOC($filePath);
                    
                case $mimeType === 'text/plain' || $extension === 'txt':
                    return self::extractFromText($filePath);
                    
                default:
                    throw new Exception("Unsupported file type: $mimeType ($extension)");
            }
        } catch (Exception $e) {
            throw new Exception("Failed to extract text: " . $e->getMessage());
        }
    }
    
    /**
     * Extract text from PDF using shell commands (pdftotext)
     */
    private static function extractFromPDF(string $filePath): array
    {
        // Check if pdftotext is available
        $pdftotextPath = self::findExecutable('pdftotext');
        if (!$pdftotextPath) {
            throw new Exception("PDF text extraction requires pdftotext (poppler-utils) to be installed");
        }
        
        // Create temporary output file
        $tempFile = tempnam(sys_get_temp_dir(), 'pdf_extract_');
        
        // Run pdftotext
        $command = escapeshellarg($pdftotextPath) . ' ' .
                   escapeshellarg($filePath) . ' ' .
                   escapeshellarg($tempFile) . ' 2>&1';
        
        exec($command, $output, $returnCode);
        
        if ($returnCode !== 0) {
            unlink($tempFile);
            throw new Exception("PDF extraction failed: " . implode("\n", $output));
        }
        
        // Read extracted text
        $text = file_get_contents($tempFile);
        unlink($tempFile);
        
        if ($text === false) {
            throw new Exception("Failed to read extracted text");
        }
        
        // Get page count using pdfinfo
        $pageCount = self::getPDFPageCount($filePath);
        
        // Clean up text
        $text = self::cleanText($text);
        $wordCount = str_word_count($text);
        
        return [
            'text' => $text,
            'page_count' => $pageCount,
            'word_count' => $wordCount,
            'method' => 'pdftotext'
        ];
    }
    
    /**
     * Get PDF page count using pdfinfo
     */
    private static function getPDFPageCount(string $filePath): int
    {
        $pdfinfoPath = self::findExecutable('pdfinfo');
        if (!$pdfinfoPath) {
            return 0; // Can't determine page count
        }
        
        $command = escapeshellarg($pdfinfoPath) . ' ' . escapeshellarg($filePath) . ' 2>&1';
        exec($command, $output, $returnCode);
        
        if ($returnCode !== 0) {
            return 0;
        }
        
        foreach ($output as $line) {
            if (preg_match('/^Pages:\s*(\d+)/i', $line, $matches)) {
                return (int) $matches[1];
            }
        }
        
        return 0;
    }
    
    /**
     * Extract text from DOCX using ZIP and XML parsing
     */
    private static function extractFromDOCX(string $filePath): array
    {
        // DOCX is a ZIP file containing XML
        $xmlSources = self::readDocxXmlParts($filePath);
        if (empty($xmlSources)) {
            throw new Exception("No text content found in DOCX file");
        }

        $chunks = [];
        foreach ($xmlSources as $xml) {
            // Preserve paragraph, line break, and table cell boundaries before stripping tags
            $xml = preg_replace('/<w:tab\s*\/?>/i', "\t", $xml);
            $xml = preg_replace('/<w:br\b[^>]*\/?>/i', "\n", $xml);
            $xml = preg_replace('/<\/w:tc>/i', " | ", $xml);
            $xml = preg_replace('/<\/w:tr>/i', "\n", $xml);
            $xml = preg_replace('/<\/w:p>/i', "\n", $xml);

            $plain = strip_tags($xml);
            $plain = html_entity_decode($plain, ENT_QUOTES | ENT_XML1, 'UTF-8');
            $plain = self::cleanText($plain);
            if ($plain !== '') {
                $chunks[] = $plain;
            }
        }

        $text = trim(implode("\n\n", $chunks));

        if (empty($text)) {
            throw new Exception("No text content found in DOCX file");
        }

        $wordCount = str_word_count($text);

        return [
            'text' => $text,
            'page_count' => 0,
            'word_count' => $wordCount,
            'method' => class_exists('ZipArchive') ? 'docx_xml' : 'docx_xml_phar'
        ];
    }

    /**
     * Read the body/header/footer XML parts of a DOCX archive.
     *
     * Uses ext-zip when available and falls back to PharData (ZIP read is
     * supported without ext-zip), so analysis still works on PHP builds
     * where the zip extension is not enabled.
     *
     * @return array<string,string> part name => XML, main document first
     */
    private static function readDocxXmlParts(string $filePath): array
    {
        $parts = [];

        if (class_exists('ZipArchive')) {
            $zip = new ZipArchive();
            if ($zip->open($filePath) !== true) {
                throw new Exception("Failed to open DOCX file as ZIP archive");
            }

            for ($i = 0; $i < $zip->numFiles; $i++) {
                $name = $zip->getNameIndex($i);
                if ($name === 'word/document.xml'
                    || preg_match('#^word/(header|footer)\d*\.xml$#i', (string)$name)
                ) {
                    $parts[$name] = $zip->getFromName($name);
                }
            }
            $zip->close();
        } else {
            try {
                $phar = new PharData($filePath);
                $prefix = 'phar://' . str_replace('\\', '/', realpath($filePath) ?: $filePath) . '/';
                foreach (new RecursiveIteratorIterator($phar) as $entry) {
                    $path = str_replace('\\', '/', $entry->getPathname());
                    if (strpos($path, $prefix) !== 0) {
                        continue;
                    }
                    $name = substr($path, strlen($prefix));
                    if ($name === 'word/document.xml'
                        || preg_match('#^word/(header|footer)\d*\.xml$#i', $name)
                    ) {
                        $parts[$name] = $entry->getContent();
                    }
                }
            } catch (Throwable $e) {
                throw new Exception("Failed to open DOCX file as ZIP archive");
            }
        }

        $parts = array_filter($parts, static fn($xml) => is_string($xml) && $xml !== '');

        // Ensure main document body comes first
        uksort($parts, static function ($a, $b) {
            if ($a === 'word/document.xml') return -1;
            if ($b === 'word/document.xml') return 1;
            return strcmp($a, $b);
        });

        return $parts;
    }
    
    /**
     * Extract text from DOC (old Word format) - limited support
     */
    private static function extractFromDOC(string $filePath): array
    {
        // Try antiword if available
        $antiwordPath = self::findExecutable('antiword');
        if ($antiwordPath) {
            $command = escapeshellarg($antiwordPath) . ' ' . escapeshellarg($filePath) . ' 2>&1';
            exec($command, $output, $returnCode);
            
            if ($returnCode === 0 && !empty($output)) {
                $text = implode("\n", $output);
                $text = self::cleanText($text);
                $wordCount = str_word_count($text);
                
                return [
                    'text' => $text,
                    'page_count' => 0,
                    'word_count' => $wordCount,
                    'method' => 'antiword'
                ];
            }
        }
        
        // Try catdoc as alternative
        $catdocPath = self::findExecutable('catdoc');
        if ($catdocPath) {
            $command = escapeshellarg($catdocPath) . ' -w ' . escapeshellarg($filePath) . ' 2>&1';
            exec($command, $output, $returnCode);
            
            if ($returnCode === 0) {
                $text = implode("\n", $output);
                $text = self::cleanText($text);
                $wordCount = str_word_count($text);
                
                return [
                    'text' => $text,
                    'page_count' => 0,
                    'word_count' => $wordCount,
                    'method' => 'catdoc'
                ];
            }
        }
        
        throw new Exception("DOC file extraction requires antiword or catdoc to be installed");
    }
    
    /**
     * Extract text from plain text file
     */
    private static function extractFromText(string $filePath): array
    {
        $text = file_get_contents($filePath);
        if ($text === false) {
            throw new Exception("Failed to read text file");
        }
        
        // Detect encoding and convert to UTF-8 if needed
        $encoding = mb_detect_encoding($text, ['UTF-8', 'ISO-8859-1', 'Windows-1252'], true);
        if ($encoding && $encoding !== 'UTF-8') {
            $text = mb_convert_encoding($text, 'UTF-8', $encoding);
        }
        
        $text = self::cleanText($text);
        $wordCount = str_word_count($text);
        
        return [
            'text' => $text,
            'page_count' => 0,
            'word_count' => $wordCount,
            'method' => 'plain_text'
        ];
    }
    
    /**
     * Clean extracted text while preserving paragraph line breaks.
     */
    private static function cleanText(string $text): string
    {
        // Normalize line endings
        $text = str_replace(["\r\n", "\r"], "\n", $text);

        // Remove control characters except newlines and tabs
        $text = preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]/', '', $text);

        // Collapse horizontal whitespace on each line
        $text = preg_replace('/[ \t]+/', ' ', $text);
        $text = preg_replace('/ *\n */', "\n", $text);

        // Collapse 3+ consecutive newlines to 2
        $text = preg_replace('/\n{3,}/', "\n\n", $text);

        return trim($text);
    }
    
    /**
     * Find executable in system PATH
     */
    private static function findExecutable(string $name): ?string
    {
        // Check common locations
        $paths = [
            '/usr/bin',
            '/usr/local/bin',
            '/bin',
            '/sbin',
            '/opt/homebrew/bin', // macOS Homebrew
            'C:\\Program Files\\Git\\usr\\bin', // Git for Windows
            'C:\\poppler\\bin', // Windows poppler
        ];
        
        // Also check system PATH
        $systemPath = getenv('PATH');
        if ($systemPath) {
            $paths = array_merge($paths, explode(PATH_SEPARATOR, $systemPath));
        }
        
        foreach ($paths as $path) {
            $fullPath = $path . DIRECTORY_SEPARATOR . $name;
            if (is_executable($fullPath)) {
                return $fullPath;
            }
            
            // Try with .exe extension on Windows
            if (strtoupper(substr(PHP_OS, 0, 3)) === 'WIN') {
                $fullPathExe = $fullPath . '.exe';
                if (is_executable($fullPathExe)) {
                    return $fullPathExe;
                }
            }
        }
        
        return null;
    }
    
    /**
     * Check if text extraction is supported for a file type
     */
    public static function isSupported(string $mimeType, string $extension): bool
    {
        $supported = [
            'application/pdf' => true,
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document' => true,
            'application/msword' => true,
            'text/plain' => true,
        ];
        
        $extensions = ['pdf', 'docx', 'doc', 'txt'];
        
        return isset($supported[$mimeType]) || in_array(strtolower($extension), $extensions);
    }
}
?>
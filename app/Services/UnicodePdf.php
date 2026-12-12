<?php
/**
 * UnicodePdf
 *
 * A tiny, dependency-free PDF writer that embeds a TrueType font and draws
 * Unicode text using a Type0 / Identity-H font. It exists so the signed
 * contract PDF can render Vietnamese correctly without GD, Imagick, Composer
 * or any external library.
 *
 * Scope: fixed A4 pages, left/centre/right aligned wrapped text, one embedded
 * font. That is everything the signing record needs. It is intentionally not a
 * general-purpose PDF engine.
 */

class UnicodePdf
{
    // Page geometry (points, A4)
    private const PAGE_W = 595.0;
    private const PAGE_H = 842.0;
    private const MARGIN_L = 56.0;
    private const MARGIN_R = 56.0;
    private const MARGIN_T = 62.0;
    private const MARGIN_B = 58.0;

    private string $fontData;
    private int $unitsPerEm = 1000;
    private int $numGlyphs = 0;
    private int $numberOfHMetrics = 0;
    private int $ascender = 0;
    private int $descender = 0;
    private int $bboxXMin = 0;
    private int $bboxYMin = 0;
    private int $bboxXMax = 1000;
    private int $bboxYMax = 1000;

    private int $cmapFormat = 4;
    private array $segEnd = [];
    private array $segStart = [];
    private array $segDelta = [];
    private array $segRangeOffset = [];
    private int $segRangeOffsetBase = 0;
    private array $groups = [];

    private int $hmtxOffset = 0;

    /** @var array<int,int> codepoint => glyph id */
    private array $codeToGid = [];
    /** @var array<int,float> glyph id => advance width in 1000 units */
    private array $gidWidth = [];
    /** @var array<int,int> glyph id => codepoint (for ToUnicode) */
    private array $gidToCode = [];

    public function __construct(?string $fontPath = null)
    {
        $path = $fontPath ?: self::locateFont();
        if (!$path || !is_file($path) || !is_readable($path)) {
            throw new RuntimeException(
                'Signature font not found. Set SIGNATURE_FONT_PATH to a readable .ttf file (e.g. C:/Windows/Fonts/arial.ttf).'
            );
        }
        $data = file_get_contents($path);
        if ($data === false || strlen($data) < 12) {
            throw new RuntimeException('Could not read signature font file: ' . $path);
        }
        $this->fontData = $data;
        $this->parseFont();
    }

    public static function locateFont(): ?string
    {
        $candidates = [
            defined('SIGNATURE_FONT_PATH') ? SIGNATURE_FONT_PATH : null,
            'C:/Windows/Fonts/arial.ttf',
            'C:/Windows/Fonts/segoeui.ttf',
            'C:/Windows/Fonts/tahoma.ttf',
            'C:/Windows/Fonts/calibri.ttf',
            '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
            '/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf',
            '/Library/Fonts/Arial.ttf',
            '/System/Library/Fonts/Supplemental/Arial.ttf',
            (defined('BASE_PATH') ? BASE_PATH : __DIR__ . '/../..') . '/assets/fonts/DejaVuSans.ttf',
        ];
        foreach ($candidates as $c) {
            if ($c && is_file($c) && is_readable($c)) {
                return $c;
            }
        }
        return null;
    }

    // -----------------------------------------------------------------
    // Public API
    // -----------------------------------------------------------------

    /**
     * Render a list of blocks into PDF bytes.
     *
     * Each block: [
     *   'text'  => string,
     *   'size'  => float  (default 10.5),
     *   'align' => 'left'|'center'|'right' (default 'left'),
     *   'gap'   => float  extra space (points) before the block,
     *   'gray'  => float  0 (black) .. 1 (white), optional,
     *   'lead'  => float  line-height multiplier (default 1.5),
     *   'wrap'  => bool   word-wrap (default true),
     * ]
     */
    public function render(array $blocks, array $meta = []): string
    {
        $contentWidth = self::PAGE_W - self::MARGIN_L - self::MARGIN_R;

        // Register block characters up front so word-wrapping and centring
        // use the font's real advance widths (not a 500/1000 fallback).
        foreach ($blocks as $b) {
            if (isset($b['columns']) && is_array($b['columns'])) {
                foreach ($b['columns'] as $col) {
                    $this->registerText((string)($col['title'] ?? ''));
                    foreach (($col['lines'] ?? []) as $ln) {
                        $this->registerText((string)$ln);
                    }
                }
                continue;
            }
            $this->registerText((string)($b['text'] ?? ''));
        }

        // Layout into pages of drawable items.
        $pages = [[]];
        $page  = 0;
        $y     = self::PAGE_H - self::MARGIN_T;

        $newPage = function () use (&$pages, &$page, &$y) {
            $page++;
            $pages[$page] = [];
            $y = self::PAGE_H - self::MARGIN_T;
        };

        foreach ($blocks as $b) {
            $size  = (float)($b['size'] ?? 10.5);
            $align = $b['align'] ?? 'left';
            $lead  = (float)($b['lead'] ?? 1.5) * $size;
            $gray  = $b['gray'] ?? null;
            $doWrap = $b['wrap'] ?? true;

            // Two-column block (e.g. side-by-side signature sections).
            if (isset($b['columns']) && is_array($b['columns'])) {
                $colGap = (float)($b['col_gap'] ?? 24);
                $half   = ($contentWidth - $colGap) / 2;
                $cols   = array_values($b['columns']);

                $colData = [];
                $maxHeight = 0.0;
                foreach ($cols as $ci => $col) {
                    $titleSize = (float)($col['title_size'] ?? 11);
                    $lineSize  = (float)($col['line_size'] ?? 9.5);
                    $lead      = 1.45;
                    $items = [];
                    $h = 0.0;
                    $title = (string)($col['title'] ?? '');
                    if (trim($title) !== '') {
                        foreach ($this->wrap($title, $titleSize, $half) as $tl) {
                            $items[] = ['t' => $tl, 's' => $titleSize, 'align' => 'center', 'lead' => $titleSize * $lead];
                            $h += $titleSize * $lead;
                        }
                        $h += 6;
                    }
                    foreach (($col['lines'] ?? []) as $ln) {
                        $ln = (string)$ln;
                        if (trim($ln) === '') {
                            $items[] = ['t' => '', 's' => $lineSize, 'align' => 'left', 'lead' => $lineSize * $lead];
                            $h += $lineSize * $lead;
                            continue;
                        }
                        foreach ($this->wrap($ln, $lineSize, $half) as $wl) {
                            $items[] = ['t' => $wl, 's' => $lineSize, 'align' => 'left', 'lead' => $lineSize * $lead];
                            $h += $lineSize * $lead;
                        }
                    }
                    $colData[$ci] = ['items' => $items];
                    $maxHeight = max($maxHeight, $h);
                }

                $gapBefore = (float)($b['gap'] ?? 0);
                if ($y - $gapBefore - $maxHeight < self::MARGIN_B) {
                    $newPage();
                } else {
                    $y -= $gapBefore;
                }
                $startY = $y;
                foreach ($cols as $ci => $col) {
                    $x  = self::MARGIN_L + $ci * ($half + $colGap);
                    $yy = $startY;
                    foreach ($colData[$ci]['items'] as $it) {
                        if ($it['t'] !== '') {
                            $w  = $this->widthOf($it['t'], $it['s']);
                            $xx = $x;
                            if ($it['align'] === 'center') {
                                $xx = $x + ($half - $w) / 2;
                            } elseif ($it['align'] === 'right') {
                                $xx = $x + ($half - $w);
                            }
                            $pages[$page][] = ['text' => $it['t'], 'size' => $it['s'], 'x' => $xx, 'y' => $yy, 'gray' => $gray];
                        }
                        $yy -= $it['lead'];
                    }
                }
                $y = $startY - $maxHeight;
                continue;
            }

            if (!empty($b['gap'])) {
                $y -= (float)$b['gap'];
            }

            $paragraphs = preg_split('/\r\n|\r|\n/', (string)($b['text'] ?? ''));
            foreach ($paragraphs as $para) {
                $para = (string)$para;
                if (trim($para) === '') {
                    $y -= $lead;
                    if ($y < self::MARGIN_B) { $newPage(); }
                    continue;
                }

                $lines = $doWrap ? $this->wrap($para, $size, $contentWidth) : [$para];
                foreach ($lines as $line) {
                    if ($y - $lead < self::MARGIN_B) {
                        $newPage();
                    }
                    $pages[$page][] = $this->makeItem($line, $size, $align, $y, $contentWidth, $gray);
                    $y -= $lead;
                }
            }
        }

        $totalPages = $page + 1;
        $code = (string)($meta['code'] ?? '');
        $footerLabel = (string)($meta['footer_label'] ?? 'Signed electronically');
        for ($p = 0; $p < $totalPages; $p++) {
            $footer = trim(($code !== '' ? $code . '  ·  ' : '') .
                $footerLabel . '  ·  Page ' . ($p + 1) . ' of ' . $totalPages);
            $this->registerText($footer);
            $pages[$p][] = $this->makeItem($footer, 8.0, 'center', 30.0, $contentWidth, 0.45);
        }

        // Optional diagonal watermark drawn on every page (e.g. "DEMO").
        $watermark = trim((string)($meta['watermark'] ?? ''));
        if ($watermark !== '') {
            $wmSize  = (float)($meta['watermark_size'] ?? 44);
            $wmGray  = (float)($meta['watermark_gray'] ?? 0.86);
            $wmAngle = (float)($meta['watermark_angle'] ?? 32);
            $this->registerText($watermark);
            $wmWidth = $this->widthOf($watermark, $wmSize);
            $cos = cos(deg2rad($wmAngle));
            foreach ($pages as $pi => $_) {
                $pages[$pi][] = [
                    'text'   => $watermark,
                    'size'   => $wmSize,
                    'x'      => (self::PAGE_W - $wmWidth * abs($cos)) / 2,
                    'y'      => self::PAGE_H * 0.42,
                    'gray'   => $wmGray,
                    'rotate' => $wmAngle,
                ];
            }
        }

        // Register every character that will actually be drawn (body +
        // footers) so the ToUnicode map and width array are complete.
        foreach ($pages as $items) {
            foreach ($items as $it) {
                $this->registerText($it['text']);
            }
        }

        return $this->assemble($pages, $meta);
    }

    // -----------------------------------------------------------------
    // Font parsing
    // -----------------------------------------------------------------

    private function parseFont(): void
    {
        $f = $this->fontData;
        $numTables = $this->u16($f, 4);
        $tables = [];
        for ($i = 0; $i < $numTables; $i++) {
            $rec = 12 + $i * 16;
            $tag = substr($f, $rec, 4);
            $tables[$tag] = [
                'offset' => $this->u32($f, $rec + 8),
                'length' => $this->u32($f, $rec + 12),
            ];
        }
        foreach (['head', 'hhea', 'hmtx', 'maxp', 'cmap'] as $need) {
            if (!isset($tables[$need])) {
                throw new RuntimeException("Font is missing required table '{$need}'.");
            }
        }

        $head = $tables['head']['offset'];
        $this->unitsPerEm = $this->u16($f, $head + 18) ?: 1000;
        $this->bboxXMin = $this->s16($f, $head + 36);
        $this->bboxYMin = $this->s16($f, $head + 38);
        $this->bboxXMax = $this->s16($f, $head + 40);
        $this->bboxYMax = $this->s16($f, $head + 42);

        $hhea = $tables['hhea']['offset'];
        $this->ascender = $this->s16($f, $hhea + 4);
        $this->descender = $this->s16($f, $hhea + 6);
        $this->numberOfHMetrics = $this->u16($f, $hhea + 34);

        $maxp = $tables['maxp']['offset'];
        $this->numGlyphs = $this->u16($f, $maxp + 4);
        $this->hmtxOffset = $tables['hmtx']['offset'];

        $this->parseCmap($tables['cmap']['offset']);
    }

    private function parseCmap(int $cmap): void
    {
        $f = $this->fontData;
        $num = $this->u16($f, $cmap + 2);
        $bestScore = -1;
        $bestSub = null;
        for ($i = 0; $i < $num; $i++) {
            $rec = $cmap + 4 + $i * 8;
            $pid = $this->u16($f, $rec);
            $eid = $this->u16($f, $rec + 2);
            $sub = $cmap + $this->u32($f, $rec + 4);
            $fmt = $this->u16($f, $sub);
            $score = -1;
            if ($fmt === 12 && $pid === 3) { $score = 4; }
            elseif ($fmt === 4 && $pid === 3 && ($eid === 1 || $eid === 0)) { $score = 3; }
            elseif ($fmt === 12) { $score = 2; }
            elseif ($fmt === 4) { $score = 1; }
            if ($score > $bestScore) { $bestScore = $score; $bestSub = $sub; }
        }
        if ($bestSub === null) {
            throw new RuntimeException('Font has no usable Unicode cmap subtable.');
        }
        $fmt = $this->u16($f, $bestSub);

        if ($fmt === 4) {
            $this->cmapFormat = 4;
            $segCountX2 = $this->u16($f, $bestSub + 6);
            $segCount = intdiv($segCountX2, 2);
            $endBase = $bestSub + 14;
            $startBase = $endBase + $segCountX2 + 2;
            $deltaBase = $startBase + $segCountX2;
            $rangeBase = $deltaBase + $segCountX2;
            $this->segRangeOffsetBase = $rangeBase;
            for ($i = 0; $i < $segCount; $i++) {
                $this->segEnd[$i] = $this->u16($f, $endBase + $i * 2);
                $this->segStart[$i] = $this->u16($f, $startBase + $i * 2);
                $this->segDelta[$i] = $this->s16($f, $deltaBase + $i * 2);
                $this->segRangeOffset[$i] = $this->u16($f, $rangeBase + $i * 2);
            }
        } elseif ($fmt === 12) {
            $this->cmapFormat = 12;
            $nGroups = $this->u32($f, $bestSub + 12);
            $base = $bestSub + 16;
            for ($i = 0; $i < $nGroups; $i++) {
                $g = $base + $i * 12;
                $this->groups[] = [
                    'start' => $this->u32($f, $g),
                    'end'   => $this->u32($f, $g + 4),
                    'gid'   => $this->u32($f, $g + 8),
                ];
            }
        } else {
            throw new RuntimeException('Unsupported cmap format: ' . $fmt);
        }
    }

    private function glyphIdFor(int $code): int
    {
        $f = $this->fontData;
        if ($this->cmapFormat === 12) {
            foreach ($this->groups as $g) {
                if ($code < $g['start']) { break; }
                if ($code <= $g['end']) { return (int)($g['gid'] + ($code - $g['start'])); }
            }
            return 0;
        }
        $count = count($this->segStart);
        for ($i = 0; $i < $count; $i++) {
            if ($code > $this->segEnd[$i]) { continue; }
            if ($code < $this->segStart[$i]) { break; }
            $ro = $this->segRangeOffset[$i];
            if ($ro === 0) {
                return ($code + $this->segDelta[$i]) & 0xFFFF;
            }
            $addr = $this->segRangeOffsetBase + $i * 2 + $ro + ($code - $this->segStart[$i]) * 2;
            if ($addr + 1 >= strlen($f)) { return 0; }
            $gid = $this->u16($f, $addr);
            if ($gid !== 0) {
                return ($gid + $this->segDelta[$i]) & 0xFFFF;
            }
            return 0;
        }
        return 0;
    }

    private function advanceFor(int $gid): int
    {
        $f = $this->fontData;
        if ($gid < $this->numberOfHMetrics) {
            return $this->u16($f, $this->hmtxOffset + $gid * 4);
        }
        if ($this->numberOfHMetrics > 0) {
            return $this->u16($f, $this->hmtxOffset + ($this->numberOfHMetrics - 1) * 4);
        }
        return $this->unitsPerEm;
    }

    /** Register characters from a string for glyph mapping. */
    private function registerText(string $text): void
    {
        if ($text === '') return;
        $chars = preg_split('//u', $text, -1, PREG_SPLIT_NO_EMPTY);
        if (!$chars) return;
        foreach ($chars as $ch) {
            $code = $this->mbOrd($ch);
            if ($code === null || $code > 0xFFFF) {
                $code = 0x3F; // '?'
            }
            if (isset($this->codeToGid[$code])) { continue; }
            $gid = $this->glyphIdFor($code);
            if ($gid <= 0) {
                // Fall back to ASCII '?' so missing glyphs never break layout.
                $gid = $this->glyphIdFor(0x3F);
                if ($gid <= 0) { $gid = 0; }
            }
            $this->codeToGid[$code] = $gid;
            if (!isset($this->gidToCode[$gid])) { $this->gidToCode[$gid] = $code; }
            if (!isset($this->gidWidth[$gid])) {
                $this->gidWidth[$gid] = $this->advanceFor($gid) * 1000.0 / $this->unitsPerEm;
            }
        }
    }

    private function mbOrd(string $ch): ?int
    {
        if (function_exists('mb_ord')) {
            $v = @mb_ord($ch, 'UTF-8');
            return $v === false ? null : $v;
        }
        $u = unpack('N', mb_convert_encoding($ch, 'UCS-4BE', 'UTF-8'));
        return $u ? (int)$u[1] : null;
    }

    // -----------------------------------------------------------------
    // Layout helpers
    // -----------------------------------------------------------------

    private function widthOf(string $text, float $size): float
    {
        if ($text === '') return 0.0;
        $chars = preg_split('//u', $text, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $w = 0.0;
        foreach ($chars as $ch) {
            $code = $this->mbOrd($ch);
            $gid = ($code !== null && isset($this->codeToGid[$code])) ? $this->codeToGid[$code] : 0;
            $g1000 = $this->gidWidth[$gid] ?? 500.0;
            $w += $g1000 / 1000.0 * $size;
        }
        return $w;
    }

    private function wrap(string $text, float $size, float $maxWidth): array
    {
        $text = str_replace(["\t"], '    ', $text);
        $words = preg_split('/\x20+/u', trim($text));
        if ($words === false) { return [$text]; }
        $words = array_values(array_filter($words, fn($w) => $w !== ''));
        if (!$words) { return ['']; }

        $lines = [];
        $current = '';
        $spaceW = $this->widthOf(' ', $size);

        foreach ($words as $word) {
            $candidate = $current === '' ? $word : $current . ' ' . $word;
            if ($this->widthOf($candidate, $size) <= $maxWidth) {
                $current = $candidate;
                continue;
            }
            if ($current !== '') {
                $lines[] = $current;
                $current = '';
            }
            // Hard-break words that are wider than a full line.
            while ($this->widthOf($word, $size) > $maxWidth) {
                $cut = $this->hardCut($word, $size, $maxWidth);
                $lines[] = $cut;
                $word = mb_substr($word, mb_strlen($cut));
                if ($word === '') break;
            }
            $current = $word;
        }
        if ($current !== '') { $lines[] = $current; }
        return $lines ?: [''];
    }

    private function hardCut(string $word, float $size, float $maxWidth): string
    {
        $chars = preg_split('//u', $word, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $acc = '';
        foreach ($chars as $ch) {
            if ($this->widthOf($acc . $ch, $size) > $maxWidth && $acc !== '') {
                break;
            }
            $acc .= $ch;
        }
        return $acc === '' ? mb_substr($word, 0, 1) : $acc;
    }

    private function makeItem(string $text, float $size, string $align, float $y, float $contentWidth, ?float $gray): array
    {
        $w = $this->widthOf($text, $size);
        $x = self::MARGIN_L;
        if ($align === 'center') {
            $x = self::MARGIN_L + ($contentWidth - $w) / 2;
        } elseif ($align === 'right') {
            $x = self::MARGIN_L + ($contentWidth - $w);
        }
        return ['text' => $text, 'size' => $size, 'x' => $x, 'y' => $y, 'gray' => $gray];
    }

    // -----------------------------------------------------------------
    // PDF assembly
    // -----------------------------------------------------------------

    /** @param array<int,array<int,array>> $pages */
    private function assemble(array $pages, array $meta): string
    {
        // Object numbers
        $oCatalog = 1;
        $oPages   = 2;
        $oType0   = 3;
        $oCidFont = 4;
        $oDesc    = 5;
        $oFontFile= 6;
        $oToUni   = 7;
        $oInfo    = 8;
        $nextObj  = 9;

        $objects = [];

        // Build ToUnicode CMap and W widths for used glyphs.
        $toUnicode = $this->buildToUnicode();
        $wArray = $this->buildWidthArray();

        $baseFont = 'Arial';
        $ascentPdf = (int)round($this->ascender * 1000.0 / $this->unitsPerEm);
        $descentPdf = (int)round($this->descender * 1000.0 / $this->unitsPerEm);
        $capPdf = (int)round($this->bboxYMax * 0.7 * 1000.0 / $this->unitsPerEm);

        // Page + content objects
        $pageObjNums = [];
        $pageContents = [];
        foreach ($pages as $items) {
            $content = $this->buildContentStream($items);
            $pageObjNums[] = $nextObj;
            $pageContents[$nextObj] = $content;
            $nextObj += 2; // page obj, then content obj
        }
        // Recompute: page obj = base, content obj = base+1
        $kids = [];
        $idx = 0;
        $pageNumbers = [];
        $contentNumbers = [];
        foreach ($pages as $items) {
            $pageNumbers[] = 9 + $idx * 2;
            $contentNumbers[] = 9 + $idx * 2 + 1;
            $idx++;
        }

        foreach ($pageNumbers as $i => $pn) {
            $kids[] = "{$pn} 0 R";
            $cn = $contentNumbers[$i];
            $content = $pageContents[$pageNumbers[$i]] ?? '';
            $objects[$pn] = "<< /Type /Page /Parent {$oPages} 0 R /MediaBox [0 0 "
                . self::fmt(self::PAGE_W) . " " . self::fmt(self::PAGE_H) . "] "
                . "/Resources << /Font << /F1 {$oType0} 0 R >> >> "
                . "/Contents {$cn} 0 R >>";
            $objects[$cn] = $this->streamObject($content, '');
        }

        $objects[$oCatalog] = "<< /Type /Catalog /Pages {$oPages} 0 R >>";
        $objects[$oPages] = "<< /Type /Pages /Kids [" . implode(' ', $kids) . "] /Count " . count($kids) . " >>";

        $objects[$oType0] = "<< /Type /Font /Subtype /Type0 /BaseFont /{$baseFont} "
            . "/Encoding /Identity-H /DescendantFonts [{$oCidFont} 0 R] /ToUnicode {$oToUni} 0 R >>";

        $objects[$oCidFont] = "<< /Type /Font /Subtype /CIDFontType2 /BaseFont /{$baseFont} "
            . "/CIDSystemInfo << /Registry (Adobe) /Ordering (Identity) /Supplement 0 >> "
            . "/FontDescriptor {$oDesc} 0 R /DW 1000 /W {$wArray} /CIDToGIDMap /Identity >>";

        $objects[$oDesc] = "<< /Type /FontDescriptor /FontName /{$baseFont} /Flags 32 "
            . "/FontBBox [{$this->bboxXMin} {$this->bboxYMin} {$this->bboxXMax} {$this->bboxYMax}] "
            . "/ItalicAngle 0 /Ascent {$ascentPdf} /Descent {$descentPdf} /CapHeight {$capPdf} /StemV 80 "
            . "/FontFile2 {$oFontFile} 0 R >>";

        $objects[$oFontFile] = $this->streamObject($this->fontData, '/Length1 ' . strlen($this->fontData));

        $objects[$oToUni] = $this->streamObject($toUnicode, '');

        $objects[$oInfo] = "<< /Title " . $this->pdfTextString((string)($meta['title'] ?? 'Signed Contract'))
            . " /Author " . $this->pdfTextString((string)($meta['author'] ?? 'Vinamilk CDM'))
            . " /Subject " . $this->pdfTextString((string)($meta['subject'] ?? 'Electronically signed contract'))
            . " /Producer (Vinamilk CDM Signature Engine) "
            . "/CreationDate (D:" . date('YmdHis') . ") >>";

        // Serialize
        ksort($objects);
        $out = "%PDF-1.4\n%\xE2\xE3\xCF\xD3\n";
        $offsets = [];
        foreach ($objects as $num => $body) {
            $offsets[$num] = strlen($out);
            $out .= "{$num} 0 obj\n{$body}\nendobj\n";
        }
        $maxObj = max(array_keys($objects));
        $xrefPos = strlen($out);
        $out .= "xref\n0 " . ($maxObj + 1) . "\n";
        $out .= "0000000000 65535 f \n";
        for ($n = 1; $n <= $maxObj; $n++) {
            if (isset($offsets[$n])) {
                $out .= sprintf("%010d 00000 n \n", $offsets[$n]);
            } else {
                $out .= "0000000000 65535 f \n";
            }
        }
        $out .= "trailer\n<< /Size " . ($maxObj + 1) . " /Root {$oCatalog} 0 R /Info {$oInfo} 0 R >>\n";
        $out .= "startxref\n{$xrefPos}\n%%EOF\n";

        return $out;
    }

    private function streamObject(string $data, string $extraDict): string
    {
        $dict = trim("/Length " . strlen($data) . ' ' . $extraDict);
        return "<< {$dict} >>\nstream\n{$data}\nendstream";
    }

    private function buildContentStream(array $items): string
    {
        $c = '';
        $lastGray = null;
        foreach ($items as $it) {
            $gray = $it['gray'];
            if ($gray !== null && $gray !== $lastGray) {
                $c .= self::fmt((float)$gray) . " g\n";
                $lastGray = $gray;
            } elseif ($gray === null && $lastGray !== null) {
                $c .= "0 g\n";
                $lastGray = null;
            }
            $hex = $this->encodeHex($it['text']);
            $c .= "BT\n/F1 " . self::fmt((float)$it['size']) . " Tf\n";
            $rot = (float)($it['rotate'] ?? 0);
            if ($rot != 0.0) {
                $r   = deg2rad($rot);
                $cos = cos($r);
                $sin = sin($r);
                $c .= self::fmt($cos) . " " . self::fmt($sin) . " "
                    . self::fmt(-$sin) . " " . self::fmt($cos) . " "
                    . self::fmt((float)$it['x']) . " " . self::fmt((float)$it['y']) . " Tm\n";
            } else {
                $c .= "1 0 0 1 " . self::fmt((float)$it['x']) . " " . self::fmt((float)$it['y']) . " Tm\n";
            }
            $c .= "<{$hex}> Tj\nET\n";
        }
        return $c;
    }

    private function encodeHex(string $text): string
    {
        if ($text === '') return '';
        $chars = preg_split('//u', $text, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $hex = '';
        foreach ($chars as $ch) {
            $code = $this->mbOrd($ch);
            if ($code === null || $code > 0xFFFF) { $code = 0x3F; }
            $gid = $this->codeToGid[$code] ?? $this->glyphIdFor(0x3F);
            $hex .= sprintf('%04X', $gid & 0xFFFF);
        }
        return $hex;
    }

    private function buildWidthArray(): string
    {
        $gids = array_keys($this->gidWidth);
        sort($gids);
        $parts = [];
        foreach ($gids as $gid) {
            $w = (int)round($this->gidWidth[$gid]);
            if ($w <= 0) { $w = 500; }
            $parts[] = $gid . ' [' . $w . ']';
        }
        return '[' . implode(' ', $parts) . ']';
    }

    private function buildToUnicode(): string
    {
        $pairs = [];
        ksort($this->gidToCode);
        foreach ($this->gidToCode as $gid => $code) {
            if ($code > 0xFFFF) { continue; }
            $pairs[] = sprintf('<%04X> <%04X>', $gid & 0xFFFF, $code);
        }

        $cmap = "/CIDInit /ProcSet findresource begin\n12 dict begin\nbegincmap\n";
        $cmap .= "/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def\n";
        $cmap .= "/CMapName /Adobe-Identity-UCS def\n/CMapType 2 def\n";
        $cmap .= "1 begincodespacerange\n<0000> <FFFF>\nendcodespacerange\n";
        foreach (array_chunk($pairs, 100) as $chunk) {
            $cmap .= count($chunk) . " beginbfchar\n" . implode("\n", $chunk) . "\nendbfchar\n";
        }
        $cmap .= "endcmap\nCMapName currentdict /CMap defineresource pop\nend\nend\n";
        return $cmap;
    }

    private function pdfTextString(string $s): string
    {
        // UTF-16BE with BOM, as a hex string.
        $utf16 = mb_convert_encoding($s, 'UTF-16BE', 'UTF-8');
        return '<FEFF' . strtoupper(bin2hex($utf16)) . '>';
    }

    // -----------------------------------------------------------------
    // Binary helpers
    // -----------------------------------------------------------------

    private function u16(string $d, int $o): int
    {
        if ($o + 1 >= strlen($d)) { return 0; }
        return (ord($d[$o]) << 8) | ord($d[$o + 1]);
    }

    private function s16(string $d, int $o): int
    {
        $v = $this->u16($d, $o);
        return $v >= 0x8000 ? $v - 0x10000 : $v;
    }

    private function u32(string $d, int $o): int
    {
        if ($o + 3 >= strlen($d)) { return 0; }
        return (ord($d[$o]) << 24) | (ord($d[$o + 1]) << 16) | (ord($d[$o + 2]) << 8) | ord($d[$o + 3]);
    }

    private static function fmt(float $n): string
    {
        $s = number_format($n, 2, '.', '');
        $s = rtrim(rtrim($s, '0'), '.');
        return $s === '' || $s === '-' ? '0' : $s;
    }
}

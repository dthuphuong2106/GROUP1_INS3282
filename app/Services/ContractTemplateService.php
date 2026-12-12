<?php
/**
 * ContractTemplateService
 *
 * Builds a structured, 18-article contract document for a contract from the
 * existing database records. Nothing is invented: Vinamilk's own company
 * address / tax code are not stored anywhere in this system, so they become
 * clearly-marked placeholders and are reported in the `missing` list. Party B
 * information is taken verbatim from the Counterparty record.
 *
 * The result is a plain PHP array that is stored as JSON and can be rendered
 * to PDF both as a draft (content only) and, after signing, as the final PDF
 * with both signatures placed directly on it.
 *
 * Structure:
 *   [
 *     'meta'     => [code,title,type,type_id,department,created_at,generated_at],
 *     'party_a'  => [company,department,address,tax,email,rep_name,rep_position,owner_name,owner_position],
 *     'party_b'  => [company,code,address,tax,email,phone,rep_name,rep_position],
 *     'terms'    => [value_text,currency,start_date,end_date,duration,payment,delivery],
 *     'sections' => [ ['n'=>1,'title'=>'...','body'=>'...'], ... 18 ],
 *     'missing'  => [ 'human readable field', ... ],
 *   ]
 */

class ContractTemplateService
{
    /** Marker used for any value that is not available in the database. */
    public const NA = '[chưa cấu hình]';

    public static function build(array $contract): array
    {
        $missing = [];

        $num = function ($v): ?string {
            return ($v === null || $v === '') ? null : (string)$v;
        };
        $orPlaceholder = function ($v, string $label, array &$missing): string {
            $v = $v === null ? '' : trim((string)$v);
            if ($v === '' || $v === self::NA) {
                $missing[] = $label;
                return '[' . $label . ' — ' . self::NA . ']';
            }
            return $v;
        };

        // ---- Party A (Vinamilk) ------------------------------------
        // The system has no Vinamilk company master record, so only the
        // configured organisation name/dept are real; the rest is placeholder.
        $partyA = [
            'company'      => defined('SIGNATURE_ORG_NAME') ? SIGNATURE_ORG_NAME : 'Vinamilk',
            'department'   => defined('SIGNATURE_ORG_DEPT') ? SIGNATURE_ORG_DEPT : '',
            'address'      => $orPlaceholder(null, 'Địa chỉ Vinamilk', $missing),
            'tax'          => $orPlaceholder(null, 'Mã số thuế Vinamilk', $missing),
            'email'        => $orPlaceholder(null, 'Email Vinamilk', $missing),
            'rep_name'     => $orPlaceholder(null, 'Người đại diện Vinamilk', $missing),
            'rep_position' => $orPlaceholder(null, 'Chức vụ người đại diện Vinamilk', $missing),
            'owner_name'   => (string)($contract['OwnerName'] ?? ''),
            'owner_position' => (string)($contract['OwnerPosition'] ?? ''),
        ];

        // ---- Party B (Counterparty) --------------------------------
        $partyB = [
            'company'      => (string)($contract['CounterpartyName'] ?? ''),
            'code'         => (string)($contract['CounterpartyCode'] ?? ''),
            'address'      => $orPlaceholder($contract['CounterpartyAddress'] ?? null, 'Địa chỉ Bên B', $missing),
            'tax'          => $orPlaceholder($contract['CounterpartyTaxCode'] ?? null, 'Mã số thuế Bên B', $missing),
            'email'        => $orPlaceholder($contract['CounterpartyEmail'] ?? null, 'Email Bên B', $missing),
            'phone'        => $orPlaceholder($contract['CounterpartyPhone'] ?? null, 'Số điện thoại Bên B', $missing),
            'rep_name'     => $orPlaceholder($contract['LegalRepresentative'] ?? null, 'Người đại diện Bên B', $missing),
            'rep_position' => 'Người đại diện theo pháp luật',
        ];

        // ---- Commercial terms --------------------------------------
        $currency = $num($contract['Currency'] ?? null);
        if ($currency === null) {
            $missing[] = 'Loại tiền';
            $currency = 'VND';
        }

        if ($contract['ContractValue'] === null || $contract['ContractValue'] === '') {
            $missing[] = 'Giá trị hợp đồng';
            $valueText = '[Giá trị hợp đồng — ' . self::NA . ']';
        } else {
            $valueText = money((float)$contract['ContractValue'], $currency);
        }

        $startRaw = $num($contract['StartDate'] ?? null);
        $endRaw   = $num($contract['EndDate'] ?? null);
        if ($startRaw === null) { $missing[] = 'Ngày bắt đầu hiệu lực'; }
        if ($endRaw === null)   { $missing[] = 'Ngày kết thúc hiệu lực'; }

        $start = $startRaw ? fmt_date($startRaw) : '[' . 'Ngày bắt đầu hiệu lực — ' . self::NA . ']';
        $end   = $endRaw   ? fmt_date($endRaw)   : '[' . 'Ngày kết thúc hiệu lực — ' . self::NA . ']';

        $duration = '[' . 'Thời hạn hợp đồng — ' . self::NA . ']';
        if ($startRaw && $endRaw) {
            try {
                $d1 = new DateTime($startRaw);
                $d2 = new DateTime($endRaw);
                $days = (int)$d1->diff($d2)->days;
                $months = $days / 30.4375;
                $duration = $days . ' ngày' . ($months >= 1 ? ' (khoảng ' . round($months, 1) . ' tháng)' : '');
            } catch (Throwable) {
                $duration = '[' . 'Thời hạn hợp đồng — ' . self::NA . ']';
            }
        } else {
            $missing[] = 'Thời hạn hợp đồng';
        }

        $typeId   = (int)($contract['ContractTypeID'] ?? 0);
        $typeName = (string)($contract['TypeName'] ?? '');

        $terms = [
            'value_text'  => $valueText,
            'currency'    => $currency,
            'start_date'  => $start,
            'end_date'    => $end,
            'duration'    => $duration,
            'payment'     => self::paymentTerms($typeId),
            'delivery'    => self::deliveryTerms($typeId),
        ];

        $meta = [
            'code'         => (string)($contract['ContractCode'] ?? ''),
            'title'        => (string)($contract['ContractTitle'] ?? ''),
            'type'         => $typeName,
            'type_id'      => $typeId,
            'department'   => (string)($contract['DepartmentName'] ?? ''),
            'created_at'   => (string)($contract['CreatedAt'] ?? ''),
            'generated_at' => date('Y-m-d H:i:s'),
            'summary'      => (string)($contract['Summary'] ?? ''),
        ];

        $sections = self::sections($meta, $partyA, $partyB, $terms, $typeId, $contract);

        return [
            'meta'     => $meta,
            'party_a'  => $partyA,
            'party_b'  => $partyB,
            'terms'    => $terms,
            'sections' => $sections,
            'missing'  => array_values(array_unique($missing)),
        ];
    }

    // -------------------------------------------------------------
    // Term defaults per contract type (editable standard clauses)
    // -------------------------------------------------------------

    private static function paymentTerms(int $typeId): string
    {
        return match ($typeId) {
            1 => 'Bên A thanh toán cho Bên B theo từng đợt giao hàng, trong vòng 30 ngày kể từ ngày nhận đủ hóa đơn hợp lệ, hàng hóa đạt kiểm tra chất lượng và chứng từ đầy đủ.',
            2 => 'Bên B thanh toán theo chu kỳ được hai bên thống nhất, trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ, bằng hình thức chuyển khoản ngân hàng.',
            3 => 'Bên A thanh toán phí dịch vụ theo tiến độ hoàn thành được hai bên xác nhận, trong vòng 30 ngày kể từ ngày nghiệm thu và nhận hóa đơn hợp lệ.',
            4 => 'Bên A thanh toán cước vận chuyển theo bảng giá đã thống nhất hoặc từng lô hàng, trong vòng 30 ngày kể từ ngày hoàn thành vận chuyển và đối chiếu chứng từ.',
            5 => 'Các bên thanh toán các khoản chi phí theo phụ lục/kế hoạch hợp tác tương ứng, trong vòng 30 ngày kể từ khi phát sinh nghĩa vụ thanh toán hợp lệ.',
            default => 'Bên A thanh toán cho Bên B theo thỏa thuận của hai bên, trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ và hoàn thành nghĩa vụ theo hợp đồng.',
        };
    }

    private static function deliveryTerms(int $typeId): string
    {
        return match ($typeId) {
            1 => 'Bên B giao hàng tại địa điểm và thời gian do Bên A chỉ định trong đơn đặt hàng; rủi ro và chi phí giao nhận thực hiện theo điều kiện Incoterms được ghi trong đơn hàng.',
            2 => 'Bên B phân phối/bán hàng trong phạm vi lãnh thổ và kênh phân phối được hai bên thống nhất, bảo đảm tiến độ và số lượng theo đơn đặt hàng của Bên A.',
            3 => 'Bên B cung cấp dịch vụ theo phạm vi, tiến độ và tiêu chuẩn chất lượng (SLA) được mô tả trong phụ lục dịch vụ của hợp đồng.',
            4 => 'Bên B vận chuyển hàng hóa theo tuyến đường, thời gian và điều kiện bảo quản được hai bên thống nhất, chịu trách nhiệm về an toàn hàng hóa trong quá trình vận chuyển.',
            5 => 'Các bên phối hợp thực hiện hoạt động hợp tác theo kế hoạch và tiến độ được mô tả trong phụ lục hợp tác.',
            default => 'Bên B thực hiện việc cung cấp hàng hóa/dịch vụ theo thời gian, địa điểm và tiêu chuẩn được hai bên thống nhất trong hợp đồng và các phụ lục kèm theo.',
        };
    }

    // -------------------------------------------------------------
    // 18 articles, tailored to the contract type
    // -------------------------------------------------------------

    private static function sections(array $m, array $a, array $b, array $t, int $typeId, array $c): array
    {
        $code    = $m['code'];
        $title   = $m['title'];
        $companyA = $a['company'];
        $companyB = $b['company'];

        // Subjects / object text per type (articles 3 & 4).
        [$scope, $subject] = self::scopeAndSubject($typeId, $b);

        return [
            [
                'n' => 1, 'title' => 'Thông tin hợp đồng',
                'body' =>
                    "Hợp đồng số: {$code}\n"
                    . "Tên hợp đồng: {$title}\n"
                    . "Loại hợp đồng: {$m['type']}\n"
                    . "Bộ phận phụ trách: {$m['department']}\n"
                    . "Ngày lập hợp đồng: " . ($m['created_at'] ? fmt_date($m['created_at']) : date('d/m/Y')) . "\n"
                    . "Ngày có hiệu lực: {$t['start_date']}\n"
                    . "Ngày hết hiệu lực: {$t['end_date']}\n"
                    . "Thời hạn hợp đồng: {$t['duration']}\n"
                    . "Giá trị hợp đồng: {$t['value_text']}",
            ],
            [
                'n' => 2, 'title' => 'Các bên tham gia hợp đồng',
                'body' =>
                    "BÊN A (Bên thuê dịch vụ/Bên mua): {$companyA}\n"
                    . "Bộ phận: {$a['department']}\n"
                    . "Địa chỉ: {$a['address']}\n"
                    . "Mã số thuế: {$a['tax']}\n"
                    . "Email: {$a['email']}\n"
                    . "Người đại diện: {$a['rep_name']}\n"
                    . "Chức vụ: {$a['rep_position']}\n\n"
                    . "BÊN B (Bên cung cấp dịch vụ/Bên bán): {$companyB}" . ($b['code'] ? " (Mã: {$b['code']})" : "") . "\n"
                    . "Địa chỉ: {$b['address']}\n"
                    . "Mã số thuế: {$b['tax']}\n"
                    . "Email: {$b['email']}\n"
                    . "Điện thoại: {$b['phone']}\n"
                    . "Người đại diện: {$b['rep_name']}\n"
                    . "Chức vụ: {$b['rep_position']}\n\n"
                    . "Hai bên (sau đây gọi riêng là \"Bên\" và gọi chung là \"các Bên\") thống nhất ký kết hợp đồng này với các điều khoản sau đây.",
            ],
            ['n' => 3, 'title' => 'Mục đích và phạm vi hợp đồng', 'body' => $scope],
            ['n' => 4, 'title' => self::subjectTitle($typeId), 'body' => $subject],
            [
                'n' => 5, 'title' => 'Quyền và nghĩa vụ của các bên',
                'body' =>
                    "Quyền và nghĩa vụ của Bên A:\n"
                    . "- Cung cấp thông tin, yêu cầu và tài liệu cần thiết để Bên B thực hiện hợp đồng.\n"
                    . "- Thanh toán đầy đủ và đúng hạn theo Điều 6.\n"
                    . "- Kiểm tra, nghiệm thu hàng hóa/dịch vụ theo Điều 8.\n"
                    . "- Bảo mật thông tin của Bên B theo Điều 9.\n\n"
                    . "Quyền và nghĩa vụ của Bên B:\n"
                    . "- Thực hiện đúng khối lượng, chất lượng và tiến độ theo hợp đồng.\n"
                    . "- Bảo đảm tính hợp pháp của hàng hóa/dịch vụ và các chứng từ liên quan.\n"
                    . "- Phối hợp với Bên A trong công tác kiểm tra và xử lý khiếu nại.\n"
                    . "- Bảo mật thông tin của Bên A theo Điều 9.",
            ],
            [
                'n' => 6, 'title' => 'Giá trị hợp đồng và phương thức thanh toán',
                'body' =>
                    "Tổng giá trị hợp đồng: {$t['value_text']} (loại tiền: {$t['currency']}).\n"
                    . "Phương thức thanh toán: {$t['payment']}\n"
                    . "Đồng tiền thanh toán: {$t['currency']}. Mọi chi phí chuyển khoản do Bên thanh toán chịu.",
            ],
            [
                'n' => 7, 'title' => 'Điều kiện giao nhận và thực hiện',
                'body' => $t['delivery'],
            ],
            [
                'n' => 8, 'title' => 'Yêu cầu chất lượng và kiểm tra',
                'body' =>
                    "Hàng hóa/dịch vụ phải đáp ứng tiêu chuẩn chất lượng theo quy định của pháp luật hiện hành và tiêu chuẩn kỹ thuật được hai bên thống nhất.\n"
                    . "Bên A có quyền kiểm tra, nghiệm thu hàng hóa/dịch vụ trước khi thanh toán. Trường hợp phát hiện sai lệch, Bên A thông báo để Bên B khắc phục hoặc thay thế trong thời hạn hợp lý.",
            ],
            [
                'n' => 9, 'title' => 'Bảo mật và bảo vệ dữ liệu',
                'body' =>
                    "Mỗi Bên có nghĩa vụ giữ bí mật các thông tin của Bên kia mà mình tiếp cận trong quá trình thực hiện hợp đồng, không tiết lộ cho bên thứ ba nếu không có sự đồng ý trước bằng văn bản, trừ trường hợp pháp luật yêu cầu.\n"
                    . "Nghĩa vụ bảo mật này tiếp tục có hiệu lực sau khi hợp đồng chấm dứt.",
            ],
            [
                'n' => 10, 'title' => 'Quyền sở hữu trí tuệ',
                'body' => self::ipClause($typeId),
            ],
            [
                'n' => 11, 'title' => 'Vi phạm hợp đồng và xử phạt',
                'body' =>
                    "Bên nào vi phạm nghĩa vụ theo hợp đồng phải chịu trách nhiệm trước Bên kia và bồi thường thiệt hại theo quy định của pháp luật.\n"
                    . "Trường hợp chậm thực hiện nghĩa vụ không do lỗi của Bên vi phạm, thời hạn được gia hạn tương ứng với khoảng thời gian chậm trễ do sự kiện bất khả kháng gây ra.",
            ],
            [
                'n' => 12, 'title' => 'Trách nhiệm và bồi thường thiệt hại',
                'body' =>
                    "Trách nhiệm bồi thường của các Bên được xác định trên cơ sở thiệt hại thực tế, mức độ lỗi và quy định của pháp luật.\n"
                    . "Trừ trường hợp do lỗi cố ý hoặc vi phạm nghĩa vụ bảo mật, tổng trách nhiệm bồi thường của mỗi Bên không vượt quá giá trị hợp đồng.",
            ],
            [
                'n' => 13, 'title' => 'Bất khả kháng',
                'body' =>
                    "Sự kiện bất khả kháng là các sự kiện xảy ra khách quan, không thể lường trước và không thể khắc phục dù đã áp dụng mọi biện pháp cần thiết (thiên tai, hỏa hoạn, dịch bệnh, chiến tranh, thay đổi chính sách...).\n"
                    . "Bên gặp sự kiện bất khả kháng có trách nhiệm thông báo kịp thời cho Bên kia và được miễn trách nhiệm đối với phần nghĩa vụ bị ảnh hưởng trong thời gian sự kiện tồn tại.",
            ],
            [
                'n' => 14, 'title' => 'Thời hạn và gia hạn hợp đồng',
                'body' =>
                    "Hợp đồng có hiệu lực từ ngày {$t['start_date']} đến ngày {$t['end_date']}, thời hạn {$t['duration']}.\n"
                    . "Việc gia hạn hợp đồng do hai Bên thỏa thuận bằng văn bản (phụ lục gia hạn) trước ngày hết hạn hợp đồng.",
            ],
            [
                'n' => 15, 'title' => 'Điều kiện chấm dứt hợp đồng',
                'body' =>
                    "Hợp đồng chấm dứt khi: (i) hết thời hạn mà không gia hạn; (ii) hai Bên thỏa thuận chấm dứt; (iii) một Bên vi phạm nghiêm trọng và không khắc phục trong thời hạn hợp lý sau khi được thông báo; (iv) theo quyết định của cơ quan có thẩm quyền.\n"
                    . "Khi chấm dứt, các nghĩa vụ đã phát sinh trước thời điểm chấm dứt vẫn phải được thực hiện.",
            ],
            [
                'n' => 16, 'title' => 'Giải quyết tranh chấp và luật áp dụng',
                'body' =>
                    "Mọi tranh chấp phát sinh từ hợp đồng được giải quyết trước hết thông qua thương lượng, hòa giải.\n"
                    . "Nếu không giải quyết được trong thời hạn 30 ngày, tranh chấp được đưa ra cơ quan giải quyết tranh chấp có thẩm quyền theo quy định pháp luật Việt Nam. Hợp đồng này được điều chỉnh bởi pháp luật Việt Nam.",
            ],
            [
                'n' => 17, 'title' => 'Điều khoản chung',
                'body' =>
                    "Hợp đồng này và các phụ lục kèm theo là toàn bộ thỏa thuận giữa các Bên về đối tượng của hợp đồng.\n"
                    . "Mọi sửa đổi, bổ sung hợp đồng phải được lập thành văn bản và có chữ ký xác nhận của cả hai Bên.\n"
                    . "Hợp đồng được lập thành 02 (hai) bản có giá trị pháp lý như nhau, mỗi Bên giữ 01 (một) bản.",
            ],
            [
                'n' => 18, 'title' => 'Hiệu lực và chữ ký của các bên',
                'body' =>
                    "Hợp đồng này có hiệu lực kể từ ngày {$t['start_date']}.\n"
                    . "Hai Bên đã đọc, hiểu và đồng ý với toàn bộ nội dung của hợp đồng và cùng ký xác nhận. Chữ ký điện tử của hai Bên sẽ được thể hiện trực tiếp ở phần dưới của hợp đồng này.",
            ],
        ];
    }

    private static function subjectTitle(int $typeId): string
    {
        return match ($typeId) {
            1 => 'Hàng hóa cung cấp',
            2 => 'Hàng hóa phân phối',
            3 => 'Dịch vụ cung cấp',
            4 => 'Dịch vụ vận chuyển và kho bãi',
            5 => 'Nội dung hợp tác',
            default => 'Hàng hóa/dịch vụ theo hợp đồng',
        };
    }

    private static function scopeAndSubject(int $typeId, array $b): array
    {
        $companyB = $b['company'];
        return match ($typeId) {
            1 => [
                "Hợp đồng này xác lập việc Bên B cung cấp nguyên liệu, vật tư, bao bì phục vụ hoạt động sản xuất kinh doanh của Bên A theo đơn đặt hàng và tiêu chuẩn kỹ thuật được hai Bên thống nhất.",
                "Bên B cam kết cung cấp các mặt hàng nguyên liệu, vật tư, bao bì với chủng loại, quy cách, số lượng và chất lượng theo từng đơn đặt hàng và phụ lục kỹ thuật của hợp đồng. Danh mục chi tiết được xác định theo đơn đặt hàng của Bên A.",
            ],
            2 => [
                "Hợp đồng này xác lập việc Bên B phân phối, mua hàng của Bên A nhằm bán lại cho các nhà phân phối, đại lý trong phạm vi lãnh thổ và kênh phân phối được hai Bên thống nhất.",
                "Bên B nhập hàng và phân phối sản phẩm của Bên A theo chính sách bán hàng, giá và khu vực được hai Bên thỏa thuận; không bán phá giá hoặc tiêu thụ ngoài kênh phân phối đã thống nhất.",
            ],
            3 => [
                "Hợp đồng này xác lập việc Bên B cung cấp dịch vụ kỹ thuật, kiểm nghiệm, bảo trì hệ thống và các dịch vụ liên quan cho Bên A theo phạm vi và tiêu chuẩn chất lượng thống nhất.",
                "Bên B cung cấp dịch vụ theo phạm vi công việc, tiến độ và mức chất lượng (SLA) quy định trong phụ lục dịch vụ, bảo đảm nhân sự và thiết bị đáp ứng yêu cầu thực hiện.",
            ],
            4 => [
                "Hợp đồng này xác lập việc Bên B cung cấp dịch vụ vận tải và kho bãi cho Bên A theo tuyến đường, khối lượng và điều kiện bảo quản được hai Bên thống nhất.",
                "Bên B thực hiện vận chuyển, lưu kho, bốc xếp hàng hóa của Bên A với điều kiện bảo quản phù hợp, bảo đảm hàng hóa nguyên vẹn về số lượng và chất lượng trong suốt quá trình vận chuyển và lưu kho.",
            ],
            5 => [
                "Hợp đồng này xác lập quan hệ hợp tác chiến lược dài hạn giữa Bên A và Bên B trong các hoạt động nghiên cứu, phát triển và các hoạt động kinh doanh được hai Bên thống nhất.",
                "Hai Bên phối hợp triển khai các hoạt động hợp tác theo kế hoạch, phân chia nguồn lực và trách nhiệm được mô tả trong phụ lục hợp tác của hợp đồng.",
            ],
            default => [
                "Hợp đồng này xác lập việc Bên B cung cấp hàng hóa/dịch vụ cho Bên A theo nội dung và tiêu chuẩn được hai Bên thống nhất.",
                "Bên B cung cấp hàng hóa/dịch vụ với chủng loại, số lượng, chất lượng và tiến độ theo thỏa thuận của hai Bên trong hợp đồng và các phụ lục kèm theo.",
            ],
        };
    }

    private static function ipClause(int $typeId): string
    {
        $base = "Quyền sở hữu trí tuệ đối với các tài liệu, sáng chế, phần mềm hoặc sản phẩm do một Bên tạo ra trước hoặc độc lập với hợp đồng này vẫn thuộc về Bên đó.\n"
              . "Các Bên cam kết tôn trọng quyền sở hữu trí tuệ của nhau và không sử dụng tài sản trí tuệ của Bên kia ngoài phạm vi hợp đồng nếu không có sự đồng ý bằng văn bản.";
        if ($typeId === 5) {
            $base .= "\nĐối với kết quả nghiên cứu và phát triển được tạo ra trong quá trình hợp tác, quyền sở hữu và phương thức khai thác do hai Bên thỏa thuận cụ thể tại phụ lục hợp tác.";
        }
        if ($typeId === 3) {
            $base .= "\nBên B được phép sử dụng phần mềm/tài liệu của Bên A được cấp theo hợp đồng; không sao chép, phân phối lại khi chưa được Bên A đồng ý.";
        }
        return $base;
    }
}

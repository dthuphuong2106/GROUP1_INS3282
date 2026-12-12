<?php
/**
 * Vietnamese strings for the contracts module
 * (listing, contract detail, content editor, signature workflow).
 *
 * Keys are the English source strings used in the views/controllers.
 * Shared chrome/action keys (Back, Cancel, Contracts, Status, Type, …) live in
 * app/Languages/vi/core.php and are intentionally not repeated here.
 */
return [

    // ── Contract listing ─────────────────────────────────────
    'New Contract'                     => 'Hợp đồng mới',
    'All contracts in the system.'     => 'Tất cả hợp đồng trong hệ thống.',
    'Contracts associated with your company.' => 'Các hợp đồng gắn với công ty của bạn.',
    'Search by title or code…'         => 'Tìm theo tiêu đề hoặc mã…',
    'Search by title, code, counterparty…' => 'Tìm theo tiêu đề, mã, đối tác…',
    'All Statuses'                     => 'Tất cả trạng thái',
    'All Types'                        => 'Tất cả loại',
    'Clear'                            => 'Xóa bộ lọc',
    ':count record'                    => ':count bản ghi',
    ':count records'                   => ':count bản ghi',
    ':count file'                      => ':count tệp',
    ':count files'                     => ':count tệp',
    ':count day left'                  => ':count ngày còn lại',
    ':count days left'                 => ':count ngày còn lại',
    'No matching contracts'            => 'Không có hợp đồng phù hợp',
    'No contracts yet'                 => 'Chưa có hợp đồng nào',
    'Try adjusting your search or filters.' => 'Hãy thử điều chỉnh tìm kiếm hoặc bộ lọc.',
    'Create your first contract to get started.' => 'Tạo hợp đồng đầu tiên để bắt đầu.',
    'Showing :from–:to of :total'      => 'Hiển thị :from–:to trong :total',

    // ── Table headers ────────────────────────────────────────
    'Code'            => 'Mã',
    'Title'           => 'Tiêu đề',
    'Counterparty'    => 'Đối tác',
    'Owner'           => 'Người phụ trách',
    'End Date'        => 'Ngày kết thúc',
    'Start Date'      => 'Ngày bắt đầu',

    // ── Contract detail: header & actions ────────────────────
    'Updated :date'                   => 'Cập nhật :date',
    'Set Active'                      => 'Chuyển sang Có hiệu lực',
    'Set this contract to Active status?' => 'Chuyển hợp đồng này sang trạng thái Có hiệu lực?',
    'Set this contract to Active?'    => 'Chuyển hợp đồng này sang Có hiệu lực?',
    'Submit for Review'               => 'Gửi để xét duyệt',
    'Resubmit for Review'             => 'Gửi lại để xét duyệt',
    'Complete Legal Review'           => 'Hoàn tất xét duyệt pháp lý',
    'Review & Approve'                => 'Xét duyệt & Phê duyệt',
    'Review This Contract'            => 'Xét duyệt hợp đồng này',
    'Submit this contract for legal review?' => 'Gửi hợp đồng này để xét duyệt pháp lý?',
    'Submit this contract for legal review? Make sure it has Start Date, End Date, and Summary filled in.'
        => 'Gửi hợp đồng này để xét duyệt pháp lý? Hãy đảm bảo đã điền Ngày bắt đầu, Ngày kết thúc và Tóm tắt.',

    // ── Contract detail: workflow hints ─────────────────────
    'This contract is a <strong>Draft</strong>. Add Start Date, End Date, and Summary, then click <strong>Submit for Review</strong> to begin the approval workflow.'
        => 'Hợp đồng này đang là <strong>Bản nháp</strong>. Hãy thêm Ngày bắt đầu, Ngày kết thúc và Tóm tắt, sau đó bấm <strong>Gửi để xét duyệt</strong> để bắt đầu quy trình phê duyệt.',
    '<strong>Revision Requested.</strong> Review the legal team\'s comments below, make corrections to the contract, then click <strong>Resubmit for Review</strong>.'
        => '<strong>Yêu cầu chỉnh sửa.</strong> Xem nhận xét của bộ phận pháp lý bên dưới, chỉnh sửa hợp đồng, sau đó bấm <strong>Gửi lại để xét duyệt</strong>.',
    'This contract is <strong>under legal review</strong>. The assigned reviewer will approve it or request revisions.'
        => 'Hợp đồng này <strong>đang được xét duyệt pháp lý</strong>. Người xét duyệt được phân công sẽ phê duyệt hoặc yêu cầu chỉnh sửa.',
    'Legal review completed. This contract is awaiting <strong>Admin final approval</strong>.'
        => 'Xét duyệt pháp lý đã hoàn tất. Hợp đồng đang chờ <strong>Quản trị phê duyệt cuối cùng</strong>.',
    'Contract approved.'                         => 'Hợp đồng đã được phê duyệt.',
    'You can set it to Active once it takes effect.' => 'Bạn có thể chuyển sang Có hiệu lực khi hợp đồng bắt đầu có hiệu lực.',
    'Awaiting activation.'                       => 'Đang chờ kích hoạt.',

    // ── Contract detail: details grid ───────────────────────
    'Contract Details'        => 'Chi tiết hợp đồng',
    'Contract Code'           => 'Mã hợp đồng',
    'Contract Type'           => 'Loại hợp đồng',
    'Department'              => 'Phòng ban',
    'Counterparty Code'       => 'Mã đối tác',
    'Legal Representative'    => 'Người đại diện pháp lý',
    'Contract Owner'          => 'Người phụ trách hợp đồng',
    'Contract Value'          => 'Giá trị hợp đồng',
    'Currency'                => 'Tiền tệ',
    'Not set'                 => 'Chưa thiết lập',
    'Renewal Review Date'     => 'Ngày xem xét gia hạn',
    'Auto Renewal Alert'      => 'Cảnh báo tự động gia hạn',
    'Enabled'                 => 'Đã bật',
    'Disabled'                => 'Đã tắt',
    'Summary'                 => 'Tóm tắt',

    // ── Contract document (structured content) ──────────────
    'Contract Document'       => 'Tài liệu hợp đồng',
    'Finalized'               => 'Đã chốt',
    'Draft'                   => 'Bản nháp',
    'The complete contract document has not been generated yet. You will be notified when it is available for review.'
        => 'Tài liệu hợp đồng đầy đủ chưa được tạo. Bạn sẽ được thông báo khi tài liệu sẵn sàng để xem.',
    'Generate the complete contract document from the database using the type-specific template. All contract fields (parties, value, dates, terms) are populated automatically; missing data is flagged.'
        => 'Tạo tài liệu hợp đồng đầy đủ từ cơ sở dữ liệu theo biểu mẫu riêng của từng loại. Mọi trường của hợp đồng (các bên, giá trị, ngày tháng, điều khoản) được điền tự động; dữ liệu còn thiếu sẽ được cảnh báo.',
    'Generate Contract Content' => 'Tạo nội dung hợp đồng',
    'Missing information:'      => 'Thiếu thông tin:',
    'Complete these before finalizing.' => 'Hãy hoàn thiện các mục này trước khi chốt.',
    'Preview PDF'               => 'Xem trước PDF',
    'Preview Draft'             => 'Xem trước bản nháp',
    'Download Contract PDF'     => 'Tải xuống hợp đồng PDF',
    'Download Draft'            => 'Tải xuống bản nháp',
    'Edit Contract Content'     => 'Chỉnh sửa nội dung hợp đồng',
    'View Complete Contract'    => 'Xem toàn bộ hợp đồng',
    'Articles'                  => 'Điều khoản',
    'Finalized into contract version' => 'Đã chốt thành phiên bản hợp đồng',
    'Draft — not yet finalized' => 'Bản nháp — chưa chốt',
    'Bound version'             => 'Phiên bản được gắn',
    'Current'                   => 'Hiện hành',
    'View Complete Contract (:count articles)' => 'Xem toàn bộ hợp đồng (:count điều khoản)',
    'Create Official Contract'  => 'Tạo hợp đồng chính thức',
    'Create the official contract from the current content? It becomes the current version and automatic signing starts as soon as both parties have authorized this exact content.'
        => 'Tạo hợp đồng chính thức từ nội dung hiện tại? Nội dung này sẽ trở thành phiên bản hiện hành và việc ký tự động bắt đầu ngay khi cả hai bên ủy quyền cho đúng nội dung này.',
    'Finalizes the content as the current Main Contract version and starts automatic signing if both parties have authorized it.'
        => 'Chốt nội dung thành phiên bản Hợp đồng chính hiện hành và bắt đầu ký tự động nếu cả hai bên đã ủy quyền.',

    // ── Signing progress ────────────────────────────────────
    'Under Review'                  => 'Đang xét duyệt',
    'Official Contract Finalized'   => 'Đã chốt hợp đồng chính thức',
    'Automatic Signing in Progress' => 'Đang tự động ký',
    'Signed'                        => 'Đã ký',
    'Signing Progress'              => 'Tiến trình ký',
    'Rejected'                      => 'Đã từ chối',
    'Modification Requested'        => 'Yêu cầu chỉnh sửa',
    'The signing round was halted: :reason. No signature was applied.'
        => 'Lượt ký đã bị dừng: :reason. Không chữ ký nào được áp dụng.',
    'Waiting for valid signing authorization from both parties. The contract is signed automatically as soon as both authorizations match this version.'
        => 'Đang chờ ủy quyền ký hợp lệ từ cả hai bên. Hợp đồng sẽ được ký tự động ngay khi cả hai ủy quyền khớp với phiên bản này.',
    'Both parties authorized this version. The signed document is being generated.'
        => 'Cả hai bên đã ủy quyền cho phiên bản này. Tài liệu đã ký đang được tạo.',
    'Signing is blocked: :reason'   => 'Ký bị chặn: :reason',
    'The finalized content is no longer bound to the current Main Contract version. Finalize the content again before signing.'
        => 'Nội dung đã chốt không còn gắn với phiên bản Hợp đồng chính hiện hành. Hãy chốt lại nội dung trước khi ký.',
    'Contract approved. Create the official contract from the content to start automatic signing.'
        => 'Hợp đồng đã được phê duyệt. Hãy tạo hợp đồng chính thức từ nội dung để bắt đầu ký tự động.',

    // ── Documents ───────────────────────────────────────────
    'Content is locked'         => 'Nội dung đã bị khóa',
    'Locked for signature'      => 'Đã khóa để ký',
    'Signed — read only'        => 'Đã ký — chỉ đọc',
    'No documents attached to this contract.' => 'Chưa có tài liệu nào đính kèm hợp đồng này.',
    'Upload First Document'     => 'Tải lên tài liệu đầu tiên',
    'Main Contract'             => 'Hợp đồng chính',
    'Appendix'                  => 'Phụ lục',
    'Cargo Insurance'           => 'Bảo hiểm hàng hóa',
    'Food Safety Cert'          => 'Giấy chứng nhận an toàn thực phẩm',
    'Bank Guarantee'            => 'Bảo lãnh ngân hàng',
    'Other'                     => 'Khác',
    'Partner visible'           => 'Đối tác có thể xem',

    // ── Legal reviews / approval records ────────────────────
    'Legal Reviews'   => 'Xét duyệt pháp lý',
    'Reviewer'        => 'Người xét duyệt',
    'Comments'        => 'Nhận xét',
    'Reviewed At'     => 'Thời điểm xét duyệt',
    'Approval Records' => 'Bản ghi phê duyệt',
    'Approver'        => 'Người phê duyệt',
    'Level'           => 'Cấp',
    'Signature'       => 'Chữ ký',

    // ── Sidebar: status & history ───────────────────────────
    'Current Status'      => 'Trạng thái hiện tại',
    'Last updated :date'  => 'Cập nhật lần cuối :date',
    'Status History'      => 'Lịch sử trạng thái',
    'No history available.' => 'Chưa có lịch sử.',
    'from :status'        => 'từ :status',

    // ── AI analysis panel ───────────────────────────────────
    'AI Contract Assistant'            => 'Trợ lý hợp đồng AI',
    'Generate AI summary of this contract' => 'Tạo tóm tắt bằng AI cho hợp đồng này',
    'Run AI contract review'           => 'Chạy xét duyệt hợp đồng bằng AI',
    'Re-analyze (bypass cache)'        => 'Phân tích lại (bỏ qua bộ nhớ đệm)',
    'Review'                           => 'Xét duyệt',
    'Refresh'                          => 'Làm mới',
    'Click <strong>Summary</strong> for an AI-generated overview,'
        => 'Bấm <strong>Tóm tắt</strong> để xem tổng quan do AI tạo,',
    'or <strong>Review</strong> to identify missing information and issues.'
        => 'hoặc <strong>Xét duyệt</strong> để phát hiện thông tin còn thiếu và các vấn đề.',

    // ── Legal review modal ──────────────────────────────────
    'Decision'                 => 'Quyết định',
    'Approved — forward to Admin for final approval' => 'Phê duyệt — chuyển cho Quản trị để phê duyệt cuối cùng',
    'Revision Required'        => 'Cần chỉnh sửa',
    '(required for Revision / Rejection)' => '(bắt buộc khi Yêu cầu chỉnh sửa / Từ chối)',
    'Enter review notes or required changes…' => 'Nhập nhận xét hoặc nội dung cần chỉnh sửa…',
    'Submit Review'            => 'Gửi xét duyệt',
    'Please select a review decision.' => 'Vui lòng chọn quyết định xét duyệt.',

    // ── Signature card: states & overview ───────────────────
    'Digital Signature'                  => 'Chữ ký số',
    'Awaiting signing authorization'     => 'Chờ ủy quyền ký',
    'Awaiting counterparty confirmation' => 'Chờ đối tác xác nhận',
    'Awaiting Vinamilk confirmation'     => 'Chờ Vinamilk xác nhận',
    'Both parties authorized — signing automatically' => 'Cả hai bên đã ủy quyền — đang tự động ký',
    'Signing in progress'                => 'Đang ký',
    'Modification requested'             => 'Yêu cầu chỉnh sửa',
    'Cancelled'                          => 'Đã hủy',
    'Not started'                        => 'Chưa bắt đầu',
    'Pending'                            => 'Đang chờ',
    'Authorized'                         => 'Đã ủy quyền',
    'Confirmed'                          => 'Đã xác nhận',
    'Invalidated'                        => 'Đã vô hiệu',
    'Vinamilk (Party A)'                 => 'Vinamilk (Bên A)',
    'Counterparty (Party B)'             => 'Đối tác (Bên B)',
    'Send for Signature'                 => 'Gửi để ký',
    'Send this finalized contract for signature? The content will be locked and both parties must confirm the same version.'
        => 'Gửi hợp đồng đã chốt này để ký? Nội dung sẽ bị khóa và cả hai bên phải xác nhận cùng một phiên bản.',
    'No signing round has started for this contract yet.' => 'Chưa có lượt ký nào được bắt đầu cho hợp đồng này.',
    'Finalize the contract content with <strong>Create Official Contract</strong> to start automatic signing.'
        => 'Hãy chốt nội dung hợp đồng bằng <strong>Tạo hợp đồng chính thức</strong> để bắt đầu ký tự động.',
    'Signing becomes available after the contract is approved and its official content is finalized.'
        => 'Việc ký chỉ khả dụng sau khi hợp đồng được phê duyệt và nội dung chính thức được chốt.',
    'Document version'   => 'Phiên bản tài liệu',
    'Initiated'          => 'Khởi tạo',
    'Counterparty status' => 'Trạng thái đối tác',
    'Vinamilk status'    => 'Trạng thái Vinamilk',
    'Authorized :date'   => 'Đã ủy quyền :date',
    'Not yet authorized' => 'Chưa ủy quyền',
    'Final signing date' => 'Ngày ký cuối cùng',
    'Verification'       => 'Xác minh',
    'Verified'           => 'Đã xác minh',
    'Verification failed' => 'Xác minh thất bại',
    'Available after signing' => 'Có sau khi ký',
    'Signing not completed:' => 'Ký chưa hoàn tất:',
    'Document integrity (version + content hash)' => 'Toàn vẹn tài liệu (phiên bản + mã băm nội dung)',
    'Signed file integrity' => 'Toàn vẹn tệp đã ký',
    'Audit trail chain'     => 'Chuỗi kiểm toán',

    // ── Signature card: actions & signed block ──────────────
    'Authorize Electronic Signing' => 'Ủy quyền ký điện tử',
    'Authorize for Vinamilk'       => 'Ủy quyền cho Vinamilk',
    'Review & Confirm'             => 'Xem lại & Xác nhận',
    'Confirm for Vinamilk'         => 'Xác nhận cho Vinamilk',
    'Start Automatic Signing'      => 'Bắt đầu ký tự động',
    'Start automatic signing? The system signs only if both parties have valid authorizations for this exact version.'
        => 'Bắt đầu ký tự động? Hệ thống chỉ ký khi cả hai bên có ủy quyền hợp lệ cho đúng phiên bản này.',
    'Reject / Request Changes'     => 'Từ chối / Yêu cầu chỉnh sửa',
    'Waiting for the counterparty signer (:name) to confirm this version.'
        => 'Đang chờ người ký bên đối tác (:name) xác nhận phiên bản này.',
    'Waiting for Vinamilk (:name) to confirm this version.'
        => 'Đang chờ Vinamilk (:name) xác nhận phiên bản này.',
    'the counterparty contact'     => 'liên hệ bên đối tác',
    'an authorized Vinamilk administrator' => 'quản trị viên Vinamilk được ủy quyền',
    'Both parties authorized this version. Retry generating the signed document?'
        => 'Cả hai bên đã ủy quyền cho phiên bản này. Tạo lại tài liệu đã ký?',
    'Complete Signing'             => 'Hoàn tất ký',
    'Signed contract — read-only'  => 'Hợp đồng đã ký — chỉ đọc',
    'Signature reference'          => 'Mã tham chiếu chữ ký',
    'Signed at'                    => 'Ký lúc',
    'Document hash (SHA-256)'      => 'Mã băm tài liệu (SHA-256)',
    'Signed file hash (SHA-256)'   => 'Mã băm tệp đã ký (SHA-256)',
    'Download PDF'                 => 'Tải xuống PDF',
    'The original contract document is preserved for audit and was not modified. This signed document is generated from the locked version.'
        => 'Tài liệu hợp đồng gốc được lưu giữ để kiểm toán và không bị thay đổi. Tài liệu đã ký này được tạo từ phiên bản đã khóa.',

    // ── Signature card: history & authorizations ────────────
    'Signing History'       => 'Lịch sử ký',
    'System'                => 'Hệ thống',
    'Signing Authorizations' => 'Ủy quyền ký',
    'The content changed after this authorization; it must be given again.'
        => 'Nội dung đã thay đổi sau lần ủy quyền này; cần ủy quyền lại.',
    'Each authorization is bound to the SHA-256 hash of the contract content the party reviewed. If the content is edited, the authorization is invalidated automatically. Signing runs automatically only when both authorizations match the exact version being signed.'
        => 'Mỗi ủy quyền được gắn với mã băm SHA-256 của nội dung hợp đồng mà bên đó đã xem. Nếu nội dung bị chỉnh sửa, ủy quyền sẽ tự động bị vô hiệu. Việc ký chỉ diễn ra tự động khi cả hai ủy quyền khớp với đúng phiên bản được ký.',

    // ── Signature card: legal footer ────────────────────────
    'Cryptographically recorded with SHA-256 integrity checking via provider <strong>:provider</strong>. Both parties must explicitly authorize the same locked version before the signature is created automatically.'
        => 'Được ghi nhận bằng mật mã với kiểm tra toàn vẹn SHA-256 qua nhà cung cấp <strong>:provider</strong>. Cả hai bên phải ủy quyền rõ ràng cho cùng một phiên bản đã khóa trước khi chữ ký được tạo tự động.',
    'This workflow records an <strong>internal electronic signature</strong>: explicit per-party authorization, a SHA-256 content hash, and a tamper-evident audit chain. It is <strong>not a legally-qualified PKI/digital signature</strong> — no signature provider or certificate is configured for this deployment.'
        => 'Quy trình này ghi nhận một <strong>chữ ký điện tử nội bộ</strong>: ủy quyền rõ ràng của từng bên, mã băm nội dung SHA-256 và chuỗi kiểm toán chống sửa đổi. Đây <strong>không phải chữ ký số/PKI đạt chuẩn pháp lý</strong> — hệ thống triển khai này chưa cấu hình nhà cung cấp chữ ký hoặc chứng thư số.',

    // ── Signature modals ────────────────────────────────────
    'Authorize electronic signing' => 'Ủy quyền ký điện tử',
    'signing as'                   => 'ký với tư cách',
    'the counterparty (Party B)'   => 'đối tác (Bên B)',
    'Review the contract content first; your authorization is bound to the current content and becomes invalid if the content changes.'
        => 'Vui lòng xem nội dung hợp đồng trước; ủy quyền của bạn gắn với nội dung hiện tại và sẽ mất hiệu lực nếu nội dung thay đổi.',
    'I have read the contract content and I <strong>explicitly authorize</strong> Vinamilk to apply my electronic signature to this exact version. The contract will be signed automatically once both parties have authorized.'
        => 'Tôi đã đọc nội dung hợp đồng và <strong>ủy quyền rõ ràng</strong> cho Vinamilk áp dụng chữ ký điện tử của tôi cho đúng phiên bản này. Hợp đồng sẽ được ký tự động khi cả hai bên đã ủy quyền.',
    'Note (optional)'              => 'Ghi chú (không bắt buộc)',
    'Optional comment…'            => 'Nhận xét không bắt buộc…',
    'Authorize'                    => 'Ủy quyền',
    'Confirm contract'             => 'Xác nhận hợp đồng',
    'Confirming for Vinamilk — :code (version v:version).' => 'Xác nhận cho Vinamilk — :code (phiên bản v:version).',
    'Confirming as the counterparty — :code (version v:version).' => 'Xác nhận với tư cách đối tác — :code (phiên bản v:version).',
    'I have read the contract version shown above and I <strong>explicitly consent</strong> to signing it electronically on behalf of my party.'
        => 'Tôi đã đọc phiên bản hợp đồng hiển thị bên trên và <strong>đồng ý rõ ràng</strong> việc ký điện tử thay mặt bên của tôi.',
    'Confirm & Sign'               => 'Xác nhận & Ký',
    'No signature will be applied. The contract is returned for revision and the other party is notified.'
        => 'Không chữ ký nào được áp dụng. Hợp đồng được trả lại để sửa đổi và bên còn lại sẽ được thông báo.',
    'Request modification'         => 'Yêu cầu chỉnh sửa',
    'Reason'                       => 'Lý do',
    '(required for modification)'  => '(bắt buộc khi yêu cầu chỉnh sửa)',
    'Describe the reason or required changes…' => 'Mô tả lý do hoặc nội dung cần chỉnh sửa…',
    'You must give explicit authorization before signing can proceed.' => 'Bạn phải cấp ủy quyền rõ ràng trước khi có thể ký.',
    'You must give explicit consent before confirming.' => 'Bạn phải đồng ý rõ ràng trước khi xác nhận.',
    'Please describe the requested modification.' => 'Vui lòng mô tả nội dung cần chỉnh sửa.',

    // ── Content editor ──────────────────────────────────────
    'Edit Contract Content — :code' => 'Chỉnh sửa nội dung hợp đồng — :code',
    'Edit Content'                  => 'Chỉnh sửa nội dung',
    'Back to Contract'              => 'Quay lại hợp đồng',
    'Finalized (editing creates a new draft)' => 'Đã chốt (chỉnh sửa sẽ tạo bản nháp mới)',
    '<strong>Missing information detected.</strong> The following data was not found in the database and is shown as an editable placeholder. Review and complete it below before finalizing:'
        => '<strong>Phát hiện thiếu thông tin.</strong> Dữ liệu sau không tìm thấy trong hệ thống và đang được hiển thị dưới dạng chỗ giữ chỗ có thể chỉnh sửa. Vui lòng xem lại và hoàn thiện trước khi chốt:',
    'Contract Articles'             => 'Các điều khoản hợp đồng',
    ':count articles'               => ':count điều khoản',
    'Save Draft'                    => 'Lưu bản nháp',
    'This content has already been finalized into a contract version. Saving edits creates a <strong>new draft</strong>; click <strong>Finalize New Version</strong> to make it the version to be signed.'
        => 'Nội dung này đã được chốt thành một phiên bản hợp đồng. Lưu chỉnh sửa sẽ tạo <strong>bản nháp mới</strong>; bấm <strong>Chốt phiên bản mới</strong> để biến nó thành phiên bản được ký.',
    'Finalize Version'              => 'Chốt phiên bản',
    'Finalizing renders the content above into the official contract PDF and stores it as the current <strong>Main Contract</strong> version. Only a finalized version can be sent for signature.'
        => 'Khi chốt, nội dung bên trên sẽ được xuất thành PDF hợp đồng chính thức và lưu làm phiên bản <strong>Hợp đồng chính</strong> hiện hành. Chỉ phiên bản đã chốt mới có thể được gửi để ký.',
    'Finalize the current content as a new contract version? This becomes the document sent for signature.'
        => 'Chốt nội dung hiện tại thành phiên bản hợp đồng mới? Tài liệu này sẽ được gửi để ký.',
    'Finalize New Version'          => 'Chốt phiên bản mới',
    'Party Information'             => 'Thông tin các bên',
    'How it works'                  => 'Cách hoạt động',
    '1. Review and edit the articles.' => '1. Xem và chỉnh sửa các điều khoản.',
    '2. Finalize to create the contract PDF version.' => '2. Chốt nội dung để tạo phiên bản PDF của hợp đồng.',
    '3. The contract is sent for signature after approval.' => '3. Hợp đồng được gửi để ký sau khi được phê duyệt.',
    '4. Both parties confirm the same version → signatures appear on the PDF automatically.'
        => '4. Cả hai bên xác nhận cùng một phiên bản → chữ ký sẽ tự động xuất hiện trên PDF.',

    // ── Controller flash / error messages ───────────────────
    'No contract ID specified.'     => 'Chưa chỉ định mã hợp đồng.',
    'Contract not found.'           => 'Không tìm thấy hợp đồng.',
    'Access denied.'                => 'Truy cập bị từ chối.',
    'Security token mismatch.'      => 'Mã bảo mật không khớp.',
    'An error occurred: :message'   => 'Đã xảy ra lỗi: :message',
    'Contract cannot be submitted for review at this stage.' => 'Hợp đồng không thể gửi xét duyệt ở bước này.',
    'Contract must have Start Date and End Date before it can be submitted for review.'
        => 'Hợp đồng phải có Ngày bắt đầu và Ngày kết thúc trước khi gửi xét duyệt.',
    'Contract must have a Summary before it can be submitted for review.'
        => 'Hợp đồng phải có Tóm tắt trước khi gửi xét duyệt.',
    'Contract submitted for legal review.' => 'Đã gửi hợp đồng để xét duyệt pháp lý.',
    'Only Approved contracts can be set to Active.' => 'Chỉ hợp đồng Đã phê duyệt mới có thể chuyển sang Có hiệu lực.',
    'Contract set to Active.'       => 'Hợp đồng đã được chuyển sang Có hiệu lực.',
    'Contract content generated from the template.' => 'Đã tạo nội dung hợp đồng từ biểu mẫu.',
    ':count field(s) are missing — open "Edit Content" to complete the highlighted placeholders.'
        => 'Thiếu :count trường dữ liệu — mở "Chỉnh sửa nội dung" để hoàn thiện các chỗ giữ chỗ được đánh dấu.',
    'Invalid content data.'         => 'Dữ liệu nội dung không hợp lệ.',
    'Contract content saved as a draft.' => 'Đã lưu nội dung hợp đồng dưới dạng bản nháp.',
    'Any previous signing authorization was invalidated and must be given again.'
        => 'Mọi ủy quyền ký trước đó đã bị vô hiệu và phải được cấp lại.',
    'Contract version v:version finalized as the official contract.'
        => 'Phiên bản hợp đồng v:version đã được chốt thành hợp đồng chính thức.',
    'Both parties had valid signing authorization, so the contract was signed automatically.'
        => 'Cả hai bên đều có ủy quyền ký hợp lệ nên hợp đồng đã được ký tự động.',
    'Automatic signing is blocked: :reason The contract remains unsigned.'
        => 'Tự động ký bị chặn: :reason Hợp đồng vẫn chưa được ký.',
    'Automatic signing is pending: :reason The contract will be signed automatically once both parties authorize this exact version.'
        => 'Tự động ký đang chờ: :reason Hợp đồng sẽ được ký tự động khi cả hai bên ủy quyền cho đúng phiên bản này.',
    'Unknown content action.'       => 'Thao tác nội dung không xác định.',
    'The content action could not be completed: :message' => 'Không thể hoàn tất thao tác nội dung: :message',
    'Could not load or create contract content.' => 'Không thể tải hoặc tạo nội dung hợp đồng.',
    'No contract content has been generated for this contract yet.' => 'Chưa có nội dung nào được tạo cho hợp đồng này.',
    'The contract document is not available for viewing yet.' => 'Tài liệu hợp đồng chưa sẵn sàng để xem.',
    'The finalized contract document file is unavailable. Please contact Vinamilk.'
        => 'Không có tệp tài liệu hợp đồng đã chốt. Vui lòng liên hệ Vinamilk.',
    'Access denied: only the contract owner or a Manager/Admin can edit the contract content.'
        => 'Truy cập bị từ chối: chỉ người phụ trách hợp đồng hoặc Quản lý/Quản trị mới có thể sửa nội dung hợp đồng.',
    'You are not authorized to edit this contract content.' => 'Bạn không có quyền chỉnh sửa nội dung hợp đồng này.',
    'This contract is signed and locked; its content cannot be edited.' => 'Hợp đồng này đã được ký và bị khóa; không thể chỉnh sửa nội dung.',

    // ── Signature controller messages ───────────────────────
    'Contract sent for signature. The counterparty has been notified; content is now locked.'
        => 'Đã gửi hợp đồng để ký. Đối tác đã được thông báo; nội dung hiện đã bị khóa.',
    'Both parties authorized the same version. The contract was signed automatically.'
        => 'Cả hai bên đã ủy quyền cho cùng một phiên bản. Hợp đồng đã được ký tự động.',
    'Your authorization was recorded, but signing could not complete: :reason'
        => 'Ủy quyền của bạn đã được ghi nhận nhưng không thể hoàn tất việc ký: :reason',
    'Your authorization was recorded. :reason' => 'Ủy quyền của bạn đã được ghi nhận. :reason',
    'Automatic signing is blocked: :reason' => 'Tự động ký bị chặn: :reason',
    'Automatic signing is pending authorizations.' => 'Tự động ký đang chờ ủy quyền.',
    'The contract was signed automatically.' => 'Hợp đồng đã được ký tự động.',
    'Your confirmation has been recorded. The contract is now awaiting Vinamilk confirmation.'
        => 'Xác nhận của bạn đã được ghi nhận. Hợp đồng đang chờ Vinamilk xác nhận.',
    'Both parties confirmed the same version. The contract has been signed.'
        => 'Cả hai bên đã xác nhận cùng một phiên bản. Hợp đồng đã được ký.',
    'Signing completed successfully.' => 'Đã ký thành công.',
    'You rejected the contract. No signature was applied.' => 'Bạn đã từ chối hợp đồng. Không chữ ký nào được áp dụng.',
    'Modification requested. The contract has been returned for revision.'
        => 'Đã yêu cầu chỉnh sửa. Hợp đồng đã được trả lại để sửa đổi.',
    'Unknown signature action.'     => 'Thao tác ký không xác định.',
    'The signing action could not be completed: :message No contract was marked as signed. You can retry.'
        => 'Không thể hoàn tất thao tác ký: :message Không hợp đồng nào được đánh dấu là đã ký. Bạn có thể thử lại.',
    'Invalid signature ID.'         => 'Mã chữ ký không hợp lệ.',
    'Signature record not found.'   => 'Không tìm thấy bản ghi chữ ký.',
    'This contract has not been signed yet.' => 'Hợp đồng này chưa được ký.',
    'Signed document file is unavailable.'   => 'Không có tệp tài liệu đã ký.',
    'unknown reason'                => 'lý do không xác định',
    'awaiting signing authorization' => 'đang chờ ủy quyền ký',

    // ── Admin decision (contract review page) ───────────────
    'Admin Decision'                => 'Quyết định của Quản trị',
    'Approve Contract'              => 'Phê duyệt hợp đồng',
    'Reject Contract'               => 'Từ chối hợp đồng',
    'Request Modifications'         => 'Yêu cầu chỉnh sửa',
    'Clauses / sections affected'   => 'Điều khoản / mục bị ảnh hưởng',
    '(optional)'                    => '(không bắt buộc)',
    'e.g. Article 5 – Payment Terms; Appendix B' => 'VD: Điều 5 – Điều khoản thanh toán; Phụ lục B',
    'Approval comment (optional)'   => 'Nhận xét phê duyệt (không bắt buộc)',
    'Add an optional approval note…' => 'Thêm ghi chú phê duyệt (không bắt buộc)…',
    'Rejection reason (required)'   => 'Lý do từ chối (bắt buộc)',
    'Explain why this contract is rejected…' => 'Giải thích lý do từ chối hợp đồng này…',
    'Revision feedback (required)'  => 'Nội dung cần chỉnh sửa (bắt buộc)',
    'Describe the changes that must be made…' => 'Mô tả những thay đổi cần thực hiện…',
    'Enter your decision notes…'    => 'Nhập ghi chú quyết định…',
    'Confirm Approval'              => 'Xác nhận phê duyệt',
    'Confirm Rejection'             => 'Xác nhận từ chối',
    'Review the contract details, documents, legal review results and approval history above before deciding.'
        => 'Xem lại chi tiết hợp đồng, tài liệu, kết quả xét duyệt pháp lý và lịch sử phê duyệt bên trên trước khi quyết định.',
    'Legal Review'                  => 'Xét duyệt pháp lý',
    'Legal review is still pending. Approving now records the Admin decision; the contract is finalized as the Official Contract only after legal review is also completed.'
        => 'Xét duyệt pháp lý vẫn đang chờ. Phê duyệt bây giờ sẽ ghi nhận quyết định của Quản trị; hợp đồng chỉ được chốt thành Hợp đồng chính thức sau khi xét duyệt pháp lý cũng hoàn tất.',
    'Admin/Manager approval is already recorded for this contract. It will be finalized once the legal review is complete.'
        => 'Quản trị/Quản lý đã phê duyệt hợp đồng này. Hợp đồng sẽ được chốt khi xét duyệt pháp lý hoàn tất.',
    'A decision has already been recorded for this workflow stage.'
        => 'Đã có quyết định cho bước quy trình này.',
    'Preview'                       => 'Xem trước',
    '(required for Reject / Request Modifications)' => '(bắt buộc khi Từ chối / Yêu cầu chỉnh sửa)',
    'Please select a decision.'     => 'Vui lòng chọn một quyết định.',

    // ── Admin decision: service messages ────────────────────
    'Only Managers/Admins can perform approval actions.' => 'Chỉ Quản lý/Quản trị mới được thực hiện phê duyệt.',
    'Invalid approval action.'      => 'Thao tác phê duyệt không hợp lệ.',
    'This contract is not awaiting a decision.' => 'Hợp đồng này không ở trạng thái chờ quyết định.',
    'Feedback is required when requesting modifications.' => 'Bắt buộc nhập nội dung cần chỉnh sửa khi yêu cầu sửa đổi.',
    'Sections: :sections'           => 'Mục: :sections',
    'Contract modifications requested' => 'Đã yêu cầu chỉnh sửa hợp đồng',
    'Revision requested by Admin/Manager' => 'Quản trị/Quản lý yêu cầu chỉnh sửa',
    'Closed: Admin/Manager requested modifications.' => 'Đã đóng: Quản trị/Quản lý yêu cầu chỉnh sửa.',
    'Contract :code: :feedback'     => 'Hợp đồng :code: :feedback',
    'Modifications requested. The contract was returned to the owner for revision.'
        => 'Đã yêu cầu chỉnh sửa. Hợp đồng được trả lại cho người phụ trách để sửa đổi.',
    'Contract rejected and returned for revision.' => 'Hợp đồng đã bị từ chối và trả lại để sửa đổi.',
    'Decision recorded.'            => 'Đã ghi nhận quyết định.',
    'Contract approved and finalized as the Official Contract: :code.'
        => 'Hợp đồng đã được phê duyệt và chốt thành Hợp đồng chính thức: :code.',
];

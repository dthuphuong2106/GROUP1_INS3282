<?php
/**
 * Vietnamese strings for the DEMO digital signature module.
 */
return [
    // ── Navigation / sections ──────────────────────────────
    'Digital Signature'                 => 'Chữ ký số',
    'Digital signature management and simulated signing.' => 'Quản lý chữ ký số và mô phỏng ký.',
    'Overview'                          => 'Tổng quan',
    'Providers'                         => 'Nhà cung cấp',
    'Certificates'                      => 'Chứng thư số',
    'Signing Requests'                  => 'Yêu cầu ký',
    'Signing History'                   => 'Lịch sử ký',
    'Signature Verification'            => 'Xác minh chữ ký',
    'DEMO ENVIRONMENT – SIMULATED DIGITAL SIGNATURES' => 'MÔI TRƯỜNG DEMO – CHỮ KÝ SỐ MÔ PHỎNG',
    'No real certificate authority is contacted, no private keys are stored, and completed requests are never legally valid or marked as a legal contract signature.' =>
        'Không kết nối với tổ chức chứng thực thực tế, không lưu khóa bí mật, và các yêu cầu đã hoàn tất không có giá trị pháp lý và không được đánh dấu là chữ ký hợp đồng hợp pháp.',

    // ── Status labels ──────────────────────────────────────
    'status.AwaitingConfirmation'       => 'Chờ xác thực',
    'status.Processing'                 => 'Đang ký',
    'status.Failed'                     => 'Thất bại',
    'Signed (Demo)'                     => 'Đã ký (Demo)',
    'Expiring Soon'                     => 'Sắp hết hạn',
    'Expired'                           => 'Đã hết hạn',
    'Revoked'                           => 'Đã thu hồi',
    'Inactive'                          => 'Không hoạt động',
    'Integrity Verified (Demo)'         => 'Toàn vẹn đã xác minh (Demo)',
    'Document Modified'                 => 'Tài liệu đã bị sửa đổi',
    'Verification Failed'               => 'Xác minh thất bại',

    // ── Dashboard ──────────────────────────────────────────
    'Signing activity, provider health and recent demo requests.' =>
        'Hoạt động ký, tình trạng nhà cung cấp và các yêu cầu demo gần đây.',
    'Total signing requests'            => 'Tổng số yêu cầu ký',
    'Awaiting confirmation'             => 'Chờ xác nhận',
    'Rejected / Failed'                 => 'Đã từ chối / Thất bại',
    'Demo certificates'                 => 'Chứng thư demo',
    'Certificates expiring soon'        => 'Chứng thư sắp hết hạn',
    'Certificates active'               => 'Chứng thư đang hoạt động',
    'Signing activity (last 30 days)'   => 'Hoạt động ký (30 ngày gần nhất)',
    'Signed (Demo) per day'             => 'Đã ký (Demo) theo ngày',
    'Unsuccessful per day'              => 'Không thành công theo ngày',
    'Recent signing requests'           => 'Yêu cầu ký gần đây',
    'Certificate expiry notices'        => 'Cảnh báo hết hạn chứng thư',
    'No certificates are expiring within 30 days.' => 'Không có chứng thư nào hết hạn trong 30 ngày tới.',
    'Quick actions'                     => 'Thao tác nhanh',
    'Create signing request'            => 'Tạo yêu cầu ký',
    'Manage providers'                  => 'Quản lý nhà cung cấp',
    'Manage certificates'               => 'Quản lý chứng thư',
    'View signing history'              => 'Xem lịch sử ký',
    'Verify a signature'                => 'Xác minh chữ ký',
    'No signing requests yet.'          => 'Chưa có yêu cầu ký nào.',
    'Create the first demo request to see activity.' => 'Tạo yêu cầu demo đầu tiên để xem hoạt động.',
    'View all'                          => 'Xem tất cả',
    'Requests by status'                => 'Yêu cầu theo trạng thái',
    'Your demo signing requests and shared contracts.' => 'Các yêu cầu ký demo của bạn và hợp đồng được chia sẻ.',
    'Expires :date'                     => 'Hết hạn :date',
    'Verification'                      => 'Xác minh',

    // ── Providers ──────────────────────────────────────────
    'Demo providers'                    => 'Nhà cung cấp demo',
    'Sample providers for the simulation only; no live CA connection is made.' =>
        'Nhà cung cấp mẫu chỉ dùng cho mô phỏng; không kết nối CA thực tế.',
    'Add provider'                      => 'Thêm nhà cung cấp',
    'Add demo provider'                 => 'Thêm nhà cung cấp demo',
    'Edit demo provider'                => 'Sửa nhà cung cấp demo',
    'Provider'                          => 'Nhà cung cấp',
    'Provider name'                     => 'Tên nhà cung cấp',
    'Provider code'                     => 'Mã nhà cung cấp',
    'Provider type'                     => 'Loại nhà cung cấp',
    'Endpoint URL (optional)'           => 'URL endpoint (tùy chọn)',
    'Description'                       => 'Mô tả',
    'Activate'                          => 'Kích hoạt',
    'Deactivate'                        => 'Ngưng kích hoạt',
    'No providers found.'               => 'Không tìm thấy nhà cung cấp.',
    'Demo provider only. Never enter real credentials, API keys, passwords or OTPs.' =>
        'Chỉ dành cho demo. Không bao giờ nhập thông tin đăng nhập, API key, mật khẩu hay OTP thật.',
    'Demo provider created.'            => 'Đã tạo nhà cung cấp demo.',
    'Demo provider updated.'            => 'Đã cập nhật nhà cung cấp demo.',
    'Demo provider activated.'          => 'Đã kích hoạt nhà cung cấp demo.',
    'Demo provider deactivated.'        => 'Đã ngưng kích hoạt nhà cung cấp demo.',
    'Saving…'                           => 'Đang lưu…',

    // ── Certificates ───────────────────────────────────────
    'Demo certificates'                 => 'Chứng thư demo',
    'Certificates used to simulate signing. No private keys are stored.' =>
        'Chứng thư dùng để mô phỏng ký. Không lưu khóa bí mật.',
    'Add certificate'                   => 'Thêm chứng thư',
    'Add demo certificate'              => 'Thêm chứng thư demo',
    'Edit demo certificate'             => 'Sửa chứng thư demo',
    'Certificate alias'                 => 'Tên gợi nhớ chứng thư',
    'Serial number'                     => 'Số serial',
    'Subject DN'                        => 'Subject DN',
    'Issuer DN'                         => 'Issuer DN',
    'Algorithm'                         => 'Thuật toán',
    'Key size'                          => 'Độ dài khóa',
    'Owner'                             => 'Người sở hữu',
    'Unassigned'                        => 'Chưa gán',
    'Valid from'                        => 'Có hiệu lực từ',
    'Valid to'                          => 'Có hiệu lực đến',
    'Effective status'                  => 'Trạng thái hiệu lực',
    'Revoke'                            => 'Thu hồi',
    'Revoke certificate'                => 'Thu hồi chứng thư',
    'Revoke this certificate?'          => 'Thu hồi chứng thư này? Chứng thư sẽ không thể dùng để mô phỏng ký nữa.',
    'Revocation reason'                 => 'Lý do thu hồi',
    'All providers'                     => 'Tất cả nhà cung cấp',
    'All statuses'                      => 'Tất cả trạng thái',
    'Search by alias, serial or subject…' => 'Tìm theo tên gợi nhớ, serial hoặc subject…',
    'No certificates match your filters.' => 'Không có chứng thư phù hợp bộ lọc.',
    'This certificate expires on :date.'  => 'Chứng thư này hết hạn vào :date.',
    'This certificate has expired.'       => 'Chứng thư này đã hết hạn.',
    'Invalid or expired certificates cannot complete signing.' =>
        'Chứng thư không hợp lệ hoặc đã hết hạn không thể hoàn tất việc ký.',
    'Demo certificate created.'         => 'Đã tạo chứng thư demo.',
    'Demo certificate updated.'         => 'Đã cập nhật chứng thư demo.',
    'Demo certificate activated.'       => 'Đã kích hoạt chứng thư demo.',
    'Demo certificate deactivated.'     => 'Đã ngưng kích hoạt chứng thư demo.',
    'Demo certificate revoked. It can no longer be used for signing.' =>
        'Đã thu hồi chứng thư demo. Chứng thư không thể dùng để ký nữa.',
    'That serial number is already registered.' => 'Số serial này đã được đăng ký.',
    'The certificate could not be saved: :message' => 'Không thể lưu chứng thư: :message',

    // ── Requests ───────────────────────────────────────────
    'Create a demo signing request linked to an approved contract version.' =>
        'Tạo yêu cầu ký demo gắn với phiên bản hợp đồng đã được phê duyệt.',
    'New signing request'               => 'Yêu cầu ký mới',
    'Create demo signing request'       => 'Tạo yêu cầu ký demo',
    'Select an approved contract…'      => 'Chọn hợp đồng đã phê duyệt…',
    'Select a signer…'                  => 'Chọn người ký…',
    'Signing certificate'               => 'Chứng thư ký',
    'Select a valid certificate…'       => 'Chọn chứng thư hợp lệ…',
    'Only approved contracts with a current MainContract version can be selected. The demo never bypasses approvals.' =>
        'Chỉ chọn được hợp đồng đã phê duyệt và có phiên bản MainContract hiện hành. Bản demo không bỏ qua bước phê duyệt.',
    'No eligible contracts are available for your account.' =>
        'Không có hợp đồng nào đủ điều kiện cho tài khoản của bạn.',
    'No valid certificate is available for signing.' =>
        'Không có chứng thư hợp lệ để ký.',
    'Signing requests assigned to you and your contracts.' => 'Các yêu cầu ký được giao cho bạn và hợp đồng của bạn.',
    'Search by request code, contract code or title…' => 'Tìm theo mã yêu cầu, mã hoặc tiêu đề hợp đồng…',
    'No signing requests match your filters.' => 'Không có yêu cầu ký phù hợp bộ lọc.',
    'You have no signing requests yet.' => 'Bạn chưa có yêu cầu ký nào.',
    'Request'                           => 'Yêu cầu',
    'Requested by'                      => 'Người yêu cầu',
    'Created'                           => 'Đã tạo',
    'Completed'                         => 'Hoàn tất',
    'Send for confirmation'             => 'Gửi xác nhận',
    'Confirm and sign (demo)'           => 'Xác nhận và ký (demo)',
    'Reject'                            => 'Từ chối',
    'Cancel request'                    => 'Hủy yêu cầu',
    'I confirm that I reviewed the exact document version identified by the SHA-256 hash below.' =>
        'Tôi xác nhận đã xem đúng phiên bản tài liệu được nhận diện bằng mã băm SHA-256 bên dưới.',
    'Confirmation note (optional)'      => 'Ghi chú xác nhận (tùy chọn)',
    'Signer confirmation'               => 'Xác nhận của người ký',
    'Document hash (SHA-256)'           => 'Mã băm tài liệu (SHA-256)',
    'Hash source'                       => 'Nguồn mã băm',
    'Document file'                     => 'Tệp tài liệu',
    'Finalized content snapshot'        => 'Bản nội dung đã chốt',
    'Version'                           => 'Phiên bản',
    'Signer party'                      => 'Phía ký',
    'Internal (Vinamilk)'               => 'Nội bộ (Vinamilk)',
    'External (Counterparty)'           => 'Bên ngoài (Đối tác)',
    'Linked contract'                   => 'Hợp đồng liên kết',
    'Open contract'                     => 'Mở hợp đồng',
    'Authored signature record'         => 'Bản ghi chữ ký',
    'Failure reason'                    => 'Lý do thất bại',
    'Decision note'                     => 'Ghi chú quyết định',
    'Activity log'                      => 'Nhật ký hoạt động',
    'No activity recorded yet.'         => 'Chưa có hoạt động nào.',
    'Signing request detail'            => 'Chi tiết yêu cầu ký',
    'Signing request not found.'        => 'Không tìm thấy yêu cầu ký.',
    'The official contract status is not changed by this demo.' =>
        'Trạng thái hợp đồng chính thức không bị thay đổi bởi bản demo này.',
    'View signed record'                => 'Xem bản ghi đã ký',
    'Download demo PDF'                 => 'Tải PDF demo',
    'Verify integrity'                  => 'Xác minh toàn vẹn',
    'Awaiting your confirmation'        => 'Đang chờ bạn xác nhận',
    'This request is waiting for the signer to confirm.' => 'Yêu cầu này đang chờ người ký xác nhận.',
    'Request sent. The signer must now explicitly confirm before the demo signing runs.' =>
        'Đã gửi yêu cầu. Người ký phải xác nhận rõ ràng trước khi quá trình ký demo chạy.',
    'Confirmation recorded and the demo signature was generated. The contract itself was not marked as legally signed.' =>
        'Đã ghi nhận xác nhận và tạo chữ ký demo. Bản thân hợp đồng không được đánh dấu là đã ký hợp pháp.',
    'The demo signing failed: :reason'  => 'Ký demo thất bại: :reason',
    'You rejected this signing request. No signature was generated.' =>
        'Bạn đã từ chối yêu cầu ký này. Không có chữ ký nào được tạo.',
    'Signing request cancelled.'        => 'Đã hủy yêu cầu ký.',
    'Signing request created. Review it and send it to the signer for confirmation.' =>
        'Đã tạo yêu cầu ký. Hãy xem lại và gửi cho người ký xác nhận.',
    'A signing request for this contract version and signer already exists.' =>
        'Đã tồn tại yêu cầu ký cho phiên bản hợp đồng và người ký này.',
    'The request could not be created: :message' => 'Không thể tạo yêu cầu: :message',
    'Contract, signer and certificate are all required.' => 'Cần chọn hợp đồng, người ký và chứng thư.',
    'You can only create signing requests for contracts you own.' =>
        'Bạn chỉ có thể tạo yêu cầu ký cho hợp đồng do bạn phụ trách.',
    'The selected external signer does not belong to this contract counterparty.' =>
        'Người ký bên ngoài được chọn không thuộc đối tác của hợp đồng này.',

    // ── History ────────────────────────────────────────────
    'Signed records (Demo)'             => 'Bản ghi đã ký (Demo)',
    'Every completed demo signing. Records are immutable once created.' =>
        'Mọi lần ký demo đã hoàn tất. Bản ghi là bất biến sau khi tạo.',
    'Export CSV'                        => 'Xuất CSV',
    'From'                              => 'Từ ngày',
    'To'                                => 'Đến ngày',
    'Signed at'                         => 'Ký lúc',
    'Document hash'                     => 'Mã băm tài liệu',
    'Signature value'                   => 'Giá trị chữ ký',
    'Verified at'                       => 'Xác minh lúc',
    'Search by request, contract or signer…' => 'Tìm theo yêu cầu, hợp đồng hoặc người ký…',
    'No signed records match your filters.' => 'Không có bản ghi đã ký phù hợp bộ lọc.',
    'Record'                            => 'Bản ghi',

    // ── Verification ───────────────────────────────────────
    'Recalculate SHA-256 and artifact integrity for a signed record.' =>
        'Tính lại SHA-256 và tính toàn vẹn của tệp demo cho một bản ghi đã ký.',
    'Enter a signed record ID, or open verification from signing history.' =>
        'Nhập ID bản ghi đã ký, hoặc mở xác minh từ lịch sử ký.',
    'Record ID'                         => 'ID bản ghi',
    'Verify'                            => 'Xác minh',
    'Stored document hash'              => 'Mã băm tài liệu đã lưu',
    'Current document hash'             => 'Mã băm tài liệu hiện tại',
    'Stored artifact hash'              => 'Mã băm tệp demo đã lưu',
    'Current artifact hash'             => 'Mã băm tệp demo hiện tại',
    'Document matches'                  => 'Tài liệu khớp',
    'Artifact matches'                  => 'Tệp demo khớp',
    'Match'                             => 'Khớp',
    'Mismatch'                          => 'Không khớp',
    'Hash algorithm'                    => 'Thuật toán băm',
    'Verification completed at'         => 'Xác minh hoàn tất lúc',
    'This is a demo verification only and does not prove a legally valid signature.' =>
        'Đây chỉ là xác minh demo và không chứng minh chữ ký có giá trị pháp lý.',
    'Signing record not found.'         => 'Không tìm thấy bản ghi ký.',
    'No signed record selected.'        => 'Chưa chọn bản ghi đã ký.',
    'Open a signed record from signing history to verify it.' =>
        'Mở một bản ghi đã ký từ lịch sử ký để xác minh.',
    'Verification completed.'           => 'Đã hoàn tất xác minh.',
    'The bound document version is no longer readable, so integrity cannot be confirmed.' =>
        'Không còn đọc được phiên bản tài liệu đã liên kết nên không thể xác nhận toàn vẹn.',
    'The document hash no longer matches. The source document was modified after signing.' =>
        'Mã băm tài liệu không còn khớp. Tài liệu nguồn đã bị sửa đổi sau khi ký.',
    'The demo artifact is missing or its hash does not match the stored value.' =>
        'Tệp demo bị thiếu hoặc mã băm không khớp giá trị đã lưu.',
    'The document and demo artifact hashes match the stored values. (Demo verification only.)' =>
        'Mã băm tài liệu và tệp demo khớp giá trị đã lưu. (Chỉ là xác minh demo.)',
    'The demo artifact file is unavailable.' => 'Tệp demo không khả dụng.',

    // ── Shared messages ────────────────────────────────────
    'Unknown provider action.'          => 'Thao tác nhà cung cấp không hợp lệ.',
    'Unknown certificate action.'       => 'Thao tác chứng thư không hợp lệ.',
    'Unknown signing action.'           => 'Thao tác ký không hợp lệ.',
    'You are not authorized to manage this signing request.' =>
        'Bạn không có quyền quản lý yêu cầu ký này.',
    'Only the designated signer can reject this request.' => 'Chỉ người ký được chỉ định mới có thể từ chối yêu cầu này.',
    'Only the designated signer can confirm this request.' => 'Chỉ người ký được chỉ định mới có thể xác nhận yêu cầu này.',
    'The demo signing could not start: :message' => 'Không thể bắt đầu ký demo: :message',

    // ── View copy (requests / detail / history / verification) ──
    'Signing requests'                  => 'Yêu cầu ký',
    'Signing request'                   => 'Yêu cầu ký',
    'Demo signing requests linked to approved contract versions.' =>
        'Các yêu cầu ký demo gắn với phiên bản hợp đồng đã được phê duyệt.',
    'Demo signing request linked to a frozen contract version.' =>
        'Yêu cầu ký demo gắn với một phiên bản hợp đồng đã cố định.',
    'Search by request, contract code or title…' => 'Tìm theo mã yêu cầu, mã hoặc tiêu đề hợp đồng…',
    'Search by request, contract code or signer…' => 'Tìm theo mã yêu cầu, mã hợp đồng hoặc người ký…',
    'All contracts'                     => 'Tất cả hợp đồng',
    'Create a demo request for an approved contract to get started.' =>
        'Tạo yêu cầu demo cho một hợp đồng đã phê duyệt để bắt đầu.',
    'Requests addressed to you will appear here.' => 'Các yêu cầu gửi đến bạn sẽ xuất hiện ở đây.',
    'New demo signing request'          => 'Yêu cầu ký demo mới',
    'Only approved contracts with a current document version can be signed. The approval workflow is never bypassed.' =>
        'Chỉ có thể ký các hợp đồng đã phê duyệt và có phiên bản tài liệu hiện hành. Quy trình phê duyệt không bao giờ bị bỏ qua.',
    'Select an approved contract'       => 'Chọn hợp đồng đã phê duyệt',
    'Select a contract first'           => 'Chọn hợp đồng trước',
    'Select a signer first'             => 'Chọn người ký trước',
    'Select a signer'                   => 'Chọn người ký',
    'Select a certificate'              => 'Chọn chứng thư',
    'Demo certificate'                  => 'Chứng thư demo',
    'Vinamilk signers'                  => 'Người ký nội bộ Vinamilk',
    'Counterparty signers'              => 'Người ký phía đối tác',
    'No signers available for this contract' => 'Không có người ký cho hợp đồng này',
    'No usable certificate for this signer' => 'Không có chứng thư khả dụng cho người ký này',
    'A SHA-256 fingerprint of the exact contract version is captured when the request is created.' =>
        'Mã băm SHA-256 của đúng phiên bản hợp đồng được ghi nhận khi tạo yêu cầu.',
    'Create request'                    => 'Tạo yêu cầu',
    'Back to requests'                  => 'Quay lại danh sách yêu cầu',
    'Request summary'                   => 'Tóm tắt yêu cầu',
    'Contract status'                   => 'Trạng thái hợp đồng',
    'The demo signature does not change the contract status.' =>
        'Chữ ký demo không thay đổi trạng thái hợp đồng.',
    'Document version'                  => 'Phiên bản tài liệu',
    'Signer'                            => 'Người ký',
    'External (counterparty)'           => 'Bên ngoài (đối tác)',
    'Certificate'                       => 'Chứng thư',
    'Demo certificate (internal details restricted)' =>
        'Chứng thư demo (chi tiết nội bộ bị hạn chế)',
    'Confirmed'                         => 'Đã xác nhận',
    'Document integrity'                => 'Toàn vẹn tài liệu',
    'hash source: :source'              => 'nguồn mã băm: :source',
    'document file'                     => 'tệp tài liệu',
    'finalized content'                 => 'nội dung đã chốt',
    'Captured when the request was created.' => 'Được ghi nhận khi tạo yêu cầu.',
    'Simulated signature value'         => 'Giá trị chữ ký mô phỏng',
    'Last checked :time'                => 'Kiểm tra lần cuối :time',
    'Signed (Demo) record'              => 'Bản ghi đã ký (Demo)',
    'Artifact hash'                     => 'Mã băm tệp demo',
    'Open demo PDF'                     => 'Mở PDF demo',
    'The signer must explicitly confirm before the demo signature is generated.' =>
        'Người ký phải xác nhận rõ ràng trước khi chữ ký demo được tạo.',
    'Confirm that you reviewed this exact document version and want to run the DEMO signature?' =>
        'Xác nhận rằng bạn đã xem đúng phiên bản tài liệu này và muốn chạy chữ ký DEMO?',
    'I reviewed the exact document version (v:version) and confirm this simulated signing.' =>
        'Tôi đã xem đúng phiên bản tài liệu (v:version) và xác nhận việc ký mô phỏng này.',
    'Optional decision note'            => 'Ghi chú quyết định (tùy chọn)',
    'Confirm and run demo signing'      => 'Xác nhận và chạy ký demo',
    'Sign contract (Demo)'              => 'Ký hợp đồng (Demo)',
    'Confirm that you reviewed the exact document version (v:version) of :code and want to run the DEMO signature?' =>
        'Xác nhận rằng bạn đã xem đúng phiên bản tài liệu (v:version) của :code và muốn chạy chữ ký DEMO?',
    'Only the designated signer can sign this request. Please ask :name to sign or reject it.' =>
        'Chỉ người ký được chỉ định mới có thể ký yêu cầu này. Vui lòng đề nghị :name ký hoặc từ chối.',
    'Reason for rejection (required)'   => 'Lý do từ chối (bắt buộc)',
    'Reason for rejection (optional)'   => 'Lý do từ chối (tùy chọn)',
    'Reject request'                    => 'Từ chối yêu cầu',
    'Cancel this signing request? No signature will be generated.' =>
        'Hủy yêu cầu ký này? Sẽ không có chữ ký nào được tạo.',
    'No further actions are available for this request status.' =>
        'Không còn thao tác nào cho trạng thái yêu cầu này.',
    'This simulated signature has no legal effect and does not replace any legal signing process.' =>
        'Chữ ký mô phỏng này không có hiệu lực pháp lý và không thay thế bất kỳ quy trình ký hợp pháp nào.',
    'Signing history'                   => 'Lịch sử ký',
    'Immutable record of completed demo signatures.' =>
        'Bản ghi bất biến của các chữ ký demo đã hoàn tất.',
    'Completed demo signatures will appear here.' => 'Các chữ ký demo đã hoàn tất sẽ xuất hiện ở đây.',
    'Record / Request'                  => 'Bản ghi / Yêu cầu',
    'Record #:id'                       => 'Bản ghi #:id',
    ':count request'                    => ':count yêu cầu',
    ':count requests'                   => ':count yêu cầu',
    ':count signed record'              => ':count bản ghi đã ký',
    ':count signed records'             => ':count bản ghi đã ký',
    'Signature verification'            => 'Xác minh chữ ký',
    'Recompute the stored SHA-256 hashes to check demo integrity.' =>
        'Tính lại các mã băm SHA-256 đã lưu để kiểm tra toàn vẹn demo.',
    'Signing record ID…'                => 'ID bản ghi ký…',
    'Find a record in signing history'  => 'Tìm bản ghi trong lịch sử ký',
    'Record #:id · checked :time'       => 'Bản ghi #:id · kiểm tra :time',
    'Details'                           => 'Chi tiết',
    'Document hash (stored)'            => 'Mã băm tài liệu (đã lưu)',
    'Document hash (recomputed)'        => 'Mã băm tài liệu (tính lại)',
    'The source document is unavailable.' => 'Tài liệu nguồn không khả dụng.',
    'Matches the stored hash'           => 'Khớp với mã băm đã lưu',
    'Does not match the stored hash'    => 'Không khớp với mã băm đã lưu',
    'Demo artifact'                     => 'Tệp demo',
    'Artifact hash matches'             => 'Mã băm tệp demo khớp',
    'Artifact missing or altered'       => 'Tệp demo bị thiếu hoặc đã bị sửa',
    'Last verified'                     => 'Xác minh lần cuối',
    'Re-run verification'               => 'Chạy lại xác minh',
    'Enter a signing record ID to verify its integrity.' =>
        'Nhập ID bản ghi ký để xác minh toàn vẹn.',
    'Record IDs are listed in the signing history. Verification recomputes the SHA-256 of the exact signed version.' =>
        'ID bản ghi được liệt kê trong lịch sử ký. Xác minh sẽ tính lại SHA-256 của đúng phiên bản đã ký.',
    'Open signing history'              => 'Mở lịch sử ký',
    'Verification is performed by this demo environment only. It does not validate a legal electronic signature or confirm authenticity with any certificate authority.' =>
        'Việc xác minh chỉ được thực hiện bởi môi trường demo này. Không xác thực chữ ký điện tử hợp pháp hay xác nhận tính xác thực với bất kỳ tổ chức chứng thực nào.',
    'All demo requests visible to you'  => 'Tất cả yêu cầu demo bạn có thể xem',
    'Pending or awaiting the signer'    => 'Đang chờ hoặc chờ người ký xác nhận',
    'Simulated signatures only'         => 'Chỉ gồm chữ ký mô phỏng',
    'Rejected, failed or cancelled'     => 'Bị từ chối, thất bại hoặc đã hủy',
    ':count demo certificates in total' => 'Tổng cộng :count chứng thư demo',
    'Within the next 30 days'           => 'Trong vòng 30 ngày tới',

    // ── Enterprise portal (provider directory / profiles) ──
    'Digital Signature Management'      => 'Quản lý chữ ký số',
    'Manage digital signature providers, certificates, signing requests, and verification activities.' =>
        'Quản lý nhà cung cấp chữ ký số, chứng thư, yêu cầu ký và hoạt động xác minh.',
    'DEMO ENVIRONMENT'                  => 'MÔI TRƯỜNG DEMO',
    'Total providers'                   => 'Tổng số nhà cung cấp',
    'Active certificates'               => 'Chứng thư đang hoạt động',
    'Pending signing requests'          => 'Yêu cầu ký đang chờ',
    'Completed demo signatures'         => 'Chữ ký demo đã hoàn tất',
    'Expiring certificates'             => 'Chứng thư sắp hết hạn',
    'Provider overview'                 => 'Tổng quan nhà cung cấp',
    'Provider directory'                => 'Danh mục nhà cung cấp',
    'View details'                      => 'Xem chi tiết',
    'Configure demo'                    => 'Cấu hình demo',
    'Demo only'                         => 'Chỉ demo',
    'Not connected'                     => 'Chưa kết nối',
    'Configuration required'            => 'Cần cấu hình',
    'Live integration'                  => 'Tích hợp thực tế',
    'Signing method'                    => 'Phương thức ký',
    'Official website'                  => 'Trang web chính thức',
    'Product information'               => 'Thông tin sản phẩm',
    'Provider organization'             => 'Tổ chức cung cấp',
    'Service name'                      => 'Tên dịch vụ',
    'Service type'                      => 'Loại dịch vụ',
    'Integration type'                  => 'Kiểu tích hợp',
    'Integration status'                => 'Trạng thái tích hợp',
    'Company information'               => 'Thông tin công ty',
    'Service information'               => 'Thông tin dịch vụ',
    'Integration configuration'         => 'Cấu hình tích hợp',
    'Service packages'                  => 'Gói dịch vụ',
    'Demo environment'                  => 'Môi trường demo',
    'Connection status'                 => 'Trạng thái kết nối',
    'API endpoint'                      => 'Endpoint API',
    'Client ID'                         => 'Client ID',
    'API credentials'                   => 'Thông tin xác thực API',
    'Last connection test'              => 'Lần kiểm tra kết nối gần nhất',
    'Not configured'                    => 'Chưa cấu hình',
    'Not available'                     => 'Chưa có',
    'Contact provider for details.'     => 'Liên hệ nhà cung cấp để biết chi tiết.',
    'Contact provider for current pricing.' => 'Liên hệ nhà cung cấp để biết giá hiện hành.',
    'Run demo connection test'          => 'Chạy kiểm tra kết nối demo',
    'Demo connection successful – no external provider API was contacted.' =>
        'Kết nối demo thành công – không có API nhà cung cấp bên ngoài nào được gọi.',
    'Demo configuration saved. No live provider connection was made.' =>
        'Đã lưu cấu hình demo. Không có kết nối thực tế nào tới nhà cung cấp.',
    'Configure demo environment'        => 'Cấu hình môi trường demo',
    'Demo settings are stored locally for this demonstration only. Never enter real provider credentials, API keys, passwords or OTPs.' =>
        'Cấu hình demo chỉ được lưu cục bộ cho mục đích minh họa. Không bao giờ nhập thông tin xác thực, API key, mật khẩu hay OTP thật của nhà cung cấp.',
    'Demo notes'                        => 'Ghi chú demo',
    'Provider status'                   => 'Trạng thái nhà cung cấp',
    'Provider audit log'                => 'Nhật ký nhà cung cấp',
    'No provider activity recorded yet.' => 'Chưa có hoạt động nào cho nhà cung cấp này.',
    'Linked demo certificates'          => 'Chứng thư demo liên kết',
    'No certificates are linked to this provider.' => 'Chưa có chứng thư nào liên kết với nhà cung cấp này.',
    'Recent signing activity'           => 'Hoạt động ký gần đây',
    'No signing requests have used this provider yet.' => 'Chưa có yêu cầu ký nào dùng nhà cung cấp này.',
    'Official provider website'         => 'Trang web chính thức của nhà cung cấp',
    'Official product page'             => 'Trang sản phẩm chính thức',
    'Provider contact'                  => 'Liên hệ nhà cung cấp',
    'Prices and package details are provided by the provider and are not stored in this demo.' =>
        'Giá và chi tiết gói dịch vụ do nhà cung cấp công bố và không được lưu trong bản demo này.',
    'Package information'               => 'Thông tin gói dịch vụ',
    'Intended customer'                 => 'Đối tượng khách hàng',
    'Validity period'                   => 'Thời hạn',
    'Pricing'                           => 'Giá',
    'Organisations and enterprises'     => 'Tổ chức và doanh nghiệp',
    'Provider-defined'                  => 'Theo nhà cung cấp',
    'About this demo profile'           => 'Về hồ sơ demo này',
    'This profile uses publicly available provider information. No API integration exists, no credentials are stored, and no signing request is sent to the provider.' =>
        'Hồ sơ này sử dụng thông tin công khai của nhà cung cấp. Không có tích hợp API, không lưu thông tin xác thực và không gửi yêu cầu ký tới nhà cung cấp.',
    'Back to providers'                 => 'Quay lại danh mục nhà cung cấp',
    'Provider profiles and demo-only integrations for three Vietnamese certification service providers.' =>
        'Hồ sơ nhà cung cấp và tích hợp chỉ-demo cho ba nhà cung cấp dịch vụ chứng thực Việt Nam.',
    'Demo certificate records linked to the provider profiles.' =>
        'Các chứng thư demo liên kết với hồ sơ nhà cung cấp.',

    // ── Certificate profile fields ─────────────────────────
    'Certificate ID'                    => 'Mã chứng thư',
    'Organization'                      => 'Tổ chức',
    'Tax identification number'         => 'Mã số thuế',
    'Certificate type'                  => 'Loại chứng thư',
    'Signing purpose'                   => 'Mục đích ký',
    'Issuer'                            => 'Tổ chức phát hành',
    'Pending Activation'                => 'Chờ kích hoạt',
    'DEMO CERTIFICATE – NOT A REAL DIGITAL CERTIFICATE' =>
        'CHỨNG THƯ DEMO – KHÔNG PHẢI CHỨNG THƯ SỐ THẬT',
    'Fictional demo data — this certificate has no legal validity and was not issued by any certificate authority.' =>
        'Dữ liệu demo hư cấu — chứng thư này không có giá trị pháp lý và không do tổ chức chứng thực nào phát hành.',
    'Certificate details'               => 'Chi tiết chứng thư',
    'cert.PendingActivation'            => 'Chờ kích hoạt',
    'status.Pending'                    => 'Đang chờ',
    'status.Signed'                     => 'Đã ký (Demo)',
    'status.Rejected'                   => 'Đã từ chối',
    'status.Cancelled'                  => 'Đã hủy',

    // ── Request profile fields ─────────────────────────────
    'Signing deadline'                  => 'Hạn ký',
    'Created / deadline'                => 'Đã tạo / Hạn ký',
    'Signer role'                       => 'Vai trò người ký',
    'Overdue'                           => 'Quá hạn',
    'Due :date'                         => 'Hạn :date',
    'Signing sequence'                  => 'Thứ tự ký',
    'Step :current of :total for this contract version' =>
        'Bước :current / :total cho phiên bản hợp đồng này',
    'Request timeline'                  => 'Tiến trình yêu cầu',
    'Sent to signer'                    => 'Gửi cho người ký',
    'Awaiting Authentication'           => 'Chờ xác thực',
    'Signing in Progress'               => 'Đang ký',
    'Simulated signing result'          => 'Kết quả ký mô phỏng',

    // ── History fields ─────────────────────────────────────
    'Transaction ID'                    => 'Mã giao dịch',
    'Document name'                     => 'Tên tài liệu',
    'Transaction result'                => 'Kết quả giao dịch',
    'Verification status'               => 'Trạng thái xác minh',

    // ── Verification layers ────────────────────────────────
    'Cryptographic signature'           => 'Chữ ký mật mã',
    'Legal validity'                    => 'Giá trị pháp lý',
    'Integrity check compares the stored SHA-256 of the signed version with a freshly computed hash.' =>
        'Kiểm tra toàn vẹn so sánh SHA-256 đã lưu của phiên bản được ký với mã băm tính mới.',
    'No cryptographic signature exists. A real provider signature was never created.' =>
        'Không tồn tại chữ ký mật mã. Chưa từng tạo chữ ký thật từ nhà cung cấp.',
    'Not performed (demo)'              => 'Không thực hiện (demo)',
    'Not legally valid'                 => 'Không có giá trị pháp lý',
    'A matching SHA-256 hash proves the document has not changed. It does not prove who signed it and has no legal effect.' =>
        'Mã băm SHA-256 khớp chứng minh tài liệu không thay đổi. Nó không chứng minh ai đã ký và không có giá trị pháp lý.',
    'Not evaluated in this demo.'       => 'Không được đánh giá trong bản demo này.',
    'This module simulates signing only.' => 'Mô-đun này chỉ mô phỏng việc ký.',

    // ── History + verification portal labels ───────────────
    'Completed demo signature transactions with document hashes and verification status.' =>
        'Các giao dịch ký demo đã hoàn tất kèm mã băm tài liệu và trạng thái xác minh.',
    'Demo signing history.'             => 'Lịch sử ký demo.',
    'These transactions were generated by the local simulation. No certificate authority or external provider was contacted, and the records have no legal validity.' =>
        'Các giao dịch này do mô phỏng cục bộ tạo ra. Không có tổ chức chứng thực hay nhà cung cấp bên ngoài nào được liên hệ và các bản ghi không có giá trị pháp lý.',
    'Search by transaction, contract code or signer…' => 'Tìm theo mã giao dịch, mã hợp đồng hoặc người ký…',
    'Document'                          => 'Tài liệu',
    'Contract document'                 => 'Tài liệu hợp đồng',
    'Provider / issuer'                 => 'Nhà cung cấp / tổ chức phát hành',
    'Owner / organization'              => 'Chủ sở hữu / tổ chức',
    'Document hash (SHA-256)'           => 'Mã băm tài liệu (SHA-256)',
    'Result'                            => 'Kết quả',
    'Signed contract document'          => 'Tài liệu hợp đồng đã ký',
    'Document verification'             => 'Xác minh tài liệu',
    'Recompute the stored SHA-256 hashes and review the demo signing result.' =>
        'Tính lại mã băm SHA-256 đã lưu và xem kết quả ký demo.',
    'Inspection passed'                 => 'Kiểm tra đạt',
    'Inspection failed'                 => 'Kiểm tra không đạt',
    'What this verification does and does not prove' =>
        'Những gì bước xác minh này chứng minh và không chứng minh',
    'Each check below answers a different question. Do not read one as a substitute for another.' =>
        'Mỗi bước kiểm tra dưới đây trả lời một câu hỏi khác nhau. Không dùng bước này thay thế bước kia.',
    'The SHA-256 digest of the stored document was recomputed and compared with the digest captured at signing time. A match means the file content was not altered after the demo signature was recorded.' =>
        'Mã băm SHA-256 của tài liệu đã lưu được tính lại và so sánh với mã băm ghi nhận lúc ký. Kết quả khớp nghĩa là nội dung tệp không bị thay đổi sau khi ghi nhận chữ ký demo.',
    'No real cryptographic signature exists. The stored signature value was generated by this demo simulation and is not backed by a certificate authority, private key, or trusted timestamp.' =>
        'Không tồn tại chữ ký mật mã thật. Giá trị chữ ký đã lưu do mô phỏng demo tạo ra và không được bảo chứng bởi tổ chức chứng thực, khóa bí mật hay dấu thời gian tin cậy.',
    'Simulated only — not real cryptography' => 'Chỉ mô phỏng — không phải mật mã thật',
    'These records have no legal effect. They do not replace a legally compliant electronic signature process and do not change the official status of any contract.' =>
        'Các bản ghi này không có hiệu lực pháp lý. Chúng không thay thế quy trình ký điện tử tuân thủ pháp luật và không thay đổi trạng thái chính thức của hợp đồng nào.',
    'A matching SHA-256 hash does not prove a real signature.' =>
        'Mã băm SHA-256 khớp không chứng minh đây là chữ ký thật.',
    'It only confirms that the stored file still matches the hash captured by this demo. Cryptographic authenticity and legal validity require a real certificate authority and a compliant signing process.' =>
        'Nó chỉ xác nhận tệp đã lưu vẫn khớp với mã băm do bản demo ghi nhận. Tính xác thực mật mã và giá trị pháp lý đòi hỏi tổ chức chứng thực thật và quy trình ký tuân thủ.',
    'Transaction details'               => 'Chi tiết giao dịch',
    'Document comparison'               => 'So sánh tài liệu',
    'Stored hash'                       => 'Mã băm đã lưu',
    'Recomputed hash'                   => 'Mã băm tính lại',
    'Comparison'                        => 'So sánh',
    'Identical'                         => 'Trùng khớp',
    'Different'                         => 'Khác nhau',
    'Unavailable'                       => 'Không khả dụng',
    'Awaiting a record'                 => 'Chờ bản ghi',
    'This demo never creates a real cryptographic signature; signature values are simulated locally.' =>
        'Bản demo không bao giờ tạo chữ ký mật mã thật; giá trị chữ ký được mô phỏng cục bộ.',
    'No record in this environment is legally valid, regardless of its verification status.' =>
        'Không bản ghi nào trong môi trường này có giá trị pháp lý, bất kể trạng thái xác minh.',
    'Enabled'                           => 'Bật',
    'NOT CONNECTED'                     => 'CHƯA KẾT NỐI',
    'Provider service package'          => 'Gói dịch vụ nhà cung cấp',
    'Demo provider profiles'            => 'Hồ sơ nhà cung cấp demo',
    'Pending, awaiting authentication or in progress' => 'Đang chờ, chờ xác thực hoặc đang ký',
    'Profiles of the Vietnamese digital signature providers supported by this demo.' =>
        'Hồ sơ các nhà cung cấp chữ ký số Việt Nam được bản demo hỗ trợ.',
    'certificate'                       => 'chứng thư',
    'certificates'                      => 'chứng thư',
    'demo signature'                    => 'chữ ký demo',
    'demo signatures'                   => 'chữ ký demo',
    'Fictional demo organization'       => 'Tổ chức demo hư cấu',

    // ── Single-provider deployment (VNPT SmartCA) ──────────
    // The demo-environment notice intentionally stays in English so that the
    // exact required warning is always shown.
    'Manage the VNPT SmartCA provider, certificates, signing requests, and verification activities.' =>
        'Quản lý nhà cung cấp VNPT SmartCA, chứng thư, yêu cầu ký và hoạt động xác minh.',
    'Profile of VNPT SmartCA, the sole digital signature provider in this demo.' =>
        'Hồ sơ VNPT SmartCA, nhà cung cấp chữ ký số duy nhất trong bản demo này.',
    'Provider profile and demo-only integration for VNPT SmartCA, the sole provider in this deployment.' =>
        'Hồ sơ nhà cung cấp và tích hợp chỉ ở mức demo cho VNPT SmartCA, nhà cung cấp duy nhất trong triển khai này.',
    'Certificates used to simulate VNPT SmartCA signing. No private keys are stored.' =>
        'Chứng thư dùng để mô phỏng ký VNPT SmartCA. Không lưu trữ khóa bí mật.',
    'Fictional demo data — these certificates have no legal validity and were not issued by any certificate authority.' =>
        'Dữ liệu demo hư cấu — các chứng thư này không có giá trị pháp lý và không do tổ chức chứng thực nào phát hành.',
    'Only active, unexpired demo certificates are listed. Invalid certificates cannot complete signing.' =>
        'Chỉ hiển thị chứng thư demo đang hoạt động và còn hạn. Chứng thư không hợp lệ không thể hoàn tất việc ký.',
    'This is a simulated digital signature workflow; no real certificate authority is contacted and no private keys are stored.' =>
        'Đây là quy trình ký số mô phỏng; không liên hệ tổ chức chứng thực thật và không lưu trữ khóa bí mật.',
    'The VNPT SmartCA provider record is missing. Contact the system administrator.' =>
        'Không tìm thấy bản ghi nhà cung cấp VNPT SmartCA. Vui lòng liên hệ quản trị hệ thống.',
    'VNPT SmartCA is represented by a neutral wordmark tile. Official logo files are not embedded in this demo, and no provider has been contacted.' =>
        'VNPT SmartCA được đại diện bằng ô chữ thương hiệu trung tính. Tệp logo chính thức không được nhúng trong bản demo này và chưa có nhà cung cấp nào được liên hệ.',
    'VNPT SmartCA'                      => 'VNPT SmartCA',
    'Signature provider'                => 'Nhà cung cấp chữ ký',
    'Internal Vinamilk signers or contacts of the contract counterparty.' =>
        'Người ký nội bộ Vinamilk hoặc liên hệ của đối tác trong hợp đồng.',
    'No API integration exists, no credentials are stored, and no signing request is sent to the provider.' =>
        'Không tồn tại tích hợp API, không lưu trữ thông tin xác thực và không có yêu cầu ký nào được gửi đến nhà cung cấp.',
    'The demo artifact is watermarked “DEMO – NOT LEGALLY VALID”. It is not a real signature and the contract is not legally signed.' =>
        'Tệp demo có watermark “DEMO – KHÔNG CÓ GIÁ TRỊ PHÁP LÝ”. Đây không phải chữ ký thật và hợp đồng không được ký hợp pháp.',
    'Showing :from–:to of :total'       => 'Hiển thị :from–:to trong :total',
    ':count demo certificates in total' => ':count chứng thư demo',
    'Invalid record ID.'                => 'Mã bản ghi không hợp lệ.',
    'Access denied.'                    => 'Không có quyền truy cập.',
    'Security token mismatch. Please try again.' =>
        'Mã bảo mật không khớp. Vui lòng thử lại.',
    'The action could not be completed: :message' =>
        'Không thể hoàn tất thao tác: :message',
    'unknown reason'                    => 'lý do không xác định',
    'Action'                            => 'Thao tác',
    'User'                              => 'Người dùng',
    'Result / verification'             => 'Kết quả / xác minh',
    'Comparing the stored SHA-256 digest with a fresh recomputation detects changes to the document file.' =>
        'So sánh mã băm SHA-256 đã lưu với mã băm tính lại để phát hiện thay đổi trong tệp tài liệu.',
];

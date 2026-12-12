<?php
/**
 * Vietnamese strings — Counterparties & Documents modules.
 *
 * Covers app/Views/counterparties/{index,create}.php,
 * app/Views/documents/{index,upload}.php and the flash/validation
 * messages produced by CounterpartyController and DocumentController.
 *
 * Keys are the English source strings used in those files. Strings already
 * defined in core.php (Counterparties, Documents, Cancel, All, Type, Date,
 * Status, Actions, View, …) are intentionally not repeated here.
 */
return [

    // ── Counterparties: listing ──────────────────────────────
    'Partner companies, suppliers, and customers.'
        => 'Công ty đối tác, nhà cung cấp và khách hàng.',
    'Register Partner Company'          => 'Đăng ký công ty đối tác',
    ':count partner company registration(s)'
        => ':count yêu cầu đăng ký công ty đối tác',
    'awaiting your approval.'           => 'đang chờ bạn phê duyệt.',
    'Review pending →'                  => 'Xem các yêu cầu đang chờ →',
    'Review Registration Request'       => 'Xét duyệt yêu cầu đăng ký',
    'Close Review'                      => 'Đóng phần xét duyệt',
    'Company Information'               => 'Thông tin công ty',
    'Code'                              => 'Mã',
    'Company Name'                      => 'Tên công ty',
    'Tax Code'                          => 'Mã số thuế',
    'Legal Representative'              => 'Người đại diện pháp lý',
    'Legal Rep.'                        => 'Người đại diện',
    'Business License'                  => 'Giấy phép kinh doanh',
    'Business License Number / Reference'
        => 'Số / thông tin giấy phép kinh doanh',
    'Address'                           => 'Địa chỉ',
    'Registered Address'                => 'Địa chỉ đăng ký',
    'Company Email'                     => 'Email công ty',
    'Phone'                             => 'Điện thoại',
    'Phone Number'                      => 'Số điện thoại',
    'Registered by'                     => 'Người đăng ký',
    'Submitted At'                      => 'Thời điểm gửi',
    'Proposed By'                       => 'Người đề xuất',
    'Contacts'                          => 'Liên hệ',
    'Contact Person(s)'                 => 'Người liên hệ',
    'Primary'                           => 'Chính',
    'Primary Contact Person'            => 'Người liên hệ chính',
    'No contact persons registered.'    => 'Chưa có người liên hệ nào được đăng ký.',
    'Account Pending'                   => 'Tài khoản đang chờ',
    'Account Active'                    => 'Tài khoản đang hoạt động',
    'Account Inactive'                  => 'Tài khoản không hoạt động',
    'Account Created'                   => 'Tài khoản được tạo',
    'Job Title'                         => 'Chức vụ',
    'Login Email'                       => 'Email đăng nhập',
    'Full Name'                         => 'Họ và tên',
    'This email will be their username once activated.'
        => 'Email này sẽ là tên đăng nhập của người liên hệ sau khi được kích hoạt.',
    'This person will receive a login account (pending Admin activation)'
        => 'Người này sẽ được cấp tài khoản đăng nhập (chờ Quản trị viên kích hoạt)',
    'Full name of director / authorized signatory'
        => 'Họ tên giám đốc / người có thẩm quyền ký',

    // ── Counterparties: review panel & actions ───────────────
    'This company is already linked to <strong>:count</strong> contract(s) in the system.'
        => 'Công ty này đã được liên kết với <strong>:count</strong> hợp đồng trong hệ thống.',
    'Previously rejected:'              => 'Đã từ chối trước đó:',
    'Approve Registration'              => 'Phê duyệt đăng ký',
    'Approving will set the company status to <strong>Active</strong> and activate all pending contact accounts, granting them portal access.'
        => 'Khi phê duyệt, trạng thái công ty sẽ chuyển thành <strong>Có hiệu lực</strong> và toàn bộ tài khoản liên hệ đang chờ sẽ được kích hoạt, cho phép họ truy cập cổng thông tin.',
    'Approve :name and activate their contact account(s)?'
        => 'Phê duyệt ":name" và kích hoạt các tài khoản liên hệ của công ty?',
    'Approve Partner Company'           => 'Phê duyệt công ty đối tác',
    'Reject Registration'               => 'Từ chối đăng ký',
    'Rejecting will mark the company as <strong>Rejected</strong> and deactivate their contact accounts.'
        => 'Khi từ chối, công ty sẽ được đánh dấu là <strong>Đã từ chối</strong> và các tài khoản liên hệ sẽ bị vô hiệu hóa.',
    'Rejection Reason'                  => 'Lý do từ chối',
    'Explain why this registration is being rejected…'
        => 'Nêu rõ lý do từ chối yêu cầu đăng ký này…',
    'Suspend this company? Their contact accounts will also be deactivated.'
        => 'Tạm dừng công ty này? Các tài khoản liên hệ cũng sẽ bị vô hiệu hóa.',
    'Suspend Company'                   => 'Tạm dừng công ty',
    'Suspend :name?'                    => 'Tạm dừng ":name"?',
    'Suspend'                           => 'Tạm dừng',
    'Reactivate this company and re-enable their contact accounts?'
        => 'Kích hoạt lại công ty này và bật lại các tài khoản liên hệ?',
    'Reactivate Company'                => 'Kích hoạt lại công ty',
    'Reactivate :name?'                 => 'Kích hoạt lại ":name"?',
    'Reactivate'                        => 'Kích hoạt lại',

    // ── Counterparties: filters, empty state, table ──────────
    'Search by name, code, tax ID…'     => 'Tìm theo tên, mã, mã số thuế…',
    'All Statuses'                      => 'Tất cả trạng thái',
    'All Types'                         => 'Tất cả loại',
    'Clear'                             => 'Xóa bộ lọc',
    'record'                            => 'bản ghi',
    'records'                           => 'bản ghi',
    'No matching counterparties'        => 'Không tìm thấy đối tác phù hợp',
    'No counterparties yet'             => 'Chưa có đối tác nào',
    'Counterparties are registered by staff and approved by Admin before contracts can reference them.'
        => 'Đối tác do nhân viên đăng ký và được Quản trị viên phê duyệt trước khi có thể được sử dụng trong hợp đồng.',
    'contract'                          => 'hợp đồng',
    'contracts'                         => 'hợp đồng',
    'Review'                            => 'Xét duyệt',
    'Showing :from–:to of :total'       => 'Hiển thị :from–:to trong :total',
    'Supplier'                          => 'Nhà cung cấp',
    'Customer'                          => 'Khách hàng',
    'Service Provider'                  => 'Nhà cung cấp dịch vụ',
    'ServiceProvider'                   => 'Nhà cung cấp dịch vụ',

    // ── Counterparties: create form ──────────────────────────
    'Add a new counterparty and their contact person. The registration will be sent to the Admin for review before becoming active.'
        => 'Thêm đối tác mới cùng người liên hệ. Yêu cầu đăng ký sẽ được gửi tới Quản trị viên xét duyệt trước khi có hiệu lực.',
    'Approval required:'                => 'Cần phê duyệt:',
    "After you submit this form, the Admin must approve the company before it can be used in contracts. The contact person's login account will also remain inactive until the Admin activates it."
        => 'Sau khi gửi biểu mẫu này, Quản trị viên phải phê duyệt công ty trước khi công ty được sử dụng trong hợp đồng. Tài khoản đăng nhập của người liên hệ cũng sẽ chưa được kích hoạt cho đến khi Quản trị viên kích hoạt.',
    'Please correct the highlighted errors below.'
        => 'Vui lòng sửa các lỗi được đánh dấu bên dưới.',
    'e.g., ABC Logistics Co., Ltd.'     => 'Ví dụ: Công ty TNHH ABC Logistics',
    'Company Type'                      => 'Loại công ty',
    'Select type…'                      => 'Chọn loại…',
    'e.g., 0314892019'                  => 'Ví dụ: 0314892019',
    'e.g., 0901234001'                  => 'Ví dụ: 0901234001',
    'e.g., Director of Operations'      => 'Ví dụ: Giám đốc vận hành',
    'e.g., KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương'
        => 'Ví dụ: KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương',
    'e.g., 0314892019 do Sở KH&ĐT cấp'  => 'Ví dụ: 0314892019 do Sở KH&ĐT cấp',
    'e.g., Nguyễn Văn An'               => 'Ví dụ: Nguyễn Văn An',
    'Submit for Admin Approval'         => 'Gửi để Quản trị viên phê duyệt',

    // ── Documents: listing ───────────────────────────────────
    'Contract documents and version history.'
        => 'Tài liệu hợp đồng và lịch sử phiên bản.',
    'Upload Document'                   => 'Tải lên tài liệu',
    'Search by name, contract code or title…'
        => 'Tìm theo tên, mã hợp đồng hoặc tiêu đề…',
    'Clear filters'                     => 'Xóa bộ lọc',
    'document'                          => 'tài liệu',
    'documents'                         => 'tài liệu',
    'No matching documents'             => 'Không tìm thấy tài liệu phù hợp',
    'No documents yet'                  => 'Chưa có tài liệu nào',
    'Try adjusting your search or filters.'
        => 'Hãy thử điều chỉnh tìm kiếm hoặc bộ lọc.',
    'Documents are attached to contracts. They will appear here once uploaded.'
        => 'Tài liệu được gắn với hợp đồng. Tài liệu sẽ xuất hiện ở đây sau khi được tải lên.',
    'Document'                          => 'Tài liệu',
    'Related Contract'                  => 'Hợp đồng liên quan',
    'Version'                           => 'Phiên bản',
    'Size'                              => 'Dung lượng',
    'Uploaded By'                       => 'Người tải lên',
    'Visibility'                        => 'Hiển thị',
    'Partner'                           => 'Đối tác',
    'Internal'                          => 'Nội bộ',

    // ── Documents: type labels ───────────────────────────────
    'Main Contract'                     => 'Hợp đồng chính',
    'Appendix'                          => 'Phụ lục',
    'Cargo Insurance'                   => 'Bảo hiểm hàng hóa',
    'Food Safety Cert'                  => 'Giấy chứng nhận an toàn thực phẩm',
    'Bank Guarantee'                    => 'Bảo lãnh ngân hàng',
    'Other'                             => 'Khác',

    // ── Documents: upload form ───────────────────────────────
    'Attach a file to a contract. Accepted formats: PDF, Word, Excel, PNG, JPG (max :size MB).'
        => 'Đính kèm tệp vào hợp đồng. Định dạng chấp nhận: PDF, Word, Excel, PNG, JPG (tối đa :size MB).',
    'Please correct the errors highlighted below.'
        => 'Vui lòng sửa các lỗi được đánh dấu bên dưới.',
    'Document Details'                  => 'Thông tin tài liệu',
    'Contract'                          => 'Hợp đồng',
    'Select contract…'                  => 'Chọn hợp đồng…',
    'Document Type'                     => 'Loại tài liệu',
    'Document Name'                     => 'Tên tài liệu',
    'e.g., Raw Material Supply Agreement v1.0'
        => 'Ví dụ: Hợp đồng cung cấp nguyên vật liệu v1.0',
    'A descriptive name for this document (not the filename). When uploading multiple files, each file uses its own filename as the name.'
        => 'Tên mô tả cho tài liệu này (không phải tên tệp). Khi tải lên nhiều tệp, mỗi tệp sẽ dùng tên tệp của nó làm tên tài liệu.',
    'File'                              => 'Tệp',
    'Results'                           => 'Kết quả',
    'uploaded successfully.'            => 'đã tải lên thành công.',
    'Upload File(s)'                    => 'Tải lên tệp',
    'hold Ctrl / ⌘ to select multiple'  => 'giữ Ctrl / ⌘ để chọn nhiều tệp',
    'Max :size MB per file · up to 10 files at once. Accepted: PDF, DOC, DOCX, XLS, XLSX, PNG, JPG.'
        => 'Tối đa :size MB mỗi tệp · tối đa 10 tệp mỗi lần. Chấp nhận: PDF, DOC, DOCX, XLS, XLSX, PNG, JPG.',
    'Version Notes'                     => 'Ghi chú phiên bản',
    '(optional)'                        => '(không bắt buộc)',
    'e.g., Initial version, Revised clause 4.2…'
        => 'Ví dụ: Phiên bản đầu tiên, sửa đổi điều 4.2…',
    'Make this document visible to the partner company'
        => 'Cho phép công ty đối tác xem tài liệu này',
    "If checked, the partner's portal users can see and download this file."
        => 'Nếu chọn, người dùng cổng thông tin của đối tác có thể xem và tải tệp này xuống.',
    'Required fields'                   => 'Trường bắt buộc',

    // ── Controller: authorization & validation ───────────────
    'Access denied.'                    => 'Truy cập bị từ chối.',
    'Access denied: path traversal blocked.'
        => 'Truy cập bị từ chối: đường dẫn không hợp lệ đã bị chặn.',
    'Only staff members can register partner companies.'
        => 'Chỉ nhân viên mới có thể đăng ký công ty đối tác.',
    'Security token mismatch. Please refresh and try again.'
        => 'Mã bảo mật không khớp. Vui lòng tải lại trang và thử lại.',
    'Security token mismatch.'          => 'Mã bảo mật không khớp.',
    'Company name is required.'         => 'Vui lòng nhập tên công ty.',
    'Please select a company type.'     => 'Vui lòng chọn loại công ty.',
    'Tax code is required.'             => 'Vui lòng nhập mã số thuế.',
    'Contact person full name is required.'
        => 'Vui lòng nhập họ tên người liên hệ.',
    'Contact person email is required.' => 'Vui lòng nhập email người liên hệ.',
    'Contact email is not a valid email address.'
        => 'Email liên hệ không đúng định dạng.',
    'A company with this tax code already exists.'
        => 'Đã có công ty sử dụng mã số thuế này.',
    'An account with this email already exists.'
        => 'Đã có tài khoản sử dụng email này.',
    'Invalid request.'                  => 'Yêu cầu không hợp lệ.',
    'Counterparty not found.'           => 'Không tìm thấy đối tác.',
    'A rejection reason is required.'   => 'Vui lòng nhập lý do từ chối.',
    'Invalid action.'                   => 'Thao tác không hợp lệ.',
    'An error occurred. Please try again.'
        => 'Đã xảy ra lỗi. Vui lòng thử lại.',
    'An unexpected error occurred: :message'
        => 'Đã xảy ra lỗi không mong muốn: :message',

    // ── Controller: notifications & success messages ─────────
    'New partner company awaiting approval'
        => 'Có công ty đối tác mới chờ phê duyệt',
    'Staff member :staff has registered :company (:code). Please review and approve or reject.'
        => 'Nhân viên :staff đã đăng ký :company (:code). Vui lòng xét duyệt và phê duyệt hoặc từ chối.',
    'Partner company ":company" (:code) registered and is awaiting Admin approval. The contact account for :email has also been created pending activation.'
        => 'Công ty đối tác ":company" (:code) đã được đăng ký và đang chờ Quản trị viên phê duyệt. Tài khoản liên hệ :email cũng đã được tạo và đang chờ kích hoạt.',
    'Partner company approved'          => 'Công ty đối tác đã được phê duyệt',
    'Your registration request for ":company" (:code) has been approved. Their contact account is now active.'
        => 'Yêu cầu đăng ký của bạn cho ":company" (:code) đã được phê duyệt. Tài khoản liên hệ hiện đã hoạt động.',
    '":company" approved. Their contact account is now active.'
        => '":company" đã được phê duyệt. Tài khoản liên hệ hiện đã hoạt động.',
    'Partner company registration rejected'
        => 'Yêu cầu đăng ký công ty đối tác bị từ chối',
    'Your registration request for ":company" has been rejected. Reason: :reason'
        => 'Yêu cầu đăng ký của bạn cho ":company" đã bị từ chối. Lý do: :reason',
    '":company" has been rejected.'     => '":company" đã bị từ chối.',
    '":company" has been suspended and their accounts deactivated.'
        => '":company" đã bị tạm dừng và các tài khoản của công ty đã bị vô hiệu hóa.',
    '":company" has been reactivated.'  => '":company" đã được kích hoạt lại.',

    // ── Controller: document download / upload ───────────────
    'Invalid document ID.'              => 'Mã tài liệu không hợp lệ.',
    'Document not found.'               => 'Không tìm thấy tài liệu.',
    'No file attached to this document version.'
        => 'Phiên bản tài liệu này không có tệp đính kèm.',
    'File not found on disk. It may have been moved or deleted.'
        => 'Không tìm thấy tệp trên máy chủ. Tệp có thể đã bị di chuyển hoặc xóa.',
    'You do not have permission to upload documents.'
        => 'Bạn không có quyền tải lên tài liệu.',
    'Please select a contract.'         => 'Vui lòng chọn hợp đồng.',
    'Selected contract does not exist.' => 'Hợp đồng đã chọn không tồn tại.',
    'Please select a document type.'    => 'Vui lòng chọn loại tài liệu.',
    'Document name is required.'        => 'Vui lòng nhập tên tài liệu.',
    'Document name must be 200 characters or fewer.'
        => 'Tên tài liệu không được vượt quá 200 ký tự.',
    'Please choose at least one file to upload.'
        => 'Vui lòng chọn ít nhất một tệp để tải lên.',
    'You may upload at most 10 files at once.'
        => 'Bạn chỉ có thể tải lên tối đa 10 tệp mỗi lần.',
    'Please choose a file to upload.'   => 'Vui lòng chọn một tệp để tải lên.',
    'Server error: :message'            => 'Lỗi máy chủ: :message',
    ':count document uploaded successfully.'
        => ':count tài liệu đã được tải lên thành công.',
    ':count documents uploaded successfully.'
        => ':count tài liệu đã được tải lên thành công.',
    'Document ":name" uploaded successfully.'
        => 'Tài liệu ":name" đã được tải lên thành công.',
    'All uploads failed. See details below.'
        => 'Tất cả tệp tải lên đều thất bại. Xem chi tiết bên dưới.',
    ':ok file(s) uploaded. :fail failed — see details below.'
        => ':ok tệp đã tải lên thành công. :fail tệp thất bại — xem chi tiết bên dưới.',

    // ── Controller: per-file upload errors ───────────────────
    'File exceeds the server upload limit.'
        => 'Tệp vượt quá giới hạn tải lên của máy chủ.',
    'File exceeds the form upload limit.'
        => 'Tệp vượt quá giới hạn tải lên của biểu mẫu.',
    'File was only partially uploaded.'
        => 'Tệp chỉ được tải lên một phần.',
    'Server temporary directory is missing.'
        => 'Máy chủ thiếu thư mục tạm.',
    'Server failed to write the file.'  => 'Máy chủ không thể ghi tệp.',
    'A PHP extension blocked the upload.'
        => 'Một tiện ích PHP đã chặn việc tải lên.',
    'Upload failed (error code :code).'
        => 'Tải lên thất bại (mã lỗi :code).',
    'File is too large. Maximum allowed size is :size MB.'
        => 'Tệp quá lớn. Dung lượng tối đa cho phép là :size MB.',
    'File type not allowed. Accepted types: PDF, Word (doc/docx), Excel (xls/xlsx), PNG, JPG.'
        => 'Định dạng tệp không được phép. Định dạng chấp nhận: PDF, Word (doc/docx), Excel (xls/xlsx), PNG, JPG.',
    'Upload directory could not be created. Contact the system administrator.'
        => 'Không thể tạo thư mục tải lên. Vui lòng liên hệ quản trị viên hệ thống.',
    'Upload directory is not writable. Contact the system administrator.'
        => 'Thư mục tải lên không có quyền ghi. Vui lòng liên hệ quản trị viên hệ thống.',
    'This contract is signed and locked; documents cannot be modified.'
        => 'Hợp đồng này đã được ký và bị khóa; không thể thay đổi tài liệu.',
    'This contract is locked pending signature; uploads are disabled until the signing round ends.'
        => 'Hợp đồng này đang bị khóa chờ ký; không thể tải lên cho đến khi đợt ký kết thúc.',
];

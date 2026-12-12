<?php
/**
 * Core Vietnamese strings shared across the whole application.
 * Global chrome, roles, statuses, common actions and JS messages.
 */
return [

    // ── Roles ────────────────────────────────────────────────
    'role.admin'    => 'Quản lý / Quản trị',
    'role.staff'    => 'Nhân viên',
    'role.external' => 'Bên ngoài (Đối tác)',

    // ── Navigation / chrome ──────────────────────────────────
    'Dashboard'                  => 'Bảng điều khiển',
    'My Company'                 => 'Công ty của tôi',
    'Contract Proposals'         => 'Đề xuất hợp đồng',
    'Our Contracts'              => 'Hợp đồng của chúng tôi',
    'Documents'                  => 'Tài liệu',
    'Contracts'                  => 'Hợp đồng',
    'Counterparties'             => 'Đối tác',
    'Workflow'                   => 'Quy trình',
    'Contract Requests'          => 'Yêu cầu hợp đồng',
    'Approvals & Reviews'        => 'Phê duyệt & Xét duyệt',
    'Reports'                    => 'Báo cáo',
    'Administration'             => 'Quản trị',
    'Settings'                   => 'Cài đặt',
    'Home'                       => 'Trang chủ',
    'Sign out'                   => 'Đăng xuất',
    'Sign out of your account'   => 'Đăng xuất khỏi tài khoản',
    'Notifications'              => 'Thông báo',
    'Toggle menu'                => 'Mở/đóng menu',
    'Collapse sidebar'           => 'Thu gọn thanh bên',
    'Expand sidebar'             => 'Mở rộng thanh bên',
    'Dismiss'                    => 'Đóng',
    'Search contracts, counterparties…' => 'Tìm hợp đồng, đối tác…',
    'Contract Management'        => 'Quản lý hợp đồng',

    // ── Statuses ─────────────────────────────────────────────
    'status.Draft'                 => 'Bản nháp',
    'status.PendingReview'         => 'Chờ xét duyệt',
    'status.PendingApproval'       => 'Chờ phê duyệt',
    'status.RevisionRequested'     => 'Yêu cầu chỉnh sửa',
    'status.Approved'              => 'Đã phê duyệt',
    'status.Active'                => 'Có hiệu lực',
    'status.Closed'                => 'Đã đóng',
    'status.Signed'                => 'Đã ký',

    'status.PendingAuthorization'  => 'Chờ cấp quyền ký',
    'status.PendingExternal'       => 'Chờ đối tác',
    'status.PendingAdmin'          => 'Chờ Vinamilk',
    'status.BothConfirmed'         => 'Cả hai bên đã xác nhận',
    'status.ModificationRequested' => 'Yêu cầu chỉnh sửa',

    'status.Pending'               => 'Đang chờ',
    'status.InProgress'            => 'Đang xử lý',
    'status.Completed'             => 'Hoàn thành',
    'status.Cancelled'             => 'Đã hủy',
    'status.Rejected'              => 'Đã từ chối',
    'status.RevisionRequired'      => 'Cần chỉnh sửa',
    'status.FullyApproved'         => 'Đã được cả hai bên phê duyệt',
    'status.ContractCreated'       => 'Đã tạo hợp đồng',
    'status.Withdrawn'             => 'Đã rút',
    'status.Suspended'             => 'Tạm dừng',

    'status.PartnerApproved'       => 'Đối tác đã phê duyệt',
    'status.PartnerRejected'       => 'Cần chỉnh sửa',
    'status.AdminApproved'         => 'Quản trị đã phê duyệt',
    'status.AdminRejected'         => 'Đã từ chối',

    // ── Common actions / labels ──────────────────────────────
    'Save'        => 'Lưu',
    'Cancel'      => 'Hủy',
    'Submit'      => 'Gửi',
    'Create'      => 'Tạo',
    'Edit'        => 'Sửa',
    'Delete'      => 'Xóa',
    'View'        => 'Xem',
    'Back'        => 'Quay lại',
    'Search'      => 'Tìm kiếm',
    'Filter'      => 'Lọc',
    'Reset'       => 'Đặt lại',
    'Actions'     => 'Thao tác',
    'Status'      => 'Trạng thái',
    'Date'        => 'Ngày',
    'Type'        => 'Loại',
    'Value'       => 'Giá trị',
    'Loading…'    => 'Đang tải…',
    'No results found' => 'Không có kết quả',
    'Yes'         => 'Có',
    'No'          => 'Không',
    'Close'       => 'Đóng',
    'Approve'     => 'Phê duyệt',
    'Reject'      => 'Từ chối',
    'Download'    => 'Tải xuống',
    'Upload'      => 'Tải lên',
    'Details'     => 'Chi tiết',
    'Name'        => 'Tên',
    'Email'       => 'Email',
    'Description' => 'Mô tả',
    'Notes'       => 'Ghi chú',
    'All'         => 'Tất cả',
    'Language'    => 'Ngôn ngữ',

    // ── Login page ───────────────────────────────────────────
    'Contract Lifecycle'       => 'Vòng đời hợp đồng',
    'Manage Contracts.<br>Simplified.' => 'Quản lý hợp đồng.<br>Đơn giản hơn.',
    'Manage contract requests, documents and approvals in one place.'
        => 'Quản lý yêu cầu hợp đồng, tài liệu và phê duyệt ở một nơi duy nhất.',
    'Enterprise Security'      => 'Bảo mật cấp doanh nghiệp',
    'Secure Login'             => 'Đăng nhập an toàn',
    'Welcome Back'             => 'Chào mừng trở lại',
    'Sign in to your account'  => 'Đăng nhập vào tài khoản của bạn',
    'Email Address'            => 'Địa chỉ email',
    'Password'                 => 'Mật khẩu',
    'Show/hide password'       => 'Hiện/ẩn mật khẩu',
    'Remember me'              => 'Ghi nhớ đăng nhập',
    'Forgot Password?'         => 'Quên mật khẩu?',
    'Sign In'                  => 'Đăng nhập',
    'Quick Login'              => 'Đăng nhập nhanh',
    'Development Only'         => 'Chỉ dùng cho phát triển',
    'Admin'                    => 'Quản trị',
    'Staff'                    => 'Nhân viên',
    'User / Partner'           => 'Người dùng / Đối tác',
    'Privacy Policy'           => 'Chính sách bảo mật',
    'Terms of Service'         => 'Điều khoản dịch vụ',
    'Password resets are handled by your system administrator. Please contact them with the email address registered to your account.'
        => 'Quản trị viên hệ thống xử lý việc đặt lại mật khẩu. Vui lòng liên hệ quản trị viên và cung cấp địa chỉ email đã đăng ký của bạn.',
    'This system stores account, contract and document data to support the contract lifecycle. Contact your administrator for the full privacy policy.'
        => 'Hệ thống lưu trữ dữ liệu tài khoản, hợp đồng và tài liệu để phục vụ vòng đời hợp đồng. Vui lòng liên hệ quản trị viên để biết chính sách bảo mật đầy đủ.',
    'Access to this system is limited to authorized Vinamilk staff and partners. Contact your administrator for the full terms of service.'
        => 'Hệ thống chỉ dành cho nhân viên và đối tác được ủy quyền của Vinamilk. Vui lòng liên hệ quản trị viên để biết điều khoản dịch vụ đầy đủ.',

    // ── Auth errors ──────────────────────────────────────────
    'Please enter your email address and password.' => 'Vui lòng nhập địa chỉ email và mật khẩu.',
    'Invalid email or password. Please try again.'  => 'Email hoặc mật khẩu không đúng. Vui lòng thử lại.',
    'Your account is not active. Please contact the system administrator.'
        => 'Tài khoản của bạn chưa được kích hoạt. Vui lòng liên hệ quản trị viên hệ thống.',

    // ── Error pages ──────────────────────────────────────────
    'Access Denied'                => 'Truy cập bị từ chối',
    "You don't have permission to access this page." => 'Bạn không có quyền truy cập trang này.',
    'Return to Dashboard'          => 'Quay lại Bảng điều khiển',

    // ── AI assistant chrome ──────────────────────────────────
    'Vinamilk AI Assistant'        => 'Trợ lý AI Vinamilk',
    'Manager / Admin mode'         => 'Chế độ Quản lý / Quản trị',
    'Staff mode'                   => 'Chế độ Nhân viên',
    'Partner mode'                 => 'Chế độ Đối tác',
    'Clear conversation'           => 'Xóa hội thoại',
    'Ask about contracts, documents, or workflows…' => 'Hỏi về hợp đồng, tài liệu hoặc quy trình…',
    'Press Enter to send · Shift+Enter for new line' => 'Nhấn Enter để gửi · Shift+Enter để xuống dòng',
    'Send message'                 => 'Gửi tin nhắn',
    'Open AI Assistant'            => 'Mở Trợ lý AI',
    'Close AI Assistant'           => 'Đóng Trợ lý AI',
    'Conversation'                 => 'Hội thoại',
    'Message input'                => 'Nhập tin nhắn',
    'AI Assistant'                 => 'Trợ lý AI',

    // ── JavaScript messages ──────────────────────────────────
    'js.contract.titleRequired'        => 'Vui lòng nhập tiêu đề hợp đồng.',
    'js.contract.typeRequired'         => 'Vui lòng chọn loại hợp đồng.',
    'js.contract.departmentRequired'   => 'Vui lòng chọn phòng ban.',
    'js.contract.counterpartyRequired' => 'Vui lòng chọn đối tác.',
    'js.contract.ownerRequired'        => 'Vui lòng chọn người phụ trách hợp đồng.',
    'js.contract.startRequired'        => 'Vui lòng nhập ngày bắt đầu.',
    'js.contract.endRequired'          => 'Vui lòng nhập ngày kết thúc.',
    'js.contract.summaryRequired'      => 'Vui lòng nhập tóm tắt hợp đồng.',
    'js.contract.endBeforeStart'       => 'Ngày kết thúc phải bằng hoặc sau ngày bắt đầu.',
    'js.contract.valueInvalid'         => 'Giá trị hợp đồng phải là số không âm.',

    'js.upload.maxFiles'        => 'Bạn chỉ có thể chọn tối đa 10 tệp cùng lúc.',
    'js.upload.noFiles'         => 'Vui lòng chọn ít nhất một tệp.',
    'js.upload.selectContract'  => 'Vui lòng chọn hợp đồng.',
    'js.upload.selectDocType'   => 'Vui lòng chọn loại tài liệu.',
    'js.upload.docNameRequired' => 'Vui lòng nhập tên tài liệu.',

    'js.approval.selectDecision'  => 'Vui lòng chọn quyết định phê duyệt.',
    'js.approval.rejectComments'  => 'Vui lòng nhập nhận xét khi từ chối yêu cầu.',

    'js.confirmDefault' => 'Bạn có chắc chắn muốn tiếp tục?',

    'js.chart.contract'  => 'hợp đồng',
    'js.chart.contracts' => 'hợp đồng',

    // ── API / AI service messages ────────────────────────────
    'This action requires POST.'      => 'Thao tác này yêu cầu phương thức POST.',
    'Invalid or missing CSRF token. Please refresh the page.'
        => 'Mã CSRF không hợp lệ hoặc bị thiếu. Vui lòng tải lại trang.',
    'AI service error. Please try again.' => 'Lỗi dịch vụ AI. Vui lòng thử lại.',
    'Invalid action'                  => 'Thao tác không hợp lệ',
    'Invalid action. Use summarize or review.' => 'Thao tác không hợp lệ. Vui lòng dùng summarize hoặc review.',
    'AI service is not configured. Please add GEMINI_API_KEY to the .env file.'
        => 'Dịch vụ AI chưa được cấu hình. Vui lòng thêm GEMINI_API_KEY vào tệp .env.',
    'Failed to create conversation. Please try again.' => 'Không thể tạo hội thoại. Vui lòng thử lại.',
    'Conversation ID required'        => 'Cần có mã hội thoại',
    'Message cannot be empty'         => 'Tin nhắn không được để trống',
    'Message is too long. Please limit messages to 8,000 characters.'
        => 'Tin nhắn quá dài. Vui lòng giới hạn tin nhắn tối đa 8.000 ký tự.',
    'Message contains invalid characters. Please re-enter your message.'
        => 'Tin nhắn chứa ký tự không hợp lệ. Vui lòng nhập lại tin nhắn.',
    'Conversation not found or access denied' => 'Không tìm thấy hội thoại hoặc không có quyền truy cập',
    'The AI service could not complete this request. Please try again.'
        => 'Dịch vụ AI không thể hoàn tất yêu cầu này. Vui lòng thử lại.',
    'Failed to load conversations. Please try again.' => 'Không thể tải danh sách hội thoại. Vui lòng thử lại.',
    'Failed to load the conversation. Please try again.' => 'Không thể tải hội thoại. Vui lòng thử lại.',
    'Title cannot be empty'           => 'Tiêu đề không được để trống',
    'Failed to update title or access denied' => 'Không thể cập nhật tiêu đề hoặc không có quyền truy cập',
    'Failed to update the conversation title. Please try again.'
        => 'Không thể cập nhật tiêu đề hội thoại. Vui lòng thử lại.',
    'Failed to clear conversation or access denied' => 'Không thể xóa hội thoại hoặc không có quyền truy cập',
    'Failed to clear the conversation. Please try again.' => 'Không thể xóa hội thoại. Vui lòng thử lại.',
    'Failed to archive conversation or access denied' => 'Không thể lưu trữ hội thoại hoặc không có quyền truy cập',
    'Failed to archive the conversation. Please try again.' => 'Không thể lưu trữ hội thoại. Vui lòng thử lại.',
    'contract_id is required'         => 'Cần có contract_id',
    'Failed to load contract'         => 'Không thể tải hợp đồng',
    'Contract not found'              => 'Không tìm thấy hợp đồng',
    'Access denied'                   => 'Truy cập bị từ chối',
    'Contract review is restricted to internal staff and managers.'
        => 'Chức năng xét duyệt hợp đồng chỉ dành cho nhân viên nội bộ và quản lý.',
    'Gemini returned an invalid JSON summary. Please try again.'
        => 'Gemini trả về bản tóm tắt JSON không hợp lệ. Vui lòng thử lại.',
    'AI summary request failed. Please try again.' => 'Yêu cầu tóm tắt bằng AI thất bại. Vui lòng thử lại.',
    'Gemini returned an invalid JSON review. Please try again.'
        => 'Gemini trả về kết quả xét duyệt JSON không hợp lệ. Vui lòng thử lại.',
    'AI review request failed. Please try again.' => 'Yêu cầu xét duyệt bằng AI thất bại. Vui lòng thử lại.',

    // ── AI welcome / greeting ────────────────────────────────
    'Hello :name! '                   => 'Xin chào :name! ',
    'there'                           => 'bạn',
    ' from the :dept department'      => ' từ phòng :dept',
    "I'm your Vinamilk CLM AI Assistant (Gemini). I can help with contract approvals, workflow guidance, expiration & risk insights, or legal reference questions in Vietnamese or English. How can I assist you today?"
        => 'Tôi là Trợ lý AI Vinamilk CLM (Gemini). Tôi có thể hỗ trợ về phê duyệt hợp đồng, hướng dẫn quy trình, thông tin rủi ro & ngày hết hạn, hoặc các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Tôi có thể giúp gì cho bạn hôm nay?',
    "I'm your Vinamilk CLM AI Assistant:dept. I can help you create ContractRequests/proposals, understand contract statuses, check documents, or answer legal reference questions in Vietnamese or English. What would you like help with?"
        => 'Tôi là Trợ lý AI Vinamilk CLM của bạn:dept. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?',
    "I'm your AI Assistant for the Vinamilk Partner Portal. I can help explain your company's contracts, guide you on reviewing proposals or responding to document requests, and answer questions in Vietnamese or English. How can I help you today?"
        => 'Tôi là Trợ lý AI của Cổng Đối tác Vinamilk. Tôi có thể giúp giải thích hợp đồng của công ty bạn, hướng dẫn xem xét đề xuất hoặc phản hồi yêu cầu tài liệu, và trả lời câu hỏi bằng tiếng Việt hoặc tiếng Anh. Tôi có thể giúp gì cho bạn hôm nay?',
    "I'm your AI Assistant for the Vinamilk Contract Management System. How can I help you today?"
        => 'Tôi là Trợ lý AI của Hệ thống Quản lý Hợp đồng Vinamilk. Tôi có thể giúp gì cho bạn hôm nay?',
];

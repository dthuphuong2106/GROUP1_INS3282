<?php
/**
 * Vietnamese strings for the partner portal, reports, notifications and
 * settings modules.
 *
 * Keys are the English source strings used in:
 *   app/Views/partner_portal/index.php
 *   app/Views/reports/index.php
 *   app/Views/notifications/index.php
 *   app/Views/settings/index.php
 *   app/Controllers/PartnerPortalController.php
 *   app/Controllers/ReportController.php
 *   app/Controllers/NotificationController.php
 *   app/Controllers/SettingsController.php
 *
 * Core wording (navigation, statuses, common actions) lives in vi/core.php
 * and is intentionally not duplicated here.
 */
return [

    // ── Partner portal: chrome & KPIs ────────────────────────
    'Partner Portal'                 => 'Cổng đối tác',
    'Awaiting Your Review'           => 'Chờ bạn xét duyệt',
    'Contract proposals'             => 'Đề xuất hợp đồng',
    'Total Contracts'                => 'Tổng số hợp đồng',
    ':count in effect'               => ':count đang có hiệu lực',
    'Active / Signed Contracts'      => 'Hợp đồng có hiệu lực / đã ký',
    'with Vinamilk'                  => 'với Vinamilk',
    'In Review / Approval'           => 'Đang xét duyệt / phê duyệt',
    'Contracts being processed'      => 'Hợp đồng đang được xử lý',

    // ── Partner portal: proposal status badges ───────────────
    'In Review'                      => 'Đang xét duyệt',
    'Fully Approved'                 => 'Đã được cả hai bên phê duyệt',
    'Revision Requested'             => 'Yêu cầu chỉnh sửa',
    'Contract Created'               => 'Đã tạo hợp đồng',
    'Withdrawn'                      => 'Đã rút',
    'You Approved'                   => 'Bạn đã phê duyệt',
    'Admin Approved'                 => 'Quản trị đã phê duyệt',
    'Rejected'                       => 'Đã từ chối',

    // ── Partner portal: review panel ─────────────────────────
    'Review Proposal — :code'        => 'Xét duyệt đề xuất — :code',
    'Proposal Details'               => 'Chi tiết đề xuất',
    'Title'                          => 'Tiêu đề',
    'Proposal Code'                  => 'Mã đề xuất',
    'Contract Type'                  => 'Loại hợp đồng',
    'Vinamilk Department'            => 'Phòng ban Vinamilk',
    'Proposed By'                    => 'Người đề xuất',
    'Submitted On'                   => 'Ngày gửi',
    'Proposed Start'                 => 'Ngày bắt đầu dự kiến',
    'Proposed End'                   => 'Ngày kết thúc dự kiến',
    'Estimated Value'                => 'Giá trị ước tính',
    'Business Purpose'               => 'Mục đích kinh doanh',
    'Previous note from your company:' => 'Ghi chú trước đó từ công ty bạn:',
    'Version'                        => 'Phiên bản',
    'Your decision:'                 => 'Quyết định của bạn:',
    'Vinamilk Admin:'                => 'Quản trị Vinamilk:',
    'Revision requested by :party:'  => 'Yêu cầu chỉnh sửa từ :party:',
    'Revision requested:'            => 'Yêu cầu chỉnh sửa:',

    // ── Partner portal: approve / revise / reject cards ──────
    'Approve Proposal'               => 'Phê duyệt đề xuất',
    'Approving confirms your company agrees to proceed. Vinamilk Admin reviews the request independently and in parallel. When both sides approve, the Official Contract is created automatically and digital signing starts.'
        => 'Phê duyệt xác nhận công ty bạn đồng ý tiến hành. Quản trị Vinamilk xét duyệt yêu cầu một cách độc lập và song song. Khi cả hai bên phê duyệt, Hợp đồng chính thức sẽ được tạo tự động và quy trình ký số bắt đầu.',
    'Optional Note'                  => 'Ghi chú (không bắt buộc)',
    'Any comments or conditions (optional)…' => 'Nhận xét hoặc điều kiện (không bắt buộc)…',
    'Approve this contract proposal from Vinamilk?' => 'Phê duyệt đề xuất hợp đồng này từ Vinamilk?',
    'Request Revisions'              => 'Yêu cầu chỉnh sửa',
    'If the proposal contains incorrect or unreasonable terms, request revisions. The Vinamilk team will receive your comments, revise, and resubmit a new version for both sides to review again.'
        => 'Nếu đề xuất có điều khoản chưa chính xác hoặc chưa hợp lý, hãy yêu cầu chỉnh sửa. Đội ngũ Vinamilk sẽ nhận nhận xét của bạn, chỉnh sửa và gửi lại phiên bản mới để cả hai bên cùng xem xét lại.',
    'Required Revisions'             => 'Nội dung cần chỉnh sửa',
    'Describe specifically what needs to be changed or corrected…' => 'Mô tả cụ thể những nội dung cần thay đổi hoặc chỉnh sửa…',
    'Reject Proposal'                => 'Từ chối đề xuất',
    'Rejecting declines the proposal outright. No contract will be created and the requesting staff member will be notified with your reason.'
        => 'Từ chối sẽ hủy bỏ hoàn toàn đề xuất. Không có hợp đồng nào được tạo và nhân viên đề xuất sẽ nhận được lý do của bạn.',
    'Reason'                         => 'Lý do',
    'Explain why this proposal is rejected…' => 'Giải thích lý do từ chối đề xuất này…',
    'Reject this contract proposal? This cannot be undone.' => 'Từ chối đề xuất hợp đồng này? Thao tác không thể hoàn tác.',
    'Your company has already responded (<strong>:decision</strong>). You will be notified when Vinamilk Admin completes its independent review.'
        => 'Công ty của bạn đã phản hồi (<strong>:decision</strong>). Bạn sẽ được thông báo khi Quản trị Vinamilk hoàn tất việc xét duyệt độc lập.',
    'This proposal is in status <strong>:status</strong>. No further action is needed from your side.'
        => 'Đề xuất này đang ở trạng thái <strong>:status</strong>. Phía bạn không cần thực hiện thêm thao tác nào.',

    // ── Partner portal: proposals table ──────────────────────
    ':count awaiting review'         => ':count đang chờ xét duyệt',
    'All Statuses'                   => 'Tất cả trạng thái',
    'Clear'                          => 'Xóa lọc',
    ':count total'                   => 'Tổng :count',
    'No contract proposals yet'      => 'Chưa có đề xuất hợp đồng nào',
    'Vinamilk will submit contract proposals to your company here for review.'
        => 'Vinamilk sẽ gửi đề xuất hợp đồng đến công ty bạn tại đây để xét duyệt.',
    'Code'                           => 'Mã',
    'Proposal Title'                 => 'Tiêu đề đề xuất',
    'Est. Value'                     => 'Giá trị ước tính',
    'Submitted By'                   => 'Người gửi',
    'Submitted At'                   => 'Thời điểm gửi',
    'Decisions'                      => 'Quyết định',
    'Revision'                       => 'Chỉnh sửa',
    'You:'                           => 'Bạn:',
    'Admin:'                         => 'Quản trị:',
    'Review'                         => 'Xét duyệt',
    'Contract'                       => 'Hợp đồng',
    'Signature'                      => 'Chữ ký',

    // ── Partner portal: contracts summary ────────────────────
    'Our Contracts with Vinamilk'    => 'Hợp đồng của chúng tôi với Vinamilk',
    'View all'                       => 'Xem tất cả',
    'Contract Title'                 => 'Tiêu đề hợp đồng',
    'End Date'                       => 'Ngày kết thúc',
    'day left'                       => 'ngày còn lại',
    'days left'                      => 'ngày còn lại',

    // ── Partner portal: controller messages ──────────────────
    'This page is for partner company users only.' => 'Trang này chỉ dành cho người dùng của công ty đối tác.',
    'Your account is not linked to any partner company. Please contact the Vinamilk team.'
        => 'Tài khoản của bạn chưa được liên kết với công ty đối tác nào. Vui lòng liên hệ đội ngũ Vinamilk.',
    'The Contract Proposals feature is not yet available.' => 'Tính năng Đề xuất hợp đồng chưa khả dụng.',
    'Invalid request.'               => 'Yêu cầu không hợp lệ.',
    'This proposal is no longer awaiting your review (current status: :status).'
        => 'Đề xuất này không còn chờ bạn xét duyệt (trạng thái hiện tại: :status).',
    'Unknown action.'                => 'Thao tác không xác định.',
    'Please provide details explaining what revisions are needed.'
        => 'Vui lòng cung cấp chi tiết về những nội dung cần chỉnh sửa.',
    'Your decision could not be recorded. Please try again.' => 'Không thể ghi nhận quyết định của bạn. Vui lòng thử lại.',
    'Your decision was recorded. The request was returned to Vinamilk Staff for revision.'
        => 'Đã ghi nhận quyết định của bạn. Yêu cầu đã được gửi lại cho nhân viên Vinamilk để chỉnh sửa.',
    'Both parties approved. Official contract :code was created automatically. Signing status: :signing.'
        => 'Cả hai bên đã phê duyệt. Hợp đồng chính thức :code đã được tạo tự động. Trạng thái ký: :signing.',
    'pending'                        => 'đang chờ',
    'Your approval was recorded. The request is still awaiting the Vinamilk Admin decision.'
        => 'Đã ghi nhận phê duyệt của bạn. Yêu cầu vẫn đang chờ quyết định của Quản trị Vinamilk.',

    // ── Shared ───────────────────────────────────────────────
    'Security token mismatch.'       => 'Mã bảo mật không hợp lệ.',
    'Access denied.'                 => 'Truy cập bị từ chối.',

    // ── Reports ──────────────────────────────────────────────
    'Summary statistics derived from live contract and workflow data.'
        => 'Thống kê tổng hợp từ dữ liệu hợp đồng và quy trình thực tế.',
    'Contracts with Value'           => 'Hợp đồng có giá trị',
    'Active / Signed Value (VND)'    => 'Giá trị có hiệu lực / đã ký (VND)',
    'Total Portfolio Value (VND)'    => 'Tổng giá trị danh mục hợp đồng (VND)',
    'Avg Review SLA (days)'          => 'Thời gian xét duyệt trung bình (ngày)',
    ':count expiring in 30 days'     => ':count hợp đồng hết hạn trong 30 ngày',
    'Contracts by Status'            => 'Hợp đồng theo trạng thái',
    'Contracts by Type'              => 'Hợp đồng theo loại',
    'Count'                          => 'Số lượng',
    'Total Value (VND)'              => 'Tổng giá trị (VND)',
    'Contracts by Department'        => 'Hợp đồng theo phòng ban',
    'Department'                     => 'Phòng ban',
    'Top Counterparties by Value'    => 'Đối tác hàng đầu theo giá trị',
    'Counterparty'                   => 'Đối tác',
    'Value (VND)'                    => 'Giá trị (VND)',
    'No data.'                       => 'Không có dữ liệu.',
    'Monthly Contract Creation (Last 12 Months)' => 'Hợp đồng được tạo theo tháng (12 tháng gần nhất)',
    'No data available.'             => 'Không có dữ liệu.',

    // ── Notifications ────────────────────────────────────────
    'Your activity feed —'           => 'Dòng hoạt động của bạn —',
    ':count unread'                  => ':count chưa đọc',
    'all caught up'                  => 'bạn đã xem hết',
    'Mark all as read'               => 'Đánh dấu tất cả đã đọc',
    'Unread'                         => 'Chưa đọc',
    'No unread notifications'        => 'Không có thông báo chưa đọc',
    'No notifications yet'           => 'Chưa có thông báo nào',
    'You\'re all caught up. Switch to "All" to see your history.'
        => 'Bạn đã xem hết thông báo. Chuyển sang "Tất cả" để xem lịch sử.',
    'Activity related to your contracts and approvals will appear here.'
        => 'Các hoạt động liên quan đến hợp đồng và phê duyệt của bạn sẽ xuất hiện tại đây.',
    'View all notifications'         => 'Xem tất cả thông báo',
    'Read :date'                     => 'Đã đọc :date',
    'Mark as read'                   => 'Đánh dấu đã đọc',
    'Showing the 100 most recent notifications.' => 'Đang hiển thị 100 thông báo gần nhất.',
    'All notifications marked as read.' => 'Đã đánh dấu tất cả thông báo là đã đọc.',

    // ── Settings ─────────────────────────────────────────────
    'Settings & Administration'      => 'Cài đặt & Quản trị',
    'Manage user accounts and view system information.'
        => 'Quản lý tài khoản người dùng và xem thông tin hệ thống.',
    ':count account pending approval.' => ':count tài khoản đang chờ phê duyệt.',
    ':count accounts pending approval.' => ':count tài khoản đang chờ phê duyệt.',
    'These are partner company contacts registered by staff. Activate them to grant login access.'
        => 'Đây là các liên hệ của công ty đối tác do nhân viên đăng ký. Kích hoạt để cấp quyền đăng nhập.',
    'User Accounts'                  => 'Tài khoản người dùng',
    ':count pending'                 => ':count đang chờ',
    'Staff ID / Partner'             => 'Mã nhân viên / Đối tác',
    'Name / Email'                   => 'Tên / Email',
    'Role'                           => 'Vai trò',
    'Department / Company'           => 'Phòng ban / Công ty',
    'Account Status'                 => 'Trạng thái tài khoản',
    'Last Login'                     => 'Đăng nhập gần nhất',
    'Created'                        => 'Ngày tạo',
    'Pending Approval'               => 'Chờ phê duyệt',
    'Active'                         => 'Đang hoạt động',
    'Inactive'                       => 'Ngừng hoạt động',
    '(you)'                          => '(bạn)',
    'Activate'                       => 'Kích hoạt',
    'Deactivate'                     => 'Vô hiệu hóa',
    'Activate account for :email?'   => 'Kích hoạt tài khoản cho :email?',
    'Reject and deactivate account for :email?' => 'Từ chối và vô hiệu hóa tài khoản cho :email?',
    'Deactivate account for :email?' => 'Vô hiệu hóa tài khoản cho :email?',
    'Account for :email has been activated.' => 'Tài khoản :email đã được kích hoạt.',
    'Account for :email has been deactivated.' => 'Tài khoản :email đã bị vô hiệu hóa.',
    'Pending account for :email has been rejected.' => 'Tài khoản đang chờ :email đã bị từ chối.',
    'System Information'             => 'Thông tin hệ thống',
    'Application'                    => 'Ứng dụng',
    'PHP Version'                    => 'Phiên bản PHP',
    'Database'                       => 'Cơ sở dữ liệu',
    'Schema Tables'                  => 'Bảng dữ liệu',
    '17 tables (vinamilk_clm + ContractProposal)' => '17 bảng (vinamilk_clm + ContractProposal)',
    'Environment'                    => 'Môi trường',
    'Development'                    => 'Phát triển',
    'Production'                     => 'Vận hành',
    'Server Time'                    => 'Giờ máy chủ',

    'Your company account status is <strong>:status</strong>. Some features may be restricted. Contact the Vinamilk team for assistance.'
        => 'Trạng thái tài khoản công ty của bạn là <strong>:status</strong>. Một số tính năng có thể bị hạn chế. Vui lòng liên hệ đội ngũ Vinamilk để được hỗ trợ.',
    '<strong>:feature</strong> feature is being set up. Please check back shortly.'
        => 'Tính năng <strong>:feature</strong> đang được thiết lập. Vui lòng quay lại sau ít phút.',
];

<?php
/**
 * Vietnamese strings for the Contract Requests and Approvals & Reviews modules.
 *
 * Keys are the English source strings used by:
 *   app/Views/requests/index.php
 *   app/Views/requests/create.php
 *   app/Views/approvals/index.php
 *   app/Controllers/RequestController.php
 *   app/Controllers/ApprovalController.php
 *
 * Core chrome, actions and statuses live in app/Languages/vi/core.php.
 */
return [

    // ── Contract Requests: page header / alerts ──────────────
    'Manage contract proposals and workflow requests.'
        => 'Quản lý đề xuất hợp đồng và yêu cầu quy trình.',
    'New Contract Proposal'      => 'Đề xuất hợp đồng mới',
    'Database migration required.' => 'Cần chạy di trú cơ sở dữ liệu.',
    'The Contract Proposals feature needs the <code>ContractProposal</code> table. Please run <code>database/vinamilk_clm_migration_001.sql</code> in phpMyAdmin, then reload this page.'
        => 'Tính năng Đề xuất hợp đồng cần bảng <code>ContractProposal</code>. Vui lòng chạy tệp <code>database/vinamilk_clm_migration_001.sql</code> trong phpMyAdmin, sau đó tải lại trang này.',
    'proposal'                   => 'đề xuất',
    'proposals'                  => 'đề xuất',
    'awaiting Admin review. Partner and Admin reviews run independently and in parallel.'
        => 'đang chờ Quản trị xét duyệt. Đối tác và Quản trị xét duyệt độc lập và song song.',
    'Review now →'               => 'Xét duyệt ngay →',

    // ── Contract Requests: proposal form ─────────────────────
    'Please correct the errors below.' => 'Vui lòng sửa các lỗi bên dưới.',
    'Submit proposal → Partner and Vinamilk Admin review it <em>in parallel</em> → when both approve, the Official Contract is created automatically and digital signing starts. If either requests changes, you will be asked to edit and resubmit.'
        => 'Gửi đề xuất → Đối tác và Quản trị Vinamilk xét duyệt <em>song song</em> → khi cả hai phê duyệt, Hợp đồng chính thức được tạo tự động và bắt đầu ký số. Nếu một bên yêu cầu chỉnh sửa, bạn sẽ được yêu cầu sửa và gửi lại.',
    'Edit & Resubmit Proposal'   => 'Sửa & gửi lại đề xuất',
    'Resubmit as New Version'    => 'Gửi lại thành phiên bản mới',
    'Submit Proposal'            => 'Gửi đề xuất',
    'Version'                    => 'Phiên bản',
    'Revision requested'         => 'Yêu cầu chỉnh sửa',
    'Revision'                   => 'Chỉnh sửa',
    'by'                         => 'bởi',
    'Proposal Title'             => 'Tiêu đề đề xuất',
    'e.g., Supply Agreement for Raw Materials Q1 2027'
        => 'Ví dụ: Thỏa thuận cung cấp nguyên vật liệu Q1 2027',
    'Contract Type'              => 'Loại hợp đồng',
    'Select type…'               => 'Chọn loại…',
    'Department'                 => 'Phòng ban',
    'Select department…'         => 'Chọn phòng ban…',
    'Partner Company'            => 'Công ty đối tác',
    'Select partner company…'    => 'Chọn công ty đối tác…',
    'Only Active companies listed.' => 'Chỉ hiển thị các công ty đang hoạt động.',
    'Register new →'             => 'Đăng ký mới →',
    'Business Purpose'           => 'Mục đích kinh doanh',
    'Describe the purpose and key deliverables…'
        => 'Mô tả mục đích và các kết quả bàn giao chính…',
    'Proposed Start Date'        => 'Ngày bắt đầu dự kiến',
    'Proposed End Date'          => 'Ngày kết thúc dự kiến',
    '(optional)'                 => '(không bắt buộc)',
    'Estimated Value'            => 'Giá trị ước tính',

    // ── Contract Requests: tabs / proposals table ────────────
    'Workflow Requests'          => 'Yêu cầu quy trình',
    'All Statuses'               => 'Tất cả trạng thái',
    'All Types'                  => 'Tất cả loại',
    'Clear'                      => 'Xóa bộ lọc',
    'No matching proposals'      => 'Không có đề xuất phù hợp',
    'No contract proposals yet'  => 'Chưa có đề xuất hợp đồng nào',
    'Submit a proposal to start the approval workflow.'
        => 'Gửi đề xuất để bắt đầu quy trình phê duyệt.',
    'Run the database migration to enable proposals.'
        => 'Chạy di trú cơ sở dữ liệu để bật tính năng đề xuất.',
    'New Proposal'               => 'Đề xuất mới',
    'Code'                       => 'Mã',
    'Title'                      => 'Tiêu đề',
    'Est. Value'                 => 'Giá trị ước tính',
    'By'                         => 'Người tạo',
    'Admin / Partner Review'     => 'Quản trị / Đối tác xét duyệt',
    'Partner'                    => 'Đối tác',
    'Request Revision'           => 'Yêu cầu chỉnh sửa',
    'Edit & Resubmit'            => 'Sửa & gửi lại',
    'Create Official Contract'   => 'Tạo hợp đồng chính thức',
    'Withdraw proposal ":title"?' => 'Rút đề xuất ":title"?',
    'Withdraw'                   => 'Rút',
    'View Contract'              => 'Xem hợp đồng',
    'Signature Progress'         => 'Tiến trình ký',

    // ── Contract Requests: workflow requests table ───────────
    'Search by contract…'        => 'Tìm theo hợp đồng…',
    'record'                     => 'bản ghi',
    'records'                    => 'bản ghi',
    'No workflow requests yet'    => 'Chưa có yêu cầu quy trình nào',
    'Workflow requests are created automatically when contracts enter the review/approval process.'
        => 'Yêu cầu quy trình được tạo tự động khi hợp đồng bước vào quá trình xét duyệt/phê duyệt.',
    'Assigned Side'              => 'Bên xử lý',
    'Requested By'               => 'Người yêu cầu',
    'Showing :from–:to of :total' => 'Hiển thị :from–:to trong :total',
    'Contract'                   => 'Hợp đồng',

    // ── Workflow request enums (display labels only) ─────────
    'request_type.Revision'         => 'Chỉnh sửa',
    'request_type.Supplement'       => 'Bổ sung',
    'request_type.ExternalReview'   => 'Xét duyệt bên ngoài',
    'request_type.InternalApproval' => 'Phê duyệt nội bộ',
    'side.Internal'                 => 'Nội bộ',
    'side.External'                 => 'Bên ngoài',

    // ── Contract Requests: admin review modal ────────────────
    'Review Note'                => 'Ghi chú xét duyệt',
    'Optional note to the staff member…' => 'Ghi chú tùy chọn gửi nhân viên…',
    'A note is required when rejecting.' => 'Bắt buộc nhập ghi chú khi từ chối.',
    'Approve Proposal'           => 'Phê duyệt đề xuất',
    'Reject Proposal'            => 'Từ chối đề xuất',

    // ── Create contract form ─────────────────────────────────
    'Create New Contract'        => 'Tạo hợp đồng mới',
    'Fill in the details. Save as Draft to continue later, or submit directly to begin the legal review workflow.'
        => 'Điền đầy đủ thông tin. Lưu nháp để tiếp tục sau, hoặc gửi trực tiếp để bắt đầu quy trình xét duyệt pháp lý.',
    'Please correct the highlighted errors below.'
        => 'Vui lòng sửa các lỗi được đánh dấu bên dưới.',
    'Save as Draft to finish later. Click <em>Submit for Review</em> to send directly to the legal team — they will review it, then it goes to the Admin for final approval.'
        => 'Lưu nháp để hoàn tất sau. Nhấn <em>Gửi để xét duyệt</em> để gửi trực tiếp đến bộ phận pháp lý — họ sẽ xét duyệt, sau đó chuyển đến Quản trị để phê duyệt cuối cùng.',
    'Contract Information'       => 'Thông tin hợp đồng',
    'Contract Title'             => 'Tiêu đề hợp đồng',
    'e.g., Raw Material Supply Agreement — Q3 2026'
        => 'Ví dụ: Thỏa thuận cung cấp nguyên vật liệu — Q3 2026',
    'Responsible Department'     => 'Phòng ban phụ trách',
    'Contract Owner (Staff)'     => 'Người phụ trách hợp đồng (Nhân viên)',
    'Select owner…'              => 'Chọn người phụ trách…',
    'The Vinamilk staff member accountable for this contract.'
        => 'Nhân viên Vinamilk chịu trách nhiệm cho hợp đồng này.',
    'Counterparty'               => 'Đối tác',
    'Counterparty / Partner Company' => 'Đối tác / Công ty đối tác',
    'Select counterparty…'       => 'Chọn đối tác…',
    'Only approved (Active) counterparties are listed.'
        => 'Chỉ hiển thị các đối tác đã được phê duyệt (đang hoạt động).',
    'Register a new partner company →' => 'Đăng ký công ty đối tác mới →',
    'Contract Terms'             => 'Điều khoản hợp đồng',
    'Start Date'                 => 'Ngày bắt đầu',
    'End Date'                   => 'Ngày kết thúc',
    'Required when submitting; optional for Draft.'
        => 'Bắt buộc khi gửi; không bắt buộc với Bản nháp.',
    'Must be on or after start date.'
        => 'Phải bằng hoặc sau ngày bắt đầu.',
    'Renewal Review Date'        => 'Ngày xem xét gia hạn',
    'Date to begin reviewing for renewal.'
        => 'Ngày bắt đầu xem xét gia hạn hợp đồng.',
    'Contract Value'             => 'Giá trị hợp đồng',
    'Contract Summary / Business Purpose'
        => 'Tóm tắt hợp đồng / Mục đích kinh doanh',
    'Describe the scope, key obligations, and business rationale…'
        => 'Mô tả phạm vi, nghĩa vụ chính và lý do kinh doanh…',
    'Enable automatic renewal alert notifications'
        => 'Bật thông báo nhắc gia hạn tự động',
    'The system will notify the contract owner before the renewal review date.'
        => 'Hệ thống sẽ thông báo cho người phụ trách hợp đồng trước ngày xem xét gia hạn.',
    'Required fields (some only required when submitting)'
        => 'Trường bắt buộc (một số chỉ bắt buộc khi gửi)',
    'Save as Draft'              => 'Lưu nháp',
    'Submit for Review'          => 'Gửi để xét duyệt',

    // ── Approvals & Reviews: page / sections ─────────────────
    'Review and approve contracts, partner companies, and contract proposals.'
        => 'Xét duyệt và phê duyệt hợp đồng, công ty đối tác và đề xuất hợp đồng.',
    'item'                       => 'mục',
    'items'                      => 'mục',
    'awaiting your action.'      => 'đang chờ bạn xử lý.',
    'No items pending your action at this time.'
        => 'Hiện không có mục nào đang chờ bạn xử lý.',
    'Pending Partner Companies'  => 'Công ty đối tác chờ duyệt',
    'Company Name'               => 'Tên công ty',
    'Tax Code'                   => 'Mã số thuế',
    'Proposed By'                => 'Người đề xuất',
    'Rep:'                       => 'Người đại diện:',
    'Approve ":name" and activate their account?'
        => 'Phê duyệt ":name" và kích hoạt tài khoản của họ?',
    'Contract Proposals Awaiting Admin Review'
        => 'Đề xuất hợp đồng chờ Quản trị xét duyệt',
    'Partner Review'             => 'Đối tác xét duyệt',
    'Pending Legal Reviews'      => 'Xét duyệt pháp lý đang chờ',
    'Reviewer'                   => 'Người xét duyệt',
    'Submitted'                  => 'Đã gửi',
    'Complete Review'            => 'Hoàn tất xét duyệt',

    // ── Approvals & Reviews: approval decision ───────────────
    'Approval Decision'          => 'Quyết định phê duyệt',
    'View Full Contract'         => 'Xem toàn bộ hợp đồng',
    'Contract Owner'             => 'Người phụ trách hợp đồng',
    'Decision'                   => 'Quyết định',
    'Reject / Request Revision'  => 'Từ chối / Yêu cầu chỉnh sửa',
    'Comments'                   => 'Nhận xét',
    '(required if rejecting)'    => '(bắt buộc nếu từ chối)',
    'Enter approval notes or revision requirements…'
        => 'Nhập ghi chú phê duyệt hoặc yêu cầu chỉnh sửa…',
    'Submit Decision'            => 'Gửi quyết định',
    'Pending Approval Queue'     => 'Hàng đợi phê duyệt',
    'Level'                      => 'Cấp',
    'Decide'                     => 'Quyết định',
    'No contracts pending your approval.'
        => 'Không có hợp đồng nào đang chờ bạn phê duyệt.',
    'Recent Approval History'    => 'Lịch sử phê duyệt gần đây',
    'Last 20 decisions'          => '20 quyết định gần nhất',
    'Approver'                   => 'Người phê duyệt',
    'My Review History'          => 'Lịch sử xét duyệt của tôi',
    'Reviewed At'                => 'Thời điểm xét duyệt',

    // ── Approvals & Reviews: modals ──────────────────────────
    'Complete Legal Review'      => 'Hoàn tất xét duyệt pháp lý',
    'Approved — forward to Admin for final approval'
        => 'Phê duyệt — chuyển đến Quản trị để phê duyệt cuối cùng',
    'Revision Required — return to staff for corrections'
        => 'Cần chỉnh sửa — trả lại nhân viên để sửa',
    'Rejected'                   => 'Đã từ chối',
    '(required for Revision / Rejection)'
        => '(bắt buộc khi Yêu cầu chỉnh sửa / Từ chối)',
    'Enter review notes or required changes…'
        => 'Nhập ghi chú xét duyệt hoặc các thay đổi cần thiết…',
    'Submit Review'              => 'Gửi kết quả xét duyệt',
    'Reject Partner Company'     => 'Từ chối công ty đối tác',
    'Rejection Reason'           => 'Lý do từ chối',
    'Explain why this partner company is being rejected…'
        => 'Giải thích lý do từ chối công ty đối tác này…',
    'Confirm Rejection'          => 'Xác nhận từ chối',
    'Optional note to the proposing staff member…'
        => 'Ghi chú tùy chọn gửi nhân viên đề xuất…',
    'Please select a review decision.'
        => 'Vui lòng chọn một quyết định xét duyệt.',
    'Company:'                   => 'Công ty:',
    'Proposal:'                  => 'Đề xuất:',
    'Approve Contract Proposal'  => 'Phê duyệt đề xuất hợp đồng',
    'Request Revision on Contract Proposal'
        => 'Yêu cầu chỉnh sửa đề xuất hợp đồng',
    'Reject Contract Proposal'   => 'Từ chối đề xuất hợp đồng',

    // ── RequestController messages ───────────────────────────
    'Security token mismatch. Please refresh and try again.'
        => 'Mã bảo mật không khớp. Vui lòng tải lại trang và thử lại.',
    'The Contract Proposals feature requires a database migration. Please ask your admin to run vinamilk_clm_migration_001.sql in phpMyAdmin.'
        => 'Tính năng Đề xuất hợp đồng cần di trú cơ sở dữ liệu. Vui lòng nhờ quản trị viên chạy tệp vinamilk_clm_migration_001.sql trong phpMyAdmin.',
    'Only staff can create proposals.' => 'Chỉ nhân viên mới có thể tạo đề xuất.',
    'Only a Manager/Admin can submit the Admin decision.'
        => 'Chỉ Quản lý/Quản trị mới có thể đưa ra quyết định của Quản trị.',
    'The decision could not be recorded. Please try again.'
        => 'Không thể ghi nhận quyết định. Vui lòng thử lại.',
    'Your decision was recorded. The request was returned to Staff for revision.'
        => 'Quyết định của bạn đã được ghi nhận. Yêu cầu đã được trả lại nhân viên để chỉnh sửa.',
    'Both parties approved. Official contract :code was created automatically. '
        => 'Cả hai bên đã phê duyệt. Hợp đồng chính thức :code đã được tạo tự động. ',
    'It was signed automatically.' => 'Hợp đồng đã được ký tự động.',
    'Signing status: :status.'   => 'Trạng thái ký: :status.',
    'Signature status: :status.' => 'Trạng thái ký: :status.',
    'pending'                    => 'đang chờ',
    'Admin approval recorded. The request is still awaiting the external decision.'
        => 'Đã ghi nhận phê duyệt của Quản trị. Yêu cầu vẫn đang chờ quyết định của đối tác.',
    'The request could not be withdrawn. Please try again.'
        => 'Không thể rút yêu cầu. Vui lòng thử lại.',
    'The contract request was withdrawn.' => 'Yêu cầu hợp đồng đã được rút.',
    'The request could not be resubmitted. Please try again.'
        => 'Không thể gửi lại yêu cầu. Vui lòng thử lại.',
    'Request resubmitted as version v:version. Both decisions were reset to Pending and the Admins/partner were notified.'
        => 'Yêu cầu đã được gửi lại dưới dạng phiên bản v:version. Cả hai quyết định đã được đặt lại thành Đang chờ và Quản trị/đối tác đã được thông báo.',
    'Contract request not found.' => 'Không tìm thấy yêu cầu hợp đồng.',
    'You are not authorized to create the official contract for this request.'
        => 'Bạn không có quyền tạo hợp đồng chính thức cho yêu cầu này.',
    'The official contract could not be created. Please try again.'
        => 'Không thể tạo hợp đồng chính thức. Vui lòng thử lại.',
    'Official contract :code created. ' => 'Đã tạo hợp đồng chính thức :code. ',
    'Official contract :code already exists. '
        => 'Hợp đồng chính thức :code đã tồn tại. ',
    'Request ":title" (:code) submitted. Admin and the partner were notified and can review it independently.'
        => 'Yêu cầu ":title" (:code) đã được gửi. Quản trị và đối tác đã được thông báo và có thể xét duyệt độc lập.',
    'An error occurred: :error'  => 'Đã xảy ra lỗi: :error',
    'An unexpected error occurred: :error'
        => 'Đã xảy ra lỗi không mong muốn: :error',
    'You do not have permission to create contracts.'
        => 'Bạn không có quyền tạo hợp đồng.',
    'Admins review and approve contracts — contract creation is a Staff function.'
        => 'Quản trị xét duyệt và phê duyệt hợp đồng — tạo hợp đồng là chức năng của Nhân viên.',
    'Selected counterparty is not active.'
        => 'Đối tác được chọn chưa được kích hoạt.',
    'Draft saved. Code: :code'   => 'Đã lưu bản nháp. Mã: :code',
    'Contract submitted for review. Code: :code'
        => 'Đã gửi hợp đồng để xét duyệt. Mã: :code',
    'Could not generate a unique contract code. Please try again.'
        => 'Không thể tạo mã hợp đồng duy nhất. Vui lòng thử lại.',

    // ── ApprovalController messages ──────────────────────────
    'Security token mismatch.'   => 'Mã bảo mật không khớp.',
    'Only admins can approve counterparties.'
        => 'Chỉ quản trị viên mới có thể phê duyệt đối tác.',
    'Counterparty not found or already processed.'
        => 'Không tìm thấy đối tác hoặc đối tác đã được xử lý.',
    'A rejection reason is required.' => 'Bắt buộc nhập lý do từ chối.',
    '":name" approved and contact account activated.'
        => '":name" đã được phê duyệt và tài khoản liên hệ đã được kích hoạt.',
    '":name" rejected.'          => '":name" đã bị từ chối.',
    'An error occurred. Please try again.'
        => 'Đã xảy ra lỗi. Vui lòng thử lại.',
    'Invalid review action.'     => 'Thao tác xét duyệt không hợp lệ.',
    'Comments are required when rejecting or requesting revision.'
        => 'Bắt buộc nhập nhận xét khi từ chối hoặc yêu cầu chỉnh sửa.',
    'Review not found or already processed.'
        => 'Không tìm thấy lượt xét duyệt hoặc đã được xử lý.',
    'You are not the assigned reviewer.'
        => 'Bạn không phải người xét duyệt được chỉ định.',
    'Review completed: :status.' => 'Đã hoàn tất xét duyệt: :status.',
    'Only Managers/Admins can perform approval actions.'
        => 'Chỉ Quản lý/Quản trị mới có thể thực hiện thao tác phê duyệt.',
    'Invalid approval action.'   => 'Thao tác phê duyệt không hợp lệ.',
    'Comments are required when rejecting.'
        => 'Bắt buộc nhập nhận xét khi từ chối.',
    'Approval record not found or already processed.'
        => 'Không tìm thấy bản ghi phê duyệt hoặc đã được xử lý.',
    'Contract has been approved.' => 'Hợp đồng đã được phê duyệt.',
    'Contract has been rejected.' => 'Hợp đồng đã bị từ chối.',

    // ── Contract Request Detail: dual approval ───────────────
    'Contract Request #:id'      => 'Yêu cầu hợp đồng #:id',
    'Requested :date'            => 'Yêu cầu lúc :date',
    'Both conditions are satisfied.'
        => 'Cả hai điều kiện đều đã được đáp ứng.',
    'This request has been converted into the Official Contract'
        => 'Yêu cầu này đã được chuyển thành Hợp đồng chính thức',
    'Both conditions are satisfied — the Official Contract is being finalized.'
        => 'Cả hai điều kiện đều đã được đáp ứng — Hợp đồng chính thức đang được hoàn tất.',
    'This request becomes the Official Contract automatically once both the Legal Review and the Admin/Manager Approval are satisfied, in any order.'
        => 'Yêu cầu này sẽ tự động trở thành Hợp đồng chính thức khi cả Xét duyệt pháp lý và Phê duyệt của Quản lý/Quản trị đều được đáp ứng, theo bất kỳ thứ tự nào.',
    'Legal Review Status'        => 'Trạng thái xét duyệt pháp lý',
    'Admin/Manager Approval Status'
        => 'Trạng thái phê duyệt của Quản lý/Quản trị',
    'Legal review is complete.'  => 'Xét duyệt pháp lý đã hoàn tất.',
    'Legal review returned the request for revision.'
        => 'Xét duyệt pháp lý đã trả yêu cầu về để chỉnh sửa.',
    'The assigned Legal reviewer has not completed this step yet.'
        => 'Người xét duyệt pháp lý được chỉ định chưa hoàn tất bước này.',
    'Approved by management.'    => 'Đã được quản lý phê duyệt.',
    'Management rejected this request.'
        => 'Quản lý đã từ chối yêu cầu này.',
    'Awaiting a decision from a Manager/Admin.'
        => 'Đang chờ Quản lý/Quản trị đưa ra quyết định.',
    'Decided At'                 => 'Thời điểm quyết định',
    'Approve / Reject Request'   => 'Phê duyệt / Từ chối yêu cầu',
    'Request Details'            => 'Chi tiết yêu cầu',
    'Request ID'                 => 'Mã yêu cầu',
    'Request Status'             => 'Trạng thái yêu cầu',
    'Request Type'               => 'Loại yêu cầu',
    'Requested At'               => 'Thời điểm yêu cầu',
    'Response Note'              => 'Ghi chú phản hồi',
    'Official Contract'          => 'Hợp đồng chính thức',
    'Open Contract'              => 'Mở hợp đồng',
    'Open Official Contract'     => 'Mở hợp đồng chính thức',
    'Contract Code'              => 'Mã hợp đồng',
    'Approval Conditions'        => 'Điều kiện phê duyệt',
    'Legal Review'               => 'Xét duyệt pháp lý',
    'Admin/Manager Approval'     => 'Phê duyệt của Quản lý/Quản trị',
    'Converted'                  => 'Đã chuyển đổi',
    'Not yet converted'          => 'Chưa chuyển đổi',
    'Dual approval complete'     => 'Đã hoàn tất phê duyệt kép',
    'Admin / Manager Approval'   => 'Phê duyệt của Quản lý / Quản trị',
    'Approved'                   => 'Phê duyệt',
    'Revision Required'          => 'Cần chỉnh sửa',
    'Please select an approval decision.'
        => 'Vui lòng chọn một quyết định phê duyệt.',
    'No request ID specified.'   => 'Chưa chỉ định mã yêu cầu.',
    'Review completed.'          => 'Đã hoàn tất xét duyệt.',
    'Legal review approved. Awaiting Admin/Manager approval.'
        => 'Xét duyệt pháp lý đã được phê duyệt. Đang chờ Quản lý/Quản trị phê duyệt.',
    'Review completed. Contract :code is now the Official Contract.'
        => 'Đã hoàn tất xét duyệt. Hợp đồng :code hiện là Hợp đồng chính thức.',
    'Contract approved and finalized as the Official Contract: :code.'
        => 'Hợp đồng đã được phê duyệt và hoàn tất thành Hợp đồng chính thức: :code.',
    'Contract has been rejected and returned for revision.'
        => 'Hợp đồng đã bị từ chối và trả về để chỉnh sửa.',
    'Admin/Manager approval recorded. Awaiting legal review.'
        => 'Đã ghi nhận phê duyệt của Quản lý/Quản trị. Đang chờ xét duyệt pháp lý.',
    'Approval recorded.'         => 'Đã ghi nhận phê duyệt.',

    // ── Dual approval service messages ───────────────────────
    'This contract is not awaiting legal review.'
        => 'Hợp đồng này không ở trạng thái chờ xét duyệt pháp lý.',
    'Contract ready for final approval'
        => 'Hợp đồng sẵn sàng để phê duyệt cuối cùng',
    'Contract :code has passed legal review and is awaiting Admin approval.'
        => 'Hợp đồng :code đã qua xét duyệt pháp lý và đang chờ Quản trị phê duyệt.',
    'Closed: legal review was not approved.'
        => 'Đã đóng: xét duyệt pháp lý không được phê duyệt.',
    'Contract revision required' => 'Hợp đồng cần chỉnh sửa',
    'Contract :code: :reason — :comments'
        => 'Hợp đồng :code: :reason — :comments',
    'This contract is not awaiting approval.'
        => 'Hợp đồng này không ở trạng thái chờ phê duyệt.',
    'Contract awaiting legal review'
        => 'Hợp đồng đang chờ xét duyệt pháp lý',
    'Contract :code has been approved by Admin/management. Legal review is still pending.'
        => 'Hợp đồng :code đã được Quản trị/quản lý phê duyệt. Xét duyệt pháp lý vẫn đang chờ.',
    'Admin/Manager approval recorded'
        => 'Đã ghi nhận phê duyệt của Quản lý/Quản trị',
    'Contract :code was approved by management and is awaiting legal review.'
        => 'Hợp đồng :code đã được quản lý phê duyệt và đang chờ xét duyệt pháp lý.',
    'Closed: Admin/Manager approval was rejected.'
        => 'Đã đóng: phê duyệt của Quản lý/Quản trị đã bị từ chối.',
    'Contract :code requires revision: :comments'
        => 'Hợp đồng :code cần chỉnh sửa: :comments',
    'Official contract finalized' => 'Đã hoàn tất hợp đồng chính thức',
    'Contract :code is now the Official Contract. Legal review and Admin/Manager approval are complete.'
        => 'Hợp đồng :code hiện là Hợp đồng chính thức. Xét duyệt pháp lý và phê duyệt của Quản lý/Quản trị đã hoàn tất.',

    // ── Proposal detail page ─────────────────────────────────
    'Contract Request :code'     => 'Yêu cầu hợp đồng :code',
    'Submitted :date'            => 'Gửi lúc :date',
    'Partner Portal'             => 'Cổng đối tác',
    'Open'                       => 'Mở',
    'External'                   => 'Bên ngoài',
    'Signing'                    => 'Ký số',
    'Both parties approved.'     => 'Cả hai bên đã phê duyệt.',
    'The Official Contract has been created.'
        => 'Hợp đồng chính thức đã được tạo.',
    'Returned for revision'      => 'Đã trả về để chỉnh sửa',
    'Both approvals are recorded. The Official Contract is being created.'
        => 'Đã ghi nhận cả hai phê duyệt. Hợp đồng chính thức đang được tạo.',
    'This request was withdrawn by the requesting side.'
        => 'Yêu cầu này đã được bên đề xuất rút lại.',
    'Request Code'               => 'Mã yêu cầu',
    'Created At'                 => 'Tạo lúc',
    'Last Updated'               => 'Cập nhật lần cuối',
    'Legal Representative'       => 'Người đại diện pháp luật',
    'Counterparty Email'         => 'Email đối tác',
    'Counterparty Phone'         => 'Số điện thoại đối tác',
    'Counterparty Address'       => 'Địa chỉ đối tác',
    'Duration'                   => 'Thời hạn',
    'Summary / Scope of Work'    => 'Tóm tắt / Phạm vi công việc',
    'No summary provided.'       => 'Chưa có tóm tắt.',
    'Official Contract Document' => 'Tài liệu hợp đồng chính thức',
    'Preview Contract PDF'       => 'Xem trước PDF hợp đồng',
    'Download Contract PDF'      => 'Tải PDF hợp đồng',
    'Preview Draft'              => 'Xem trước bản nháp',
    'Download Draft'             => 'Tải bản nháp',
    'The Official Contract document is created automatically after both Admin and External approve this request. No contract file is attached to this request yet — the complete request information above is what both parties review.'
        => 'Tài liệu Hợp đồng chính thức được tạo tự động sau khi cả Quản trị và Đối tác phê duyệt yêu cầu này. Chưa có tệp hợp đồng nào được đính kèm — toàn bộ thông tin yêu cầu ở trên là nội dung cả hai bên xem xét.',
    'The contract document becomes available to your company after it is finalized.'
        => 'Tài liệu hợp đồng sẽ hiển thị cho công ty bạn sau khi được hoàn tất.',
    'The structured contract document has not been generated for this contract yet. Attached files, if any, are listed below.'
        => 'Tài liệu hợp đồng có cấu trúc chưa được tạo cho hợp đồng này. Các tệp đính kèm (nếu có) được liệt kê bên dưới.',
    'No document file is attached to the Official Contract yet.'
        => 'Chưa có tệp tài liệu nào được đính kèm vào Hợp đồng chính thức.',
    'No document file is attached to this contract yet.'
        => 'Chưa có tệp tài liệu nào được đính kèm vào hợp đồng này.',
    'Attached Documents'         => 'Tài liệu đính kèm',
    'File unavailable'           => 'Tệp không khả dụng',
    'files'                      => 'tệp',
    'file'                       => 'tệp',
    'day'                        => 'ngày',
    'days'                       => 'ngày',
    'Review History'             => 'Lịch sử xét duyệt',
    'Request submitted'          => 'Đã gửi yêu cầu',
    'Request resubmitted'        => 'Đã gửi lại yêu cầu',
    'Admin approved'             => 'Quản trị đã phê duyệt',
    'Admin rejected'             => 'Quản trị đã từ chối',
    'Admin requested revision'   => 'Quản trị yêu cầu chỉnh sửa',
    'Partner approved'           => 'Đối tác đã phê duyệt',
    'Partner rejected'           => 'Đối tác đã từ chối',
    'Partner requested revision' => 'Đối tác yêu cầu chỉnh sửa',
    'Official contract created'  => 'Đã tạo hợp đồng chính thức',
    'Signing initiated'          => 'Đã khởi tạo ký số',
    'Independent Reviews'        => 'Xét duyệt độc lập',
    'Admin and External review this request independently. Both approvals are required before the Official Contract is created.'
        => 'Quản trị và Đối tác xét duyệt yêu cầu này độc lập. Cần cả hai phê duyệt trước khi Hợp đồng chính thức được tạo.',
    'Admin Review'               => 'Xét duyệt của Quản trị',
    'External Review'            => 'Xét duyệt của Đối tác',
    'Not reviewed yet'           => 'Chưa xét duyệt',
    'Not yet created'            => 'Chưa tạo',
    'Your Action'                => 'Thao tác của bạn',
    'Review the full request above, then record the Admin decision.'
        => 'Xem toàn bộ yêu cầu bên trên, sau đó ghi nhận quyết định của Quản trị.',
    "Review the full request above, then record your company's decision."
        => 'Xem toàn bộ yêu cầu bên trên, sau đó ghi nhận quyết định của công ty bạn.',
    'Request Modification'       => 'Yêu cầu chỉnh sửa',
    'Review the feedback, update the request, and resubmit. Both reviewers will review the new version.'
        => 'Xem phản hồi, cập nhật yêu cầu và gửi lại. Cả hai bên xét duyệt sẽ xem phiên bản mới.',
    'You withdrew this request. No further action is required.'
        => 'Bạn đã rút yêu cầu này. Không cần thực hiện thêm thao tác nào.',
    'No decision is available to you right now. Your side has already responded or the other party is still reviewing.'
        => 'Hiện tại bạn không có quyết định nào cần thực hiện. Bên bạn đã phản hồi hoặc bên kia vẫn đang xét duyệt.',
    'No further action is required from your side.'
        => 'Bên bạn không cần thực hiện thêm thao tác nào.',
    'Record Decision'            => 'Ghi nhận quyết định',
    'Approve — accept the request as submitted'
        => 'Phê duyệt — chấp nhận yêu cầu như đã gửi',
    'Request Modification — return to Staff with feedback'
        => 'Yêu cầu chỉnh sửa — trả về cho Nhân viên kèm phản hồi',
    'Reject — decline the request'
        => 'Từ chối — bác bỏ yêu cầu',
    'Comment / Feedback'         => 'Nhận xét / Phản hồi',
    'Explain your decision, or list the clauses that must be changed…'
        => 'Giải thích quyết định của bạn, hoặc liệt kê các điều khoản cần thay đổi…',
    'A comment is required when requesting modification or rejecting.'
        => 'Bắt buộc nhập nhận xét khi yêu cầu chỉnh sửa hoặc từ chối.',
    'Submit Decision'            => 'Gửi quyết định',
    'Reject this request? This cannot be undone.'
        => 'Từ chối yêu cầu này? Không thể hoàn tác.',
    'Full details'               => 'Chi tiết đầy đủ',
    'Both parties approved. Official contract :code was created automatically. Signing status: :status.'
        => 'Cả hai bên đã phê duyệt. Hợp đồng chính thức :code đã được tạo tự động. Trạng thái ký: :status.',
    "Your approval was recorded. The request is still awaiting the other party's decision."
        => 'Đã ghi nhận phê duyệt của bạn. Yêu cầu vẫn đang chờ quyết định của bên kia.',

    // ── Workflow request detail additions ────────────────────
    'This workflow request is linked to contract'
        => 'Yêu cầu quy trình này liên kết với hợp đồng',
    'Read the contract details and attached documents below before recording a decision.'
        => 'Hãy đọc chi tiết hợp đồng và tài liệu đính kèm bên dưới trước khi đưa ra quyết định.',
];

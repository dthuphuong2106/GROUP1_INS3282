<?php
/**
 * Vietnamese strings for the dashboard module
 * (internal staff/admin dashboard + external partner dashboard).
 *
 * Keys are the English source strings; 'Revision' is an explicit non-English
 * key used for the status-distribution chart label (there is no status.Revision).
 * Core keys (status.*, role.*, common actions) are reused and not redefined here.
 */
return [

    // ── Internal dashboard ───────────────────────────────────
    'Welcome back, :name'                        => 'Chào mừng trở lại, :name',
    'New Contract'                               => 'Hợp đồng mới',
    'Review & Approve'                           => 'Xem xét & Phê duyệt',
    'Total Contracts'                            => 'Tổng số hợp đồng',
    ':count signed / active'                     => ':count đã ký / có hiệu lực',
    'Awaiting Action'                            => 'Chờ xử lý',
    ':count pending signature'                   => ':count chữ ký đang chờ',
    ':count pending signatures'                  => ':count chữ ký đang chờ',
    ':count closed'                              => ':count hợp đồng đã đóng',
    'Expiring in 30 Days'                        => 'Sắp hết hạn trong 30 ngày',
    ':count revision requested'                  => ':count yêu cầu chỉnh sửa',

    'Contract Status Distribution'               => 'Phân bố trạng thái hợp đồng',
    'All contracts by current status'            => 'Tất cả hợp đồng theo trạng thái hiện tại',
    'No contract data yet.'                      => 'Chưa có dữ liệu hợp đồng.',
    'total'                                      => 'tổng',
    'Contracts by Type'                          => 'Hợp đồng theo loại',
    'Distribution across contract categories'    => 'Phân bố theo danh mục hợp đồng',
    'Contract Activity'                          => 'Hoạt động hợp đồng',
    'Contracts created per month (last 12 months)' => 'Hợp đồng được tạo theo tháng (12 tháng gần nhất)',
    'No monthly data available.'                 => 'Chưa có dữ liệu theo tháng.',
    'Recent Activity'                            => 'Hoạt động gần đây',
    'No activity recorded yet.'                  => 'Chưa ghi nhận hoạt động nào.',
    'System'                                     => 'Hệ thống',

    'Recent Contracts'                           => 'Hợp đồng gần đây',
    'View all'                                   => 'Xem tất cả',
    'No contracts yet'                           => 'Chưa có hợp đồng',
    'Create a new contract to get started.'      => 'Tạo hợp đồng mới để bắt đầu.',
    'Code'                                       => 'Mã',
    'Title'                                      => 'Tiêu đề',
    'Counterparty'                               => 'Đối tác',
    'End Date'                                   => 'Ngày kết thúc',

    // ── External / partner dashboard ─────────────────────────
    'Partner Portal'                             => 'Cổng đối tác',
    'Review :count Pending Proposal'             => 'Xem xét :count đề xuất đang chờ',
    'Review :count Pending Proposals'            => 'Xem xét :count đề xuất đang chờ',
    'View Portal'                                => 'Xem cổng đối tác',
    'Awaiting Your Review'                       => 'Chờ bạn xem xét',
    'Contract proposals'                         => 'Đề xuất hợp đồng',
    ':count in effect'                           => ':count đang có hiệu lực',
    'Active / Signed Contracts'                  => 'Hợp đồng có hiệu lực / đã ký',
    'with Vinamilk'                              => 'với Vinamilk',
    'Approved Proposals'                         => 'Đề xuất đã phê duyệt',
    'All time'                                   => 'Từ trước đến nay',
    'Proposals Awaiting Your Review'             => 'Đề xuất chờ bạn xem xét',
    ':count pending'                             => ':count đang chờ',
    'No proposals awaiting your review.'         => 'Không có đề xuất nào chờ bạn xem xét.',
    'View all proposals →'                       => 'Xem tất cả đề xuất →',
    'Submitted by :name'                         => 'Gửi bởi :name',
    'Review'                                     => 'Xem xét',
    'Recent Notifications'                       => 'Thông báo gần đây',
    'No notifications yet.'                      => 'Chưa có thông báo nào.',
    'New'                                        => 'Mới',
    'Our Contracts with Vinamilk'                => 'Hợp đồng của chúng tôi với Vinamilk',
    'Contracts between your company and Vinamilk will appear here once created.'
                                                 => 'Hợp đồng giữa công ty bạn và Vinamilk sẽ xuất hiện tại đây sau khi được tạo.',
    ':days day left'                             => 'Còn :days ngày',
    ':days days left'                            => 'Còn :days ngày',

    // ── Chart-only label (no core status key) ────────────────
    'Revision'                                   => 'Chỉnh sửa',
];

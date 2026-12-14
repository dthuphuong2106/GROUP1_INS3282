-- TiDB Cloud / vinamilk_clm. Demo drafts only. Existing records remain unchanged.
INSERT INTO vinamilk_clm.Contract
(ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID, OwnerStaffID,
 Summary, ContractValue, Currency, StartDate, EndDate, RenewalReviewDate, AutoRenewalAlert, Status)
SELECT d.code, d.title, d.kind, d.dept, cp.CounterpartyID, s.StaffID,
       d.scope_text, d.amount, 'VND', d.starts, d.ends, d.review_on, 1, 'Draft'
FROM (
 SELECT 'DEMO-2027-001' AS code, 'Vận chuyển sữa chua tuyến Bình Dương – Cần Thơ' AS title,
 4 AS kind, 3 AS dept, 'VNM-EXT-001' AS partner,
 'Giao 12 chuyến mỗi tuần bằng xe lạnh. Bàn giao nhật ký nhiệt độ và xác nhận giao hàng theo từng chuyến.' AS scope_text,
 3240000000 AS amount, '2027-01-01' AS starts, '2027-12-31' AS ends, '2027-11-01' AS review_on
 UNION ALL SELECT 'DEMO-2027-002','Cung ứng bột cacao cho dòng sữa tiệt trùng',1,2,'VNM-EXT-002',
 'Cung cấp 18 tấn mỗi quý. Mỗi lô đi kèm phiếu kiểm nghiệm và hồ sơ truy xuất nguồn gốc.',2160000000,'2027-01-15','2028-01-14','2027-11-15'
 UNION ALL SELECT 'DEMO-2027-003','Phân phối sữa hạt tại miền Tây',2,3,'VNM-EXT-003',
 'Phân phối tại 120 điểm bán. Đối soát doanh thu hàng tháng và đổi hàng lỗi trong 7 ngày.',9600000000,'2027-02-01','2028-01-31','2027-12-02'
 UNION ALL SELECT 'DEMO-2027-004','Bảo trì hệ thống quản lý kho',3,2,'VNM-EXT-004',
 'Kiểm tra thiết bị quét mã hàng tháng và phản hồi sự cố nghiêm trọng trong 2 giờ.',480000000,'2027-01-01','2027-06-30','2027-05-01'
 UNION ALL SELECT 'DEMO-2027-005','Cung cấp hộp giấy 180 ml',1,2,'VNM-EXT-009',
 'Giao 2 triệu hộp mỗi tháng. Nghiệm thu theo độ kín, độ bền và mẫu in đã duyệt.',14400000000,'2027-03-01','2028-02-29','2027-12-31'
 UNION ALL SELECT 'DEMO-2027-006','Bảo dưỡng hệ thống điện mặt trời nhà máy',3,2,'VNM-EXT-010',
 'Vệ sinh tấm pin mỗi quý, kiểm tra bộ biến tần và báo cáo sản lượng điện từng tháng.',720000000,'2027-04-01','2028-03-31','2028-01-31'
 UNION ALL SELECT 'DEMO-2027-007','Kiểm nghiệm vi sinh sữa thanh trùng',3,2,'VNM-EXT-011',
 'Phân tích 80 mẫu mỗi tháng. Trả kết quả trong 5 ngày làm việc và thông báo ngay khi phát hiện chỉ tiêu vượt ngưỡng.',384000000,'2027-01-10','2027-07-09','2027-05-10'
 UNION ALL SELECT 'DEMO-2027-008','Thu mua sữa tươi nguyên liệu tại Mộc Châu',1,2,'VNM-EXT-012',
 'Tiếp nhận 5.000 lít mỗi ngày. Kiểm tra nhiệt độ, hàm lượng chất béo và dư lượng kháng sinh trước khi nhập kho.',23725000000,'2027-01-01','2027-12-31','2027-11-01'
 UNION ALL SELECT 'DEMO-2027-009','Cung cấp thùng carton chịu ẩm',1,2,'VNM-EXT-013',
 'Giao 60.000 thùng mỗi tháng theo hai đợt. Đổi thùng không đạt độ chịu nén trong 48 giờ.',4320000000,'2027-02-01','2027-07-31','2027-06-01'
 UNION ALL SELECT 'DEMO-2027-010','Điều phối xe tải cao điểm Tết',4,3,'VNM-EXT-001',
 'Bổ sung 15 xe tải cho các tuyến miền Nam. Đối soát chi phí từng tuần theo số chuyến thực tế.',1350000000,'2027-01-01','2027-02-28','2027-01-29'
 UNION ALL SELECT 'DEMO-2027-011','Hỗ trợ truy xuất nguồn gốc bằng mã QR',3,2,'VNM-EXT-004',
 'Tích hợp thông tin lô hàng với hệ thống kho. Nghiệm thu sau khi chạy thử trên ba dây chuyền đóng gói.',890000000,'2027-03-15','2027-09-14','2027-07-16'
 UNION ALL SELECT 'DEMO-2027-012','Phân phối sữa học đường tại Cần Thơ',2,3,'VNM-EXT-003',
 'Giao sữa cho 35 trường theo lịch học. Báo cáo tồn kho theo tuần và thu hồi sản phẩm lỗi theo mã lô.',6750000000,'2027-08-01','2028-05-31','2028-04-01'
) d
JOIN vinamilk_clm.Counterparty cp ON cp.CounterpartyCode = CONVERT(d.partner USING utf8mb4) COLLATE utf8mb4_unicode_ci AND cp.ApprovalStatus='Active'
JOIN vinamilk_clm.Staff s ON s.StaffID='VNM-104'
JOIN vinamilk_clm.ContractType ct ON ct.ContractTypeID=d.kind AND ct.IsActive=1
JOIN vinamilk_clm.Department dep ON dep.DepartmentID=d.dept
WHERE NOT EXISTS (SELECT 1 FROM vinamilk_clm.Contract c WHERE c.ContractCode = CONVERT(d.code USING utf8mb4) COLLATE utf8mb4_unicode_ci);

-- TiDB Cloud / vinamilk_clm. Demo drafts only. Existing records remain unchanged.
INSERT INTO vinamilk_clm.Contract
(ContractCode, ContractTitle, ContractTypeID, DepartmentID, CounterpartyID, OwnerStaffID,
 Summary, ContractValue, Currency, StartDate, EndDate, RenewalReviewDate, AutoRenewalAlert, Status)
SELECT d.code, d.title, d.kind, d.dept, cp.CounterpartyID, s.StaffID,
       d.scope_text, d.amount, 'VND', d.starts, d.ends, d.review_on, 1, 'Draft'
FROM (
 SELECT 'DEMO-2027-013' AS code, 'Vận chuyển sữa tươi tuyến Long An – TP.HCM' AS title, 4 AS kind, 3 AS dept, 'VNM-EXT-001' AS partner, 'Bố trí 8 xe lạnh mỗi ngày, duy trì 2–6°C và lưu nhật ký nhiệt độ. Từ chối lô mất niêm phong. Đối soát cuối tháng, thanh toán sau 20 ngày.' AS scope_text, 4680000000 AS amount, '2027-01-01' AS starts, '2027-07-31' AS ends, '2027-06-01' AS review_on
 UNION ALL
 SELECT 'DEMO-2027-014', 'Cung cấp đường tinh luyện cho nhà máy Bình Dương', 1, 2, 'VNM-EXT-002', 'Giao 40 tấn mỗi tháng, độ tinh khiết từ 99,8%. Bên bán thay lô không đạt trong 72 giờ. Thanh toán 90% sau nghiệm thu, phần còn lại sau 15 ngày.', 8160000000, '2027-02-01', '2027-08-31', '2027-07-01'
 UNION ALL
 SELECT 'DEMO-2027-015', 'Phân phối sữa chua uống tại An Giang', 2, 3, 'VNM-EXT-003', 'Cung cấp cho 85 cửa hàng. Nhà phân phối báo tồn kho thứ Hai hằng tuần, duy trì chuỗi lạnh và thanh toán trong 30 ngày. Chưa thống nhất mức chiết khấu.', 5780000000, '2027-03-01', '2027-09-30', '2027-08-01'
 UNION ALL
 SELECT 'DEMO-2027-016', 'Bảo trì máy chủ và phục hồi dữ liệu kho', 3, 2, 'VNM-EXT-004', 'Sao lưu mỗi đêm và thử khôi phục hàng quý. Khắc phục sự cố trong 4 giờ, báo cáo trong 24 giờ. Cấm chuyển dữ liệu cho bên thứ ba. Thanh toán hàng quý sau nghiệm thu.', 960000000, '2027-04-01', '2027-10-31', '2027-09-01'
 UNION ALL
 SELECT 'DEMO-2027-017', 'Mua nắp hộp sữa tái chế được', 1, 2, 'VNM-EXT-009', 'Giao 500.000 nắp mỗi tháng kèm chứng nhận tiếp xúc thực phẩm. Lấy mẫu kiểm tra độ kín trước khi nhập kho. Thanh toán 30 ngày sau khi nhận đủ chứng từ.', 1560000000, '2027-05-01', '2027-11-30', '2027-10-01'
 UNION ALL
 SELECT 'DEMO-2027-018', 'Kiểm toán năng lượng dây chuyền thanh trùng', 3, 2, 'VNM-EXT-010', 'Đo mức tiêu thụ tại ba nhà máy. Bàn giao báo cáo và dữ liệu đo trước ngày 30/09/2027. Tạm ứng 20%, phần còn lại trả sau khi nghiệm thu.', 650000000, '2027-06-01', '2027-12-31', '2027-11-01'
 UNION ALL
 SELECT 'DEMO-2027-019', 'Kiểm nghiệm dư lượng kháng sinh trong sữa', 3, 2, 'VNM-EXT-011', 'Kiểm nghiệm 120 mẫu mỗi tháng. Cảnh báo trong 2 giờ nếu vượt ngưỡng. Lưu mẫu đối chứng 14 ngày và bảo mật kết quả. Đối soát theo số mẫu thực tế.', 864000000, '2027-01-01', '2027-07-31', '2027-06-01'
 UNION ALL
 SELECT 'DEMO-2027-020', 'Thu mua sữa tươi theo hàm lượng chất béo', 1, 2, 'VNM-EXT-012', 'Nhận 3.500 lít mỗi ngày tại trạm thu mua. Yêu cầu chất béo tối thiểu 3,5%. Hai bên kiểm tra mẫu trước khi bơm vào bồn. Thanh toán hai lần mỗi tháng.', 16608000000, '2027-02-01', '2027-08-31', '2027-07-01'
 UNION ALL
 SELECT 'DEMO-2027-021', 'Cung cấp khay carton trưng bày tại siêu thị', 1, 2, 'VNM-EXT-013', 'Giao 25.000 khay mỗi tháng tại kho trung tâm. Đổi hàng sai màu trong 5 ngày. Thanh toán theo số khay đạt chuẩn. Chưa quy định trách nhiệm khi giao chậm.', 1320000000, '2027-03-01', '2027-09-30', '2027-08-01'
 UNION ALL
 SELECT 'DEMO-2027-022', 'Giao hàng lạnh cho hệ thống siêu thị Đà Nẵng', 4, 3, 'VNM-EXT-001', 'Cam kết giao đúng giờ từ 98% số đơn. Bàn giao biên bản điện tử trong ngày. Đơn giao lỗi được vận chuyển lại miễn phí. Thanh toán sau 15 ngày đối soát.', 3720000000, '2027-04-01', '2027-10-31', '2027-09-01'
 UNION ALL
 SELECT 'DEMO-2027-023', 'Triển khai cảm biến giám sát kho lạnh', 3, 2, 'VNM-EXT-004', 'Lắp đặt 80 cảm biến và đào tạo 15 nhân viên. Cảnh báo khi nhiệt độ vượt giới hạn trên 5 phút. Nghiệm thu sau 30 ngày chạy thử, bảo hành 18 tháng.', 1280000000, '2027-05-01', '2027-11-30', '2027-10-01'
 UNION ALL
 SELECT 'DEMO-2027-024', 'Phân phối sữa dinh dưỡng cho người cao tuổi', 2, 3, 'VNM-EXT-003', 'Phân phối tại 65 điểm bán. Kiểm kê hàng cận hạn mỗi tháng và thu hồi trong 24 giờ khi có thông báo. Thanh toán trong 21 ngày. Hai bên báo trước 45 ngày khi chấm dứt.', 7150000000, '2027-06-01', '2027-12-31', '2027-11-01'
) d
JOIN vinamilk_clm.Counterparty cp ON cp.CounterpartyCode = CONVERT(d.partner USING utf8mb4) COLLATE utf8mb4_unicode_ci AND cp.ApprovalStatus='Active'
JOIN vinamilk_clm.Staff s ON s.StaffID='VNM-104'
JOIN vinamilk_clm.ContractType ct ON ct.ContractTypeID=d.kind AND ct.IsActive=1
JOIN vinamilk_clm.Department dep ON dep.DepartmentID=d.dept
WHERE NOT EXISTS (SELECT 1 FROM vinamilk_clm.Contract c WHERE c.ContractCode = CONVERT(d.code USING utf8mb4) COLLATE utf8mb4_unicode_ci);

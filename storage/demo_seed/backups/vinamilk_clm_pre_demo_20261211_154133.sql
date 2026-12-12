/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: vinamilk_clm
-- ------------------------------------------------------
-- Server version	10.11.19-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `AccountID` int(11) NOT NULL AUTO_INCREMENT,
  `RoleID` int(11) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `PreferredLanguage` varchar(2) NOT NULL DEFAULT 'en',
  `LastLoginAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`AccountID`),
  UNIQUE KEY `uq_account_email` (`Email`),
  KEY `fk_account_role` (`RoleID`),
  CONSTRAINT `fk_account_role` FOREIGN KEY (`RoleID`) REFERENCES `role` (`RoleID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_account_status` CHECK (`Status` in ('Pending','Active','Inactive'))
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES
(1,1,'khoavd@vinamilk.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','vi','2026-12-11 20:52:40','2025-01-02 09:00:00'),
(2,2,'maitt@vinamilk.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','vi','2026-12-11 20:53:48','2025-01-02 09:00:00'),
(3,2,'binh@vinamilk.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-10-05 08:30:00','2025-02-10 09:00:00'),
(4,2,'anh@vinamilk.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-12-11 18:35:28','2025-02-10 09:00:00'),
(5,2,'nam@vinamilk.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Inactive','en','2026-09-20 17:00:00','2025-03-05 09:00:00'),
(6,3,'an.nguyen@abclogistics.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','vi','2026-12-11 20:53:18','2025-11-11 14:00:00'),
(7,3,'phat.lm@minhphat-dairy.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-10-02 14:20:00','2025-12-02 09:00:00'),
(8,3,'hong.vo@anphu-dist.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-12-11 20:55:35','2025-10-16 10:00:00'),
(9,3,'kiet.dang@techsolutions.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-10-03 11:40:00','2026-05-16 09:30:00'),
(10,3,'dung.dq@tancang-coldchain.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Pending','en',NULL,'2026-10-04 15:30:00'),
(11,3,'linh.pham@asiabiopack.com.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Pending','en',NULL,'2026-10-05 08:00:00'),
(12,3,'hai.vn@namhaitrans.vn','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Inactive','en',NULL,'2026-09-25 11:00:00'),
(13,3,'hoaiann220@gmail.com','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en',NULL,'2026-10-05 11:25:00'),
(14,3,'thanh.ha@tetrapak-indochina.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-10-01 10:00:00','2026-06-02 11:00:00'),
(15,3,'minh.tuan@greentech-energy.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-09-30 09:30:00','2026-04-21 09:00:00'),
(16,3,'lab.contract@eurofins-hdlab.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-08-01 15:00:00','2025-06-21 10:00:00'),
(17,3,'quan.le@mocchau-agri.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-10-04 17:00:00','2026-03-16 14:00:00'),
(18,3,'phuong.tran@binhduong-packaging.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-01-15 10:00:00','2024-01-11 10:00:00');
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_chat_conversation`
--

DROP TABLE IF EXISTS `ai_chat_conversation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_chat_conversation` (
  `ConversationID` int(11) NOT NULL AUTO_INCREMENT,
  `AccountID` int(11) NOT NULL,
  `Title` varchar(200) NOT NULL DEFAULT 'New Conversation',
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ConversationID`),
  KEY `idx_ai_chat_conversation_account` (`AccountID`,`UpdatedAt`),
  KEY `idx_ai_chat_conversation_active` (`AccountID`,`IsActive`),
  CONSTRAINT `fk_ai_chat_conversation_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_chat_conversation`
--

LOCK TABLES `ai_chat_conversation` WRITE;
/*!40000 ALTER TABLE `ai_chat_conversation` DISABLE KEYS */;
INSERT INTO `ai_chat_conversation` VALUES
(1,2,'Trò chuyện AI Vinamilk','2026-12-11 18:58:45','2026-12-11 18:58:45',1),
(2,2,'Trò chuyện AI Vinamilk','2026-12-11 19:22:04','2026-12-11 19:22:04',1),
(3,2,'Trò chuyện AI Vinamilk','2026-12-11 19:27:38','2026-12-11 19:27:38',1),
(4,2,'Trò chuyện AI Vinamilk','2026-12-11 19:28:15','2026-12-11 19:28:15',1),
(5,2,'Trò chuyện AI Vinamilk','2026-12-11 19:28:52','2026-12-11 19:28:52',1),
(6,2,'Trò chuyện AI Vinamilk','2026-12-11 19:49:43','2026-12-11 19:49:43',1),
(7,2,'Trò chuyện AI Vinamilk','2026-12-11 20:02:10','2026-12-11 20:02:10',1);
/*!40000 ALTER TABLE `ai_chat_conversation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_chat_message`
--

DROP TABLE IF EXISTS `ai_chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_chat_message` (
  `MessageID` int(11) NOT NULL AUTO_INCREMENT,
  `ConversationID` int(11) NOT NULL,
  `SenderType` enum('user','assistant') NOT NULL,
  `Content` text NOT NULL,
  `RoleContext` varchar(50) DEFAULT NULL,
  `Metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`Metadata`)),
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`MessageID`),
  KEY `idx_ai_chat_message_conversation` (`ConversationID`,`CreatedAt`),
  KEY `idx_ai_chat_message_sender` (`ConversationID`,`SenderType`),
  CONSTRAINT `fk_ai_chat_message_conversation` FOREIGN KEY (`ConversationID`) REFERENCES `ai_chat_conversation` (`ConversationID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_chat_message`
--

LOCK TABLES `ai_chat_message` WRITE;
/*!40000 ALTER TABLE `ai_chat_message` DISABLE KEYS */;
INSERT INTO `ai_chat_message` VALUES
(1,1,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 18:58:45'),
(2,2,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 19:22:04'),
(3,3,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 19:27:38'),
(4,4,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 19:28:15'),
(5,5,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 19:28:52'),
(6,6,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 19:49:43'),
(7,7,'assistant','Xin chào Trần Thị Mai! Tôi là Trợ lý AI Vinamilk CLM của bạn từ phòng Procurement. Tôi có thể giúp bạn tạo Đề xuất hợp đồng, hiểu rõ trạng thái hợp đồng, kiểm tra tài liệu, hoặc trả lời các câu hỏi tham khảo pháp lý bằng tiếng Việt hoặc tiếng Anh. Bạn cần hỗ trợ điều gì?','staff',NULL,'2026-12-11 20:02:10');
/*!40000 ALTER TABLE `ai_chat_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_contract_summary`
--

DROP TABLE IF EXISTS `ai_contract_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_contract_summary` (
  `SummaryID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `AccountID` int(11) NOT NULL,
  `DocumentID` int(11) DEFAULT NULL,
  `VersionID` int(11) DEFAULT NULL,
  `SummaryType` varchar(50) NOT NULL DEFAULT 'full',
  `Content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`Content`)),
  `ModelUsed` varchar(50) DEFAULT NULL,
  `TokensUsed` int(11) DEFAULT NULL,
  `ProcessingTime` float DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`SummaryID`),
  KEY `fk_ai_contract_summary_version` (`VersionID`),
  KEY `idx_ai_contract_summary_contract` (`ContractID`,`CreatedAt`),
  KEY `idx_ai_contract_summary_account` (`AccountID`,`CreatedAt`),
  KEY `idx_ai_contract_summary_document` (`DocumentID`),
  KEY `idx_ai_contract_summary_lookup` (`ContractID`,`VersionID`,`SummaryType`,`CreatedAt`),
  CONSTRAINT `fk_ai_contract_summary_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ai_contract_summary_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ai_contract_summary_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_ai_contract_summary_version` FOREIGN KEY (`VersionID`) REFERENCES `contractversion` (`VersionID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_contract_summary`
--

LOCK TABLES `ai_contract_summary` WRITE;
/*!40000 ALTER TABLE `ai_contract_summary` DISABLE KEYS */;
INSERT INTO `ai_contract_summary` VALUES
(1,30,6,34,39,'summary','{\"partner_name\":\"ABC Logistics Co., Ltd.\",\"contract_type\":\"HĐ Khách hàng\",\"start_date\":\"11 Dec 2026\",\"end_date\":\"11 Dec 2027\",\"contract_value\":\"1,000,000 ₫\",\"parties\":{\"first_party\":\"Vinamilk (Bên thuê dịch vụ\\/Bên mua)\",\"second_party\":\"ABC Logistics Co., Ltd. (Bên cung cấp dịch vụ\\/Bên bán)\",\"representatives\":\"Nguyễn Văn An - Người đại diện theo pháp luật (Bên B); Người đại diện Vinamilk chưa cấu hình (Bên A)\"},\"contract_scope\":\"Xác lập việc Bên B phân phối, mua hàng của Bên A nhằm bán lại cho các nhà phân phối, đại lý trong phạm vi lãnh thổ và kênh phân phối được hai Bên thống nhất.\",\"key_terms\":[\"Tổng giá trị hợp đồng: 1,000,000 ₫ (loại tiền: VND)\",\"Không bán phá giá hoặc tiêu thụ ngoài kênh phân phối đã thống nhất\",\"Bảo mật thông tin của nhau trong quá trình thực hiện và tiếp tục có hiệu lực sau khi hợp đồng chấm dứt\",\"Trừ trường hợp do lỗi cố ý hoặc vi phạm nghĩa vụ bảo mật, tổng trách nhiệm bồi thường của mỗi Bên không vượt quá giá trị hợp đồng\",\"Mọi tranh chấp giải quyết thông qua thương lượng, hòa giải; nếu không thành trong 30 ngày sẽ đưa ra cơ quan có thẩm quyền theo pháp luật Việt Nam\"],\"payment_terms\":[\"Bên B thanh toán theo chu kỳ được hai bên thống nhất, trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ\",\"Hình thức thanh toán: chuyển khoản ngân hàng\",\"Đồng tiền thanh toán: VND, mọi chi phí chuyển khoản do Bên thanh toán chịu\"],\"delivery_conditions\":[\"Bên B phân phối\\/bán hàng trong phạm vi lãnh thổ và kênh phân phối được hai bên thống nhất\",\"Bảo đảm tiến độ và số lượng theo đơn đặt hàng của Bên A\",\"Hàng hóa\\/dịch vụ phải đáp ứng tiêu chuẩn chất lượng theo quy định pháp luật và tiêu chuẩn kỹ thuật thỏa thuận\",\"Bên A có quyền kiểm tra, nghiệm thu hàng hóa\\/dịch vụ trước khi thanh toán\"],\"rights_obligations\":[\"Bên A có quyền cung cấp thông tin\\/tài liệu, thanh toán đúng hạn, kiểm tra nghiệm thu và bảo mật thông tin Bên B\",\"Bên B có nghĩa vụ thực hiện đúng khối lượng, chất lượng, tiến độ, bảo đảm tính hợp pháp của hàng hóa, phối hợp xử lý khiếu nại và bảo mật thông tin Bên A\"],\"contract_duration\":\"365 ngày (khoảng 12 tháng), từ ngày 11 Dec 2026 đến ngày 11 Dec 2027\",\"important_dates\":[\"Ngày lập hợp đồng: 11 Dec 2026\",\"Ngày có hiệu lực: 11 Dec 2026\",\"Ngày hết hiệu lực: 11 Dec 2027\",\"Thời hạn thanh toán: trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ\",\"Thời hạn giải quyết tranh chấp qua thương lượng: 30 ngày\"],\"key_obligations\":[\"Bên B nhận hàng và phân phối sản phẩm của Bên A theo đúng chính sách, giá, khu vực và không bán phá giá ngoài kênh thống nhất.\",\"Bên B đảm bảo tiến độ, số lượng và chất lượng hàng hóa theo đơn đặt hàng của Bên A.\",\"Bên A có trách nhiệm thanh toán đầy đủ và đúng hạn trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ bằng hình thức chuyển khoản.\",\"Cả hai bên cam kết bảo mật thông tin nhận được trong suốt quá trình thực hiện hợp đồng kể cả sau khi hợp đồng chấm dứt.\",\"Mọi sửa đổi, bổ sung hợp đồng phải được lập thành văn bản và có chữ ký xác nhận của cả hai bên.\"],\"inconsistencies\":[],\"missing_info\":[\"Địa chỉ Vinamilk — [chưa cấu hình]\",\"Mã số thuế Vinamilk — [chưa cấu hình]\",\"Email Vinamilk — [chưa cấu hình]\",\"Người đại diện Vinamilk — [chưa cấu hình]\",\"Chức vụ người đại diện Vinamilk — [chưa cấu hình]\",\"Chữ ký và thời gian ký của cả hai bên (bản hợp đồng chưa được ký)\"],\"human_review_items\":[\"Cần cập nhật đầy đủ thông tin còn thiếu của Bên A (Vinamilk) như địa chỉ, mã số thuế, email và thông tin người đại diện\",\"Cần hoàn tất chữ ký điện tử của cả Bên A và Bên B trước khi đưa hợp đồng vào thực hiện\"],\"summary\":\"Hợp đồng khách hàng mã số VM-2026-009 được ký kết giữa Vinamilk (Bên A) và ABC Logistics Co., Ltd. (Bên B) nhằm xác lập việc phân phối và mua bán sản phẩm của Vinamilk trong phạm vi lãnh thổ và kênh phân phối được thỏa thuận. Hợp đồng có giá trị 1.000.000 VND, thời hạn 365 ngày kể từ ngày 11\\/12\\/2026 đến 11\\/12\\/2027 với phương thức thanh toán chuyển khoản trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ.\",\"_meta\":{\"version_id\":39,\"doc_signature\":\"f7aeb5e86c676648059a8a59ef88e779519330b5c71fc388ca012f199a2985ea\",\"cached_at\":\"2026-12-11 12:00:17\"}}','gemini-3.5-flash-lite',3938,10.4686,'2026-12-11 18:00:17');
/*!40000 ALTER TABLE `ai_contract_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_document_analysis`
--

DROP TABLE IF EXISTS `ai_document_analysis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_document_analysis` (
  `AnalysisID` int(11) NOT NULL AUTO_INCREMENT,
  `DocumentID` int(11) NOT NULL,
  `VersionID` int(11) NOT NULL,
  `AccountID` int(11) NOT NULL,
  `FilePath` varchar(500) NOT NULL,
  `TextExtracted` longtext DEFAULT NULL,
  `TextHash` char(64) DEFAULT NULL,
  `PageCount` int(11) DEFAULT NULL,
  `WordCount` int(11) DEFAULT NULL,
  `ExtractionStatus` enum('pending','success','failed') NOT NULL DEFAULT 'pending',
  `ErrorMessage` text DEFAULT NULL,
  `ExtractedAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`AnalysisID`),
  KEY `fk_ai_document_analysis_version` (`VersionID`),
  KEY `fk_ai_document_analysis_account` (`AccountID`),
  KEY `idx_ai_document_analysis_document` (`DocumentID`,`CreatedAt`),
  KEY `idx_ai_document_analysis_status` (`ExtractionStatus`,`CreatedAt`),
  KEY `idx_ai_document_analysis_hash` (`TextHash`),
  CONSTRAINT `fk_ai_document_analysis_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ai_document_analysis_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ai_document_analysis_version` FOREIGN KEY (`VersionID`) REFERENCES `contractversion` (`VersionID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_document_analysis`
--

LOCK TABLES `ai_document_analysis` WRITE;
/*!40000 ALTER TABLE `ai_document_analysis` DISABLE KEYS */;
/*!40000 ALTER TABLE `ai_document_analysis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_system_config`
--

DROP TABLE IF EXISTS `ai_system_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_system_config` (
  `ConfigID` int(11) NOT NULL AUTO_INCREMENT,
  `ConfigKey` varchar(100) NOT NULL,
  `ConfigValue` text DEFAULT NULL,
  `ConfigType` varchar(50) NOT NULL DEFAULT 'string',
  `IsEncrypted` tinyint(1) NOT NULL DEFAULT 0,
  `Description` varchar(255) DEFAULT NULL,
  `UpdatedBy` int(11) DEFAULT NULL,
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ConfigID`),
  UNIQUE KEY `uq_ai_system_config_key` (`ConfigKey`),
  KEY `fk_ai_system_config_updatedby` (`UpdatedBy`),
  CONSTRAINT `fk_ai_system_config_updatedby` FOREIGN KEY (`UpdatedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_system_config`
--

LOCK TABLES `ai_system_config` WRITE;
/*!40000 ALTER TABLE `ai_system_config` DISABLE KEYS */;
INSERT INTO `ai_system_config` VALUES
(1,'ai_provider','google','string',0,'AI provider: google (Gemini)',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(2,'ai_model_chat','gemini-3.5-flash-lite','string',0,'Model for chat conversations',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(3,'ai_model_analysis','gemini-3.5-flash-lite','string',0,'Model for document analysis',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(4,'max_tokens_chat','2048','integer',0,'Maximum tokens for chat responses',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(5,'max_tokens_analysis','4096','integer',0,'Maximum tokens for analysis',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(6,'temperature_chat','0.5','string',0,'Temperature for chat (0-1)',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(7,'temperature_analysis','0.2','string',0,'Temperature for analysis (0-1)',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38'),
(8,'enable_ai_features','true','boolean',0,'Enable/disable AI features globally',NULL,'2026-12-11 17:47:38','2026-12-11 17:47:38');
/*!40000 ALTER TABLE `ai_system_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `approval`
--

DROP TABLE IF EXISTS `approval`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval` (
  `ApprovalID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `RequestID` int(11) DEFAULT NULL,
  `ApproverAccountID` int(11) NOT NULL,
  `ApprovalLevel` int(11) NOT NULL DEFAULT 1,
  `DocumentID` int(11) DEFAULT NULL,
  `ApprovalStatus` varchar(20) NOT NULL DEFAULT 'Pending',
  `Comments` text DEFAULT NULL,
  `SubmittedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `ApprovedAt` datetime DEFAULT NULL,
  `SignatureStatus` varchar(10) DEFAULT NULL,
  `SignatureHash` char(64) DEFAULT NULL,
  PRIMARY KEY (`ApprovalID`),
  KEY `fk_approval_request` (`RequestID`),
  KEY `fk_approval_approver` (`ApproverAccountID`),
  KEY `fk_approval_document` (`DocumentID`),
  KEY `idx_approval_contract_status` (`ContractID`,`ApprovalStatus`),
  CONSTRAINT `fk_approval_approver` FOREIGN KEY (`ApproverAccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_approval_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_approval_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_approval_request` FOREIGN KEY (`RequestID`) REFERENCES `contractrequest` (`RequestID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `ck_approval_level` CHECK (`ApprovalLevel` >= 1),
  CONSTRAINT `ck_approval_status` CHECK (`ApprovalStatus` in ('Pending','Approved','Rejected')),
  CONSTRAINT `ck_approval_signature` CHECK (`SignatureStatus` is null or `SignatureStatus` in ('Success','Failed'))
) ENGINE=InnoDB AUTO_INCREMENT=577 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval`
--

LOCK TABLES `approval` WRITE;
/*!40000 ALTER TABLE `approval` DISABLE KEYS */;
INSERT INTO `approval` VALUES
(1,1,NULL,1,1,1,'Approved','Đồng ý ký duyệt.','2025-12-22 10:00:00','2025-12-23 09:00:00','Success','d9c5ff2332bb918e1be46c452c04da76902c97c33cc96d146822f675c60179bf'),
(2,3,NULL,1,1,6,'Approved','Đồng ý ký duyệt.','2025-10-30 14:00:00','2025-10-31 16:00:00','Success','c95b732672d53c59a59dd21d27728632b84659083a0adb5cc457b35d3d9806df'),
(3,8,NULL,1,1,11,'Approved','Đồng ý ký duyệt.','2025-07-27 14:00:00','2025-07-30 10:00:00','Success','b141b9d65d61557d681a7dfa755a101a193e4ed31f10492ed8dccfb76c020768'),
(4,9,NULL,1,1,13,'Approved','Đồng ý thanh lý hợp đồng.','2026-01-12 09:00:00','2026-01-15 14:30:00','Success','5e32072642f814f40efbbea3ec4036be037dbe07a7b198c29f546fb3c653873e'),
(5,7,NULL,1,1,12,'Pending','Ký số thất bại do chứng thư số hết hạn; thực hiện ký lại.','2026-10-03 14:00:00',NULL,'Failed',NULL),
(6,7,NULL,1,1,12,'Approved','Đồng ý ký duyệt sau khi gia hạn chứng thư số.','2026-10-04 09:40:00','2026-10-04 10:00:00','Success','4cf79d17f4b101a0906f8a26c3d46912c64f75921034aa63f730cca56e85746c'),
(7,2,4,1,1,4,'Pending',NULL,'2026-10-04 14:00:00',NULL,NULL,NULL),
(8,31,6,1,1,NULL,'Approved','Approved by management (scenario A)','2026-12-11 18:31:09','2026-12-11 18:31:45',NULL,NULL),
(9,32,7,1,1,NULL,'Approved','Final approval (scenario B)','2026-12-11 18:32:31','2026-12-11 18:32:47',NULL,NULL),
(10,33,8,1,1,NULL,'Rejected','Closed: legal review was not approved.','2026-12-11 18:33:01','2026-12-11 18:33:05',NULL,NULL),
(11,33,8,1,1,NULL,'Rejected','Closed: legal review was not approved.','2026-12-11 18:33:45','2026-12-11 18:33:51',NULL,NULL),
(12,34,9,1,1,NULL,'Rejected','Budget not approved (scenario D)','2026-12-11 18:33:56','2026-12-11 18:34:00',NULL,NULL),
(13,35,10,1,1,NULL,'Approved','Concurrent approval #1','2026-12-11 18:34:08','2026-12-11 18:34:13',NULL,NULL),
(14,36,11,1,1,NULL,'Approved','Final approval via approvals page','2026-12-11 18:34:47','2026-12-11 18:35:13',NULL,NULL),
(15,37,12,1,1,NULL,'Approved','Approved first (scenario G)','2026-12-11 18:35:23','2026-12-11 18:35:28',NULL,NULL);
/*!40000 ALTER TABLE `approval` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditlog`
--

DROP TABLE IF EXISTS `auditlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditlog` (
  `AuditLogID` bigint(20) NOT NULL AUTO_INCREMENT,
  `AccountID` int(11) DEFAULT NULL,
  `Action` varchar(100) NOT NULL,
  `EntityName` varchar(50) NOT NULL,
  `EntityID` int(11) DEFAULT NULL,
  `Details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`Details`)),
  `IPAddress` varchar(45) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`AuditLogID`),
  KEY `idx_auditlog_account_date` (`AccountID`,`CreatedAt`),
  CONSTRAINT `fk_auditlog_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1059 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditlog`
--

LOCK TABLES `auditlog` WRITE;
/*!40000 ALTER TABLE `auditlog` DISABLE KEYS */;
INSERT INTO `auditlog` VALUES
(1,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','10.10.20.15','2026-10-05 09:10:00'),
(2,1,'LOGIN','Account',1,'{\"role\":\"Manager/Admin\"}','10.10.20.11','2026-10-05 08:50:00'),
(3,6,'LOGIN','Account',6,'{\"role\":\"External\",\"company\":\"ABC Logistics Co., Ltd.\"}','203.113.152.20','2026-10-05 10:15:00'),
(4,2,'CREATE','Contract',2,'{\"contractCode\":\"VM-2026-002\"}','10.10.20.15','2026-10-01 09:00:00'),
(5,2,'UPLOAD_VERSION','Document',4,'{\"versionNumber\":3,\"fileName\":\"VM_2026_002_RawMaterial_MinhPhat.pdf\"}','10.10.20.15','2026-10-03 09:00:00'),
(6,2,'SUBMIT_REVIEW','Contract',4,'{\"contractCode\":\"VM-2026-004\"}','10.10.20.15','2026-10-03 14:00:00'),
(7,4,'COMPLETE_REVIEW','Contract',2,'{\"result\":\"Approved\"}','10.10.20.18','2026-10-04 14:00:00'),
(8,1,'REQUEST_REVISION','Contract',6,'{\"requestId\":2}','10.10.20.11','2026-10-04 10:15:00'),
(9,1,'SIGN_CONTRACT','Contract',7,'{\"result\":\"Failed\",\"reason\":\"Certificate expired\"}','10.10.20.11','2026-10-03 14:20:00'),
(10,1,'SIGN_CONTRACT','Contract',7,'{\"result\":\"Success\"}','10.10.20.11','2026-10-04 10:00:00'),
(11,1,'APPROVE_COUNTERPARTY','Counterparty',8,'{\"code\":\"VNM-EXT-008\"}','10.10.20.11','2026-10-05 11:25:00'),
(12,1,'REJECT_COUNTERPARTY','Counterparty',7,'{\"code\":\"VNM-EXT-007\",\"reason\":\"Hồ sơ phương tiện không đạt\"}','10.10.20.11','2026-09-27 10:00:00'),
(13,6,'UPLOAD_VERSION','Document',3,'{\"versionNumber\":1,\"fileName\":\"Bao_Hiem_Trach_Nhiem_Dan_Su_Hang_Hoa.pdf\"}','203.113.152.20','2026-01-05 09:20:00'),
(14,NULL,'EXPIRY_ALERT','Contract',3,'{\"daysLeft\":30,\"channel\":\"system\"}',NULL,'2026-10-02 08:30:00'),
(15,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 17:53:32'),
(16,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 17:53:54'),
(17,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 17:54:00'),
(18,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 17:54:04'),
(19,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 17:54:06'),
(42,2,'CREATE','ContractProposal',1,'{\"code\":\"CP-2026-001\"}','::1','2026-12-11 17:56:35'),
(43,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 17:56:39'),
(44,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 17:56:43'),
(45,6,'PROPOSAL_DECISION','ContractProposal',1,'{\"party\":\"partner\",\"decision\":\"Approved\",\"version\":1,\"both\":false}','::1','2026-12-11 17:57:10'),
(46,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 17:57:13'),
(47,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 17:57:16'),
(48,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 17:57:18'),
(49,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 17:57:20'),
(72,1,'PROPOSAL_DECISION','ContractProposal',1,'{\"party\":\"admin\",\"decision\":\"Approved\",\"version\":1,\"both\":true}','::1','2026-12-11 17:57:48'),
(73,1,'PROPOSAL_FULLY_APPROVED','ContractProposal',1,'{\"contractId\":30,\"contractCode\":\"VM-2026-009\",\"version\":1}','::1','2026-12-11 17:57:48'),
(74,1,'CONTRACT_CONTENT_GENERATED','Contract',30,'{\"contentId\":1,\"missing\":5}','::1','2026-12-11 17:57:48'),
(75,1,'CONTRACT_CONTENT_FINALIZED','Contract',30,'{\"versionId\":39,\"documentId\":34,\"file\":\"VM-2026-009_MainContract_20261211_115748_388fb432.pdf\"}','::1','2026-12-11 17:57:48'),
(76,1,'AUTOMATIC_SIGNING_STARTED','Contract',30,'{\"SignatureID\":25,\"VersionID\":39,\"DocumentHash\":\"c1259b475861d432b0b98a115175e1d51ecdecda746c2a935f4e6e983f7fa840\"}','::1','2026-12-11 17:57:48'),
(77,1,'SIGNATURE_AUTHORIZATION_GIVEN','Contract',30,'{\"Party\":\"admin\",\"ContentHash\":\"12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4\",\"ContentID\":1}','::1','2026-12-11 17:58:10'),
(78,1,'SET_ACTIVE','Contract',30,'[]','::1','2026-12-11 17:58:24'),
(79,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 17:58:50'),
(80,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 17:58:51'),
(81,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 17:58:56'),
(82,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 17:58:57'),
(83,6,'SIGNATURE_AUTHORIZATION_GIVEN','Contract',30,'{\"Party\":\"external\",\"ContentHash\":\"12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4\",\"ContentID\":1}','::1','2026-12-11 17:59:15'),
(84,6,'SIGNATURE_COMPLETED','Contract',30,'{\"SignatureID\":25,\"Reference\":\"SIG-20261211-957AA214CD63\",\"SignedFileHash\":\"4bb0b00a19ba4847d340ba8111d9226cdac356a7dc4e9037c444bbeb19e3779b\"}','::1','2026-12-11 17:59:15'),
(85,6,'DOWNLOAD','Contract',30,'{\"signatureReference\":\"SIG-20261211-957AA214CD63\",\"fileName\":\"sig-30-v39-sig-20261211-957aa214cd63.pdf\"}','::1','2026-12-11 17:59:32'),
(86,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"vi\"}','::1','2026-12-11 18:06:46'),
(87,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"vi\"}','::1','2026-12-11 18:07:03'),
(88,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"en\"}','::1','2026-12-11 18:07:09'),
(89,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:07:27'),
(90,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"vi\"}','::1','2026-12-11 18:07:32'),
(91,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 18:07:36'),
(92,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:07:37'),
(93,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"vi\"}','::1','2026-12-11 18:08:39'),
(94,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"vi\"}','::1','2026-12-11 18:08:44'),
(95,NULL,'LOGIN_FAILED','Account',NULL,'{\"email\":\"khoavd@vinamilk.com.vn\"}','::1','2026-12-11 18:13:35'),
(96,NULL,'LOGIN_FAILED','Account',NULL,'{\"email\":\"khoavd@vinamilk.com.vn\"}','::1','2026-12-11 18:13:39'),
(97,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:13:51'),
(98,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"vi\"}','::1','2026-12-11 18:13:56'),
(99,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:14:19'),
(100,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 18:14:25'),
(101,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"vi\"}','::1','2026-12-11 18:14:30'),
(102,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"en\"}','::1','2026-12-11 18:14:34'),
(103,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"vi\"}','::1','2026-12-11 18:14:51'),
(104,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"en\"}','::1','2026-12-11 18:14:55'),
(105,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"vi\"}','::1','2026-12-11 18:15:00'),
(106,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:16:58'),
(107,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 18:17:03'),
(108,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:17:12'),
(109,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 18:17:31'),
(110,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 18:18:16'),
(111,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 18:18:26'),
(112,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:18:28'),
(113,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:18:34'),
(114,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:18:35'),
(115,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 18:18:43'),
(116,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:18:56'),
(117,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 18:19:01'),
(118,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 18:19:04'),
(119,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 18:19:07'),
(120,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:19:08'),
(121,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 18:19:12'),
(122,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"vi\"}','::1','2026-12-11 18:20:12'),
(123,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"vi\"}','::1','2026-12-11 18:20:33'),
(124,6,'LANGUAGE_CHANGED','Account',6,'{\"lang\":\"en\"}','::1','2026-12-11 18:21:03'),
(125,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:21:04'),
(126,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 18:21:09'),
(127,NULL,'LANGUAGE_CHANGED','Account',NULL,'{\"lang\":\"vi\"}','::1','2026-12-11 18:21:17'),
(128,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:21:17'),
(129,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 18:21:17'),
(130,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:21:38'),
(131,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:22:04'),
(132,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:22:04'),
(133,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:31:05'),
(134,2,'CREATE','Contract',31,'{\"contractCode\":\"VM-2026-010\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:31:09'),
(135,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 18:31:39'),
(136,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:31:44'),
(137,1,'APPROVAL_APPROVED','Contract',31,'{\"approvalId\":8,\"comments\":\"Approved by management (scenario A)\"}','::1','2026-12-11 18:31:45'),
(138,4,'LOGIN','Account',4,'{\"role\":\"Staff\"}','::1','2026-12-11 18:31:55'),
(139,4,'CONVERT_OFFICIAL_CONTRACT','Contract',31,'{\"contractCode\":\"VM-2026-010\",\"requestId\":6}','::1','2026-12-11 18:31:55'),
(140,4,'REVIEW_APPROVED','Contract',31,'{\"reviewId\":10,\"comments\":\"Legal review passed (scenario A)\"}','::1','2026-12-11 18:31:55'),
(141,2,'CREATE','Contract',32,'{\"contractCode\":\"VM-2026-011\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:32:31'),
(142,4,'REVIEW_APPROVED','Contract',32,'{\"reviewId\":11,\"comments\":\"Legal OK (scenario B)\"}','::1','2026-12-11 18:32:39'),
(143,1,'CONVERT_OFFICIAL_CONTRACT','Contract',32,'{\"contractCode\":\"VM-2026-011\",\"requestId\":7}','::1','2026-12-11 18:32:47'),
(144,1,'APPROVAL_APPROVED','Contract',32,'{\"approvalId\":9,\"comments\":\"Final approval (scenario B)\"}','::1','2026-12-11 18:32:47'),
(145,2,'CREATE','Contract',33,'{\"contractCode\":\"VM-2026-012\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:33:01'),
(146,4,'REVIEW_REJECTED','Contract',33,'{\"reviewId\":12,\"comments\":\"Missing liability clause (scenario C)\"}','::1','2026-12-11 18:33:05'),
(147,2,'SUBMIT_FOR_REVIEW','Contract',33,'{\"from\":\"RevisionRequested\"}','::1','2026-12-11 18:33:45'),
(148,4,'REVIEW_REJECTED','Contract',33,'{\"reviewId\":13,\"comments\":\"Still missing liability clause (scenario C, round 2)\"}','::1','2026-12-11 18:33:51'),
(149,2,'CREATE','Contract',34,'{\"contractCode\":\"VM-2026-013\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:33:56'),
(150,1,'APPROVAL_REJECTED','Contract',34,'{\"approvalId\":12,\"comments\":\"Budget not approved (scenario D)\"}','::1','2026-12-11 18:34:00'),
(151,2,'CREATE','Contract',35,'{\"contractCode\":\"VM-2026-014\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:34:08'),
(152,4,'REVIEW_APPROVED','Contract',35,'{\"reviewId\":15,\"comments\":\"Legal approved (scenario E)\"}','::1','2026-12-11 18:34:12'),
(153,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:34:13'),
(154,1,'CONVERT_OFFICIAL_CONTRACT','Contract',35,'{\"contractCode\":\"VM-2026-014\",\"requestId\":10}','::1','2026-12-11 18:34:13'),
(155,1,'APPROVAL_APPROVED','Contract',35,'{\"approvalId\":13,\"comments\":\"Concurrent approval #1\"}','::1','2026-12-11 18:34:13'),
(156,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"vi\"}','::1','2026-12-11 18:34:34'),
(157,1,'LANGUAGE_CHANGED','Account',1,'{\"lang\":\"en\"}','::1','2026-12-11 18:34:34'),
(158,2,'CREATE','Contract',36,'{\"contractCode\":\"VM-2026-015\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:34:47'),
(159,1,'REVIEW_APPROVED','Contract',36,'{\"reviewId\":16,\"comments\":\"Approved via approvals page (scenario F)\"}','::1','2026-12-11 18:35:08'),
(160,1,'CONVERT_OFFICIAL_CONTRACT','Contract',36,'{\"contractCode\":\"VM-2026-015\",\"requestId\":11}','::1','2026-12-11 18:35:13'),
(161,1,'APPROVAL_APPROVED','Contract',36,'{\"approvalId\":14,\"comments\":\"Final approval via approvals page\"}','::1','2026-12-11 18:35:13'),
(162,2,'CREATE','Contract',37,'{\"contractCode\":\"VM-2026-016\",\"status\":\"PendingReview\"}','::1','2026-12-11 18:35:23'),
(163,1,'APPROVAL_APPROVED','Contract',37,'{\"approvalId\":15,\"comments\":\"Approved first (scenario G)\"}','::1','2026-12-11 18:35:28'),
(164,4,'LOGIN','Account',4,'{\"role\":\"Staff\"}','::1','2026-12-11 18:35:28'),
(165,4,'CONVERT_OFFICIAL_CONTRACT','Contract',37,'{\"contractCode\":\"VM-2026-016\",\"requestId\":12}','::1','2026-12-11 18:35:29'),
(166,4,'REVIEW_APPROVED','Contract',37,'{\"reviewId\":17,\"comments\":\"\"}','::1','2026-12-11 18:35:29'),
(167,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:36:30'),
(168,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 18:41:49'),
(169,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 18:41:52'),
(170,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 18:41:58'),
(171,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:42:00'),
(172,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 18:43:00'),
(173,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:43:01'),
(174,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 18:43:40'),
(175,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 18:44:47'),
(176,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 18:44:56'),
(177,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 18:57:28'),
(178,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:57:56'),
(179,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 18:57:56'),
(180,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 18:59:23'),
(181,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 18:59:38'),
(182,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 18:59:54'),
(183,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 19:00:00'),
(184,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 19:04:16'),
(185,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 19:04:52'),
(186,1,'CONTRACT_CONTENT_GENERATED','Contract',1,'{\"contentId\":2,\"missing\":5}','::1','2026-12-11 19:07:20'),
(187,1,'CONTRACT_CONTENT_GENERATED','Contract',8,'{\"contentId\":3,\"missing\":5}','::1','2026-12-11 19:09:11'),
(188,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 19:19:19'),
(189,1,'LOGIN','Account',1,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 19:19:19'),
(190,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 19:19:19'),
(191,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 19:25:15'),
(192,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 19:25:18'),
(193,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 19:25:27'),
(194,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 19:25:30'),
(195,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 19:29:42'),
(196,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 19:29:54'),
(197,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 19:29:59'),
(198,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"en\"}','::1','2026-12-11 19:30:09'),
(199,2,'LANGUAGE_CHANGED','Account',2,'{\"lang\":\"vi\"}','::1','2026-12-11 19:30:12'),
(200,2,'DOWNLOAD','Contract',30,'{\"signatureReference\":\"SIG-20261211-957AA214CD63\",\"fileName\":\"sig-30-v39-sig-20261211-957aa214cd63.pdf\"}','::1','2026-12-11 19:31:28'),
(201,2,'LOGOUT','Account',2,NULL,'::1','2026-12-11 19:44:34'),
(202,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 19:44:36'),
(219,1,'LOGOUT','Account',1,NULL,'::1','2026-12-11 20:36:40'),
(220,6,'LOGIN','Account',6,'{\"role\":\"External\"}','::1','2026-12-11 20:36:43'),
(221,6,'LOGOUT','Account',6,NULL,'::1','2026-12-11 20:36:49'),
(222,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 20:36:52');
/*!40000 ALTER TABLE `auditlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `ContactID` int(11) NOT NULL AUTO_INCREMENT,
  `AccountID` int(11) NOT NULL,
  `CounterpartyID` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `JobTitle` varchar(100) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `IsPrimary` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ContactID`),
  UNIQUE KEY `uq_contact_account` (`AccountID`),
  KEY `fk_contact_counterparty` (`CounterpartyID`),
  CONSTRAINT `fk_contact_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_contact_counterparty` FOREIGN KEY (`CounterpartyID`) REFERENCES `counterparty` (`CounterpartyID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES
(1,6,1,'Nguyễn Văn An','Giám đốc Vận hành Đối tác','0901234001',1),
(2,7,2,'Lê Minh Phát','Chủ tịch HĐQT & Đại diện Pháp luật','0901234002',1),
(3,8,3,'Võ Thị Hồng','Giám đốc Bán hàng & Phân phối','0901234003',1),
(4,9,4,'Đặng Tuấn Kiệt','Giám đốc Kỹ thuật Hệ thống','0901234004',1),
(5,10,5,'Đoàn Quốc Dũng','Giám đốc Vận hành Đội xe Lạnh','0901234005',1),
(6,11,6,'Phạm Thùy Linh','Giám đốc Dự án Xanh & Phát triển Bền vững','0901234006',1),
(7,12,7,'Vũ Nam Hải','Giám đốc Kinh doanh Vận tải','0901234007',1),
(8,13,8,'Vũ Khắc Điệp','Giám đốc điều hành','0901234008',1),
(9,14,9,'Nguyễn Thanh Hà','Giám đốc Quan hệ Khách hàng','0901234009',1),
(10,15,10,'Lê Minh Tuấn','Giám đốc Dự án','0901234010',1),
(11,16,11,'Hoàng Hải Đăng','Trưởng phòng Hợp đồng','0901234011',1),
(12,17,12,'Lê Văn Quân','Giám đốc Kinh doanh','0901234012',1),
(13,18,13,'Trần Thị Phương','Phó Giám đốc','0901234013',1);
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contract`
--

DROP TABLE IF EXISTS `contract`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contract` (
  `ContractID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractCode` varchar(20) NOT NULL,
  `ContractTitle` varchar(200) NOT NULL,
  `ContractTypeID` int(11) NOT NULL,
  `DepartmentID` int(11) NOT NULL,
  `CounterpartyID` int(11) NOT NULL,
  `OwnerStaffID` varchar(20) NOT NULL,
  `Summary` text DEFAULT NULL,
  `ContractValue` decimal(15,2) DEFAULT NULL,
  `Currency` char(3) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL,
  `RenewalReviewDate` date DEFAULT NULL,
  `AutoRenewalAlert` tinyint(1) NOT NULL DEFAULT 1,
  `Status` varchar(30) NOT NULL DEFAULT 'Draft',
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ContractID`),
  UNIQUE KEY `uq_contract_code` (`ContractCode`),
  KEY `fk_contract_type` (`ContractTypeID`),
  KEY `fk_contract_department` (`DepartmentID`),
  KEY `idx_contract_status` (`Status`),
  KEY `idx_contract_enddate` (`EndDate`),
  KEY `idx_contract_counterparty` (`CounterpartyID`),
  KEY `idx_contract_owner` (`OwnerStaffID`),
  CONSTRAINT `fk_contract_counterparty` FOREIGN KEY (`CounterpartyID`) REFERENCES `counterparty` (`CounterpartyID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_contract_department` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_contract_owner` FOREIGN KEY (`OwnerStaffID`) REFERENCES `staff` (`StaffID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_contract_type` FOREIGN KEY (`ContractTypeID`) REFERENCES `contracttype` (`ContractTypeID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_contract_dates` CHECK (`EndDate` >= `StartDate`),
  CONSTRAINT `ck_contract_value` CHECK (`ContractValue` is null or `ContractValue` >= 0),
  CONSTRAINT `ck_contract_currency` CHECK (`Currency` is null or `Currency` in ('VND','USD')),
  CONSTRAINT `ck_contract_status` CHECK (`Status` in ('Draft','PendingReview','PendingApproval','RevisionRequested','Approved','Active','Closed','Signed'))
) ENGINE=InnoDB AUTO_INCREMENT=506 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contract`
--

LOCK TABLES `contract` WRITE;
/*!40000 ALTER TABLE `contract` DISABLE KEYS */;
INSERT INTO `contract` VALUES
(1,'VM-2026-001','Transportation Service Agreement (Hợp đồng Dịch vụ Vận tải Hàng hóa Nội địa)',4,3,1,'VNM-104','Dịch vụ vận chuyển hàng hóa nội địa bằng xe tải và xe lạnh cho các tuyến phân phối miền Nam; có cam kết SLA giao hàng đúng hạn.',15000000000.00,'VND','2026-01-01','2026-12-31','2026-11-01',1,'Active','2025-12-15 10:00:00','2026-04-01 09:00:00'),
(2,'VM-2026-002','Raw Material Supply Agreement (Hợp đồng Cung ứng Nguyên liệu Sữa tươi & Phụ gia)',1,2,2,'VNM-104','Cung ứng sữa tươi nguyên liệu và phụ gia theo sản lượng cam kết hằng quý; có điều khoản chất lượng ISO 22000 và phạt chậm giao.',78500000000.00,'VND','2026-05-01','2027-04-30','2027-03-01',1,'PendingApproval','2026-10-01 09:00:00','2026-10-04 14:00:00'),
(3,'VM-2026-003','Distributor Agreement (Hợp đồng Phân phối Khu vực Đồng bằng sông Cửu Long)',2,3,3,'VNM-104','Phân phối sản phẩm Vinamilk tại khu vực Đồng bằng sông Cửu Long; có bảo lãnh ngân hàng và chỉ tiêu doanh số hằng quý.',62000000000.00,'VND','2025-11-01','2026-11-01','2026-10-01',1,'Active','2025-10-20 09:00:00','2026-10-02 08:30:00'),
(4,'VM-2026-004','IT Maintenance Service Agreement (Hợp đồng Bảo trì Hệ thống ERP SAP)',3,2,4,'VNM-104','Bảo trì, hỗ trợ kỹ thuật và nâng cấp hệ thống ERP SAP trong 24 tháng; cam kết SLA xử lý sự cố theo mức độ ưu tiên.',24300000000.00,'VND','2026-06-01','2028-05-31','2028-04-01',1,'PendingReview','2026-10-02 09:00:00','2026-10-03 14:00:00'),
(5,'VM-2026-005','Partnership Agreement on Bio-Packaging (Hợp đồng Hợp tác Phát triển Bao bì Sinh học)',5,2,9,'VNM-104','Hợp tác nghiên cứu và phát triển bao bì sinh học, tái chế tuần hoàn cho dòng sản phẩm sữa nước.',40000000000.00,'VND','2026-07-01','2029-06-30','2029-05-01',1,'PendingReview','2026-10-03 09:00:00','2026-10-06 08:05:00'),
(6,'VM-2026-006','Solar Rooftop PPA Lease (Hợp đồng Thuê Hệ thống Điện mặt trời Áp mái)',6,2,10,'VNM-104','Thuê hệ thống điện mặt trời áp mái tại nhà máy theo mô hình PPA 10 năm; đang chờ bổ sung điều khoản bồi thường và chứng nhận PCCC.',85000000000.00,'VND','2026-05-01','2036-04-30','2036-03-01',1,'RevisionRequested','2026-09-28 09:00:00','2026-10-04 10:15:00'),
(7,'VM-2026-008','Alfalfa Hay Supply (Hợp đồng Mua Cỏ Alfalfa & Cỏ khô Chăn nuôi)',1,2,12,'VNM-104','Mua cỏ Alfalfa và cỏ khô chăn nuôi cho trang trại bò sữa; giao hàng theo lô hằng tháng.',21000000000.00,'VND','2026-04-15','2027-04-14','2027-03-15',1,'Approved','2026-10-01 14:00:00','2026-10-04 10:00:00'),
(8,'VM-2025-019','Microbiological Laboratory Testing (Hợp đồng Kiểm nghiệm Vi sinh Phòng thí nghiệm)',3,2,11,'VNM-104','Kiểm nghiệm vi sinh định kỳ mẫu sữa và nguyên liệu tại phòng thí nghiệm được công nhận.',4800000000.00,'VND','2025-08-01','2026-08-01','2026-07-01',1,'Active','2025-07-20 09:00:00','2026-08-01 17:00:00'),
(9,'VM-2025-045','Packaging Supply Termination (Thanh lý Hợp đồng Cung ứng Bao bì Bình Dương)',1,2,13,'VNM-104','Thanh lý hợp đồng cung ứng bao bì đã hết thời hạn, quyết toán công nợ và bàn giao tồn kho.',45500000000.00,'VND','2024-02-01','2026-01-31',NULL,0,'Closed','2024-01-15 09:00:00','2026-01-15 16:00:00'),
(30,'VM-2026-009','test',2,1,1,'VNM-104','test',1000000.00,'VND','2026-12-11','2027-12-11',NULL,0,'Signed','2026-12-11 17:57:48','2026-12-11 17:59:15'),
(31,'VM-2026-010','Dual Approval Test A',1,2,1,'VNM-104','Scenario A: approval first, then legal review.',150000000.00,'VND','2026-12-15','2027-12-15',NULL,0,'Approved','2026-12-11 18:31:09','2026-12-11 18:31:55'),
(32,'VM-2026-011','Dual Approval Test B',2,3,2,'VNM-104','Scenario B: legal review first, then Admin approval.',250000000.00,'VND','2027-01-10','2028-01-10',NULL,0,'Approved','2026-12-11 18:32:31','2026-12-11 18:32:47'),
(33,'VM-2026-012','Dual Approval Test C',3,1,3,'VNM-104','Scenario C: legal rejection and resubmission.',90000000.00,'VND','2027-02-01','2028-02-01',NULL,0,'RevisionRequested','2026-12-11 18:33:01','2026-12-11 18:33:51'),
(34,'VM-2026-013','Dual Approval Test D',4,2,4,'VNM-104','Scenario D: approval rejection before legal review.',70000000.00,'VND','2027-03-01','2028-03-01',NULL,0,'RevisionRequested','2026-12-11 18:33:56','2026-12-11 18:34:00'),
(35,'VM-2026-014','Dual Approval Test E',5,3,8,'VNM-104','Scenario E: concurrent approval submissions.',500000000.00,'VND','2027-04-01','2029-04-01',NULL,0,'Approved','2026-12-11 18:34:08','2026-12-11 18:34:13'),
(36,'VM-2026-015','Dual Approval Test F',1,1,1,'VNM-104','Scenario F: approvals.php entry point regression.',120000000.00,'VND','2027-05-01','2028-05-01',NULL,0,'Approved','2026-12-11 18:34:47','2026-12-11 18:35:13'),
(37,'VM-2026-016','Dual Approval Test G',2,2,2,'VNM-104','Scenario G: concurrent legal review.',330000000.00,'VND','2027-06-01','2028-06-01',NULL,0,'Approved','2026-12-11 18:35:23','2026-12-11 18:35:29');
/*!40000 ALTER TABLE `contract` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractcontent`
--

DROP TABLE IF EXISTS `contractcontent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractcontent` (
  `ContentID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `VersionID` int(11) DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Draft',
  `ContentJSON` longtext NOT NULL,
  `ContentHash` char(64) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `FinalizedAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ContentID`),
  KEY `idx_content_contract` (`ContractID`),
  KEY `idx_content_version` (`VersionID`),
  CONSTRAINT `fk_content_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractcontent`
--

LOCK TABLES `contractcontent` WRITE;
/*!40000 ALTER TABLE `contractcontent` DISABLE KEYS */;
INSERT INTO `contractcontent` VALUES
(1,30,39,'Finalized','{\"meta\":{\"code\":\"VM-2026-009\",\"title\":\"test\",\"type\":\"HĐ Khách hàng\",\"type_id\":2,\"department\":\"Legal\",\"created_at\":\"2026-12-11 17:57:48\",\"generated_at\":\"2026-12-11 11:57:48\",\"summary\":\"test\"},\"party_a\":{\"company\":\"Vinamilk\",\"department\":\"Contract & Document Management\",\"address\":\"[Địa chỉ Vinamilk — [chưa cấu hình]]\",\"tax\":\"[Mã số thuế Vinamilk — [chưa cấu hình]]\",\"email\":\"[Email Vinamilk — [chưa cấu hình]]\",\"rep_name\":\"[Người đại diện Vinamilk — [chưa cấu hình]]\",\"rep_position\":\"[Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\",\"owner_name\":\"Trần Thị Mai\",\"owner_position\":\"Chuyên viên Quản trị Hợp đồng\"},\"party_b\":{\"company\":\"ABC Logistics Co., Ltd.\",\"code\":\"VNM-EXT-001\",\"address\":\"KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương\",\"tax\":\"0314892019\",\"email\":\"an.nguyen@abclogistics.vn\",\"phone\":\"(028) 3892 1199\",\"rep_name\":\"Nguyễn Văn An\",\"rep_position\":\"Người đại diện theo pháp luật\"},\"terms\":{\"value_text\":\"1,000,000 ₫\",\"currency\":\"VND\",\"start_date\":\"11 Dec 2026\",\"end_date\":\"11 Dec 2027\",\"duration\":\"365 ngày (khoảng 12 tháng)\",\"payment\":\"Bên B thanh toán theo chu kỳ được hai bên thống nhất, trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ, bằng hình thức chuyển khoản ngân hàng.\",\"delivery\":\"Bên B phân phối/bán hàng trong phạm vi lãnh thổ và kênh phân phối được hai bên thống nhất, bảo đảm tiến độ và số lượng theo đơn đặt hàng của Bên A.\"},\"sections\":[{\"n\":1,\"title\":\"Thông tin hợp đồng\",\"body\":\"Hợp đồng số: VM-2026-009\\nTên hợp đồng: test\\nLoại hợp đồng: HĐ Khách hàng\\nBộ phận phụ trách: Legal\\nNgày lập hợp đồng: 11 Dec 2026\\nNgày có hiệu lực: 11 Dec 2026\\nNgày hết hiệu lực: 11 Dec 2027\\nThời hạn hợp đồng: 365 ngày (khoảng 12 tháng)\\nGiá trị hợp đồng: 1,000,000 ₫\"},{\"n\":2,\"title\":\"Các bên tham gia hợp đồng\",\"body\":\"BÊN A (Bên thuê dịch vụ/Bên mua): Vinamilk\\nBộ phận: Contract & Document Management\\nĐịa chỉ: [Địa chỉ Vinamilk — [chưa cấu hình]]\\nMã số thuế: [Mã số thuế Vinamilk — [chưa cấu hình]]\\nEmail: [Email Vinamilk — [chưa cấu hình]]\\nNgười đại diện: [Người đại diện Vinamilk — [chưa cấu hình]]\\nChức vụ: [Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\\n\\nBÊN B (Bên cung cấp dịch vụ/Bên bán): ABC Logistics Co., Ltd. (Mã: VNM-EXT-001)\\nĐịa chỉ: KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương\\nMã số thuế: 0314892019\\nEmail: an.nguyen@abclogistics.vn\\nĐiện thoại: (028) 3892 1199\\nNgười đại diện: Nguyễn Văn An\\nChức vụ: Người đại diện theo pháp luật\\n\\nHai bên (sau đây gọi riêng là \\\"Bên\\\" và gọi chung là \\\"các Bên\\\") thống nhất ký kết hợp đồng này với các điều khoản sau đây.\"},{\"n\":3,\"title\":\"Mục đích và phạm vi hợp đồng\",\"body\":\"Hợp đồng này xác lập việc Bên B phân phối, mua hàng của Bên A nhằm bán lại cho các nhà phân phối, đại lý trong phạm vi lãnh thổ và kênh phân phối được hai Bên thống nhất.\"},{\"n\":4,\"title\":\"Hàng hóa phân phối\",\"body\":\"Bên B nhập hàng và phân phối sản phẩm của Bên A theo chính sách bán hàng, giá và khu vực được hai Bên thỏa thuận; không bán phá giá hoặc tiêu thụ ngoài kênh phân phối đã thống nhất.\"},{\"n\":5,\"title\":\"Quyền và nghĩa vụ của các bên\",\"body\":\"Quyền và nghĩa vụ của Bên A:\\n- Cung cấp thông tin, yêu cầu và tài liệu cần thiết để Bên B thực hiện hợp đồng.\\n- Thanh toán đầy đủ và đúng hạn theo Điều 6.\\n- Kiểm tra, nghiệm thu hàng hóa/dịch vụ theo Điều 8.\\n- Bảo mật thông tin của Bên B theo Điều 9.\\n\\nQuyền và nghĩa vụ của Bên B:\\n- Thực hiện đúng khối lượng, chất lượng và tiến độ theo hợp đồng.\\n- Bảo đảm tính hợp pháp của hàng hóa/dịch vụ và các chứng từ liên quan.\\n- Phối hợp với Bên A trong công tác kiểm tra và xử lý khiếu nại.\\n- Bảo mật thông tin của Bên A theo Điều 9.\"},{\"n\":6,\"title\":\"Giá trị hợp đồng và phương thức thanh toán\",\"body\":\"Tổng giá trị hợp đồng: 1,000,000 ₫ (loại tiền: VND).\\nPhương thức thanh toán: Bên B thanh toán theo chu kỳ được hai bên thống nhất, trong vòng 30 ngày kể từ ngày nhận hóa đơn hợp lệ, bằng hình thức chuyển khoản ngân hàng.\\nĐồng tiền thanh toán: VND. Mọi chi phí chuyển khoản do Bên thanh toán chịu.\"},{\"n\":7,\"title\":\"Điều kiện giao nhận và thực hiện\",\"body\":\"Bên B phân phối/bán hàng trong phạm vi lãnh thổ và kênh phân phối được hai bên thống nhất, bảo đảm tiến độ và số lượng theo đơn đặt hàng của Bên A.\"},{\"n\":8,\"title\":\"Yêu cầu chất lượng và kiểm tra\",\"body\":\"Hàng hóa/dịch vụ phải đáp ứng tiêu chuẩn chất lượng theo quy định của pháp luật hiện hành và tiêu chuẩn kỹ thuật được hai bên thống nhất.\\nBên A có quyền kiểm tra, nghiệm thu hàng hóa/dịch vụ trước khi thanh toán. Trường hợp phát hiện sai lệch, Bên A thông báo để Bên B khắc phục hoặc thay thế trong thời hạn hợp lý.\"},{\"n\":9,\"title\":\"Bảo mật và bảo vệ dữ liệu\",\"body\":\"Mỗi Bên có nghĩa vụ giữ bí mật các thông tin của Bên kia mà mình tiếp cận trong quá trình thực hiện hợp đồng, không tiết lộ cho bên thứ ba nếu không có sự đồng ý trước bằng văn bản, trừ trường hợp pháp luật yêu cầu.\\nNghĩa vụ bảo mật này tiếp tục có hiệu lực sau khi hợp đồng chấm dứt.\"},{\"n\":10,\"title\":\"Quyền sở hữu trí tuệ\",\"body\":\"Quyền sở hữu trí tuệ đối với các tài liệu, sáng chế, phần mềm hoặc sản phẩm do một Bên tạo ra trước hoặc độc lập với hợp đồng này vẫn thuộc về Bên đó.\\nCác Bên cam kết tôn trọng quyền sở hữu trí tuệ của nhau và không sử dụng tài sản trí tuệ của Bên kia ngoài phạm vi hợp đồng nếu không có sự đồng ý bằng văn bản.\"},{\"n\":11,\"title\":\"Vi phạm hợp đồng và xử phạt\",\"body\":\"Bên nào vi phạm nghĩa vụ theo hợp đồng phải chịu trách nhiệm trước Bên kia và bồi thường thiệt hại theo quy định của pháp luật.\\nTrường hợp chậm thực hiện nghĩa vụ không do lỗi của Bên vi phạm, thời hạn được gia hạn tương ứng với khoảng thời gian chậm trễ do sự kiện bất khả kháng gây ra.\"},{\"n\":12,\"title\":\"Trách nhiệm và bồi thường thiệt hại\",\"body\":\"Trách nhiệm bồi thường của các Bên được xác định trên cơ sở thiệt hại thực tế, mức độ lỗi và quy định của pháp luật.\\nTrừ trường hợp do lỗi cố ý hoặc vi phạm nghĩa vụ bảo mật, tổng trách nhiệm bồi thường của mỗi Bên không vượt quá giá trị hợp đồng.\"},{\"n\":13,\"title\":\"Bất khả kháng\",\"body\":\"Sự kiện bất khả kháng là các sự kiện xảy ra khách quan, không thể lường trước và không thể khắc phục dù đã áp dụng mọi biện pháp cần thiết (thiên tai, hỏa hoạn, dịch bệnh, chiến tranh, thay đổi chính sách...).\\nBên gặp sự kiện bất khả kháng có trách nhiệm thông báo kịp thời cho Bên kia và được miễn trách nhiệm đối với phần nghĩa vụ bị ảnh hưởng trong thời gian sự kiện tồn tại.\"},{\"n\":14,\"title\":\"Thời hạn và gia hạn hợp đồng\",\"body\":\"Hợp đồng có hiệu lực từ ngày 11 Dec 2026 đến ngày 11 Dec 2027, thời hạn 365 ngày (khoảng 12 tháng).\\nViệc gia hạn hợp đồng do hai Bên thỏa thuận bằng văn bản (phụ lục gia hạn) trước ngày hết hạn hợp đồng.\"},{\"n\":15,\"title\":\"Điều kiện chấm dứt hợp đồng\",\"body\":\"Hợp đồng chấm dứt khi: (i) hết thời hạn mà không gia hạn; (ii) hai Bên thỏa thuận chấm dứt; (iii) một Bên vi phạm nghiêm trọng và không khắc phục trong thời hạn hợp lý sau khi được thông báo; (iv) theo quyết định của cơ quan có thẩm quyền.\\nKhi chấm dứt, các nghĩa vụ đã phát sinh trước thời điểm chấm dứt vẫn phải được thực hiện.\"},{\"n\":16,\"title\":\"Giải quyết tranh chấp và luật áp dụng\",\"body\":\"Mọi tranh chấp phát sinh từ hợp đồng được giải quyết trước hết thông qua thương lượng, hòa giải.\\nNếu không giải quyết được trong thời hạn 30 ngày, tranh chấp được đưa ra cơ quan giải quyết tranh chấp có thẩm quyền theo quy định pháp luật Việt Nam. Hợp đồng này được điều chỉnh bởi pháp luật Việt Nam.\"},{\"n\":17,\"title\":\"Điều khoản chung\",\"body\":\"Hợp đồng này và các phụ lục kèm theo là toàn bộ thỏa thuận giữa các Bên về đối tượng của hợp đồng.\\nMọi sửa đổi, bổ sung hợp đồng phải được lập thành văn bản và có chữ ký xác nhận của cả hai Bên.\\nHợp đồng được lập thành 02 (hai) bản có giá trị pháp lý như nhau, mỗi Bên giữ 01 (một) bản.\"},{\"n\":18,\"title\":\"Hiệu lực và chữ ký của các bên\",\"body\":\"Hợp đồng này có hiệu lực kể từ ngày 11 Dec 2026.\\nHai Bên đã đọc, hiểu và đồng ý với toàn bộ nội dung của hợp đồng và cùng ký xác nhận. Chữ ký điện tử của hai Bên sẽ được thể hiện trực tiếp ở phần dưới của hợp đồng này.\"}],\"missing\":[\"Địa chỉ Vinamilk\",\"Mã số thuế Vinamilk\",\"Email Vinamilk\",\"Người đại diện Vinamilk\",\"Chức vụ người đại diện Vinamilk\"]}','12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4',1,'2026-12-11 17:57:48','2026-12-11 17:57:48','2026-12-11 17:57:48'),
(2,1,NULL,'Draft','{\"meta\":{\"code\":\"VM-2026-001\",\"title\":\"Transportation Service Agreement (Hợp đồng Dịch vụ Vận tải Hàng hóa Nội địa)\",\"type\":\"HĐ Vận chuyển\",\"type_id\":4,\"department\":\"Logistics\",\"created_at\":\"2025-12-15 10:00:00\",\"generated_at\":\"2026-12-11 13:07:20\",\"summary\":\"Dịch vụ vận chuyển hàng hóa nội địa bằng xe tải và xe lạnh cho các tuyến phân phối miền Nam; có cam kết SLA giao hàng đúng hạn.\"},\"party_a\":{\"company\":\"Vinamilk\",\"department\":\"Contract & Document Management\",\"address\":\"[Địa chỉ Vinamilk — [chưa cấu hình]]\",\"tax\":\"[Mã số thuế Vinamilk — [chưa cấu hình]]\",\"email\":\"[Email Vinamilk — [chưa cấu hình]]\",\"rep_name\":\"[Người đại diện Vinamilk — [chưa cấu hình]]\",\"rep_position\":\"[Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\",\"owner_name\":\"Trần Thị Mai\",\"owner_position\":\"Chuyên viên Quản trị Hợp đồng\"},\"party_b\":{\"company\":\"ABC Logistics Co., Ltd.\",\"code\":\"VNM-EXT-001\",\"address\":\"KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương\",\"tax\":\"0314892019\",\"email\":\"an.nguyen@abclogistics.vn\",\"phone\":\"(028) 3892 1199\",\"rep_name\":\"Nguyễn Văn An\",\"rep_position\":\"Người đại diện theo pháp luật\"},\"terms\":{\"value_text\":\"15,000,000,000 ₫\",\"currency\":\"VND\",\"start_date\":\"01 Jan 2026\",\"end_date\":\"31 Dec 2026\",\"duration\":\"364 ngày (khoảng 12 tháng)\",\"payment\":\"Bên A thanh toán cước vận chuyển theo bảng giá đã thống nhất hoặc từng lô hàng, trong vòng 30 ngày kể từ ngày hoàn thành vận chuyển và đối chiếu chứng từ.\",\"delivery\":\"Bên B vận chuyển hàng hóa theo tuyến đường, thời gian và điều kiện bảo quản được hai bên thống nhất, chịu trách nhiệm về an toàn hàng hóa trong quá trình vận chuyển.\"},\"sections\":[{\"n\":1,\"title\":\"Thông tin hợp đồng\",\"body\":\"Hợp đồng số: VM-2026-001\\nTên hợp đồng: Transportation Service Agreement (Hợp đồng Dịch vụ Vận tải Hàng hóa Nội địa)\\nLoại hợp đồng: HĐ Vận chuyển\\nBộ phận phụ trách: Logistics\\nNgày lập hợp đồng: 15 Dec 2025\\nNgày có hiệu lực: 01 Jan 2026\\nNgày hết hiệu lực: 31 Dec 2026\\nThời hạn hợp đồng: 364 ngày (khoảng 12 tháng)\\nGiá trị hợp đồng: 15,000,000,000 ₫\"},{\"n\":2,\"title\":\"Các bên tham gia hợp đồng\",\"body\":\"BÊN A (Bên thuê dịch vụ/Bên mua): Vinamilk\\nBộ phận: Contract & Document Management\\nĐịa chỉ: [Địa chỉ Vinamilk — [chưa cấu hình]]\\nMã số thuế: [Mã số thuế Vinamilk — [chưa cấu hình]]\\nEmail: [Email Vinamilk — [chưa cấu hình]]\\nNgười đại diện: [Người đại diện Vinamilk — [chưa cấu hình]]\\nChức vụ: [Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\\n\\nBÊN B (Bên cung cấp dịch vụ/Bên bán): ABC Logistics Co., Ltd. (Mã: VNM-EXT-001)\\nĐịa chỉ: KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương\\nMã số thuế: 0314892019\\nEmail: an.nguyen@abclogistics.vn\\nĐiện thoại: (028) 3892 1199\\nNgười đại diện: Nguyễn Văn An\\nChức vụ: Người đại diện theo pháp luật\\n\\nHai bên (sau đây gọi riêng là \\\"Bên\\\" và gọi chung là \\\"các Bên\\\") thống nhất ký kết hợp đồng này với các điều khoản sau đây.\"},{\"n\":3,\"title\":\"Mục đích và phạm vi hợp đồng\",\"body\":\"Hợp đồng này xác lập việc Bên B cung cấp dịch vụ vận tải và kho bãi cho Bên A theo tuyến đường, khối lượng và điều kiện bảo quản được hai Bên thống nhất.\"},{\"n\":4,\"title\":\"Dịch vụ vận chuyển và kho bãi\",\"body\":\"Bên B thực hiện vận chuyển, lưu kho, bốc xếp hàng hóa của Bên A với điều kiện bảo quản phù hợp, bảo đảm hàng hóa nguyên vẹn về số lượng và chất lượng trong suốt quá trình vận chuyển và lưu kho.\"},{\"n\":5,\"title\":\"Quyền và nghĩa vụ của các bên\",\"body\":\"Quyền và nghĩa vụ của Bên A:\\n- Cung cấp thông tin, yêu cầu và tài liệu cần thiết để Bên B thực hiện hợp đồng.\\n- Thanh toán đầy đủ và đúng hạn theo Điều 6.\\n- Kiểm tra, nghiệm thu hàng hóa/dịch vụ theo Điều 8.\\n- Bảo mật thông tin của Bên B theo Điều 9.\\n\\nQuyền và nghĩa vụ của Bên B:\\n- Thực hiện đúng khối lượng, chất lượng và tiến độ theo hợp đồng.\\n- Bảo đảm tính hợp pháp của hàng hóa/dịch vụ và các chứng từ liên quan.\\n- Phối hợp với Bên A trong công tác kiểm tra và xử lý khiếu nại.\\n- Bảo mật thông tin của Bên A theo Điều 9.\"},{\"n\":6,\"title\":\"Giá trị hợp đồng và phương thức thanh toán\",\"body\":\"Tổng giá trị hợp đồng: 15,000,000,000 ₫ (loại tiền: VND).\\nPhương thức thanh toán: Bên A thanh toán cước vận chuyển theo bảng giá đã thống nhất hoặc từng lô hàng, trong vòng 30 ngày kể từ ngày hoàn thành vận chuyển và đối chiếu chứng từ.\\nĐồng tiền thanh toán: VND. Mọi chi phí chuyển khoản do Bên thanh toán chịu.\"},{\"n\":7,\"title\":\"Điều kiện giao nhận và thực hiện\",\"body\":\"Bên B vận chuyển hàng hóa theo tuyến đường, thời gian và điều kiện bảo quản được hai bên thống nhất, chịu trách nhiệm về an toàn hàng hóa trong quá trình vận chuyển.\"},{\"n\":8,\"title\":\"Yêu cầu chất lượng và kiểm tra\",\"body\":\"Hàng hóa/dịch vụ phải đáp ứng tiêu chuẩn chất lượng theo quy định của pháp luật hiện hành và tiêu chuẩn kỹ thuật được hai bên thống nhất.\\nBên A có quyền kiểm tra, nghiệm thu hàng hóa/dịch vụ trước khi thanh toán. Trường hợp phát hiện sai lệch, Bên A thông báo để Bên B khắc phục hoặc thay thế trong thời hạn hợp lý.\"},{\"n\":9,\"title\":\"Bảo mật và bảo vệ dữ liệu\",\"body\":\"Mỗi Bên có nghĩa vụ giữ bí mật các thông tin của Bên kia mà mình tiếp cận trong quá trình thực hiện hợp đồng, không tiết lộ cho bên thứ ba nếu không có sự đồng ý trước bằng văn bản, trừ trường hợp pháp luật yêu cầu.\\nNghĩa vụ bảo mật này tiếp tục có hiệu lực sau khi hợp đồng chấm dứt.\"},{\"n\":10,\"title\":\"Quyền sở hữu trí tuệ\",\"body\":\"Quyền sở hữu trí tuệ đối với các tài liệu, sáng chế, phần mềm hoặc sản phẩm do một Bên tạo ra trước hoặc độc lập với hợp đồng này vẫn thuộc về Bên đó.\\nCác Bên cam kết tôn trọng quyền sở hữu trí tuệ của nhau và không sử dụng tài sản trí tuệ của Bên kia ngoài phạm vi hợp đồng nếu không có sự đồng ý bằng văn bản.\"},{\"n\":11,\"title\":\"Vi phạm hợp đồng và xử phạt\",\"body\":\"Bên nào vi phạm nghĩa vụ theo hợp đồng phải chịu trách nhiệm trước Bên kia và bồi thường thiệt hại theo quy định của pháp luật.\\nTrường hợp chậm thực hiện nghĩa vụ không do lỗi của Bên vi phạm, thời hạn được gia hạn tương ứng với khoảng thời gian chậm trễ do sự kiện bất khả kháng gây ra.\"},{\"n\":12,\"title\":\"Trách nhiệm và bồi thường thiệt hại\",\"body\":\"Trách nhiệm bồi thường của các Bên được xác định trên cơ sở thiệt hại thực tế, mức độ lỗi và quy định của pháp luật.\\nTrừ trường hợp do lỗi cố ý hoặc vi phạm nghĩa vụ bảo mật, tổng trách nhiệm bồi thường của mỗi Bên không vượt quá giá trị hợp đồng.\"},{\"n\":13,\"title\":\"Bất khả kháng\",\"body\":\"Sự kiện bất khả kháng là các sự kiện xảy ra khách quan, không thể lường trước và không thể khắc phục dù đã áp dụng mọi biện pháp cần thiết (thiên tai, hỏa hoạn, dịch bệnh, chiến tranh, thay đổi chính sách...).\\nBên gặp sự kiện bất khả kháng có trách nhiệm thông báo kịp thời cho Bên kia và được miễn trách nhiệm đối với phần nghĩa vụ bị ảnh hưởng trong thời gian sự kiện tồn tại.\"},{\"n\":14,\"title\":\"Thời hạn và gia hạn hợp đồng\",\"body\":\"Hợp đồng có hiệu lực từ ngày 01 Jan 2026 đến ngày 31 Dec 2026, thời hạn 364 ngày (khoảng 12 tháng).\\nViệc gia hạn hợp đồng do hai Bên thỏa thuận bằng văn bản (phụ lục gia hạn) trước ngày hết hạn hợp đồng.\"},{\"n\":15,\"title\":\"Điều kiện chấm dứt hợp đồng\",\"body\":\"Hợp đồng chấm dứt khi: (i) hết thời hạn mà không gia hạn; (ii) hai Bên thỏa thuận chấm dứt; (iii) một Bên vi phạm nghiêm trọng và không khắc phục trong thời hạn hợp lý sau khi được thông báo; (iv) theo quyết định của cơ quan có thẩm quyền.\\nKhi chấm dứt, các nghĩa vụ đã phát sinh trước thời điểm chấm dứt vẫn phải được thực hiện.\"},{\"n\":16,\"title\":\"Giải quyết tranh chấp và luật áp dụng\",\"body\":\"Mọi tranh chấp phát sinh từ hợp đồng được giải quyết trước hết thông qua thương lượng, hòa giải.\\nNếu không giải quyết được trong thời hạn 30 ngày, tranh chấp được đưa ra cơ quan giải quyết tranh chấp có thẩm quyền theo quy định pháp luật Việt Nam. Hợp đồng này được điều chỉnh bởi pháp luật Việt Nam.\"},{\"n\":17,\"title\":\"Điều khoản chung\",\"body\":\"Hợp đồng này và các phụ lục kèm theo là toàn bộ thỏa thuận giữa các Bên về đối tượng của hợp đồng.\\nMọi sửa đổi, bổ sung hợp đồng phải được lập thành văn bản và có chữ ký xác nhận của cả hai Bên.\\nHợp đồng được lập thành 02 (hai) bản có giá trị pháp lý như nhau, mỗi Bên giữ 01 (một) bản.\"},{\"n\":18,\"title\":\"Hiệu lực và chữ ký của các bên\",\"body\":\"Hợp đồng này có hiệu lực kể từ ngày 01 Jan 2026.\\nHai Bên đã đọc, hiểu và đồng ý với toàn bộ nội dung của hợp đồng và cùng ký xác nhận. Chữ ký điện tử của hai Bên sẽ được thể hiện trực tiếp ở phần dưới của hợp đồng này.\"}],\"missing\":[\"Địa chỉ Vinamilk\",\"Mã số thuế Vinamilk\",\"Email Vinamilk\",\"Người đại diện Vinamilk\",\"Chức vụ người đại diện Vinamilk\"]}','466b96faec581defeb4b6f6bce5cada4f6f20bec93313ea4b736c1afa4b7edc6',1,NULL,'2026-12-11 19:07:20','2026-12-11 19:07:20'),
(3,8,NULL,'Draft','{\"meta\":{\"code\":\"VM-2025-019\",\"title\":\"Microbiological Laboratory Testing (Hợp đồng Kiểm nghiệm Vi sinh Phòng thí nghiệm)\",\"type\":\"HĐ Dịch vụ\",\"type_id\":3,\"department\":\"Procurement\",\"created_at\":\"2025-07-20 09:00:00\",\"generated_at\":\"2026-12-11 13:09:11\",\"summary\":\"Kiểm nghiệm vi sinh định kỳ mẫu sữa và nguyên liệu tại phòng thí nghiệm được công nhận.\"},\"party_a\":{\"company\":\"Vinamilk\",\"department\":\"Contract & Document Management\",\"address\":\"[Địa chỉ Vinamilk — [chưa cấu hình]]\",\"tax\":\"[Mã số thuế Vinamilk — [chưa cấu hình]]\",\"email\":\"[Email Vinamilk — [chưa cấu hình]]\",\"rep_name\":\"[Người đại diện Vinamilk — [chưa cấu hình]]\",\"rep_position\":\"[Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\",\"owner_name\":\"Trần Thị Mai\",\"owner_position\":\"Chuyên viên Quản trị Hợp đồng\"},\"party_b\":{\"company\":\"Eurofins Sắc Ký Hải Đăng\",\"code\":\"VNM-EXT-011\",\"address\":\"Lô C, KCN Tân Bình, Quận Tân Phú, TP. Hồ Chí Minh\",\"tax\":\"0302780011\",\"email\":\"lab.contract@eurofins-hdlab.example\",\"phone\":\"(028) 3816 0011\",\"rep_name\":\"Hoàng Hải Đăng\",\"rep_position\":\"Người đại diện theo pháp luật\"},\"terms\":{\"value_text\":\"4,800,000,000 ₫\",\"currency\":\"VND\",\"start_date\":\"01 Aug 2025\",\"end_date\":\"01 Aug 2026\",\"duration\":\"365 ngày (khoảng 12 tháng)\",\"payment\":\"Bên A thanh toán phí dịch vụ theo tiến độ hoàn thành được hai bên xác nhận, trong vòng 30 ngày kể từ ngày nghiệm thu và nhận hóa đơn hợp lệ.\",\"delivery\":\"Bên B cung cấp dịch vụ theo phạm vi, tiến độ và tiêu chuẩn chất lượng (SLA) được mô tả trong phụ lục dịch vụ của hợp đồng.\"},\"sections\":[{\"n\":1,\"title\":\"Thông tin hợp đồng\",\"body\":\"Hợp đồng số: VM-2025-019\\nTên hợp đồng: Microbiological Laboratory Testing (Hợp đồng Kiểm nghiệm Vi sinh Phòng thí nghiệm)\\nLoại hợp đồng: HĐ Dịch vụ\\nBộ phận phụ trách: Procurement\\nNgày lập hợp đồng: 20 Jul 2025\\nNgày có hiệu lực: 01 Aug 2025\\nNgày hết hiệu lực: 01 Aug 2026\\nThời hạn hợp đồng: 365 ngày (khoảng 12 tháng)\\nGiá trị hợp đồng: 4,800,000,000 ₫\"},{\"n\":2,\"title\":\"Các bên tham gia hợp đồng\",\"body\":\"BÊN A (Bên thuê dịch vụ/Bên mua): Vinamilk\\nBộ phận: Contract & Document Management\\nĐịa chỉ: [Địa chỉ Vinamilk — [chưa cấu hình]]\\nMã số thuế: [Mã số thuế Vinamilk — [chưa cấu hình]]\\nEmail: [Email Vinamilk — [chưa cấu hình]]\\nNgười đại diện: [Người đại diện Vinamilk — [chưa cấu hình]]\\nChức vụ: [Chức vụ người đại diện Vinamilk — [chưa cấu hình]]\\n\\nBÊN B (Bên cung cấp dịch vụ/Bên bán): Eurofins Sắc Ký Hải Đăng (Mã: VNM-EXT-011)\\nĐịa chỉ: Lô C, KCN Tân Bình, Quận Tân Phú, TP. Hồ Chí Minh\\nMã số thuế: 0302780011\\nEmail: lab.contract@eurofins-hdlab.example\\nĐiện thoại: (028) 3816 0011\\nNgười đại diện: Hoàng Hải Đăng\\nChức vụ: Người đại diện theo pháp luật\\n\\nHai bên (sau đây gọi riêng là \\\"Bên\\\" và gọi chung là \\\"các Bên\\\") thống nhất ký kết hợp đồng này với các điều khoản sau đây.\"},{\"n\":3,\"title\":\"Mục đích và phạm vi hợp đồng\",\"body\":\"Hợp đồng này xác lập việc Bên B cung cấp dịch vụ kỹ thuật, kiểm nghiệm, bảo trì hệ thống và các dịch vụ liên quan cho Bên A theo phạm vi và tiêu chuẩn chất lượng thống nhất.\"},{\"n\":4,\"title\":\"Dịch vụ cung cấp\",\"body\":\"Bên B cung cấp dịch vụ theo phạm vi công việc, tiến độ và mức chất lượng (SLA) quy định trong phụ lục dịch vụ, bảo đảm nhân sự và thiết bị đáp ứng yêu cầu thực hiện.\"},{\"n\":5,\"title\":\"Quyền và nghĩa vụ của các bên\",\"body\":\"Quyền và nghĩa vụ của Bên A:\\n- Cung cấp thông tin, yêu cầu và tài liệu cần thiết để Bên B thực hiện hợp đồng.\\n- Thanh toán đầy đủ và đúng hạn theo Điều 6.\\n- Kiểm tra, nghiệm thu hàng hóa/dịch vụ theo Điều 8.\\n- Bảo mật thông tin của Bên B theo Điều 9.\\n\\nQuyền và nghĩa vụ của Bên B:\\n- Thực hiện đúng khối lượng, chất lượng và tiến độ theo hợp đồng.\\n- Bảo đảm tính hợp pháp của hàng hóa/dịch vụ và các chứng từ liên quan.\\n- Phối hợp với Bên A trong công tác kiểm tra và xử lý khiếu nại.\\n- Bảo mật thông tin của Bên A theo Điều 9.\"},{\"n\":6,\"title\":\"Giá trị hợp đồng và phương thức thanh toán\",\"body\":\"Tổng giá trị hợp đồng: 4,800,000,000 ₫ (loại tiền: VND).\\nPhương thức thanh toán: Bên A thanh toán phí dịch vụ theo tiến độ hoàn thành được hai bên xác nhận, trong vòng 30 ngày kể từ ngày nghiệm thu và nhận hóa đơn hợp lệ.\\nĐồng tiền thanh toán: VND. Mọi chi phí chuyển khoản do Bên thanh toán chịu.\"},{\"n\":7,\"title\":\"Điều kiện giao nhận và thực hiện\",\"body\":\"Bên B cung cấp dịch vụ theo phạm vi, tiến độ và tiêu chuẩn chất lượng (SLA) được mô tả trong phụ lục dịch vụ của hợp đồng.\"},{\"n\":8,\"title\":\"Yêu cầu chất lượng và kiểm tra\",\"body\":\"Hàng hóa/dịch vụ phải đáp ứng tiêu chuẩn chất lượng theo quy định của pháp luật hiện hành và tiêu chuẩn kỹ thuật được hai bên thống nhất.\\nBên A có quyền kiểm tra, nghiệm thu hàng hóa/dịch vụ trước khi thanh toán. Trường hợp phát hiện sai lệch, Bên A thông báo để Bên B khắc phục hoặc thay thế trong thời hạn hợp lý.\"},{\"n\":9,\"title\":\"Bảo mật và bảo vệ dữ liệu\",\"body\":\"Mỗi Bên có nghĩa vụ giữ bí mật các thông tin của Bên kia mà mình tiếp cận trong quá trình thực hiện hợp đồng, không tiết lộ cho bên thứ ba nếu không có sự đồng ý trước bằng văn bản, trừ trường hợp pháp luật yêu cầu.\\nNghĩa vụ bảo mật này tiếp tục có hiệu lực sau khi hợp đồng chấm dứt.\"},{\"n\":10,\"title\":\"Quyền sở hữu trí tuệ\",\"body\":\"Quyền sở hữu trí tuệ đối với các tài liệu, sáng chế, phần mềm hoặc sản phẩm do một Bên tạo ra trước hoặc độc lập với hợp đồng này vẫn thuộc về Bên đó.\\nCác Bên cam kết tôn trọng quyền sở hữu trí tuệ của nhau và không sử dụng tài sản trí tuệ của Bên kia ngoài phạm vi hợp đồng nếu không có sự đồng ý bằng văn bản.\\nBên B được phép sử dụng phần mềm/tài liệu của Bên A được cấp theo hợp đồng; không sao chép, phân phối lại khi chưa được Bên A đồng ý.\"},{\"n\":11,\"title\":\"Vi phạm hợp đồng và xử phạt\",\"body\":\"Bên nào vi phạm nghĩa vụ theo hợp đồng phải chịu trách nhiệm trước Bên kia và bồi thường thiệt hại theo quy định của pháp luật.\\nTrường hợp chậm thực hiện nghĩa vụ không do lỗi của Bên vi phạm, thời hạn được gia hạn tương ứng với khoảng thời gian chậm trễ do sự kiện bất khả kháng gây ra.\"},{\"n\":12,\"title\":\"Trách nhiệm và bồi thường thiệt hại\",\"body\":\"Trách nhiệm bồi thường của các Bên được xác định trên cơ sở thiệt hại thực tế, mức độ lỗi và quy định của pháp luật.\\nTrừ trường hợp do lỗi cố ý hoặc vi phạm nghĩa vụ bảo mật, tổng trách nhiệm bồi thường của mỗi Bên không vượt quá giá trị hợp đồng.\"},{\"n\":13,\"title\":\"Bất khả kháng\",\"body\":\"Sự kiện bất khả kháng là các sự kiện xảy ra khách quan, không thể lường trước và không thể khắc phục dù đã áp dụng mọi biện pháp cần thiết (thiên tai, hỏa hoạn, dịch bệnh, chiến tranh, thay đổi chính sách...).\\nBên gặp sự kiện bất khả kháng có trách nhiệm thông báo kịp thời cho Bên kia và được miễn trách nhiệm đối với phần nghĩa vụ bị ảnh hưởng trong thời gian sự kiện tồn tại.\"},{\"n\":14,\"title\":\"Thời hạn và gia hạn hợp đồng\",\"body\":\"Hợp đồng có hiệu lực từ ngày 01 Aug 2025 đến ngày 01 Aug 2026, thời hạn 365 ngày (khoảng 12 tháng).\\nViệc gia hạn hợp đồng do hai Bên thỏa thuận bằng văn bản (phụ lục gia hạn) trước ngày hết hạn hợp đồng.\"},{\"n\":15,\"title\":\"Điều kiện chấm dứt hợp đồng\",\"body\":\"Hợp đồng chấm dứt khi: (i) hết thời hạn mà không gia hạn; (ii) hai Bên thỏa thuận chấm dứt; (iii) một Bên vi phạm nghiêm trọng và không khắc phục trong thời hạn hợp lý sau khi được thông báo; (iv) theo quyết định của cơ quan có thẩm quyền.\\nKhi chấm dứt, các nghĩa vụ đã phát sinh trước thời điểm chấm dứt vẫn phải được thực hiện.\"},{\"n\":16,\"title\":\"Giải quyết tranh chấp và luật áp dụng\",\"body\":\"Mọi tranh chấp phát sinh từ hợp đồng được giải quyết trước hết thông qua thương lượng, hòa giải.\\nNếu không giải quyết được trong thời hạn 30 ngày, tranh chấp được đưa ra cơ quan giải quyết tranh chấp có thẩm quyền theo quy định pháp luật Việt Nam. Hợp đồng này được điều chỉnh bởi pháp luật Việt Nam.\"},{\"n\":17,\"title\":\"Điều khoản chung\",\"body\":\"Hợp đồng này và các phụ lục kèm theo là toàn bộ thỏa thuận giữa các Bên về đối tượng của hợp đồng.\\nMọi sửa đổi, bổ sung hợp đồng phải được lập thành văn bản và có chữ ký xác nhận của cả hai Bên.\\nHợp đồng được lập thành 02 (hai) bản có giá trị pháp lý như nhau, mỗi Bên giữ 01 (một) bản.\"},{\"n\":18,\"title\":\"Hiệu lực và chữ ký của các bên\",\"body\":\"Hợp đồng này có hiệu lực kể từ ngày 01 Aug 2025.\\nHai Bên đã đọc, hiểu và đồng ý với toàn bộ nội dung của hợp đồng và cùng ký xác nhận. Chữ ký điện tử của hai Bên sẽ được thể hiện trực tiếp ở phần dưới của hợp đồng này.\"}],\"missing\":[\"Địa chỉ Vinamilk\",\"Mã số thuế Vinamilk\",\"Email Vinamilk\",\"Người đại diện Vinamilk\",\"Chức vụ người đại diện Vinamilk\"]}','3ad94414accb5683fb6dfe9b7e4974ed942feab9bc64ba62fe979121e269a974',1,NULL,'2026-12-11 19:09:11','2026-12-11 19:09:11');
/*!40000 ALTER TABLE `contractcontent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractproposal`
--

DROP TABLE IF EXISTS `contractproposal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractproposal` (
  `ProposalID` int(11) NOT NULL AUTO_INCREMENT,
  `ProposalCode` varchar(20) NOT NULL,
  `ProposalTitle` varchar(200) NOT NULL,
  `ContractTypeID` int(11) NOT NULL,
  `DepartmentID` int(11) NOT NULL,
  `CounterpartyID` int(11) NOT NULL,
  `ProposedByStaffID` varchar(20) NOT NULL,
  `Summary` text DEFAULT NULL,
  `EstimatedValue` decimal(15,2) DEFAULT NULL,
  `Currency` char(3) NOT NULL DEFAULT 'VND',
  `ProposedStartDate` date DEFAULT NULL,
  `ProposedEndDate` date DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `PartnerReviewNote` text DEFAULT NULL,
  `PartnerReviewedBy` int(11) DEFAULT NULL,
  `PartnerReviewedAt` datetime DEFAULT NULL,
  `AdminReviewNote` text DEFAULT NULL,
  `AdminReviewedBy` int(11) DEFAULT NULL,
  `AdminReviewedAt` datetime DEFAULT NULL,
  `ContractID` int(11) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `PartnerDecision` varchar(20) NOT NULL DEFAULT 'Pending',
  `AdminDecision` varchar(20) NOT NULL DEFAULT 'Pending',
  `RequestVersion` int(11) NOT NULL DEFAULT 1,
  `RevisionRequestedBy` varchar(16) DEFAULT NULL,
  `RevisionNote` text DEFAULT NULL,
  `ResubmittedAt` datetime DEFAULT NULL,
  `ResubmittedBy` int(11) DEFAULT NULL,
  `ContractCreatedAt` datetime DEFAULT NULL,
  `ContractCreationNote` text DEFAULT NULL,
  PRIMARY KEY (`ProposalID`),
  UNIQUE KEY `uq_proposal_code` (`ProposalCode`),
  KEY `fk_proposal_type` (`ContractTypeID`),
  KEY `fk_proposal_dept` (`DepartmentID`),
  KEY `fk_proposal_staff` (`ProposedByStaffID`),
  KEY `fk_proposal_partner_rev` (`PartnerReviewedBy`),
  KEY `fk_proposal_admin_rev` (`AdminReviewedBy`),
  KEY `fk_proposal_contract` (`ContractID`),
  KEY `fk_proposal_resubmitter` (`ResubmittedBy`),
  KEY `idx_proposal_status` (`Status`),
  KEY `idx_proposal_cp_status` (`CounterpartyID`,`Status`),
  CONSTRAINT `fk_proposal_admin_rev` FOREIGN KEY (`AdminReviewedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_counterparty` FOREIGN KEY (`CounterpartyID`) REFERENCES `counterparty` (`CounterpartyID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_dept` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_partner_rev` FOREIGN KEY (`PartnerReviewedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_resubmitter` FOREIGN KEY (`ResubmittedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_staff` FOREIGN KEY (`ProposedByStaffID`) REFERENCES `staff` (`StaffID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_proposal_type` FOREIGN KEY (`ContractTypeID`) REFERENCES `contracttype` (`ContractTypeID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_proposal_currency` CHECK (`Currency` in ('VND','USD')),
  CONSTRAINT `ck_proposal_value` CHECK (`EstimatedValue` is null or `EstimatedValue` >= 0),
  CONSTRAINT `ck_proposal_status` CHECK (`Status` in ('Pending','PendingReview','PartnerApproved','PartnerRejected','AdminApproved','AdminRejected','FullyApproved','RevisionRequired','ContractCreated','Withdrawn'))
) ENGINE=InnoDB AUTO_INCREMENT=262 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposal`
--

LOCK TABLES `contractproposal` WRITE;
/*!40000 ALTER TABLE `contractproposal` DISABLE KEYS */;
INSERT INTO `contractproposal` VALUES
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL);
/*!40000 ALTER TABLE `contractproposal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractproposalevent`
--

DROP TABLE IF EXISTS `contractproposalevent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractproposalevent` (
  `EventID` bigint(20) NOT NULL AUTO_INCREMENT,
  `ProposalID` int(11) NOT NULL,
  `RequestVersion` int(11) NOT NULL,
  `EventType` varchar(40) NOT NULL,
  `Party` varchar(16) DEFAULT NULL,
  `ActorAccountID` int(11) DEFAULT NULL,
  `Note` text DEFAULT NULL,
  `Details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`Details`)),
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`EventID`),
  KEY `fk_prop_event_actor` (`ActorAccountID`),
  KEY `idx_prop_event_proposal` (`ProposalID`,`EventID`),
  KEY `idx_prop_event_version` (`ProposalID`,`RequestVersion`),
  CONSTRAINT `fk_prop_event_actor` FOREIGN KEY (`ActorAccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_prop_event_proposal` FOREIGN KEY (`ProposalID`) REFERENCES `contractproposal` (`ProposalID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=729 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposalevent`
--

LOCK TABLES `contractproposalevent` WRITE;
/*!40000 ALTER TABLE `contractproposalevent` DISABLE KEYS */;
INSERT INTO `contractproposalevent` VALUES
(1,1,1,'Submitted',NULL,2,'Request submitted for independent Admin and External review.','{\"code\":\"CP-2026-001\"}','2026-12-11 17:56:35'),
(2,1,1,'PartnerApproved','partner',6,'ok','{\"both_approved\":false}','2026-12-11 17:57:10'),
(3,1,1,'AdminApproved','admin',1,'ok','{\"both_approved\":true}','2026-12-11 17:57:48'),
(4,1,1,'OfficialContractCreated',NULL,1,'Official contract VM-2026-009 created automatically.','{\"contractId\":30,\"contractCode\":\"VM-2026-009\"}','2026-12-11 17:57:48'),
(5,1,1,'OfficialContractFinalized',NULL,1,'Official contract document finalized (version v1).','{\"contractId\":30,\"versionId\":39}','2026-12-11 17:57:48'),
(6,1,1,'SignatureInitiated',NULL,1,'Waiting for a valid signing authorization from the counterparty for this exact content.','{\"contractId\":30,\"state\":\"InProgress\"}','2026-12-11 17:57:48');
/*!40000 ALTER TABLE `contractproposalevent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractrequest`
--

DROP TABLE IF EXISTS `contractrequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractrequest` (
  `RequestID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `RequestedBy` int(11) NOT NULL,
  `RequestType` varchar(30) NOT NULL,
  `AssignedSide` varchar(20) NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Description` text DEFAULT NULL,
  `RequestedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `ResponseNote` text DEFAULT NULL,
  `RespondedBy` int(11) DEFAULT NULL,
  `RespondedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`RequestID`),
  KEY `fk_request_requestedby` (`RequestedBy`),
  KEY `fk_request_respondedby` (`RespondedBy`),
  KEY `idx_request_contract_status` (`ContractID`,`Status`),
  CONSTRAINT `fk_request_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_request_requestedby` FOREIGN KEY (`RequestedBy`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_request_respondedby` FOREIGN KEY (`RespondedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `ck_request_type` CHECK (`RequestType` in ('Revision','Supplement','ExternalReview','InternalApproval')),
  CONSTRAINT `ck_request_side` CHECK (`AssignedSide` in ('Internal','Counterparty')),
  CONSTRAINT `ck_request_status` CHECK (`Status` in ('Pending','InProgress','Completed','Cancelled'))
) ENGINE=InnoDB AUTO_INCREMENT=268 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractrequest`
--

LOCK TABLES `contractrequest` WRITE;
/*!40000 ALTER TABLE `contractrequest` DISABLE KEYS */;
INSERT INTO `contractrequest` VALUES
(1,1,2,'Supplement','Counterparty','Completed','Đề nghị bổ sung Bảo hiểm trách nhiệm dân sự hàng hóa trước khi ký chính thức.','2026-01-03 09:00:00','Đã tải lên bản gốc Bảo hiểm trách nhiệm dân sự hàng hóa.',6,'2026-01-05 09:30:00'),
(2,6,1,'Revision','Internal','Pending','Cần bổ sung điều khoản cam kết bồi thường thiệt hại đột mái xưởng khi giông lốc và giấy chứng nhận kiểm định an toàn PCCC mới nhất.','2026-10-04 10:15:00',NULL,NULL,NULL),
(3,7,2,'Supplement','Counterparty','Pending','Đề nghị đối tác nộp bản gốc thư bảo lãnh thực hiện hợp đồng.','2026-10-04 16:00:00',NULL,NULL,NULL),
(4,2,2,'InternalApproval','Internal','InProgress','Trình Lãnh đạo ký duyệt điện tử hợp đồng cung ứng nguyên liệu sữa tươi và phụ gia.','2026-10-04 14:00:00',NULL,NULL,NULL),
(5,4,2,'ExternalReview','Counterparty','Pending','Gửi bản dự thảo SLA cho Tech Solutions Vietnam xem xét các chỉ tiêu hỗ trợ kỹ thuật.','2026-10-05 09:00:00',NULL,NULL,NULL),
(6,31,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test A','2026-12-11 18:31:09','Dual approval completed — converted to Official Contract',4,'2026-12-11 18:31:55'),
(7,32,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test B','2026-12-11 18:32:31','Dual approval completed — converted to Official Contract',1,'2026-12-11 18:32:47'),
(8,33,2,'InternalApproval','Internal','InProgress','Contract submitted for review: Dual Approval Test C','2026-12-11 18:33:01',NULL,NULL,NULL),
(9,34,2,'InternalApproval','Internal','InProgress','Contract submitted for review: Dual Approval Test D','2026-12-11 18:33:56',NULL,NULL,NULL),
(10,35,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test E','2026-12-11 18:34:08','Dual approval completed — converted to Official Contract',1,'2026-12-11 18:34:13'),
(11,36,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test F','2026-12-11 18:34:47','Dual approval completed — converted to Official Contract',1,'2026-12-11 18:35:13'),
(12,37,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test G','2026-12-11 18:35:23','Dual approval completed — converted to Official Contract',4,'2026-12-11 18:35:29');
/*!40000 ALTER TABLE `contractrequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractsignature`
--

DROP TABLE IF EXISTS `contractsignature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractsignature` (
  `SignatureID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `DocumentID` int(11) DEFAULT NULL,
  `VersionID` int(11) DEFAULT NULL,
  `ContractVersionNumber` int(11) DEFAULT NULL,
  `WorkflowStatus` varchar(24) NOT NULL DEFAULT 'PendingExternal',
  `ExternalAccountID` int(11) DEFAULT NULL,
  `ExternalStatus` varchar(24) NOT NULL DEFAULT 'Pending',
  `ExternalConfirmedAt` datetime DEFAULT NULL,
  `ExternalNote` text DEFAULT NULL,
  `AdminAccountID` int(11) DEFAULT NULL,
  `AdminStatus` varchar(24) NOT NULL DEFAULT 'Pending',
  `AdminConfirmedAt` datetime DEFAULT NULL,
  `AdminNote` text DEFAULT NULL,
  `DocumentHash` char(64) NOT NULL,
  `SignatureReference` varchar(64) DEFAULT NULL,
  `Provider` varchar(32) NOT NULL DEFAULT 'internal',
  `ProviderStatus` varchar(32) DEFAULT NULL,
  `SignedFilePath` varchar(500) DEFAULT NULL,
  `SignedFileHash` char(64) DEFAULT NULL,
  `SignedAt` datetime DEFAULT NULL,
  `InitiatedBy` int(11) DEFAULT NULL,
  `InitiatedAt` datetime DEFAULT NULL,
  `CompletedAt` datetime DEFAULT NULL,
  `FailureReason` text DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `SignedVersionKey` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`SignatureID`),
  UNIQUE KEY `uq_signature_signed_version` (`SignedVersionKey`),
  KEY `fk_signature_document` (`DocumentID`),
  KEY `fk_signature_external` (`ExternalAccountID`),
  KEY `fk_signature_admin` (`AdminAccountID`),
  KEY `fk_signature_initiator` (`InitiatedBy`),
  KEY `idx_signature_contract` (`ContractID`,`WorkflowStatus`),
  KEY `idx_signature_version` (`VersionID`),
  CONSTRAINT `fk_signature_admin` FOREIGN KEY (`AdminAccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_signature_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_signature_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_signature_external` FOREIGN KEY (`ExternalAccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_signature_initiator` FOREIGN KEY (`InitiatedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_signature_version` FOREIGN KEY (`VersionID`) REFERENCES `contractversion` (`VersionID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractsignature`
--

LOCK TABLES `contractsignature` WRITE;
/*!40000 ALTER TABLE `contractsignature` DISABLE KEYS */;
INSERT INTO `contractsignature` VALUES
(25,30,34,39,1,'Signed',6,'Confirmed','2026-12-11 17:59:15',NULL,1,'Confirmed','2026-12-11 17:58:10','ok','c1259b475861d432b0b98a115175e1d51ecdecda746c2a935f4e6e983f7fa840','SIG-20261211-957AA214CD63','internal','internal-verified','storage/signatures/sig-30-v39-sig-20261211-957aa214cd63.pdf','4bb0b00a19ba4847d340ba8111d9226cdac356a7dc4e9037c444bbeb19e3779b','2026-12-11 11:59:15',1,'2026-12-11 17:57:48','2026-12-11 11:59:15',NULL,'2026-12-11 17:57:48','2026-12-11 17:59:15','30:39');
/*!40000 ALTER TABLE `contractsignature` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractsignatureauthorization`
--

DROP TABLE IF EXISTS `contractsignatureauthorization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractsignatureauthorization` (
  `AuthorizationID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `ContentID` int(11) DEFAULT NULL,
  `Party` varchar(16) NOT NULL,
  `AccountID` int(11) DEFAULT NULL,
  `SignerName` varchar(200) NOT NULL,
  `SignerTitle` varchar(200) DEFAULT NULL,
  `ConsentText` varchar(500) NOT NULL,
  `ContentHash` char(64) NOT NULL,
  `AuthorizedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `RevokedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`AuthorizationID`),
  UNIQUE KEY `uq_sig_auth_party_hash` (`ContractID`,`Party`,`ContentHash`),
  KEY `fk_sig_auth_account` (`AccountID`),
  KEY `idx_sig_auth_contract` (`ContractID`,`Party`),
  CONSTRAINT `fk_sig_auth_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sig_auth_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractsignatureauthorization`
--

LOCK TABLES `contractsignatureauthorization` WRITE;
/*!40000 ALTER TABLE `contractsignatureauthorization` DISABLE KEYS */;
INSERT INTO `contractsignatureauthorization` VALUES
(1,30,1,'admin',1,'TS. Vũ Đình Khoa','Manager/Admin','I have read the contract content above and I explicitly authorize Vinamilk to apply my electronic signature to this exact version.','12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4','2026-12-11 17:58:10',NULL),
(2,30,1,'external',6,'Nguyễn Văn An','Giám đốc Vận hành Đối tác','I have read the contract content above and I explicitly authorize Vinamilk to apply my electronic signature to this exact version.','12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4','2026-12-11 17:59:15',NULL);
/*!40000 ALTER TABLE `contractsignatureauthorization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractsignatureevent`
--

DROP TABLE IF EXISTS `contractsignatureevent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractsignatureevent` (
  `EventID` bigint(20) NOT NULL AUTO_INCREMENT,
  `SignatureID` int(11) NOT NULL,
  `ContractID` int(11) NOT NULL,
  `EventType` varchar(48) NOT NULL,
  `ActorAccountID` int(11) DEFAULT NULL,
  `ActorRole` varchar(20) DEFAULT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `Details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`Details`)),
  `PrevHash` char(64) DEFAULT NULL,
  `EventHash` char(64) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`EventID`),
  KEY `fk_sigevent_contract` (`ContractID`),
  KEY `fk_sigevent_actor` (`ActorAccountID`),
  KEY `idx_sigevent_signature` (`SignatureID`,`EventID`),
  CONSTRAINT `fk_sigevent_actor` FOREIGN KEY (`ActorAccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sigevent_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_sigevent_signature` FOREIGN KEY (`SignatureID`) REFERENCES `contractsignature` (`SignatureID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractsignatureevent`
--

LOCK TABLES `contractsignatureevent` WRITE;
/*!40000 ALTER TABLE `contractsignatureevent` DISABLE KEYS */;
INSERT INTO `contractsignatureevent` VALUES
(49,25,30,'AUTOMATIC_SIGNING_STARTED',1,'system','Official contract version v1 finalized. Automatic signing started; both parties must have authorized this version.','{\"VersionID\":39,\"DocumentHash\":\"c1259b475861d432b0b98a115175e1d51ecdecda746c2a935f4e6e983f7fa840\"}',NULL,'44130b20becb6b232ac7a189768afabc24ad1b4d59403a4d3f407dab68769325','2026-12-11 11:57:48'),
(50,25,30,'AUTHORIZATION_GIVEN',1,'admin','Vinamilk authorized electronic signing of the reviewed version.','{\"ContentHash\":\"12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4\",\"VersionID\":39,\"Note\":\"ok\"}','44130b20becb6b232ac7a189768afabc24ad1b4d59403a4d3f407dab68769325','6ce1e2184b210111eec8df0b791513af3885bdf8e7c41e4c6b25e2d31f2b2c03','2026-12-11 11:58:10'),
(51,25,30,'AUTHORIZATION_GIVEN',6,'external','Counterparty authorized electronic signing of the reviewed version.','{\"ContentHash\":\"12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4\",\"VersionID\":39,\"Note\":null}','6ce1e2184b210111eec8df0b791513af3885bdf8e7c41e4c6b25e2d31f2b2c03','525e46beb3a8dcb35277ea1ec1b7bcef58b3d890dd4550916a050236f8c8fba1','2026-12-11 11:59:15'),
(52,25,30,'BOTH_PARTIES_AUTHORIZED',NULL,'system','Both parties authorized the same finalized contract content. Automatic signing started.','{\"ContentHash\":\"12b8e3827feb1ebc6d40f8c1397858d7cfe3fdc9805f36adb278d4cc29ab17e4\",\"VersionID\":39}','525e46beb3a8dcb35277ea1ec1b7bcef58b3d890dd4550916a050236f8c8fba1','56ca1c0a2a63d46f7b1660238fb41ab7d48dc25201dbec9a2bae4987bb6512b0','2026-12-11 11:59:15'),
(53,25,30,'SIGNING_COMPLETED',6,'system','Contract signed electronically. Reference SIG-20261211-957AA214CD63.','{\"SignatureReference\":\"SIG-20261211-957AA214CD63\",\"DocumentHash\":\"c1259b475861d432b0b98a115175e1d51ecdecda746c2a935f4e6e983f7fa840\",\"SignedFileHash\":\"4bb0b00a19ba4847d340ba8111d9226cdac356a7dc4e9037c444bbeb19e3779b\",\"VersionID\":39}','56ca1c0a2a63d46f7b1660238fb41ab7d48dc25201dbec9a2bae4987bb6512b0','3c8f0a3e4cec0df1ff8c6cbe752801526f7ba50852b257e8b6cd94595cbdcc6f','2026-12-11 11:59:15');
/*!40000 ALTER TABLE `contractsignatureevent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contracttype`
--

DROP TABLE IF EXISTS `contracttype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contracttype` (
  `ContractTypeID` int(11) NOT NULL AUTO_INCREMENT,
  `TypeName` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ContractTypeID`),
  UNIQUE KEY `uq_contracttype_name` (`TypeName`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contracttype`
--

LOCK TABLES `contracttype` WRITE;
/*!40000 ALTER TABLE `contracttype` DISABLE KEYS */;
INSERT INTO `contracttype` VALUES
(1,'HĐ Nhà cung cấp','Hợp đồng mua nguyên liệu, vật tư, bao bì',1),
(2,'HĐ Khách hàng','Hợp đồng phân phối, bán hàng cho nhà phân phối / đại lý',1),
(3,'HĐ Dịch vụ','Hợp đồng dịch vụ kỹ thuật, kiểm nghiệm, bảo trì hệ thống',1),
(4,'HĐ Vận chuyển','Hợp đồng vận tải và kho bãi',1),
(5,'HĐ Đối tác chiến lược','Hợp đồng hợp tác dài hạn, nghiên cứu và phát triển',1),
(6,'HĐ Khác','Các loại hợp đồng không thuộc nhóm trên',1);
/*!40000 ALTER TABLE `contracttype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractversion`
--

DROP TABLE IF EXISTS `contractversion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractversion` (
  `VersionID` int(11) NOT NULL AUTO_INCREMENT,
  `DocumentID` int(11) NOT NULL,
  `VersionNumber` int(11) NOT NULL,
  `FilePath` varchar(500) NOT NULL,
  `FileSize` bigint(20) DEFAULT NULL,
  `FileHash` char(64) DEFAULT NULL,
  `UploadedBy` int(11) NOT NULL,
  `ChangeSummary` text DEFAULT NULL,
  `IsCurrent` tinyint(1) NOT NULL DEFAULT 1,
  `UploadedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`VersionID`),
  UNIQUE KEY `uq_document_version` (`DocumentID`,`VersionNumber`),
  KEY `fk_version_uploadedby` (`UploadedBy`),
  KEY `idx_version_document_current` (`DocumentID`,`IsCurrent`),
  CONSTRAINT `fk_version_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_version_uploadedby` FOREIGN KEY (`UploadedBy`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_version_number` CHECK (`VersionNumber` >= 1),
  CONSTRAINT `ck_version_filesize` CHECK (`FileSize` is null or `FileSize` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=1024 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractversion`
--

LOCK TABLES `contractversion` WRITE;
/*!40000 ALTER TABLE `contractversion` DISABLE KEYS */;
INSERT INTO `contractversion` VALUES
(1,1,1,'/storage/contracts/2025/VM-2026-001/VM_2026_001_Transportation_Master_v1.pdf',4718592,'62bb379626d04d7c3c616eb81af3aafc7065992cf2cef28cdc011d2445effcdb',2,'Bản dự thảo gửi thẩm định pháp lý',0,'2025-12-20 11:00:00'),
(2,1,2,'/storage/contracts/2026/VM-2026-001/VM_2026_001_Transportation_Master_Signed_v2.pdf',5033165,'97a84794a0361c32f9d7ddb96a4a2917b3b11e9f9ccecd932fe818e83c6fa3e7',2,'Bản chính thức đã ký số (Final)',1,'2026-01-02 10:00:00'),
(3,2,1,'/storage/contracts/2026/VM-2026-001/Phu_Luc_1_Don_Gia_Va_Chi_Tieu_SLA_v1.pdf',1468006,'2f783bc4ac79403ce3c4730b00cbe26c215ca1a0dca374ca17d457ca0947d477',2,'Phụ lục 1 - Đơn giá và chỉ tiêu SLA (v1.0)',1,'2026-01-02 10:30:00'),
(4,3,1,'/storage/contracts/2026/VM-2026-001/Bao_Hiem_Trach_Nhiem_Dan_Su_Hang_Hoa_v1.pdf',3250586,'ab20a4d25e73a677e48980ff672dcf9f69dd1642208b674dea2a167a962cb45b',6,'Bản gốc bảo hiểm do đối tác nộp (v1.0)',1,'2026-01-05 09:20:00'),
(5,4,1,'/storage/contracts/2026/VM-2026-002/VM_2026_002_RawMaterial_MinhPhat_v1.pdf',5138022,'155fced01abe8263f37d22cc102e52fea2fe2bc10d03b010ff53c293b817a2d5',2,'Dự thảo ban đầu (v1.0)',0,'2026-10-01 16:00:00'),
(6,4,2,'/storage/contracts/2026/VM-2026-002/VM_2026_002_RawMaterial_MinhPhat_v2.pdf',5242880,'72807a26ac84762f7b3c51a899f9952186479a2d0021d7293ef8cb0cfaf2650d',2,'Cập nhật điều khoản giá và phạt chậm giao (v1.1)',0,'2026-10-02 11:00:00'),
(7,4,3,'/storage/contracts/2026/VM-2026-002/VM_2026_002_RawMaterial_MinhPhat_v3.pdf',5452595,'d8f76133f0b3b89268a786c12d573eb17305ecf113e715ed303d4c0cbf42fa1b',2,'Hiệu chỉnh theo góp ý của Pháp chế (v1.2)',1,'2026-10-03 09:00:00'),
(8,5,1,'/storage/contracts/2026/VM-2026-002/Chung_Nhan_ISO_22000_MinhPhat_v1.pdf',2621440,'4baa80c794a19d81e6d2f5ddbb4b1993a1d3afaf7ceead0d4cd0cc3f9daa8cc4',7,'Chứng nhận ISO 22000 do đối tác nộp (v1.0)',1,'2026-10-02 15:00:00'),
(9,6,1,'/storage/contracts/2025/VM-2026-003/VM_2026_003_Distributor_Agreement_AnPhu_v1.pdf',6396314,'aeb64721ac3b0714922d52b813e49a08135510717b13a77f682699d7c34f3621',2,'Bản chính thức đã ký (Final)',1,'2025-11-01 09:00:00'),
(10,7,1,'/storage/contracts/2025/VM-2026-003/Thu_Bao_Lanh_Ngan_Hang_BIDV_CanTho_v1.pdf',1887437,'bcc3ece72f1c468cec3677a4c7e60b7cf61802bdc43e5b83cd4749b670de661a',8,'Thư bảo lãnh ngân hàng do đối tác nộp (v1.0)',1,'2025-10-25 14:30:00'),
(11,8,1,'/storage/contracts/2026/VM-2026-004/VM_2026_004_SAP_Maintenance_SLA_Draft_v1.pdf',3565158,'8a6b2f46ec4d0ca74dbc9056a63c44642b91a7c681f6e0080c7cd636a197d7b9',2,'Dự thảo hợp đồng và SLA (v1.0)',1,'2026-10-03 13:30:00'),
(12,9,1,'/storage/contracts/2026/VM-2026-005/MOU_TetraPak_Vinamilk_CircularPackaging_v1.pdf',2202009,'65d7833b9fb0ef7c7d491836d7774fa68f3dcf94fdfaf955807b1eb5c75179ac',2,'Bản MOU dự thảo (v0.9)',1,'2026-10-04 11:00:00'),
(13,10,1,'/storage/contracts/2026/VM-2026-006/VM_2026_006_Solar_PPA_GreenTech_v1.pdf',4928307,'2aa5ab0c2b65a9f0ae6297e97898a9e2ee55de434b958df86089684b79347abf',2,'Bản gốc nhận từ đối tác (v1.0)',1,'2026-09-30 10:00:00'),
(14,11,1,'/storage/contracts/2025/VM-2025-019/Eurofins_Testing_Master_2025_v1.pdf',3355443,'baef00916f995856b71b1c5a75d696721cfd9bdd3a79f1fbe31f318d96651da8',2,'Bản chính thức đã ký (Final)',1,'2025-08-01 09:00:00'),
(15,12,1,'/storage/contracts/2026/VM-2026-008/VM_2026_008_Alfalfa_Hay_Approved_v1.pdf',4718592,'5f054d7724534125cc6fe1680d22ce88306c76a2effd3e08ccbea30778c18d27',2,'Bản đã được Lãnh đạo phê duyệt (Final)',1,'2026-10-04 09:30:00'),
(16,13,1,'/storage/contracts/2026/VM-2025-045/VM_2025_045_ThanhLyHopDong_BinhDuong_v1.pdf',2516582,'ecdc2c2af0d26f9eb8e47a25e0ad0c4d2d2751f5defa54e0dc761a4ace0507dd',2,'Biên bản thanh lý hợp đồng (Final)',1,'2026-01-15 15:00:00'),
(39,34,1,'/storage/documents/VM-2026-009_MainContract_20261211_115748_388fb432.pdf',1084609,'0ce54f7aa4bfc4a40b01b4feff0ac08be23414613ca34bb295fc382727ab0e9b',1,'Generated from structured contract content',1,'2026-12-11 17:57:48');
/*!40000 ALTER TABLE `contractversion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `counterparty`
--

DROP TABLE IF EXISTS `counterparty`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `counterparty` (
  `CounterpartyID` int(11) NOT NULL AUTO_INCREMENT,
  `CounterpartyCode` varchar(20) NOT NULL,
  `CompanyName` varchar(200) NOT NULL,
  `CounterpartyType` varchar(30) NOT NULL,
  `TaxCode` varchar(20) NOT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `LegalRepresentative` varchar(100) DEFAULT NULL,
  `BusinessLicense` varchar(255) DEFAULT NULL,
  `ApprovalStatus` varchar(20) NOT NULL DEFAULT 'Pending',
  `RejectionReason` varchar(500) DEFAULT NULL,
  `ProposedBy` varchar(20) NOT NULL,
  `ProposedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `DecidedBy` varchar(20) DEFAULT NULL,
  `DecidedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`CounterpartyID`),
  UNIQUE KEY `uq_counterparty_code` (`CounterpartyCode`),
  UNIQUE KEY `uq_counterparty_tax` (`TaxCode`),
  KEY `fk_counterparty_proposedby` (`ProposedBy`),
  KEY `fk_counterparty_decidedby` (`DecidedBy`),
  KEY `idx_counterparty_status` (`ApprovalStatus`),
  CONSTRAINT `fk_counterparty_decidedby` FOREIGN KEY (`DecidedBy`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_counterparty_proposedby` FOREIGN KEY (`ProposedBy`) REFERENCES `staff` (`StaffID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_counterparty_type` CHECK (`CounterpartyType` in ('Supplier','Customer','ServiceProvider')),
  CONSTRAINT `ck_counterparty_status` CHECK (`ApprovalStatus` in ('Pending','Active','Rejected','Suspended'))
) ENGINE=InnoDB AUTO_INCREMENT=218 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `counterparty`
--

LOCK TABLES `counterparty` WRITE;
/*!40000 ALTER TABLE `counterparty` DISABLE KEYS */;
INSERT INTO `counterparty` VALUES
(1,'VNM-EXT-001','ABC Logistics Co., Ltd.','ServiceProvider','0314892019','KCN Sóng Thần 2, Dĩ An, Tỉnh Bình Dương','an.nguyen@abclogistics.vn','(028) 3892 1199','Nguyễn Văn An','0314892019 do Sở KH&ĐT Tỉnh Bình Dương cấp','Active',NULL,'VNM-104','2025-11-10 09:30:00','VNM-001','2025-11-11 14:00:00'),
(2,'VNM-EXT-002','Minh Phát Ingredients JSC','Supplier','3700891234','KCN VSIP 1, Thuận An, Tỉnh Bình Dương','phat.lm@minhphat-dairy.vn','(0274) 3756 1234','Lê Minh Phát','3700891234 do Sở KH&ĐT Tỉnh Bình Dương cấp','Active',NULL,'VNM-104','2025-12-01 10:15:00','VNM-001','2025-12-02 09:00:00'),
(3,'VNM-EXT-003','An Phú Distribution Co., Ltd.','Customer','1801239871','Đại lộ Hòa Bình, Ninh Kiều, Cần Thơ','hong.vo@anphu-dist.com.vn','(0292) 3812 4560','Võ Thị Hồng','1801239871 do Sở KH&ĐT TP. Cần Thơ cấp','Active',NULL,'VNM-104','2025-10-15 08:30:00','VNM-001','2025-10-16 10:00:00'),
(4,'VNM-EXT-004','Tech Solutions Vietnam','ServiceProvider','0312984512','Tòa nhà Landmark 81, Bình Thạnh, TP. Hồ Chí Minh','kiet.dang@techsolutions.vn','(028) 3822 8100','Đặng Tuấn Kiệt','0312984512 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Active',NULL,'VNM-104','2026-05-15 14:00:00','VNM-001','2026-05-16 09:30:00'),
(5,'VNM-EXT-005','Vận tải & Kho lạnh Tân Cảng Logistics','ServiceProvider','0317829101','Cảng Cát Lái, Phường Cát Lái, TP. Thủ Đức, TP. Hồ Chí Minh','dung.dq@tancang-coldchain.vn','(028) 3742 5500','Đoàn Quốc Dũng','0317829101 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Pending',NULL,'VNM-104','2026-10-04 15:30:00',NULL,NULL),
(6,'VNM-EXT-006','Công ty TNHH Bao bì Sinh học Á Châu','Supplier','0319882314','KCN Lê Minh Xuân 3, Huyện Bình Chánh, TP. Hồ Chí Minh','linh.pham@asiabiopack.com.vn','(028) 3766 2200','Phạm Thùy Linh','0319882314 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Pending',NULL,'VNM-104','2026-10-05 08:00:00',NULL,NULL),
(7,'VNM-EXT-007','Công ty CP Vận tải Quốc tế Nam Hải','ServiceProvider','0311223344','Số 45 Nguyễn Tất Thành, Phường 13, Quận 4, TP. Hồ Chí Minh','hai.vn@namhaitrans.vn','(028) 3940 7788','Vũ Nam Hải','0311223344 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Rejected','Hồ sơ phương tiện không đạt chứng nhận kiểm định lạnh','VNM-104','2026-09-25 11:00:00','VNM-001','2026-09-27 10:00:00'),
(8,'VNM-EXT-008','Doanh nghiệp Điệp An','Customer','23070591','21 ngõ 62 Phùng Khoang, Nam Từ Liêm, Hà Nội','hoaiann220@gmail.com','(024) 3556 9021','Vũ Khắc Điệp','23070591 do Sở KH&ĐT TP. Hà Nội cấp','Active',NULL,'VNM-001','2026-10-05 11:23:00','VNM-001','2026-10-05 11:25:00'),
(9,'VNM-EXT-009','Tetra Pak Indochina Ltd','Supplier','0301450009','Tầng 12, Tòa nhà Bitexco, Quận 1, TP. Hồ Chí Minh','thanh.ha@tetrapak-indochina.example','(028) 3915 0009','Nguyễn Thanh Hà','0301450009 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Active',NULL,'VNM-104','2026-06-01 09:00:00','VNM-001','2026-06-02 11:00:00'),
(10,'VNM-EXT-010','GreenTech Energy Solutions JSC','ServiceProvider','0312650010','Khu Công nghệ cao, TP. Thủ Đức, TP. Hồ Chí Minh','minh.tuan@greentech-energy.example','(028) 3736 0010','Lê Minh Tuấn','0312650010 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Active',NULL,'VNM-104','2026-04-20 10:00:00','VNM-001','2026-04-21 09:00:00'),
(11,'VNM-EXT-011','Eurofins Sắc Ký Hải Đăng','ServiceProvider','0302780011','Lô C, KCN Tân Bình, Quận Tân Phú, TP. Hồ Chí Minh','lab.contract@eurofins-hdlab.example','(028) 3816 0011','Hoàng Hải Đăng','0302780011 do Sở KH&ĐT TP. Hồ Chí Minh cấp','Active',NULL,'VNM-104','2025-06-20 09:00:00','VNM-001','2025-06-21 10:00:00'),
(12,'VNM-EXT-012','Nông nghiệp Mộc Châu JSC','Supplier','5500230012','Tiểu khu 26, Thị trấn Mộc Châu, Tỉnh Sơn La','quan.le@mocchau-agri.example','(0212) 386 0012','Lê Văn Quân','5500230012 do Sở KH&ĐT Tỉnh Sơn La cấp','Active',NULL,'VNM-104','2026-03-15 08:30:00','VNM-001','2026-03-16 14:00:00'),
(13,'VNM-EXT-013','Công ty TNHH Bao bì Bình Dương','Supplier','3700640013','KCN Mỹ Phước 2, Thị xã Bến Cát, Tỉnh Bình Dương','phuong.tran@binhduong-packaging.example','(0274) 355 0013','Trần Thị Phương','3700640013 do Sở KH&ĐT Tỉnh Bình Dương cấp','Active',NULL,'VNM-104','2024-01-10 09:00:00','VNM-001','2024-01-11 10:00:00');
/*!40000 ALTER TABLE `counterparty` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `DepartmentID` int(11) NOT NULL AUTO_INCREMENT,
  `DepartmentName` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`DepartmentID`),
  UNIQUE KEY `uq_department_name` (`DepartmentName`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES
(1,'Legal','Ban Pháp chế & Quản trị Hợp đồng'),
(2,'Procurement','Ban Thu mua & Mua sắm'),
(3,'Logistics','Ban Logistics & Vận tải');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digitalsignaturecertificate`
--

DROP TABLE IF EXISTS `digitalsignaturecertificate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `digitalsignaturecertificate` (
  `CertificateID` int(11) NOT NULL AUTO_INCREMENT,
  `ProviderID` int(11) NOT NULL,
  `CertificateAlias` varchar(120) NOT NULL,
  `SerialNumber` varchar(120) NOT NULL,
  `SubjectDN` varchar(255) NOT NULL,
  `IssuerDN` varchar(255) NOT NULL,
  `KeyAlgorithm` varchar(24) NOT NULL DEFAULT 'RSA',
  `KeySize` int(11) NOT NULL DEFAULT 2048,
  `OwnerAccountID` int(11) DEFAULT NULL,
  `ValidFrom` datetime NOT NULL,
  `ValidTo` datetime NOT NULL,
  `Status` varchar(16) NOT NULL DEFAULT 'Active',
  `RevokedAt` datetime DEFAULT NULL,
  `RevocationReason` varchar(255) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CertificateID`),
  UNIQUE KEY `uq_dsig_certificate_serial` (`SerialNumber`),
  KEY `fk_dsig_cert_owner` (`OwnerAccountID`),
  KEY `fk_dsig_cert_creator` (`CreatedBy`),
  KEY `idx_dsig_cert_status` (`Status`,`ValidTo`),
  KEY `idx_dsig_cert_provider` (`ProviderID`),
  CONSTRAINT `fk_dsig_cert_creator` FOREIGN KEY (`CreatedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_cert_owner` FOREIGN KEY (`OwnerAccountID`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_cert_provider` FOREIGN KEY (`ProviderID`) REFERENCES `digitalsignatureprovider` (`ProviderID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsignaturecertificate`
--

LOCK TABLES `digitalsignaturecertificate` WRITE;
/*!40000 ALTER TABLE `digitalsignaturecertificate` DISABLE KEYS */;
INSERT INTO `digitalsignaturecertificate` VALUES
(1,1,'Vinamilk Demo Signer A (VNPT)','DEMO-VNPT-0001','CN=Vinamilk Demo Signer A, O=Vinamilk, C=VN','CN=VNPT Demo CA, O=VNPT, C=VN','RSA',2048,NULL,'2026-10-12 20:40:27','2027-10-07 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(2,2,'Vinamilk Demo Signer B (Viettel)','DEMO-VIETTEL-0002','CN=Vinamilk Demo Signer B, O=Vinamilk, C=VN','CN=Viettel Demo CA, O=Viettel, C=VN','RSA',2048,NULL,'2026-01-05 20:40:27','2026-12-31 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(3,3,'Expired Demo Certificate C (FPT)','DEMO-FPT-0003','CN=Vinamilk Demo Signer C, O=Vinamilk, C=VN','CN=FPT Demo CA, O=FPT, C=VN','RSA',2048,NULL,'2025-11-06 20:40:27','2026-12-01 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27');
/*!40000 ALTER TABLE `digitalsignaturecertificate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digitalsignatureprovider`
--

DROP TABLE IF EXISTS `digitalsignatureprovider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `digitalsignatureprovider` (
  `ProviderID` int(11) NOT NULL AUTO_INCREMENT,
  `ProviderCode` varchar(32) NOT NULL,
  `ProviderName` varchar(120) NOT NULL,
  `ProviderType` varchar(60) NOT NULL DEFAULT 'Remote CA (Demo)',
  `EndpointURL` varchar(255) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `IsDemo` tinyint(1) NOT NULL DEFAULT 1,
  `Status` varchar(16) NOT NULL DEFAULT 'Active',
  `CreatedBy` int(11) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ProviderID`),
  UNIQUE KEY `uq_dsig_provider_code` (`ProviderCode`),
  KEY `fk_dsig_provider_creator` (`CreatedBy`),
  CONSTRAINT `fk_dsig_provider_creator` FOREIGN KEY (`CreatedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsignatureprovider`
--

LOCK TABLES `digitalsignatureprovider` WRITE;
/*!40000 ALTER TABLE `digitalsignatureprovider` DISABLE KEYS */;
INSERT INTO `digitalsignatureprovider` VALUES
(1,'VNPT_SMARTCA','VNPT SmartCA','Remote CA (Demo)','https://demo.invalid/vnpt-smartca','Sample remote signing provider used for demonstration only. No live connection.',1,'Active',NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(2,'VIETTEL_MYSIGN','Viettel MySign','Remote CA (Demo)','https://demo.invalid/viettel-mysign','Sample remote signing provider used for demonstration only. No live connection.',1,'Active',NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(3,'FPT_CA','FPT-CA','Remote CA (Demo)','https://demo.invalid/fpt-ca','Sample remote signing provider used for demonstration only. No live connection.',1,'Inactive',NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27');
/*!40000 ALTER TABLE `digitalsignatureprovider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digitalsigningrecord`
--

DROP TABLE IF EXISTS `digitalsigningrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `digitalsigningrecord` (
  `RecordID` int(11) NOT NULL AUTO_INCREMENT,
  `RequestID` int(11) NOT NULL,
  `CertificateID` int(11) DEFAULT NULL,
  `SignerAccountID` int(11) NOT NULL,
  `SignerName` varchar(200) NOT NULL,
  `SignerTitle` varchar(200) DEFAULT NULL,
  `SignerRole` varchar(24) DEFAULT NULL,
  `SignedAt` datetime NOT NULL,
  `DocumentHash` char(64) NOT NULL,
  `SignatureValue` varchar(128) NOT NULL,
  `Algorithm` varchar(24) NOT NULL DEFAULT 'SHA-256',
  `ArtifactPath` varchar(500) NOT NULL,
  `ArtifactHash` char(64) NOT NULL,
  `VerificationStatus` varchar(32) NOT NULL DEFAULT 'Integrity Verified (Demo)',
  `VerifiedAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`RecordID`),
  UNIQUE KEY `uq_dsig_record_request` (`RequestID`),
  KEY `fk_dsig_record_cert` (`CertificateID`),
  KEY `fk_dsig_record_signer` (`SignerAccountID`),
  CONSTRAINT `fk_dsig_record_cert` FOREIGN KEY (`CertificateID`) REFERENCES `digitalsignaturecertificate` (`CertificateID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_record_request` FOREIGN KEY (`RequestID`) REFERENCES `digitalsigningrequest` (`RequestID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_record_signer` FOREIGN KEY (`SignerAccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrecord`
--

LOCK TABLES `digitalsigningrecord` WRITE;
/*!40000 ALTER TABLE `digitalsigningrecord` DISABLE KEYS */;
/*!40000 ALTER TABLE `digitalsigningrecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digitalsigningrequest`
--

DROP TABLE IF EXISTS `digitalsigningrequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `digitalsigningrequest` (
  `RequestID` int(11) NOT NULL AUTO_INCREMENT,
  `RequestCode` varchar(32) NOT NULL,
  `ContractID` int(11) NOT NULL,
  `VersionID` int(11) DEFAULT NULL,
  `DocumentID` int(11) DEFAULT NULL,
  `SignerAccountID` int(11) NOT NULL,
  `SignerParty` varchar(16) NOT NULL DEFAULT 'internal',
  `CertificateID` int(11) DEFAULT NULL,
  `Status` varchar(24) NOT NULL DEFAULT 'Pending',
  `HashAlgorithm` varchar(16) NOT NULL DEFAULT 'SHA-256',
  `DocumentHash` char(64) NOT NULL,
  `HashSource` varchar(24) NOT NULL DEFAULT 'file',
  `ActiveRequestKey` varchar(80) DEFAULT NULL,
  `FailureReason` text DEFAULT NULL,
  `DecisionNote` text DEFAULT NULL,
  `RequestedBy` int(11) DEFAULT NULL,
  `ConfirmedAt` datetime DEFAULT NULL,
  `CompletedAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`RequestID`),
  UNIQUE KEY `uq_dsig_request_code` (`RequestCode`),
  UNIQUE KEY `uq_dsig_request_active` (`ActiveRequestKey`),
  KEY `fk_dsig_request_version` (`VersionID`),
  KEY `fk_dsig_request_document` (`DocumentID`),
  KEY `fk_dsig_request_cert` (`CertificateID`),
  KEY `fk_dsig_request_by` (`RequestedBy`),
  KEY `idx_dsig_request_status` (`Status`,`CreatedAt`),
  KEY `idx_dsig_request_contract` (`ContractID`,`VersionID`),
  KEY `idx_dsig_request_signer` (`SignerAccountID`),
  CONSTRAINT `fk_dsig_request_by` FOREIGN KEY (`RequestedBy`) REFERENCES `account` (`AccountID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_request_cert` FOREIGN KEY (`CertificateID`) REFERENCES `digitalsignaturecertificate` (`CertificateID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_request_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_request_document` FOREIGN KEY (`DocumentID`) REFERENCES `document` (`DocumentID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_request_signer` FOREIGN KEY (`SignerAccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dsig_request_version` FOREIGN KEY (`VersionID`) REFERENCES `contractversion` (`VersionID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrequest`
--

LOCK TABLES `digitalsigningrequest` WRITE;
/*!40000 ALTER TABLE `digitalsigningrequest` DISABLE KEYS */;
/*!40000 ALTER TABLE `digitalsigningrequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document`
--

DROP TABLE IF EXISTS `document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `document` (
  `DocumentID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `DocumentType` varchar(30) NOT NULL DEFAULT 'MainContract',
  `DocumentName` varchar(200) NOT NULL,
  `IsVisibleToPartner` tinyint(1) NOT NULL DEFAULT 0,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`DocumentID`),
  KEY `idx_document_contract` (`ContractID`),
  CONSTRAINT `fk_document_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_document_type` CHECK (`DocumentType` in ('MainContract','Appendix','CargoInsurance','FoodSafetyCert','BankGuarantee','Other'))
) ENGINE=InnoDB AUTO_INCREMENT=1001 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document`
--

LOCK TABLES `document` WRITE;
/*!40000 ALTER TABLE `document` DISABLE KEYS */;
INSERT INTO `document` VALUES
(1,1,'MainContract','VM_2026_001_Transportation_Master_Signed.pdf',1,'2026-01-02 10:00:00'),
(2,1,'Appendix','Phu_Luc_1_Don_Gia_Va_Chi_Tieu_SLA.pdf',1,'2026-01-02 10:30:00'),
(3,1,'CargoInsurance','Bao_Hiem_Trach_Nhiem_Dan_Su_Hang_Hoa.pdf',1,'2026-01-05 09:20:00'),
(4,2,'MainContract','VM_2026_002_RawMaterial_MinhPhat.pdf',0,'2026-10-01 16:00:00'),
(5,2,'FoodSafetyCert','Chung_Nhan_ISO_22000_MinhPhat.pdf',1,'2026-10-02 15:00:00'),
(6,3,'MainContract','VM_2026_003_Distributor_Agreement_AnPhu.pdf',1,'2025-11-01 09:00:00'),
(7,3,'BankGuarantee','Thu_Bao_Lanh_Ngan_Hang_BIDV_CanTho.pdf',1,'2025-10-25 14:30:00'),
(8,4,'MainContract','VM_2026_004_SAP_Maintenance_SLA_Draft.pdf',0,'2026-10-03 13:30:00'),
(9,5,'MainContract','MOU_TetraPak_Vinamilk_CircularPackaging.pdf',0,'2026-10-04 11:00:00'),
(10,6,'MainContract','VM_2026_006_Solar_PPA_GreenTech.pdf',0,'2026-09-30 10:00:00'),
(11,8,'MainContract','Eurofins_Testing_Master_2025.pdf',1,'2025-08-01 09:00:00'),
(12,7,'MainContract','VM_2026_008_Alfalfa_Hay_Approved.pdf',1,'2026-10-04 09:30:00'),
(13,9,'MainContract','VM_2025_045_ThanhLyHopDong_BinhDuong.pdf',1,'2026-01-15 15:00:00'),
(34,30,'MainContract','Hợp đồng chính (VM-2026-009)',1,'2026-12-11 17:57:48');
/*!40000 ALTER TABLE `document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification`
--

DROP TABLE IF EXISTS `notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification` (
  `NotificationID` int(11) NOT NULL AUTO_INCREMENT,
  `AccountID` int(11) NOT NULL,
  `ContractID` int(11) DEFAULT NULL,
  `RequestID` int(11) DEFAULT NULL,
  `CounterpartyID` int(11) DEFAULT NULL,
  `Title` varchar(200) NOT NULL,
  `Message` text NOT NULL,
  `NotificationType` varchar(20) NOT NULL DEFAULT 'Info',
  `IsRead` tinyint(1) NOT NULL DEFAULT 0,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `ReadAt` datetime DEFAULT NULL,
  PRIMARY KEY (`NotificationID`),
  KEY `fk_notification_contract` (`ContractID`),
  KEY `fk_notification_request` (`RequestID`),
  KEY `fk_notification_counterparty` (`CounterpartyID`),
  KEY `idx_notification_account_read` (`AccountID`,`IsRead`),
  CONSTRAINT `fk_notification_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_notification_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_notification_counterparty` FOREIGN KEY (`CounterpartyID`) REFERENCES `counterparty` (`CounterpartyID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_notification_request` FOREIGN KEY (`RequestID`) REFERENCES `contractrequest` (`RequestID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_notification_type` CHECK (`NotificationType` in ('Info','Success','Warning'))
) ENGINE=InnoDB AUTO_INCREMENT=577 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification`
--

LOCK TABLES `notification` WRITE;
/*!40000 ALTER TABLE `notification` DISABLE KEYS */;
INSERT INTO `notification` VALUES
(1,2,NULL,NULL,8,'Doanh nghiệp đối tác đã được phê duyệt','Lãnh đạo đã phê duyệt doanh nghiệp \"Doanh nghiệp Điệp An\". Tài khoản người dùng đại diện đã được kích hoạt.','Success',0,'2026-10-05 11:25:00',NULL),
(2,2,6,2,NULL,'Yêu cầu bổ sung tài liệu PCCC','Lãnh đạo yêu cầu bổ sung giấy nghiệm thu PCCC cho hợp đồng VM-2026-006 (Điện mặt trời áp mái).','Warning',0,'2026-10-04 10:15:00',NULL),
(3,2,3,NULL,NULL,'Hợp đồng sắp đến hạn gia hạn','Hợp đồng VM-2026-003 (Phân phối An Phú) còn 30 ngày hiệu lực. Vui lòng tiến hành quy trình gia hạn.','Warning',1,'2026-10-02 08:30:00','2026-10-02 09:00:00'),
(4,1,5,NULL,NULL,'Hợp đồng cần thẩm định pháp lý','Hợp đồng VM-2026-005 vừa được gửi thẩm định bởi Trần Thị Mai.','Warning',0,'2026-10-06 08:05:00',NULL),
(5,1,NULL,NULL,5,'Hồ sơ doanh nghiệp đối tác mới chờ duyệt','Chuyên viên Trần Thị Mai vừa trình duyệt hồ sơ \"Vận tải & Kho lạnh Tân Cảng Logistics\" và tài khoản người dùng đại diện.','Warning',0,'2026-10-04 15:30:00',NULL),
(6,1,2,4,NULL,'Hợp đồng cần phê duyệt','Hợp đồng VM-2026-002 (Cung ứng Nguyên liệu Sữa tươi) đã qua bước thẩm định pháp lý và đang chờ TS. Vũ Đình Khoa phê duyệt.','Warning',0,'2026-10-04 14:00:00',NULL),
(7,1,3,NULL,NULL,'Hợp đồng sắp đến hạn gia hạn','Hợp đồng VM-2026-003 (Phân phối An Phú) còn 30 ngày hiệu lực. Vui lòng tiến hành quy trình gia hạn.','Warning',1,'2026-10-02 08:30:00','2026-10-02 10:00:00'),
(8,1,4,NULL,NULL,'Hồ sơ thẩm định mới gửi đến','Chuyên viên Trần Thị Mai vừa gửi hồ sơ hợp đồng VM-2026-004 (Bảo trì hệ thống ERP SAP) để Ban Pháp chế soát xét.','Info',0,'2026-10-03 14:00:00',NULL),
(9,4,4,NULL,NULL,'Hợp đồng mới cần soát xét','Hợp đồng VM-2026-004 đã được gửi sang Ban Pháp chế để soát xét.','Info',0,'2026-10-03 14:00:00',NULL),
(10,6,NULL,NULL,1,'Tài khoản đối tác đã được kích hoạt','Doanh nghiệp ABC Logistics Co., Ltd. đã được Lãnh đạo Vinamilk phê duyệt. Bạn có thể đăng nhập Cổng Đối tác.','Success',1,'2025-11-11 14:00:00','2025-11-12 08:30:00'),
(11,13,NULL,NULL,8,'Tài khoản đối tác đã được kích hoạt','Doanh nghiệp Điệp An đã được Lãnh đạo Vinamilk phê duyệt. Bạn có thể đăng nhập Cổng Đối tác.','Success',0,'2026-10-05 11:25:00',NULL),
(12,17,7,3,NULL,'Yêu cầu bổ sung hồ sơ hợp đồng','Vinamilk đề nghị Nông nghiệp Mộc Châu JSC nộp bản gốc thư bảo lãnh thực hiện hợp đồng VM-2026-008.','Warning',0,'2026-10-04 16:00:00',NULL),
(13,9,4,5,NULL,'Đề nghị xem xét dự thảo SLA','Vinamilk gửi bản dự thảo hợp đồng VM-2026-004 để Tech Solutions Vietnam xem xét các chỉ tiêu hỗ trợ kỹ thuật.','Info',0,'2026-10-05 09:00:00',NULL),
(41,1,NULL,NULL,NULL,'New contract request for review: CP-2026-001','Vinamilk submitted the contract request \"test\". Admin and external reviews run independently — you can review and decide now; no party has to wait for the other.','Info',0,'2026-12-11 17:56:35',NULL),
(42,6,NULL,NULL,NULL,'New contract request for review: CP-2026-001','Vinamilk submitted the contract request \"test\". Admin and external reviews run independently — you can review and decide now; no party has to wait for the other.','Info',1,'2026-12-11 17:56:35','2026-12-11 17:56:43'),
(43,1,NULL,NULL,NULL,'Request approved by counterparty: CP-2026-001','the counterparty approved the request \"test\". Your independent review is still open.','Info',0,'2026-12-11 17:57:10',NULL),
(71,6,30,NULL,NULL,'Signing authorization requested: VM-2026-009','The official contract \"test\" (version v1) has been finalized. If you have not yet authorized electronic signing of this content, please review and authorize it. The contract will be signed automatically once both parties have authorized.','Info',1,'2026-12-11 17:57:48','2026-12-11 17:58:57'),
(72,1,30,NULL,NULL,'Signing authorization requested: VM-2026-009','The official contract \"test\" (version v1) has been finalized. If you have not yet authorized electronic signing of this content, please review and authorize it. The contract will be signed automatically once both parties have authorized.','Info',0,'2026-12-11 17:57:48',NULL),
(73,2,30,NULL,NULL,'Signing authorization requested: VM-2026-009','The official contract \"test\" (version v1) has been finalized. If you have not yet authorized electronic signing of this content, please review and authorize it. The contract will be signed automatically once both parties have authorized.','Info',0,'2026-12-11 17:57:48',NULL),
(74,2,30,NULL,NULL,'Request fully approved — contract created: CP-2026-001','Both parties approved the request \"test\". The official contract VM-2026-009 was created automatically and needs no further approval. The signing workflow has been initiated; both parties must review and authorize the same version.','Success',0,'2026-12-11 17:57:48',NULL),
(75,1,30,NULL,NULL,'Request fully approved — contract created: CP-2026-001','Both parties approved the request \"test\". The official contract VM-2026-009 was created automatically and needs no further approval. The signing workflow has been initiated; both parties must review and authorize the same version.','Success',0,'2026-12-11 17:57:48',NULL),
(76,6,30,NULL,NULL,'Request fully approved — contract created: CP-2026-001','Both parties approved the request \"test\". The official contract VM-2026-009 was created automatically and needs no further approval. The signing workflow has been initiated; both parties must review and authorize the same version.','Success',1,'2026-12-11 17:57:48','2026-12-11 17:58:57'),
(77,6,30,NULL,NULL,'Signing authorization recorded: VM-2026-009','TS. Vũ Đình Khoa authorized electronic signing of \"test\".','Info',1,'2026-12-11 17:58:10','2026-12-11 17:58:57'),
(78,2,30,NULL,NULL,'Signing authorization recorded: VM-2026-009','TS. Vũ Đình Khoa authorized electronic signing of \"test\".','Info',0,'2026-12-11 17:58:10',NULL),
(79,1,30,NULL,NULL,'Signing authorization recorded: VM-2026-009','Nguyễn Văn An authorized electronic signing of \"test\".','Info',0,'2026-12-11 17:59:15',NULL),
(80,2,30,NULL,NULL,'Signing authorization recorded: VM-2026-009','Nguyễn Văn An authorized electronic signing of \"test\".','Info',0,'2026-12-11 17:59:15',NULL),
(81,6,30,NULL,NULL,'Contract signed: VM-2026-009','The contract \"test\" was signed automatically after both parties authorized the same finalized version. Reference SIG-20261211-957AA214CD63.','Success',1,'2026-12-11 17:59:15','2026-12-11 18:14:26'),
(82,1,30,NULL,NULL,'Contract signed: VM-2026-009','The contract \"test\" was signed automatically after both parties authorized the same finalized version. Reference SIG-20261211-957AA214CD63.','Success',0,'2026-12-11 17:59:15',NULL),
(83,2,30,NULL,NULL,'Contract signed: VM-2026-009','The contract \"test\" was signed automatically after both parties authorized the same finalized version. Reference SIG-20261211-957AA214CD63.','Success',0,'2026-12-11 17:59:15',NULL),
(84,4,31,6,NULL,'New contract for legal review','Contract VM-2026-010 has been submitted for legal review.','Info',0,'2026-12-11 18:31:09',NULL),
(85,1,31,6,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-010 has been submitted and requires your approval.','Info',0,'2026-12-11 18:31:09',NULL),
(86,4,31,6,NULL,'Contract awaiting legal review','Contract VM-2026-010 has been approved by Admin/management. Legal review is still pending.','Info',0,'2026-12-11 18:31:45',NULL),
(87,2,31,6,NULL,'Admin/Manager approval recorded','Contract VM-2026-010 was approved by management and is awaiting legal review.','Info',0,'2026-12-11 18:31:45',NULL),
(88,2,31,6,NULL,'Official contract finalized','Contract VM-2026-010 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:31:55',NULL),
(89,4,32,7,NULL,'New contract for legal review','Contract VM-2026-011 has been submitted for legal review.','Info',0,'2026-12-11 18:32:31',NULL),
(90,1,32,7,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-011 has been submitted and requires your approval.','Info',0,'2026-12-11 18:32:31',NULL),
(91,1,32,7,NULL,'Contract ready for final approval','Contract VM-2026-011 has passed legal review and is awaiting Admin approval.','Info',0,'2026-12-11 18:32:39',NULL),
(92,2,32,7,NULL,'Official contract finalized','Contract VM-2026-011 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:32:47',NULL),
(93,4,33,8,NULL,'New contract for legal review','Contract VM-2026-012 has been submitted for legal review.','Info',0,'2026-12-11 18:33:01',NULL),
(94,1,33,8,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-012 has been submitted and requires your approval.','Info',0,'2026-12-11 18:33:01',NULL),
(95,2,33,8,NULL,'Contract revision required','Contract VM-2026-012: Rejected — Missing liability clause (scenario C)','Warning',0,'2026-12-11 18:33:05',NULL),
(96,4,33,8,NULL,'Contract submitted for legal review','Contract VM-2026-012 has been submitted for legal review.','Info',0,'2026-12-11 18:33:45',NULL),
(97,1,33,8,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-012 has been submitted and requires your approval.','Info',0,'2026-12-11 18:33:45',NULL),
(98,2,33,8,NULL,'Contract revision required','Contract VM-2026-012: Rejected — Still missing liability clause (scenario C, round 2)','Warning',0,'2026-12-11 18:33:51',NULL),
(99,4,34,9,NULL,'New contract for legal review','Contract VM-2026-013 has been submitted for legal review.','Info',0,'2026-12-11 18:33:56',NULL),
(100,1,34,9,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-013 has been submitted and requires your approval.','Info',0,'2026-12-11 18:33:56',NULL),
(101,2,34,9,NULL,'Contract revision required','Contract VM-2026-013 requires revision: Budget not approved (scenario D)','Warning',0,'2026-12-11 18:34:00',NULL),
(102,4,35,10,NULL,'New contract for legal review','Contract VM-2026-014 has been submitted for legal review.','Info',0,'2026-12-11 18:34:08',NULL),
(103,1,35,10,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-014 has been submitted and requires your approval.','Info',0,'2026-12-11 18:34:08',NULL),
(104,1,35,10,NULL,'Contract ready for final approval','Contract VM-2026-014 has passed legal review and is awaiting Admin approval.','Info',0,'2026-12-11 18:34:12',NULL),
(105,2,35,10,NULL,'Official contract finalized','Contract VM-2026-014 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:34:13',NULL),
(106,4,36,11,NULL,'New contract for legal review','Contract VM-2026-015 has been submitted for legal review.','Info',0,'2026-12-11 18:34:47',NULL),
(107,1,36,11,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-015 has been submitted and requires your approval.','Info',0,'2026-12-11 18:34:47',NULL),
(108,1,36,11,NULL,'Contract ready for final approval','Contract VM-2026-015 has passed legal review and is awaiting Admin approval.','Info',0,'2026-12-11 18:35:08',NULL),
(109,2,36,11,NULL,'Official contract finalized','Contract VM-2026-015 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:35:13',NULL),
(110,4,37,12,NULL,'New contract for legal review','Contract VM-2026-016 has been submitted for legal review.','Info',0,'2026-12-11 18:35:23',NULL),
(111,1,37,12,NULL,'Contract awaiting Admin/Manager approval','Contract VM-2026-016 has been submitted and requires your approval.','Info',0,'2026-12-11 18:35:23',NULL),
(112,4,37,12,NULL,'Contract awaiting legal review','Contract VM-2026-016 has been approved by Admin/management. Legal review is still pending.','Info',0,'2026-12-11 18:35:28',NULL),
(113,2,37,12,NULL,'Admin/Manager approval recorded','Contract VM-2026-016 was approved by management and is awaiting legal review.','Info',0,'2026-12-11 18:35:28',NULL),
(114,2,37,12,NULL,'Official contract finalized','Contract VM-2026-016 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:35:29',NULL);
/*!40000 ALTER TABLE `notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `ReviewID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `RequestID` int(11) DEFAULT NULL,
  `ReviewerAccountID` int(11) NOT NULL,
  `ReviewStatus` varchar(30) NOT NULL DEFAULT 'Pending',
  `Comments` text DEFAULT NULL,
  `SubmittedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `ReviewedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`ReviewID`),
  KEY `fk_review_request` (`RequestID`),
  KEY `fk_review_reviewer` (`ReviewerAccountID`),
  KEY `idx_review_contract_status` (`ContractID`,`ReviewStatus`),
  CONSTRAINT `fk_review_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_review_request` FOREIGN KEY (`RequestID`) REFERENCES `contractrequest` (`RequestID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_review_reviewer` FOREIGN KEY (`ReviewerAccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `ck_review_status` CHECK (`ReviewStatus` in ('Pending','Approved','Rejected','RevisionRequired'))
) ENGINE=InnoDB AUTO_INCREMENT=213 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES
(1,1,NULL,4,'Approved','Điều khoản bồi thường và bảo hiểm phù hợp quy định hiện hành.','2025-12-20 11:00:00','2025-12-22 10:00:00'),
(2,3,NULL,4,'Approved','Bảo lãnh ngân hàng đầy đủ; chỉ tiêu doanh số rõ ràng.','2025-10-28 10:00:00','2025-10-30 09:30:00'),
(3,8,NULL,4,'Approved','Phạm vi kiểm nghiệm và trách nhiệm bảo mật mẫu phù hợp.','2025-07-25 09:00:00','2025-07-27 11:00:00'),
(4,9,NULL,4,'Approved','Biên bản thanh lý hợp lệ, công nợ đã đối chiếu.','2024-01-20 09:00:00','2024-01-22 10:00:00'),
(5,7,NULL,4,'Approved','Điều khoản chất lượng và giao nhận hợp lệ.','2026-10-02 10:00:00','2026-10-03 11:00:00'),
(6,2,4,4,'Approved','Đã rà soát điều khoản giá, bảo mật và chế tài; đề nghị trình Lãnh đạo ký duyệt.','2026-10-03 09:00:00','2026-10-04 14:00:00'),
(7,6,2,4,'RevisionRequired','Cần bổ sung điều khoản bồi thường thiệt hại đột mái xưởng khi giông lốc và giấy chứng nhận kiểm định an toàn PCCC.','2026-09-30 15:00:00','2026-10-04 10:15:00'),
(8,4,NULL,4,'Pending',NULL,'2026-10-03 14:00:00',NULL),
(9,5,NULL,1,'Pending',NULL,'2026-10-06 08:05:00',NULL),
(10,31,6,4,'Approved','Legal review passed (scenario A)','2026-12-11 18:31:09','2026-12-11 18:31:55'),
(11,32,7,4,'Approved','Legal OK (scenario B)','2026-12-11 18:32:31','2026-12-11 18:32:39'),
(12,33,8,4,'Rejected','Missing liability clause (scenario C)','2026-12-11 18:33:01','2026-12-11 18:33:05'),
(13,33,8,4,'Rejected','Still missing liability clause (scenario C, round 2)','2026-12-11 18:33:45','2026-12-11 18:33:51'),
(14,34,9,4,'Rejected','Closed: Admin/Manager approval was rejected.','2026-12-11 18:33:56','2026-12-11 18:34:00'),
(15,35,10,4,'Approved','Legal approved (scenario E)','2026-12-11 18:34:08','2026-12-11 18:34:12'),
(16,36,11,4,'Approved','Approved via approvals page (scenario F)','2026-12-11 18:34:47','2026-12-11 18:35:08'),
(17,37,12,4,'Approved',NULL,'2026-12-11 18:35:23','2026-12-11 18:35:29');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `RoleID` int(11) NOT NULL AUTO_INCREMENT,
  `RoleName` varchar(50) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`RoleID`),
  UNIQUE KEY `uq_role_name` (`RoleName`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES
(1,'Manager/Admin','Lãnh đạo / Giám đốc Pháp chế: thẩm định, ký duyệt, quản trị người dùng và cấu hình hệ thống','2025-01-01 08:00:00'),
(2,'Staff','Nhân viên Vinamilk: tạo và theo dõi hợp đồng, đề xuất doanh nghiệp đối tác','2025-01-01 08:00:00'),
(3,'External','Người dùng đối tác bên ngoài: chỉ xem và phản hồi hợp đồng của doanh nghiệp mình','2025-01-01 08:00:00');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `StaffID` varchar(20) NOT NULL,
  `AccountID` int(11) NOT NULL,
  `DepartmentID` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Position` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`StaffID`),
  UNIQUE KEY `uq_staff_account` (`AccountID`),
  KEY `fk_staff_department` (`DepartmentID`),
  CONSTRAINT `fk_staff_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_staff_department` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES
('VNM-001',1,1,'TS. Vũ Đình Khoa','Giám đốc Pháp chế & Quản trị Hợp đồng'),
('VNM-104',2,2,'Trần Thị Mai','Chuyên viên Quản trị Hợp đồng'),
('VNM-208',3,3,'Nguyễn Văn Bình','Chuyên viên Điều phối Vận tải'),
('VNM-315',4,1,'Trần Minh Anh','Chuyên viên Pháp chế'),
('VNM-402',5,2,'Lê Hoàng Nam','Chuyên viên Thu mua Nguyên liệu');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `statushistory`
--

DROP TABLE IF EXISTS `statushistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `statushistory` (
  `HistoryID` int(11) NOT NULL AUTO_INCREMENT,
  `ContractID` int(11) NOT NULL,
  `ChangedBy` int(11) NOT NULL,
  `OldStatus` varchar(30) DEFAULT NULL,
  `NewStatus` varchar(30) NOT NULL,
  `ChangeReason` text DEFAULT NULL,
  `ChangedAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`HistoryID`),
  KEY `fk_history_changedby` (`ChangedBy`),
  KEY `idx_statushistory_contract_date` (`ContractID`,`ChangedAt`),
  CONSTRAINT `fk_history_changedby` FOREIGN KEY (`ChangedBy`) REFERENCES `account` (`AccountID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_history_contract` FOREIGN KEY (`ContractID`) REFERENCES `contract` (`ContractID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1837 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statushistory`
--

LOCK TABLES `statushistory` WRITE;
/*!40000 ALTER TABLE `statushistory` DISABLE KEYS */;
INSERT INTO `statushistory` VALUES
(1,1,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2025-12-15 10:00:00'),
(2,1,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2025-12-20 11:00:00'),
(3,1,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong','2025-12-22 10:00:00'),
(4,1,1,'PendingApproval','Approved','Lãnh đạo ký duyệt điện tử','2025-12-23 09:00:00'),
(5,1,1,'Approved','Active','Tự động kích hoạt theo ngày bắt đầu hiệu lực','2026-01-01 00:05:00'),
(6,2,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2026-10-01 09:00:00'),
(7,2,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2026-10-03 09:00:00'),
(8,2,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong, trình Lãnh đạo','2026-10-04 14:00:00'),
(9,3,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2025-10-20 09:00:00'),
(10,3,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2025-10-28 10:00:00'),
(11,3,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong','2025-10-30 09:30:00'),
(12,3,1,'PendingApproval','Approved','Lãnh đạo ký duyệt điện tử','2025-10-31 16:00:00'),
(13,3,1,'Approved','Active','Tự động kích hoạt theo ngày bắt đầu hiệu lực','2025-11-01 00:05:00'),
(14,4,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2026-10-02 09:00:00'),
(15,4,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2026-10-03 14:00:00'),
(16,5,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2026-10-03 09:00:00'),
(17,5,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2026-10-06 08:05:00'),
(18,6,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2026-09-28 09:00:00'),
(19,6,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2026-09-30 15:00:00'),
(20,6,1,'PendingReview','RevisionRequested','Yêu cầu bổ sung điều khoản bồi thường và chứng nhận PCCC','2026-10-04 10:15:00'),
(21,7,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2026-10-01 14:00:00'),
(22,7,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2026-10-02 10:00:00'),
(23,7,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong','2026-10-03 11:00:00'),
(24,7,1,'PendingApproval','Approved','Lãnh đạo ký duyệt điện tử','2026-10-04 10:00:00'),
(25,8,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2025-07-20 09:00:00'),
(26,8,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2025-07-25 09:00:00'),
(27,8,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong','2025-07-27 11:00:00'),
(28,8,1,'PendingApproval','Approved','Lãnh đạo ký duyệt điện tử','2025-07-30 10:00:00'),
(29,8,1,'Approved','Active','Tự động kích hoạt theo ngày bắt đầu hiệu lực','2025-08-01 00:05:00'),
(30,9,2,NULL,'Draft','Tạo hồ sơ hợp đồng mới','2024-01-15 09:00:00'),
(31,9,2,'Draft','PendingReview','Gửi thẩm định pháp lý','2024-01-20 09:00:00'),
(32,9,4,'PendingReview','PendingApproval','Pháp chế đã soát xét xong','2024-01-22 10:00:00'),
(33,9,1,'PendingApproval','Approved','Lãnh đạo ký duyệt điện tử','2024-01-25 10:00:00'),
(34,9,1,'Approved','Active','Tự động kích hoạt theo ngày bắt đầu hiệu lực','2024-02-01 00:05:00'),
(35,9,1,'Active','Closed','Thanh lý hợp đồng theo biên bản thỏa thuận','2026-01-15 15:00:00'),
(48,30,1,NULL,'Approved','Official contract auto-created from fully approved request CP-2026-001 (v1)','2026-12-11 17:57:48'),
(49,30,1,'Approved','Active','Manually activated by admin','2026-12-11 17:58:24'),
(50,30,6,'Active','Signed','Signed electronically — both parties confirmed version v1 (SIG-20261211-957AA214CD63).','2026-12-11 17:59:15'),
(51,31,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:31:09'),
(52,31,1,'PendingReview','PendingReview','Admin/Manager approval granted; awaiting legal review: Approved by management (scenario A)','2026-12-11 18:31:45'),
(53,31,4,'PendingReview','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #6)','2026-12-11 18:31:55'),
(54,32,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:32:31'),
(55,32,4,'PendingReview','PendingApproval','Legal review approved: Legal OK (scenario B)','2026-12-11 18:32:39'),
(56,32,1,'PendingApproval','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #7)','2026-12-11 18:32:47'),
(57,33,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:33:01'),
(58,33,4,'PendingReview','RevisionRequested','Rejected: Missing liability clause (scenario C)','2026-12-11 18:33:05'),
(59,33,2,'RevisionRequested','PendingReview','Submitted for legal review','2026-12-11 18:33:45'),
(60,33,4,'PendingReview','RevisionRequested','Rejected: Still missing liability clause (scenario C, round 2)','2026-12-11 18:33:51'),
(61,34,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:33:56'),
(62,34,1,'PendingReview','RevisionRequested','Approval rejected: Budget not approved (scenario D)','2026-12-11 18:34:00'),
(63,35,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:34:08'),
(64,35,4,'PendingReview','PendingApproval','Legal review approved: Legal approved (scenario E)','2026-12-11 18:34:12'),
(65,35,1,'PendingApproval','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #10)','2026-12-11 18:34:13'),
(66,36,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:34:47'),
(67,36,1,'PendingReview','PendingApproval','Legal review approved: Approved via approvals page (scenario F)','2026-12-11 18:35:08'),
(68,36,1,'PendingApproval','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #11)','2026-12-11 18:35:13'),
(69,37,2,NULL,'PendingReview','Contract submitted for legal review','2026-12-11 18:35:23'),
(70,37,1,'PendingReview','PendingReview','Admin/Manager approval granted; awaiting legal review: Approved first (scenario G)','2026-12-11 18:35:28'),
(71,37,4,'PendingReview','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #12)','2026-12-11 18:35:29');
/*!40000 ALTER TABLE `statushistory` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 21:41:34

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
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(18,3,'phuong.tran@binhduong-packaging.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-01-15 10:00:00','2024-01-11 10:00:00'),
(107,1,'dm.adm01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:33:56','2026-04-10 09:00:00'),
(108,1,'dm.mgr01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:33:56','2026-03-23 09:00:00'),
(109,2,'dm.leg01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:33:57','2026-04-01 09:00:00'),
(110,2,'dm.leg02@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-16 09:00:00'),
(111,2,'dm.prc01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:33:58','2026-03-08 09:00:00'),
(112,2,'dm.prc02@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-28 09:00:00'),
(113,2,'dm.con01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:33:59','2026-03-25 09:00:00'),
(114,2,'dm.con02@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-21 09:00:00'),
(115,2,'dm.log01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:34:00','2026-03-02 09:00:00'),
(116,2,'dm.log02@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-03-24 09:00:00'),
(117,2,'dm.fin01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(118,2,'dm.mkt01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-25 09:00:00'),
(119,2,'dm.qa01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-04-22 09:00:00'),
(120,2,'dm.it01@demo.vinamilk.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(121,3,'partner01@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:34:01','2026-02-14 09:00:00'),
(122,3,'partner02@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-19 09:00:00'),
(123,3,'partner03@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-02-24 09:00:00'),
(124,3,'partner04@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-03-01 09:00:00'),
(125,3,'partner05@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-03-06 09:00:00'),
(126,3,'partner06@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-03-11 09:00:00'),
(127,3,'partner07@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-10 08:45:00','2026-03-16 09:00:00'),
(128,3,'partner08@demo.partner.example','$2y$12$qf8feHBrtB6B.hHsZi/EXuW.E9uAQpDWdk9TIU/DcMLKa79AN0ANK','Active','en','2026-12-11 21:34:01','2026-03-21 09:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=483 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(15,37,12,1,1,NULL,'Approved','Approved first (scenario G)','2026-12-11 18:35:23','2026-12-11 18:35:28',NULL,NULL),
(389,394,182,108,1,NULL,'Pending','[DEMO-SEED C045 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-06 09:30:00',NULL,NULL,NULL),
(390,395,183,108,1,NULL,'Pending','[DEMO-SEED C046 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-05 09:30:00',NULL,NULL,NULL),
(391,396,184,108,1,NULL,'Pending','[DEMO-SEED C047 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-04 09:30:00',NULL,NULL,NULL),
(392,397,185,108,1,NULL,'Approved','[DEMO-SEED C048 AP-1] Budget owner approved the demonstration request.','2026-12-05 09:00:00','2026-12-06 10:00:00',NULL,NULL),
(393,397,185,107,2,NULL,'Approved','[DEMO-SEED C048 AP-2] Department director approved the demonstration request.','2026-12-07 09:00:00','2026-12-08 10:00:00',NULL,NULL),
(394,397,185,107,3,NULL,'Pending','[DEMO-SEED C048 AP-3] Awaiting final manager approval.','2026-12-09 09:00:00',NULL,NULL,NULL),
(395,398,186,108,1,NULL,'Approved','[DEMO-SEED C049 AP-1] Budget owner approved the demonstration request.','2026-12-04 09:00:00','2026-12-05 10:00:00',NULL,NULL),
(396,398,186,107,2,NULL,'Approved','[DEMO-SEED C049 AP-2] Department director approved the demonstration request.','2026-12-06 09:00:00','2026-12-07 10:00:00',NULL,NULL),
(397,398,186,107,3,NULL,'Pending','[DEMO-SEED C049 AP-3] Awaiting final manager approval.','2026-12-08 09:00:00',NULL,NULL,NULL),
(398,399,187,108,1,NULL,'Approved','[DEMO-SEED C050 AP-1] Budget owner approved the demonstration request.','2026-12-03 09:00:00','2026-12-04 10:00:00',NULL,NULL),
(399,399,187,107,2,NULL,'Approved','[DEMO-SEED C050 AP-2] Department director approved the demonstration request.','2026-12-05 09:00:00','2026-12-06 10:00:00',NULL,NULL),
(400,399,187,107,3,NULL,'Pending','[DEMO-SEED C050 AP-3] Awaiting final manager approval.','2026-12-07 09:00:00',NULL,NULL,NULL),
(401,400,188,108,1,NULL,'Approved','[DEMO-SEED C051 AP-1] Budget owner approved the demonstration request.','2026-12-02 09:00:00','2026-12-03 10:00:00',NULL,NULL),
(402,400,188,107,2,NULL,'Approved','[DEMO-SEED C051 AP-2] Department director approved the demonstration request.','2026-12-04 09:00:00','2026-12-05 10:00:00',NULL,NULL),
(403,400,188,107,3,NULL,'Pending','[DEMO-SEED C051 AP-3] Awaiting final manager approval.','2026-12-06 09:00:00',NULL,NULL,NULL),
(404,401,189,108,1,NULL,'Approved','[DEMO-SEED C052 AP-1] Budget owner approved the demonstration request.','2026-12-01 09:00:00','2026-12-02 10:00:00',NULL,NULL),
(405,401,189,107,2,NULL,'Approved','[DEMO-SEED C052 AP-2] Department director approved the demonstration request.','2026-12-03 09:00:00','2026-12-04 10:00:00',NULL,NULL),
(406,401,189,107,3,NULL,'Pending','[DEMO-SEED C052 AP-3] Awaiting final manager approval.','2026-12-05 09:00:00',NULL,NULL,NULL),
(407,402,190,108,1,NULL,'Approved','[DEMO-SEED C053 AP-1] Budget owner approved the demonstration request.','2026-11-30 09:00:00','2026-12-01 10:00:00',NULL,NULL),
(408,402,190,107,2,NULL,'Approved','[DEMO-SEED C053 AP-2] Department director approved the demonstration request.','2026-12-02 09:00:00','2026-12-03 10:00:00',NULL,NULL),
(409,402,190,107,3,NULL,'Pending','[DEMO-SEED C053 AP-3] Awaiting final manager approval.','2026-12-04 09:00:00',NULL,NULL,NULL),
(410,403,191,108,1,NULL,'Approved','[DEMO-SEED C054 AP-1] Budget owner approved the demonstration request.','2026-11-29 09:00:00','2026-11-30 10:00:00',NULL,NULL),
(411,403,191,107,2,NULL,'Approved','[DEMO-SEED C054 AP-2] Department director approved the demonstration request.','2026-12-01 09:00:00','2026-12-02 10:00:00',NULL,NULL),
(412,403,191,107,3,NULL,'Pending','[DEMO-SEED C054 AP-3] Awaiting final manager approval.','2026-12-03 09:00:00',NULL,NULL,NULL),
(413,404,192,108,1,NULL,'Approved','[DEMO-SEED C055 AP-1] Budget owner approved the demonstration request.','2026-11-28 09:00:00','2026-11-29 10:00:00',NULL,NULL),
(414,404,192,107,2,NULL,'Approved','[DEMO-SEED C055 AP-2] Department director approved the demonstration request.','2026-11-30 09:00:00','2026-12-01 10:00:00',NULL,NULL),
(415,404,192,107,3,NULL,'Pending','[DEMO-SEED C055 AP-3] Awaiting final manager approval.','2026-12-02 09:00:00',NULL,NULL,NULL),
(416,405,193,108,1,NULL,'Approved','[DEMO-SEED C056 AP-1] Budget owner approved the demonstration request.','2026-11-27 09:00:00','2026-11-28 10:00:00',NULL,NULL),
(417,405,193,107,2,NULL,'Approved','[DEMO-SEED C056 AP-2] Department director approved the demonstration request.','2026-11-29 09:00:00','2026-11-30 10:00:00',NULL,NULL),
(418,405,193,107,3,NULL,'Pending','[DEMO-SEED C056 AP-3] Awaiting final manager approval.','2026-12-01 09:00:00',NULL,NULL,NULL),
(419,406,194,108,1,NULL,'Approved','[DEMO-SEED C057 AP-1] Preliminary manager approval recorded.','2026-11-26 09:00:00','2026-11-27 10:00:00',NULL,NULL),
(420,406,194,107,2,NULL,'Rejected','[DEMO-SEED C057 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-28 09:00:00','2026-11-29 10:00:00',NULL,NULL),
(421,407,195,108,1,NULL,'Approved','[DEMO-SEED C058 AP-1] Preliminary manager approval recorded.','2026-11-25 09:00:00','2026-11-26 10:00:00',NULL,NULL),
(422,407,195,107,2,NULL,'Rejected','[DEMO-SEED C058 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-27 09:00:00','2026-11-28 10:00:00',NULL,NULL),
(423,408,196,108,1,NULL,'Approved','[DEMO-SEED C059 AP-1] Preliminary manager approval recorded.','2026-11-24 09:00:00','2026-11-25 10:00:00',NULL,NULL),
(424,408,196,107,2,NULL,'Rejected','[DEMO-SEED C059 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-26 09:00:00','2026-11-27 10:00:00',NULL,NULL),
(425,409,197,108,1,NULL,'Approved','[DEMO-SEED C060 AP-1] Preliminary manager approval recorded.','2026-11-23 09:00:00','2026-11-24 10:00:00',NULL,NULL),
(426,409,197,107,2,NULL,'Rejected','[DEMO-SEED C060 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-25 09:00:00','2026-11-26 10:00:00',NULL,NULL),
(427,410,198,108,1,NULL,'Approved','[DEMO-SEED C061 AP-1] Preliminary manager approval recorded.','2026-11-22 09:00:00','2026-11-23 10:00:00',NULL,NULL),
(428,410,198,107,2,NULL,'Rejected','[DEMO-SEED C061 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-24 09:00:00','2026-11-25 10:00:00',NULL,NULL),
(429,411,199,108,1,NULL,'Approved','[DEMO-SEED C062 AP-1] Preliminary manager approval recorded.','2026-11-21 09:00:00','2026-11-22 10:00:00',NULL,NULL),
(430,411,199,107,2,NULL,'Rejected','[DEMO-SEED C062 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-23 09:00:00','2026-11-24 10:00:00',NULL,NULL),
(431,356,200,107,1,NULL,'Approved','[DEMO-SEED C007 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-21 11:00:00','2026-10-22 15:00:00',NULL,NULL),
(432,356,200,108,2,NULL,'Approved','[DEMO-SEED C007 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-23 11:00:00','2026-10-24 15:00:00',NULL,NULL),
(433,356,200,107,3,NULL,'Approved','[DEMO-SEED C007 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-25 11:00:00','2026-10-26 15:00:00',NULL,NULL),
(434,356,200,108,4,NULL,'Approved','[DEMO-SEED C007 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-27 11:00:00','2026-10-28 15:00:00',NULL,NULL),
(435,357,201,107,1,NULL,'Approved','[DEMO-SEED C008 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-16 11:00:00','2026-10-17 15:00:00',NULL,NULL),
(436,357,201,108,2,NULL,'Approved','[DEMO-SEED C008 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-18 11:00:00','2026-10-19 15:00:00',NULL,NULL),
(437,357,201,107,3,NULL,'Approved','[DEMO-SEED C008 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-20 11:00:00','2026-10-21 15:00:00',NULL,NULL),
(438,357,201,108,4,NULL,'Approved','[DEMO-SEED C008 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-22 11:00:00','2026-10-23 15:00:00',NULL,NULL),
(439,358,202,107,1,NULL,'Approved','[DEMO-SEED C009 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-11 11:00:00','2026-10-12 15:00:00',NULL,NULL),
(440,358,202,108,2,NULL,'Approved','[DEMO-SEED C009 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-13 11:00:00','2026-10-14 15:00:00',NULL,NULL),
(441,358,202,107,3,NULL,'Approved','[DEMO-SEED C009 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-15 11:00:00','2026-10-16 15:00:00',NULL,NULL),
(442,358,202,108,4,NULL,'Approved','[DEMO-SEED C009 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-17 11:00:00','2026-10-18 15:00:00',NULL,NULL),
(443,359,203,107,1,NULL,'Approved','[DEMO-SEED C010 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-06 11:00:00','2026-10-07 15:00:00',NULL,NULL),
(444,359,203,108,2,NULL,'Approved','[DEMO-SEED C010 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-08 11:00:00','2026-10-09 15:00:00',NULL,NULL),
(445,359,203,107,3,NULL,'Approved','[DEMO-SEED C010 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-10 11:00:00','2026-10-11 15:00:00',NULL,NULL),
(446,359,203,108,4,NULL,'Approved','[DEMO-SEED C010 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-12 11:00:00','2026-10-13 15:00:00',NULL,NULL),
(447,360,204,107,1,NULL,'Approved','[DEMO-SEED C011 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-09-26 11:00:00','2026-09-27 15:00:00',NULL,NULL),
(448,360,204,108,2,NULL,'Approved','[DEMO-SEED C011 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-09-28 11:00:00','2026-09-29 15:00:00',NULL,NULL),
(449,360,204,107,3,NULL,'Approved','[DEMO-SEED C011 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-09-30 11:00:00','2026-10-01 15:00:00',NULL,NULL),
(450,360,204,108,4,NULL,'Approved','[DEMO-SEED C011 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-02 11:00:00','2026-10-03 15:00:00',NULL,NULL),
(451,369,205,107,1,NULL,'Approved','[DEMO-SEED C020 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(452,369,205,108,2,NULL,'Approved','[DEMO-SEED C020 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(453,369,205,107,3,NULL,'Approved','[DEMO-SEED C020 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(454,369,205,108,4,NULL,'Approved','[DEMO-SEED C020 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-09 11:00:00','2026-10-10 15:00:00',NULL,NULL),
(455,370,206,107,1,NULL,'Approved','[DEMO-SEED C021 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-01 11:00:00','2026-10-02 15:00:00',NULL,NULL),
(456,370,206,108,2,NULL,'Approved','[DEMO-SEED C021 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(457,370,206,107,3,NULL,'Approved','[DEMO-SEED C021 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(458,370,206,108,4,NULL,'Approved','[DEMO-SEED C021 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(459,350,207,107,1,NULL,'Approved','[DEMO-SEED C001 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-12-01 11:00:00','2026-12-02 15:00:00',NULL,NULL),
(460,350,207,108,2,NULL,'Approved','[DEMO-SEED C001 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-12-03 11:00:00','2026-12-04 15:00:00',NULL,NULL),
(461,350,207,107,3,NULL,'Approved','[DEMO-SEED C001 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-12-05 11:00:00','2026-12-06 15:00:00',NULL,NULL),
(462,350,207,108,4,NULL,'Approved','[DEMO-SEED C001 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-07 11:00:00','2026-12-08 15:00:00',NULL,NULL),
(463,351,208,107,1,NULL,'Approved','[DEMO-SEED C002 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-26 11:00:00','2026-11-27 15:00:00',NULL,NULL),
(464,351,208,108,2,NULL,'Approved','[DEMO-SEED C002 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-28 11:00:00','2026-11-29 15:00:00',NULL,NULL),
(465,351,208,107,3,NULL,'Approved','[DEMO-SEED C002 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-30 11:00:00','2026-12-01 15:00:00',NULL,NULL),
(466,351,208,108,4,NULL,'Approved','[DEMO-SEED C002 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-02 11:00:00','2026-12-03 15:00:00',NULL,NULL),
(467,352,209,107,1,NULL,'Approved','[DEMO-SEED C003 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-21 11:00:00','2026-11-22 15:00:00',NULL,NULL),
(468,352,209,108,2,NULL,'Approved','[DEMO-SEED C003 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-23 11:00:00','2026-11-24 15:00:00',NULL,NULL),
(469,352,209,107,3,NULL,'Approved','[DEMO-SEED C003 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-25 11:00:00','2026-11-26 15:00:00',NULL,NULL),
(470,352,209,108,4,NULL,'Approved','[DEMO-SEED C003 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-27 11:00:00','2026-11-28 15:00:00',NULL,NULL),
(471,353,210,107,1,NULL,'Approved','[DEMO-SEED C004 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-16 11:00:00','2026-11-17 15:00:00',NULL,NULL),
(472,353,210,108,2,NULL,'Approved','[DEMO-SEED C004 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-18 11:00:00','2026-11-19 15:00:00',NULL,NULL),
(473,353,210,107,3,NULL,'Approved','[DEMO-SEED C004 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-20 11:00:00','2026-11-21 15:00:00',NULL,NULL),
(474,353,210,108,4,NULL,'Approved','[DEMO-SEED C004 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-22 11:00:00','2026-11-23 15:00:00',NULL,NULL),
(475,354,211,107,1,NULL,'Approved','[DEMO-SEED C005 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-11 11:00:00','2026-11-12 15:00:00',NULL,NULL),
(476,354,211,108,2,NULL,'Approved','[DEMO-SEED C005 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-13 11:00:00','2026-11-14 15:00:00',NULL,NULL),
(477,354,211,107,3,NULL,'Approved','[DEMO-SEED C005 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-15 11:00:00','2026-11-16 15:00:00',NULL,NULL),
(478,354,211,108,4,NULL,'Approved','[DEMO-SEED C005 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-17 11:00:00','2026-11-18 15:00:00',NULL,NULL),
(479,355,212,107,1,NULL,'Approved','[DEMO-SEED C006 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-01 11:00:00','2026-11-02 15:00:00',NULL,NULL),
(480,355,212,108,2,NULL,'Approved','[DEMO-SEED C006 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-03 11:00:00','2026-11-04 15:00:00',NULL,NULL),
(481,355,212,107,3,NULL,'Approved','[DEMO-SEED C006 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-05 11:00:00','2026-11-06 15:00:00',NULL,NULL),
(482,355,212,108,4,NULL,'Approved','[DEMO-SEED C006 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-07 11:00:00','2026-11-08 15:00:00',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=924 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(222,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 20:36:52'),
(789,126,'PROPOSAL_DECISION','ContractProposal',179,'{\"seed_key\":\"AUD-P-5\",\"proposalCode\":\"CP-2026-007\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-13 15:20:00'),
(790,108,'APPROVAL_APPROVED','Contract',357,'{\"seed_key\":\"AUD-W-7\",\"contractCode\":\"VM-2026-024\",\"demo\":true}','127.0.0.1','2026-10-16 12:25:00'),
(791,107,'PROPOSAL_DECISION','ContractProposal',178,'{\"seed_key\":\"AUD-P-4\",\"proposalCode\":\"CP-2026-006\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-19 14:20:00'),
(792,109,'REVIEW_APPROVED','Contract',356,'{\"seed_key\":\"AUD-W-6\",\"contractCode\":\"VM-2026-023\",\"demo\":true}','127.0.0.1','2026-10-20 11:25:00'),
(793,112,'SUBMIT_REVIEW','Contract',355,'{\"seed_key\":\"AUD-C-5\",\"contractCode\":\"VM-2026-022\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-10-23 14:15:00'),
(794,124,'PROPOSAL_DECISION','ContractProposal',177,'{\"seed_key\":\"AUD-P-3\",\"proposalCode\":\"CP-2026-005\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-29 13:20:00'),
(795,108,'APPROVAL_APPROVED','Contract',355,'{\"seed_key\":\"AUD-W-5\",\"contractCode\":\"VM-2026-022\",\"demo\":true}','127.0.0.1','2026-10-30 16:25:00'),
(796,107,'APPROVE_COUNTERPARTY','Counterparty',150,'{\"seed_key\":\"AUD-CP-0\",\"code\":\"VNM-DM-001\",\"name\":\"Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-01 10:30:00'),
(797,111,'CREATE','Contract',354,'{\"seed_key\":\"AUD-C-4\",\"contractCode\":\"VM-2026-021\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-01 13:15:00'),
(798,107,'PROPOSAL_DECISION','ContractProposal',176,'{\"seed_key\":\"AUD-P-2\",\"proposalCode\":\"CP-2026-004\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-04 12:20:00'),
(799,107,'APPROVE_COUNTERPARTY','Counterparty',151,'{\"seed_key\":\"AUD-CP-1\",\"code\":\"VNM-DM-002\",\"name\":\"Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-05 10:30:00'),
(800,107,'APPROVE_COUNTERPARTY','Counterparty',152,'{\"seed_key\":\"AUD-CP-2\",\"code\":\"VNM-DM-003\",\"name\":\"Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)\",\"demo\":true}','127.0.0.1','2026-11-09 10:30:00'),
(801,114,'SUBMIT_REVIEW','Contract',353,'{\"seed_key\":\"AUD-C-3\",\"contractCode\":\"VM-2026-020\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-09 12:15:00'),
(802,122,'PROPOSAL_DECISION','ContractProposal',175,'{\"seed_key\":\"AUD-P-1\",\"proposalCode\":\"CP-2026-003\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-10 11:20:00'),
(803,111,'UPLOAD_VERSION','Document',679,'{\"seed_key\":\"AUD-D-0\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-11 14:10:00'),
(804,107,'APPROVE_COUNTERPARTY','Counterparty',153,'{\"seed_key\":\"AUD-CP-3\",\"code\":\"VNM-DM-004\",\"name\":\"Bao bì Sinh học Xanh Việt (Demo)\",\"demo\":true}','127.0.0.1','2026-11-13 10:30:00'),
(805,113,'CREATE','Contract',352,'{\"seed_key\":\"AUD-C-2\",\"contractCode\":\"VM-2026-019\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-13 11:15:00'),
(806,111,'UPLOAD_VERSION','Document',680,'{\"seed_key\":\"AUD-D-1\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Appendix A – Commercial Terms\",\"demo\":true}','127.0.0.1','2026-11-13 14:10:00'),
(807,109,'REVIEW_APPROVED','Contract',354,'{\"seed_key\":\"AUD-W-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-13 15:25:00'),
(808,111,'UPLOAD_VERSION','Document',681,'{\"seed_key\":\"AUD-D-2\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Cargo & Liability Insurance Certificate\",\"demo\":true}','127.0.0.1','2026-11-15 14:10:00'),
(809,107,'PROPOSAL_DECISION','ContractProposal',174,'{\"seed_key\":\"AUD-P-0\",\"proposalCode\":\"CP-2026-002\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-16 10:20:00'),
(810,112,'SUBMIT_REVIEW','Contract',351,'{\"seed_key\":\"AUD-C-1\",\"contractCode\":\"VM-2026-018\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-17 10:15:00'),
(811,107,'APPROVE_COUNTERPARTY','Counterparty',154,'{\"seed_key\":\"AUD-CP-4\",\"code\":\"VNM-DM-005\",\"name\":\"Công ty TNHH Bao bì Giấy Tân Tiến (Demo)\",\"demo\":true}','127.0.0.1','2026-11-17 10:30:00'),
(812,112,'UPLOAD_VERSION','Document',682,'{\"seed_key\":\"AUD-D-3\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-17 14:10:00'),
(813,108,'APPROVAL_APPROVED','Contract',353,'{\"seed_key\":\"AUD-W-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-17 14:25:00'),
(814,112,'UPLOAD_VERSION','Document',683,'{\"seed_key\":\"AUD-D-4\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Cargo & Liability Insurance Certificate\",\"demo\":true}','127.0.0.1','2026-11-19 14:10:00'),
(815,107,'SET_ACTIVE','Contract',354,'{\"seed_key\":\"AUD-A-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-20 09:45:00'),
(816,111,'CREATE','Contract',350,'{\"seed_key\":\"AUD-C-0\",\"contractCode\":\"VM-2026-017\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-21 09:15:00'),
(817,107,'APPROVE_COUNTERPARTY','Counterparty',155,'{\"seed_key\":\"AUD-CP-5\",\"code\":\"VNM-DM-006\",\"name\":\"Nhựa Kỹ thuật Sài Gòn Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 10:30:00'),
(818,109,'REVIEW_APPROVED','Contract',352,'{\"seed_key\":\"AUD-W-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-21 13:25:00'),
(819,112,'UPLOAD_VERSION','Document',684,'{\"seed_key\":\"AUD-D-5\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Food Safety Management Certificate\",\"demo\":true}','127.0.0.1','2026-11-21 14:10:00'),
(820,113,'UPLOAD_VERSION','Document',685,'{\"seed_key\":\"AUD-D-6\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-23 14:10:00'),
(821,107,'SET_ACTIVE','Contract',353,'{\"seed_key\":\"AUD-A-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-25 09:45:00'),
(822,108,'APPROVAL_APPROVED','Contract',351,'{\"seed_key\":\"AUD-W-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-11-25 12:25:00'),
(823,113,'UPLOAD_VERSION','Document',686,'{\"seed_key\":\"AUD-D-7\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Food Safety Management Certificate\",\"demo\":true}','127.0.0.1','2026-11-25 14:10:00'),
(824,109,'REVIEW_APPROVED','Contract',350,'{\"seed_key\":\"AUD-W-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-11-29 11:25:00'),
(825,107,'SET_ACTIVE','Contract',352,'{\"seed_key\":\"AUD-A-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-30 09:45:00'),
(826,107,'EXPIRY_ALERT','Contract',424,'{\"seed_key\":\"AUD-X-4\",\"contractCode\":\"VM-2026-091\",\"endDate\":\"2026-12-26\",\"demo\":true}','127.0.0.1','2026-12-05 08:05:00'),
(827,107,'SET_ACTIVE','Contract',351,'{\"seed_key\":\"AUD-A-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-12-05 09:45:00'),
(828,107,'EXPIRY_ALERT','Contract',421,'{\"seed_key\":\"AUD-X-3\",\"contractCode\":\"VM-2026-088\",\"endDate\":\"2026-12-23\",\"demo\":true}','127.0.0.1','2026-12-06 08:05:00'),
(829,107,'EXPIRY_ALERT','Contract',418,'{\"seed_key\":\"AUD-X-2\",\"contractCode\":\"VM-2026-085\",\"endDate\":\"2026-12-20\",\"demo\":true}','127.0.0.1','2026-12-07 08:05:00'),
(830,107,'EXPIRY_ALERT','Contract',366,'{\"seed_key\":\"AUD-X-1\",\"contractCode\":\"VM-2026-033\",\"endDate\":\"2026-12-25\",\"demo\":true}','127.0.0.1','2026-12-08 08:05:00'),
(831,107,'EXPIRY_ALERT','Contract',363,'{\"seed_key\":\"AUD-X-0\",\"contractCode\":\"VM-2026-030\",\"endDate\":\"2026-12-22\",\"demo\":true}','127.0.0.1','2026-12-09 08:05:00'),
(832,107,'SET_ACTIVE','Contract',350,'{\"seed_key\":\"AUD-A-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-12-10 09:45:00'),
(833,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',113,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-17 09:15:00'),
(834,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',113,'{\"requestCode\":\"DSR-2026-00001\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-18 10:20:00'),
(835,121,'SIGNING_SIMULATED','DigitalSigningRequest',113,'{\"requestCode\":\"DSR-2026-00001\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Phạm Đức Long\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"recordId\":73,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 14:30:00'),
(836,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',114,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-08 09:15:00'),
(837,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',114,'{\"requestCode\":\"DSR-2026-00002\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-11-09 10:20:00'),
(838,107,'SIGNING_SIMULATED','DigitalSigningRequest',114,'{\"requestCode\":\"DSR-2026-00002\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"recordId\":74,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-12 14:30:00'),
(839,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',115,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-30 09:15:00'),
(840,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',115,'{\"requestCode\":\"DSR-2026-00003\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-31 10:20:00'),
(841,108,'SIGNING_SIMULATED','DigitalSigningRequest',115,'{\"requestCode\":\"DSR-2026-00003\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4\",\"recordId\":75,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-03 14:30:00'),
(842,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',116,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-21 09:15:00'),
(843,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',116,'{\"requestCode\":\"DSR-2026-00004\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"demo\":true}','127.0.0.1','2026-10-22 10:20:00'),
(844,122,'SIGNING_SIMULATED','DigitalSigningRequest',116,'{\"requestCode\":\"DSR-2026-00004\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"recordId\":76,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-25 14:30:00'),
(845,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',117,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-12 09:15:00'),
(846,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',117,'{\"requestCode\":\"DSR-2026-00005\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-10-13 10:20:00'),
(847,107,'SIGNING_SIMULATED','DigitalSigningRequest',117,'{\"requestCode\":\"DSR-2026-00005\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"recordId\":77,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-16 14:30:00'),
(848,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',118,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-03 09:15:00'),
(849,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',118,'{\"requestCode\":\"DSR-2026-00006\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-04 10:20:00'),
(850,108,'SIGNING_SIMULATED','DigitalSigningRequest',118,'{\"requestCode\":\"DSR-2026-00006\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b\",\"recordId\":78,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-07 14:30:00'),
(851,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',119,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-24 09:15:00'),
(852,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',119,'{\"requestCode\":\"DSR-2026-00007\",\"signer\":\"Trần Văn Sơn\",\"demo\":true}','127.0.0.1','2026-09-25 10:20:00'),
(853,123,'SIGNING_SIMULATED','DigitalSigningRequest',119,'{\"requestCode\":\"DSR-2026-00007\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Văn Sơn\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"recordId\":79,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-28 14:30:00'),
(854,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',120,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-15 09:15:00'),
(855,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',120,'{\"requestCode\":\"DSR-2026-00008\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-09-16 10:20:00'),
(856,107,'SIGNING_SIMULATED','DigitalSigningRequest',120,'{\"requestCode\":\"DSR-2026-00008\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"recordId\":80,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-19 14:30:00'),
(857,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',121,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-06 09:15:00'),
(858,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',121,'{\"requestCode\":\"DSR-2026-00009\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-09-07 10:20:00'),
(859,108,'SIGNING_SIMULATED','DigitalSigningRequest',121,'{\"requestCode\":\"DSR-2026-00009\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf\",\"recordId\":81,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-10 14:30:00'),
(860,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',122,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-28 09:15:00'),
(861,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',122,'{\"requestCode\":\"DSR-2026-00010\",\"signer\":\"Lê Thị Mai Anh\",\"demo\":true}','127.0.0.1','2026-08-29 10:20:00'),
(862,124,'SIGNING_SIMULATED','DigitalSigningRequest',122,'{\"requestCode\":\"DSR-2026-00010\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Lê Thị Mai Anh\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"recordId\":82,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-01 14:30:00'),
(863,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',123,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-19 09:15:00'),
(864,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',123,'{\"requestCode\":\"DSR-2026-00011\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-08-20 10:20:00'),
(865,107,'SIGNING_SIMULATED','DigitalSigningRequest',123,'{\"requestCode\":\"DSR-2026-00011\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"recordId\":83,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-23 14:30:00'),
(866,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',124,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-10 09:15:00'),
(867,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',124,'{\"requestCode\":\"DSR-2026-00012\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-08-11 10:20:00'),
(868,108,'SIGNING_SIMULATED','DigitalSigningRequest',124,'{\"requestCode\":\"DSR-2026-00012\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00\",\"recordId\":84,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-14 14:30:00'),
(869,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',125,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-01 09:15:00'),
(870,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',125,'{\"requestCode\":\"DSR-2026-00013\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-08-02 10:20:00'),
(871,125,'SIGNING_SIMULATED','DigitalSigningRequest',125,'{\"requestCode\":\"DSR-2026-00013\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Hoàng Minh Quân\",\"documentHash\":\"44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871\",\"recordId\":85,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-05 14:30:00'),
(872,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',126,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-23 09:15:00'),
(873,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',126,'{\"requestCode\":\"DSR-2026-00014\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-24 10:20:00'),
(874,107,'SIGNING_SIMULATED','DigitalSigningRequest',126,'{\"requestCode\":\"DSR-2026-00014\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871\",\"recordId\":86,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-27 14:30:00'),
(875,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',127,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-14 09:15:00'),
(876,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',127,'{\"requestCode\":\"DSR-2026-00015\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-07-15 10:20:00'),
(877,126,'SIGNING_SIMULATED','DigitalSigningRequest',127,'{\"requestCode\":\"DSR-2026-00015\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Vũ Thị Thanh Nga\",\"documentHash\":\"26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd\",\"recordId\":87,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-18 14:30:00'),
(878,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',128,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-05 09:15:00'),
(879,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',128,'{\"requestCode\":\"DSR-2026-00016\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-06 10:20:00'),
(880,107,'SIGNING_SIMULATED','DigitalSigningRequest',128,'{\"requestCode\":\"DSR-2026-00016\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd\",\"recordId\":88,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-09 14:30:00'),
(881,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',129,'{\"contractCode\":\"VM-2026-034\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"ea12feac21641f6b68c9d88efbfab206e6a1c959133883b34fe2bb7fad725466\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-26 09:15:00'),
(882,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',129,'{\"requestCode\":\"DSR-2026-00017\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-06-27 10:20:00'),
(883,127,'SIGNING_SIMULATED','DigitalSigningRequest',129,'{\"requestCode\":\"DSR-2026-00017\",\"contractCode\":\"VM-2026-034\",\"signer\":\"Đinh Công Thành\",\"documentHash\":\"ea12feac21641f6b68c9d88efbfab206e6a1c959133883b34fe2bb7fad725466\",\"recordId\":89,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-30 14:30:00'),
(884,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',130,'{\"contractCode\":\"VM-2026-035\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"bb7c9df51cb6ed01455fff1a31e097b06b0f0784830d75472c334f398aa0af03\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-17 09:15:00'),
(885,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',130,'{\"requestCode\":\"DSR-2026-00018\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-06-18 10:20:00'),
(886,128,'SIGNING_SIMULATED','DigitalSigningRequest',130,'{\"requestCode\":\"DSR-2026-00018\",\"contractCode\":\"VM-2026-035\",\"signer\":\"Ngô Thị Bích Ngọc\",\"documentHash\":\"bb7c9df51cb6ed01455fff1a31e097b06b0f0784830d75472c334f398aa0af03\",\"recordId\":90,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-21 14:30:00'),
(887,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',131,'{\"contractCode\":\"VM-2026-036\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"a5f81ef55d5e474deb707fa0d7cba5b5d62b252ebe1136b400b33ae7dd941d1a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(888,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',132,'{\"contractCode\":\"VM-2026-037\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"d31b2ae4c2a806b7338b81b66d9ca972d2fda20d532a23b1f4ed212e40df8a08\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(889,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',133,'{\"contractCode\":\"VM-2026-038\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"fa2b10814b0de5bde797880703f9f7989c181418475a540842f419b49d41acd9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-09 09:15:00'),
(890,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',134,'{\"contractCode\":\"VM-2026-039\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"35f7cd9bd542144567b3ff2ed0c70e2a4e0b01208a9e308f0df1644e3b1b813c\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-08 09:15:00'),
(891,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',135,'{\"contractCode\":\"VM-2026-040\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"3040d91dadb3e518ef0ce460a61ea3e9ccd245e52a0844a183f226623d521340\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(892,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',135,'{\"requestCode\":\"DSR-2026-00023\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(893,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',136,'{\"contractCode\":\"VM-2026-041\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"d1fb00081c5068f5c02e27b86bc8c31996659d387b6e9f37cda2369bb1eb1558\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-05 09:15:00'),
(894,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',136,'{\"requestCode\":\"DSR-2026-00024\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-12-06 10:20:00'),
(895,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',137,'{\"contractCode\":\"VM-2026-042\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"bc5f12f79f705a368658eee6fc9a600b9af3c8ee4e63cf4b3a93e0d7e0e5e040\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(896,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',137,'{\"requestCode\":\"DSR-2026-00025\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-12-08 10:20:00'),
(897,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',138,'{\"contractCode\":\"VM-2026-043\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"d617df7fde795dbb36aa21d9df2125d74f89d61ad1851eb3e8089bd1db0b1550\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(898,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',138,'{\"requestCode\":\"DSR-2026-00026\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(899,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',139,'{\"contractCode\":\"VM-2026-044\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"2abdbef7a45f32f71b582f271b1176f07b469add6c60b69e5a72e4ef21f3b4c5\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-14 09:15:00'),
(900,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',139,'{\"requestCode\":\"DSR-2026-00027\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-15 10:20:00'),
(901,121,'SIGNING_REJECTED','DigitalSigningRequest',139,'{\"requestCode\":\"DSR-2026-00027\",\"note\":\"Demo: the counterparty declined the simulated signing request.\",\"demo\":true}','127.0.0.1','2026-11-19 11:00:00'),
(902,107,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',140,'{\"contractCode\":\"VM-2026-045\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0009\",\"documentHash\":\"f7fdf6981645fbb1807b88a5d9bc3689c2710b85e35b5285a7f8a1e3656f4539\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-31 09:15:00'),
(903,107,'SIGNING_REQUEST_SENT','DigitalSigningRequest',140,'{\"requestCode\":\"DSR-2026-00028\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-11-01 10:20:00'),
(904,125,'SIGNING_FAILED','DigitalSigningRequest',140,'{\"requestCode\":\"DSR-2026-00028\",\"error\":\"This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.\",\"demo\":true}','127.0.0.1','2026-11-06 12:00:00'),
(905,107,'SIGNING_COMPLETED','Contract',361,'{\"seed_key\":\"AUD-SIGN-C012\",\"demo\":true,\"contractCode\":\"VM-2026-028\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-11-03 14:30:00'),
(906,107,'SIGNING_COMPLETED','Contract',362,'{\"seed_key\":\"AUD-SIGN-C013\",\"demo\":true,\"contractCode\":\"VM-2026-029\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-10-07 14:30:00'),
(907,107,'SIGNING_COMPLETED','Contract',363,'{\"seed_key\":\"AUD-SIGN-C014\",\"demo\":true,\"contractCode\":\"VM-2026-030\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-09-10 14:30:00'),
(908,107,'SIGNING_COMPLETED','Contract',364,'{\"seed_key\":\"AUD-SIGN-C015\",\"demo\":true,\"contractCode\":\"VM-2026-031\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-08-14 14:30:00'),
(909,107,'SIGNING_COMPLETED','Contract',365,'{\"seed_key\":\"AUD-SIGN-C016\",\"demo\":true,\"contractCode\":\"VM-2026-032\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-27 14:30:00'),
(910,107,'SIGNING_COMPLETED','Contract',366,'{\"seed_key\":\"AUD-SIGN-C017\",\"demo\":true,\"contractCode\":\"VM-2026-033\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-09 14:30:00'),
(911,107,'SIGNING_COMPLETED','Contract',367,'{\"seed_key\":\"AUD-SIGN-C018\",\"demo\":true,\"contractCode\":\"VM-2026-034\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-30 14:30:00'),
(912,107,'SIGNING_COMPLETED','Contract',368,'{\"seed_key\":\"AUD-SIGN-C019\",\"demo\":true,\"contractCode\":\"VM-2026-035\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-21 14:30:00'),
(913,107,'DEMO_SEED_COMPLETED','DemoSeed',NULL,'{\"demo\":true,\"seed_version\":1,\"anchor\":\"2026-12-11\",\"core\":{\"documents\":161,\"versions\":164,\"reviews\":33,\"approvals\":94,\"history\":285,\"notifications\":77,\"audit\":44,\"backfilled_files\":16},\"signing\":{\"requests\":28,\"signed\":18,\"records\":18,\"rejected\":1,\"failed\":1,\"pending\":4,\"awaiting\":4,\"skipped\":0,\"errors\":[],\"finalised_contracts\":8},\"note\":\"All seeded records are fictional demonstration data.\"}','127.0.0.1','2026-12-11 21:32:45'),
(914,107,'LOGIN','Account',107,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:33:56'),
(915,108,'LOGIN','Account',108,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:33:56'),
(916,109,'LOGIN','Account',109,'{\"role\":\"Staff\"}','::1','2026-12-11 21:33:57'),
(917,111,'LOGIN','Account',111,'{\"role\":\"Staff\"}','::1','2026-12-11 21:33:58'),
(918,113,'LOGIN','Account',113,'{\"role\":\"Staff\"}','::1','2026-12-11 21:33:59'),
(919,115,'LOGIN','Account',115,'{\"role\":\"Staff\"}','::1','2026-12-11 21:34:00'),
(920,121,'LOGIN','Account',121,'{\"role\":\"External\"}','::1','2026-12-11 21:34:01'),
(921,128,'LOGIN','Account',128,'{\"role\":\"External\"}','::1','2026-12-11 21:34:01'),
(922,107,'DOWNLOAD','Document',707,'{\"contractCode\":\"VM-2026-028\",\"fileName\":\"VM-2026-028_MainContract_v1_DEMO.pdf\"}','::1','2026-12-11 21:34:57'),
(923,121,'DOWNLOAD','Document',707,'{\"contractCode\":\"VM-2026-028\",\"fileName\":\"VM-2026-028_MainContract_v1_DEMO.pdf\"}','::1','2026-12-11 21:34:57');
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
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(13,18,13,'Trần Thị Phương','Phó Giám đốc','0901234013',1),
(46,121,150,'Phạm Đức Long','Giám đốc Điều hành','0901000001',1),
(47,122,151,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','0901000002',1),
(48,123,152,'Trần Văn Sơn','Giám đốc Tài chính','0901000003',1),
(49,124,153,'Lê Thị Mai Anh','Quản lý Hợp đồng','0901000004',1),
(50,125,154,'Hoàng Minh Quân','Giám đốc Vận hành','0901000005',1),
(51,126,155,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','0901000006',1),
(52,127,156,'Đinh Công Thành','Giám đốc Kỹ thuật','0901000007',1),
(53,128,157,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','0901000008',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=428 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(37,'VM-2026-016','Dual Approval Test G',2,2,2,'VNM-104','Scenario G: concurrent legal review.',330000000.00,'VND','2027-06-01','2028-06-01',NULL,0,'Approved','2026-12-11 18:35:23','2026-12-11 18:35:29'),
(350,'VM-2026-017','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED C001] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-12-10','2028-12-09','2028-11-09',1,'Active','2026-11-20 00:00:00','2026-12-07 14:05:00'),
(351,'VM-2026-018','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED C002] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-12-05','2029-12-04','2029-11-04',1,'Active','2026-11-15 00:00:00','2026-12-02 14:05:00'),
(352,'VM-2026-019','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED C003] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-11-30','2028-11-29','2028-10-30',1,'Active','2026-11-10 00:00:00','2026-11-27 14:05:00'),
(353,'VM-2026-020','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED C004] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-11-25','2029-11-24','2029-10-25',1,'Active','2026-11-05 00:00:00','2026-11-22 14:05:00'),
(354,'VM-2026-021','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED C005] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',23500000000.00,'VND','2026-11-20','2028-11-19','2028-10-20',1,'Active','2026-10-31 00:00:00','2026-11-17 14:05:00'),
(355,'VM-2026-022','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED C006] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',48000000000.00,'VND','2026-11-10','2029-11-09','2029-10-10',1,'Active','2026-10-21 00:00:00','2026-11-07 14:05:00'),
(356,'VM-2026-023','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED C007] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',92000000000.00,'VND','2026-10-30','2028-10-29','2028-09-29',0,'Approved','2026-10-10 00:00:00','2026-10-24 13:52:00'),
(357,'VM-2026-024','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED C008] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-10-25','2029-10-24','2029-09-24',0,'Approved','2026-10-05 00:00:00','2026-10-19 13:52:00'),
(358,'VM-2026-025','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED C009] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-10-20','2028-10-19','2028-09-19',0,'Approved','2026-09-30 00:00:00','2026-10-14 13:52:00'),
(359,'VM-2026-026','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED C010] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-10-15','2029-10-14','2029-09-14',0,'Approved','2026-09-25 00:00:00','2026-10-09 13:52:00'),
(360,'VM-2026-027','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED C011] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-10-05','2028-10-04','2028-09-04',0,'Approved','2026-09-15 00:00:00','2026-09-29 13:52:00'),
(361,'VM-2026-028','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,150,'DM-PRC-02','[DEMO-SEED C012] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-07-10','2027-05-20','2027-04-20',1,'Signed','2026-06-15 09:05:00','2026-11-03 14:30:00'),
(362,'VM-2026-029','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,151,'DM-CON-01','[DEMO-SEED C013] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-07-01','2027-06-29','2027-05-30',1,'Signed','2026-06-06 09:05:00','2026-10-07 14:30:00'),
(363,'VM-2026-030','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,152,'DM-CON-02','[DEMO-SEED C014] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',68000000000.00,'VND','2026-06-22','2026-12-22','2026-11-22',1,'Signed','2026-05-28 09:05:00','2026-09-10 14:30:00'),
(364,'VM-2026-031','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,153,'DM-PRC-01','[DEMO-SEED C015] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',95000000000.00,'VND','2026-06-13','2027-09-17','2027-08-18',1,'Signed','2026-05-19 09:05:00','2026-08-14 14:30:00'),
(365,'VM-2026-032','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,154,'DM-PRC-02','[DEMO-SEED C016] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',138000000000.00,'VND','2026-06-04','2027-10-27','2027-09-27',1,'Signed','2026-05-10 09:05:00','2026-07-27 14:30:00'),
(366,'VM-2026-033','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,155,'DM-CON-01','[DEMO-SEED C017] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',18000000000.00,'VND','2026-05-26','2026-12-25','2026-11-25',1,'Signed','2026-05-01 09:05:00','2026-07-09 14:30:00'),
(367,'VM-2026-034','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,156,'DM-LOG-02','[DEMO-SEED C018] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-05-17','2028-01-15','2027-12-16',1,'Signed','2026-04-22 09:05:00','2026-06-30 14:30:00'),
(368,'VM-2026-035','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,157,'DM-LOG-01','[DEMO-SEED C019] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-05-08','2028-02-24','2028-01-25',1,'Signed','2026-04-13 09:05:00','2026-06-21 14:30:00'),
(369,'VM-2026-036','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED C020] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-10-07','2027-09-27','2027-08-28',0,'Approved','2026-09-22 10:20:00','2026-10-06 13:52:00'),
(370,'VM-2026-037','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED C021] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-10-05','2027-10-04','2027-09-04',0,'Approved','2026-09-20 10:20:00','2026-10-04 13:52:00'),
(371,'VM-2026-038','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED C022] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-10-03','2027-10-11','2027-09-11',0,'Approved','2026-09-18 10:20:00','2026-10-02 13:52:00'),
(372,'VM-2026-039','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED C023] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-10-01','2027-10-18','2027-09-18',0,'Approved','2026-09-16 10:20:00','2026-09-30 13:52:00'),
(373,'VM-2026-040','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED C024] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-29','2027-10-25','2027-09-25',1,'Active','2026-09-14 10:20:00','2026-10-01 14:05:00'),
(374,'VM-2026-041','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED C025] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-27','2027-11-01','2027-10-02',1,'Active','2026-09-12 10:20:00','2026-09-29 14:05:00'),
(375,'VM-2026-042','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED C026] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-09-25','2027-11-08','2027-10-09',1,'Active','2026-09-10 10:20:00','2026-09-27 14:05:00'),
(376,'VM-2026-043','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED C027] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-09-23','2027-11-15','2027-10-16',1,'Active','2026-09-08 10:20:00','2026-09-25 14:05:00'),
(377,'VM-2026-044','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED C028] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-21','2027-11-22','2027-10-23',0,'Approved','2026-09-06 10:20:00','2026-09-20 13:52:00'),
(378,'VM-2026-045','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,154,'DM-PRC-02','[DEMO-SEED C029] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-19','2027-11-29','2027-10-30',1,'Active','2026-09-04 10:20:00','2026-09-21 14:05:00'),
(379,'VM-2026-046','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED C030] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-10','2028-01-10','2027-12-11',0,'Draft','2025-11-06 11:30:00','2025-11-11 10:13:00'),
(380,'VM-2026-047','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,163,'DM-CON-02','[DEMO-SEED C031] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-11','2028-01-11','2027-12-12',0,'Draft','2025-10-24 12:37:00','2025-10-29 10:13:00'),
(381,'VM-2026-048','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,21,170,'DM-MKT-01','[DEMO-SEED C032] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-12','2028-01-12','2027-12-13',0,'Draft','2025-10-11 13:44:00','2025-10-16 10:13:00'),
(382,'VM-2026-049','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,22,177,'DM-QA-01','[DEMO-SEED C033] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-13','2028-01-13','2027-12-14',0,'Draft','2026-11-22 14:51:00','2026-11-27 10:13:00'),
(383,'VM-2026-050','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,150,'DM-CON-01','[DEMO-SEED C034] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',950000.00,'USD','2027-01-14','2028-01-14','2027-12-15',0,'Draft','2026-11-09 15:58:00','2026-11-14 10:13:00'),
(384,'VM-2026-051','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED C035] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-15','2028-01-15','2027-12-16',0,'Draft','2026-10-27 16:05:00','2026-11-01 10:13:00'),
(385,'VM-2026-052','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,164,'DM-PRC-01','[DEMO-SEED C036] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2027-01-16','2028-01-16','2027-12-17',0,'Draft','2026-10-14 08:12:00','2026-10-19 10:13:00'),
(386,'VM-2026-053','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,21,171,'DM-MKT-01','[DEMO-SEED C037] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2027-01-17','2028-01-17','2027-12-18',0,'Draft','2026-10-01 09:19:00','2026-10-06 10:13:00'),
(387,'VM-2026-054','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,22,178,'DM-QA-01','[DEMO-SEED C038] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2027-01-18','2028-01-18','2027-12-19',0,'Draft','2026-09-18 10:26:00','2026-09-23 10:13:00'),
(388,'VM-2026-055','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,151,'DM-CON-02','[DEMO-SEED C039] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-19','2028-01-19','2027-12-20',0,'Draft','2026-09-05 11:33:00','2026-09-10 10:13:00'),
(389,'VM-2026-056','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,158,'DM-LOG-01','[DEMO-SEED C040] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-31','2027-12-31','2027-12-01',0,'Draft','2026-08-23 12:40:00','2026-08-28 10:13:00'),
(390,'VM-2026-057','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,165,'DM-PRC-02','[DEMO-SEED C041] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-01','2028-01-01','2027-12-02',0,'Draft','2026-08-10 13:47:00','2026-08-15 10:13:00'),
(391,'VM-2026-058','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,21,172,'DM-MKT-01','[DEMO-SEED C042] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-02','2028-01-02','2027-12-03',0,'Draft','2026-07-28 14:54:00','2026-08-02 10:13:00'),
(392,'VM-2026-059','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,20,179,'DM-FIN-01','[DEMO-SEED C043] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2027-01-03','2028-01-03','2027-12-04',0,'Draft','2026-07-15 15:01:00','2026-07-20 10:13:00'),
(393,'VM-2026-060','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,152,'DM-PRC-01','[DEMO-SEED C044] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-04','2028-01-04','2027-12-05',0,'Draft','2026-07-02 16:08:00','2026-07-07 10:13:00'),
(394,'VM-2026-061','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,159,'DM-LOG-02','[DEMO-SEED C045] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-23','2028-12-22','2028-11-22',0,'PendingReview','2026-12-01 08:15:00','2026-12-09 11:26:00'),
(395,'VM-2026-062','Factory Automation Integration Agreement (Hợp đồng Tích hợp Tự động hóa Nhà máy)',3,23,166,'DM-IT-01','[DEMO-SEED C046] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-24','2027-12-24','2027-11-24',0,'PendingReview','2026-11-30 09:22:00','2026-12-08 11:26:00'),
(396,'VM-2026-063','Dry Goods Storage Agreement (Hợp đồng Lưu kho Hàng khô)',3,3,173,'DM-LOG-02','[DEMO-SEED C047] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingReview','2026-11-29 10:29:00','2026-12-07 11:26:00'),
(397,'VM-2026-064','Corporate Administrative Services Agreement (Hợp đồng Dịch vụ Hành chính Doanh nghiệp)',3,20,180,'DM-FIN-01','[DEMO-SEED C048] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-24','2028-12-23','2028-11-23',0,'PendingApproval','2026-11-25 11:36:00','2026-12-06 12:39:00'),
(398,'VM-2026-065','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,153,'DM-PRC-02','[DEMO-SEED C049] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingApproval','2026-11-24 12:43:00','2026-12-05 12:39:00'),
(399,'VM-2026-066','Filling Line Upgrade Agreement (Hợp đồng Nâng cấp Dây chuyền Chiết rót)',1,2,160,'DM-CON-01','[DEMO-SEED C050] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2026-12-16','2028-12-15','2028-11-15',0,'PendingApproval','2026-11-23 13:50:00','2026-12-04 12:39:00'),
(400,'VM-2026-067','Cybersecurity Monitoring Agreement (Hợp đồng Giám sát An ninh mạng)',3,23,167,'DM-IT-01','[DEMO-SEED C051] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1250000.00,'USD','2026-12-17','2028-12-16','2028-11-16',0,'PendingApproval','2026-11-22 14:57:00','2026-12-03 12:39:00'),
(401,'VM-2026-068','Regional Distribution Centre Agreement (Hợp đồng Thuê Trung tâm Phân phối)',3,3,174,'DM-LOG-01','[DEMO-SEED C052] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'PendingApproval','2026-11-21 15:04:00','2026-12-02 12:39:00'),
(402,'VM-2026-069','General Trade Distribution Agreement (Hợp đồng Phân phối Kênh Truyền thống)',2,3,181,'DM-LOG-02','[DEMO-SEED C053] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'PendingApproval','2026-11-20 16:11:00','2026-12-01 12:39:00'),
(403,'VM-2026-070','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,154,'DM-CON-01','[DEMO-SEED C054] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'PendingApproval','2026-11-19 08:18:00','2026-11-30 12:39:00'),
(404,'VM-2026-071','Industrial Refrigeration System Supply Agreement (Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp)',1,2,161,'DM-CON-02','[DEMO-SEED C055] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-21','2028-12-20','2028-11-20',0,'PendingApproval','2026-11-18 09:25:00','2026-11-29 12:39:00'),
(405,'VM-2026-072','ERP Application Support Agreement (Hợp đồng Hỗ trợ Ứng dụng ERP)',3,23,168,'DM-IT-01','[DEMO-SEED C056] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-22','2028-12-21','2028-11-21',0,'PendingApproval','2026-11-17 10:32:00','2026-11-28 12:39:00'),
(406,'VM-2026-073','Cold Storage Capacity Agreement (Hợp đồng Thuê Kho lạnh)',3,3,175,'DM-LOG-02','[DEMO-SEED C057] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-31','2028-07-03','2028-06-03',0,'RevisionRequested','2026-11-16 11:39:00','2026-11-30 13:52:00'),
(407,'VM-2026-074','Modern Trade Distribution Agreement (Hợp đồng Phân phối Kênh Hiện đại)',2,3,182,'DM-LOG-01','[DEMO-SEED C058] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-01','2028-07-04','2028-06-04',0,'RevisionRequested','2026-11-15 12:46:00','2026-11-29 13:52:00'),
(408,'VM-2026-075','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,155,'DM-CON-02','[DEMO-SEED C059] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-02','2028-07-05','2028-06-05',0,'RevisionRequested','2026-11-14 13:53:00','2026-11-28 13:52:00'),
(409,'VM-2026-076','UHT Processing Equipment Purchase Agreement (Hợp đồng Mua sắm Thiết bị Chế biến UHT)',1,2,162,'DM-PRC-01','[DEMO-SEED C060] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-12-19','2028-06-21','2028-05-22',0,'RevisionRequested','2026-11-13 14:00:00','2026-11-27 13:52:00'),
(410,'VM-2026-077','Cloud Data Platform Service Agreement (Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây)',3,23,169,'DM-IT-01','[DEMO-SEED C061] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-20','2028-06-22','2028-05-23',0,'RevisionRequested','2026-11-12 15:07:00','2026-11-26 13:52:00'),
(411,'VM-2026-078','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,22,176,'DM-QA-01','[DEMO-SEED C062] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-21','2028-06-23','2028-05-24',0,'RevisionRequested','2026-11-11 16:14:00','2026-11-25 13:52:00'),
(412,'VM-2026-079','Regional Distributor Agreement (Hợp đồng Phân phối Khu vực)',2,3,183,'DM-LOG-02','[DEMO-SEED C063] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-17','2028-12-16','2028-11-16',0,'Approved','2025-10-28 08:21:00','2025-11-11 13:52:00'),
(413,'VM-2026-080','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,156,'DM-LOG-01','[DEMO-SEED C064] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'Approved','2025-10-15 09:28:00','2025-10-29 13:52:00'),
(414,'VM-2026-081','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,163,'DM-PRC-02','[DEMO-SEED C065] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'Approved','2026-11-26 10:35:00','2026-12-10 13:52:00'),
(415,'VM-2026-082','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,21,170,'DM-MKT-01','[DEMO-SEED C066] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'Approved','2026-11-13 11:42:00','2026-11-27 13:52:00'),
(416,'VM-2026-083','Chemical & Physical Analysis Agreement (Hợp đồng Phân tích Hóa lý)',3,22,177,'DM-QA-01','[DEMO-SEED C067] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-11-15','2028-04-21','2028-03-22',1,'Active','2026-10-31 12:49:00','2026-11-17 14:05:00'),
(417,'VM-2026-084','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED C068] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',420000.00,'USD','2026-11-03','2028-04-27','2028-03-28',1,'Active','2026-10-18 13:56:00','2026-11-04 14:05:00'),
(418,'VM-2026-085','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,157,'DM-LOG-02','[DEMO-SEED C069] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-10-22','2026-12-20','2026-11-20',1,'Active','2026-10-05 14:03:00','2026-10-22 14:05:00'),
(419,'VM-2026-086','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,164,'DM-CON-01','[DEMO-SEED C070] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-10-10','2028-05-09','2028-04-09',1,'Active','2026-09-22 15:10:00','2026-10-09 14:05:00'),
(420,'VM-2026-087','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,21,171,'DM-MKT-01','[DEMO-SEED C071] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-09-28','2028-05-15','2028-04-15',1,'Active','2026-09-09 16:17:00','2026-09-26 14:05:00'),
(421,'VM-2026-088','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,22,178,'DM-QA-01','[DEMO-SEED C072] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-09-16','2026-12-23','2026-11-23',1,'Active','2026-08-27 08:24:00','2026-09-13 14:05:00'),
(422,'VM-2026-089','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED C073] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-09-04','2028-05-27','2028-04-27',1,'Active','2026-08-14 09:31:00','2026-08-31 14:05:00'),
(423,'VM-2026-090','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,158,'DM-LOG-01','[DEMO-SEED C074] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-08-23','2028-06-02','2028-05-03',1,'Active','2026-08-01 10:38:00','2026-08-18 14:05:00'),
(424,'VM-2026-091','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,165,'DM-CON-02','[DEMO-SEED C075] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-08-11','2026-12-26','2026-11-26',1,'Active','2026-07-19 11:45:00','2026-08-05 14:05:00'),
(425,'VM-2026-092','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,21,172,'DM-MKT-01','[DEMO-SEED C076] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-07-30','2026-12-27','2026-11-27',1,'Active','2026-07-06 12:52:00','2026-07-23 14:05:00'),
(426,'VM-2026-093','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,20,179,'DM-FIN-01','[DEMO-SEED C077] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2025-05-08','2026-08-06',NULL,0,'Closed','2025-04-23 13:59:00','2025-05-13 15:18:00'),
(427,'VM-2026-094','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED C078] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2025-05-07','2026-08-05',NULL,0,'Closed','2025-04-22 14:06:00','2025-05-12 15:18:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=218 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposal`
--

LOCK TABLES `contractproposal` WRITE;
/*!40000 ALTER TABLE `contractproposal` DISABLE KEYS */;
INSERT INTO `contractproposal` VALUES
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL),
(174,'CP-2026-002','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P01] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-12-06','2028-12-05','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',121,'2026-11-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-11-13 10:15:00',350,'2026-11-11 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-20 10:30:00','Demo conversion: both reviewers approved the request.'),
(175,'CP-2026-003','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P02] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-29','2029-11-28','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',122,'2026-11-10 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-11-07 10:15:00',351,'2026-11-04 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(176,'CP-2026-004','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED P03] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-22','2028-11-21','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',123,'2026-11-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-11-01 10:15:00',352,'2026-10-28 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(177,'CP-2026-005','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED P04] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-15','2029-11-14','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',124,'2026-10-29 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-10-26 10:15:00',353,'2026-10-21 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(178,'CP-2026-006','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED P05] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-08','2028-11-07','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',125,'2026-10-23 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-10-16 10:15:00',354,'2026-10-14 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-31 10:30:00','Demo conversion: both reviewers approved the request.'),
(179,'CP-2026-007','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED P06] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-11-01','2029-10-31','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',126,'2026-10-12 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-10-10 10:15:00',355,'2026-10-07 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-21 10:30:00','Demo conversion: both reviewers approved the request.'),
(180,'CP-2026-008','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED P07] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-25','2028-10-24','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',127,'2026-10-06 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-10-04 10:15:00',356,'2026-09-30 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(181,'CP-2026-009','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED P08] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-18','2029-10-17','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',128,'2026-09-30 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-09-28 10:15:00',357,'2026-09-23 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(182,'CP-2026-010','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P09] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-11','2028-10-10','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',121,'2026-09-24 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-09-18 10:15:00',358,'2026-09-16 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-30 10:30:00','Demo conversion: both reviewers approved the request.'),
(183,'CP-2026-011','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P10] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-10-04','2029-10-03','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',122,'2026-09-18 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-09-12 10:15:00',359,'2026-09-09 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-25 10:30:00','Demo conversion: both reviewers approved the request.'),
(184,'CP-2026-012','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED P11] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-27','2028-09-26','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',123,'2026-09-07 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-09-06 10:15:00',360,'2026-09-02 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(185,'CP-2026-013','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED P12] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-20','2029-09-19','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',124,'2026-09-01 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-08-31 10:15:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(186,'CP-2026-014','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED P13] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-13','2028-09-12','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',125,'2026-08-26 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-08-21 10:15:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(187,'CP-2026-015','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED P14] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-09-06','2029-09-05','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',126,'2026-08-20 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-08-15 10:15:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(188,'CP-2026-016','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED P15] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-30','2028-08-29','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',127,'2026-08-14 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-08-09 10:15:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(189,'CP-2026-017','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED P16] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-23','2029-08-22','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',128,'2026-08-03 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-08-03 10:15:00',NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(190,'CP-2026-018','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P17] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-16','2028-08-15','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',121,'2026-07-28 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-07-24 10:15:00',NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(191,'CP-2026-019','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P18] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-09','2029-08-08','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',122,'2026-07-22 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-07-18 10:15:00',NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(192,'CP-2026-020','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED P19] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-08-02','2028-08-01','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',123,'2026-07-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-07-12 10:15:00',NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(193,'CP-2026-021','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED P20] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-07-26','2029-07-25','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(194,'CP-2026-022','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED P21] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-12-06','2028-12-05','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(195,'CP-2026-023','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED P22] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-11-29','2029-11-28','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',107,'2026-11-07 11:00:00',NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(196,'CP-2026-024','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED P23] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-22','2028-11-21','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-28 09:10:00','2026-11-09 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(197,'CP-2026-025','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED P24] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-15','2029-11-14','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-21 09:10:00','2026-11-02 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(198,'CP-2026-026','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P25] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-08','2028-11-07','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',107,'2026-10-16 11:00:00',NULL,'2026-10-14 09:10:00','2026-10-26 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(199,'CP-2026-027','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P26] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-01','2029-10-31','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-07 09:10:00','2026-10-19 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(200,'CP-2026-028','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED P27] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-10-25','2028-10-24','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-30 09:10:00','2026-10-12 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(201,'CP-2026-029','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED P28] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-18','2029-10-17','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',107,'2026-09-28 11:00:00',NULL,'2026-09-23 09:10:00','2026-10-05 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(202,'CP-2026-030','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED P29] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-11','2028-10-10','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-16 09:10:00','2026-12-11 21:32:34','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-27 09:20:00',111,NULL,NULL),
(203,'CP-2026-031','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED P30] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-04','2029-10-03','RevisionRequired',NULL,126,'2026-09-18 10:40:00','Demo comment: the estimated value requires an additional budget approval.',107,'2026-09-12 15:10:00',NULL,'2026-09-09 09:10:00','2026-09-21 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(204,'CP-2026-032','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED P31] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-09-27','2028-09-26','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-02 09:10:00','2026-12-11 21:32:34','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-10 09:20:00',115,NULL,NULL),
(205,'CP-2026-033','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED P32] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-20','2029-09-19','RevisionRequired',NULL,128,'2026-09-01 10:40:00','Demo comment: the estimated value requires an additional budget approval.',107,'2026-08-31 15:10:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(206,'CP-2026-034','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P33] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-13','2028-09-12','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-19 09:10:00','2026-12-11 21:32:34','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-29 09:20:00',111,NULL,NULL),
(207,'CP-2026-035','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P34] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-06','2029-09-05','RevisionRequired',NULL,122,'2026-08-20 10:40:00','Demo comment: the estimated value requires an additional budget approval.',107,'2026-08-15 15:10:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(208,'CP-2026-036','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,152,'DM-CON-01','[DEMO-SEED P35] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-08-30','2028-08-29','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-05 09:10:00','2026-12-11 21:32:34','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-17 09:20:00',113,NULL,NULL),
(209,'CP-2026-037','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,153,'DM-CON-02','[DEMO-SEED P36] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-23','2029-08-22','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(210,'CP-2026-038','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,154,'DM-PRC-01','[DEMO-SEED P37] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-16','2028-08-15','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(211,'CP-2026-039','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,155,'DM-PRC-02','[DEMO-SEED P38] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-09','2029-08-08','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(212,'CP-2026-040','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,156,'DM-LOG-01','[DEMO-SEED P39] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-02','2028-08-01','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(213,'CP-2026-041','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,157,'DM-LOG-02','[DEMO-SEED P40] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-07-26','2029-07-25','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(214,'CP-2026-042','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,150,'DM-PRC-01','[DEMO-SEED P41] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-12-06','2028-12-05','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(215,'CP-2026-043','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,151,'DM-PRC-02','[DEMO-SEED P42] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-11-29','2029-11-28','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(216,'CP-2026-044','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,150,'DM-PRC-02','[DEMO-SEED P43] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',26500000000.00,'VND','2026-06-30','2028-06-29','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',121,'2026-06-13 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-06-08 10:15:00',361,'2026-06-05 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(217,'CP-2026-045','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,151,'DM-CON-01','[DEMO-SEED P44] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',42000000000.00,'VND','2026-06-21','2029-06-20','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',122,'2026-06-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',107,'2026-05-30 10:15:00',362,'2026-05-27 09:10:00','2026-12-11 21:32:34','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-06 10:30:00','Demo conversion: both reviewers approved the request.');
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
) ENGINE=InnoDB AUTO_INCREMENT=606 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
(6,1,1,'SignatureInitiated',NULL,1,'Waiting for a valid signing authorization from the counterparty for this exact content.','{\"contractId\":30,\"state\":\"InProgress\"}','2026-12-11 17:57:48'),
(483,174,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-11 10:00:00'),
(484,174,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-13 11:11:00'),
(485,174,1,'PartnerApproved','Partner',121,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-16 12:22:00'),
(486,174,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-20 13:33:00'),
(487,175,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-04 10:00:00'),
(488,175,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-07 11:11:00'),
(489,175,1,'PartnerApproved','Partner',122,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-10 12:22:00'),
(490,175,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-15 13:33:00'),
(491,176,1,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P03\"}','2026-10-28 10:00:00'),
(492,176,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-01 11:11:00'),
(493,176,1,'PartnerApproved','Partner',123,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-04 12:22:00'),
(494,176,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-10 13:33:00'),
(495,177,1,'Submitted',NULL,114,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-21 10:00:00'),
(496,177,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-26 11:11:00'),
(497,177,1,'PartnerApproved','Partner',124,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-29 12:22:00'),
(498,177,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P04\"}','2026-11-05 13:33:00'),
(499,178,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-14 10:00:00'),
(500,178,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-16 11:11:00'),
(501,178,1,'PartnerApproved','Partner',125,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-23 12:22:00'),
(502,178,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-31 13:33:00'),
(503,179,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-07 10:00:00'),
(504,179,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-10 11:11:00'),
(505,179,1,'PartnerApproved','Partner',126,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-12 12:22:00'),
(506,179,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-21 13:33:00'),
(507,180,1,'Submitted',NULL,115,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P07\"}','2026-09-30 10:00:00'),
(508,180,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-04 11:11:00'),
(509,180,1,'PartnerApproved','Partner',127,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-06 12:22:00'),
(510,180,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-10 13:33:00'),
(511,181,1,'Submitted',NULL,116,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-23 10:00:00'),
(512,181,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-28 11:11:00'),
(513,181,1,'PartnerApproved','Partner',128,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-30 12:22:00'),
(514,181,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P08\"}','2026-10-05 13:33:00'),
(515,182,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-16 10:00:00'),
(516,182,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-18 11:11:00'),
(517,182,1,'PartnerApproved','Partner',121,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-24 12:22:00'),
(518,182,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-30 13:33:00'),
(519,183,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-09 10:00:00'),
(520,183,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-12 11:11:00'),
(521,183,1,'PartnerApproved','Partner',122,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-18 12:22:00'),
(522,183,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-25 13:33:00'),
(523,184,1,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-02 10:00:00'),
(524,184,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-06 11:11:00'),
(525,184,1,'PartnerApproved','Partner',123,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-07 12:22:00'),
(526,184,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-15 13:33:00'),
(527,185,1,'Submitted',NULL,114,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-26 10:00:00'),
(528,185,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-31 11:11:00'),
(529,185,1,'PartnerApproved','Partner',124,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P12\"}','2026-09-01 12:22:00'),
(530,186,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-19 10:00:00'),
(531,186,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-21 11:11:00'),
(532,186,1,'PartnerApproved','Partner',125,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-26 12:22:00'),
(533,187,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-12 10:00:00'),
(534,187,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-15 11:11:00'),
(535,187,1,'PartnerApproved','Partner',126,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-20 12:22:00'),
(536,188,1,'Submitted',NULL,115,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-05 10:00:00'),
(537,188,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-09 11:11:00'),
(538,188,1,'PartnerApproved','Partner',127,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-14 12:22:00'),
(539,189,1,'Submitted',NULL,116,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P16\"}','2026-07-29 10:00:00'),
(540,189,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 11:11:00'),
(541,189,1,'PartnerApproved','Partner',128,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 12:22:00'),
(542,190,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-22 10:00:00'),
(543,190,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-24 11:11:00'),
(544,190,1,'PartnerApproved','Partner',121,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-28 12:22:00'),
(545,191,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-15 10:00:00'),
(546,191,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-18 11:11:00'),
(547,191,1,'PartnerApproved','Partner',122,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-22 12:22:00'),
(548,192,1,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-08 10:00:00'),
(549,192,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-12 11:11:00'),
(550,192,1,'PartnerApproved','Partner',123,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-16 12:22:00'),
(551,193,1,'Submitted',NULL,114,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P20\"}','2026-07-01 10:00:00'),
(552,194,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P21\"}','2026-11-11 10:00:00'),
(553,195,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-04 10:00:00'),
(554,195,1,'AdminApproved','Admin',107,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-07 11:11:00'),
(555,196,1,'Submitted',NULL,115,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P23\"}','2026-10-28 10:00:00'),
(556,197,1,'Submitted',NULL,116,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P24\"}','2026-10-21 10:00:00'),
(557,198,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-14 10:00:00'),
(558,198,1,'AdminApproved','Admin',107,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-16 11:11:00'),
(559,199,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P26\"}','2026-10-07 10:00:00'),
(560,200,1,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P27\"}','2026-09-30 10:00:00'),
(561,201,1,'Submitted',NULL,114,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-23 10:00:00'),
(562,201,1,'AdminApproved','Admin',107,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-28 11:11:00'),
(563,202,2,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-16 10:00:00'),
(564,202,2,'PartnerRevisionRequested','Partner',125,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 11:11:00'),
(565,202,2,'Resubmitted',NULL,111,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 12:22:00'),
(566,203,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-09 10:00:00'),
(567,203,1,'AdminRevisionRequested','Admin',107,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-12 11:11:00'),
(568,203,1,'PartnerApproved','Partner',126,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-18 12:22:00'),
(569,204,2,'Submitted',NULL,115,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-02 10:00:00'),
(570,204,2,'PartnerRevisionRequested','Partner',127,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 11:11:00'),
(571,204,2,'Resubmitted',NULL,115,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 12:22:00'),
(572,205,1,'Submitted',NULL,116,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-26 10:00:00'),
(573,205,1,'AdminRevisionRequested','Admin',107,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-31 11:11:00'),
(574,205,1,'PartnerApproved','Partner',128,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P32\"}','2026-09-01 12:22:00'),
(575,206,2,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-19 10:00:00'),
(576,206,2,'PartnerRevisionRequested','Partner',121,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 11:11:00'),
(577,206,2,'Resubmitted',NULL,111,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 12:22:00'),
(578,207,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-12 10:00:00'),
(579,207,1,'AdminRevisionRequested','Admin',107,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-15 11:11:00'),
(580,207,1,'PartnerApproved','Partner',122,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-20 12:22:00'),
(581,208,2,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-05 10:00:00'),
(582,208,2,'PartnerRevisionRequested','Partner',123,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 11:11:00'),
(583,208,2,'Resubmitted',NULL,113,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 12:22:00'),
(584,209,1,'Submitted',NULL,114,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P36\"}','2026-07-29 10:00:00'),
(585,209,1,'Withdrawn',NULL,114,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P36\"}','2026-08-12 11:11:00'),
(586,210,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P37\"}','2026-07-22 10:00:00'),
(587,210,1,'Withdrawn',NULL,111,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P37\"}','2026-08-05 11:11:00'),
(588,211,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-15 10:00:00'),
(589,211,1,'Withdrawn',NULL,112,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-29 11:11:00'),
(590,212,1,'Submitted',NULL,115,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-08 10:00:00'),
(591,212,1,'Withdrawn',NULL,115,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-22 11:11:00'),
(592,213,1,'Submitted',NULL,116,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-01 10:00:00'),
(593,213,1,'Withdrawn',NULL,116,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-15 11:11:00'),
(594,214,1,'Submitted',NULL,111,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-11 10:00:00'),
(595,214,1,'Withdrawn',NULL,111,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-25 11:11:00'),
(596,215,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-04 10:00:00'),
(597,215,1,'Withdrawn',NULL,112,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-18 11:11:00'),
(598,216,1,'Submitted',NULL,112,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-05 10:00:00'),
(599,216,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-08 11:11:00'),
(600,216,1,'PartnerApproved','Partner',121,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-13 12:22:00'),
(601,216,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-15 13:33:00'),
(602,217,1,'Submitted',NULL,113,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-27 10:00:00'),
(603,217,1,'AdminApproved','Admin',107,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-30 11:11:00'),
(604,217,1,'PartnerApproved','Partner',122,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-04 12:22:00'),
(605,217,1,'ContractCreated',NULL,107,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-06 13:33:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=225 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(12,37,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test G','2026-12-11 18:35:23','Dual approval completed — converted to Official Contract',4,'2026-12-11 18:35:29'),
(182,394,116,'InternalApproval','Internal','InProgress','[DEMO-SEED C045 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-06 09:30:00',NULL,NULL,NULL),
(183,395,120,'InternalApproval','Internal','InProgress','[DEMO-SEED C046 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-05 09:30:00',NULL,NULL,NULL),
(184,396,116,'InternalApproval','Internal','InProgress','[DEMO-SEED C047 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-04 09:30:00',NULL,NULL,NULL),
(185,397,117,'InternalApproval','Internal','InProgress','[DEMO-SEED C048 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-30 09:30:00',NULL,NULL,NULL),
(186,398,112,'InternalApproval','Internal','InProgress','[DEMO-SEED C049 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-29 09:30:00',NULL,NULL,NULL),
(187,399,113,'InternalApproval','Internal','InProgress','[DEMO-SEED C050 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-28 09:30:00',NULL,NULL,NULL),
(188,400,120,'InternalApproval','Internal','InProgress','[DEMO-SEED C051 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-27 09:30:00',NULL,NULL,NULL),
(189,401,115,'InternalApproval','Internal','InProgress','[DEMO-SEED C052 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-26 09:30:00',NULL,NULL,NULL),
(190,402,116,'InternalApproval','Internal','InProgress','[DEMO-SEED C053 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00',NULL,NULL,NULL),
(191,403,113,'InternalApproval','Internal','InProgress','[DEMO-SEED C054 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-24 09:30:00',NULL,NULL,NULL),
(192,404,114,'InternalApproval','Internal','InProgress','[DEMO-SEED C055 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-23 09:30:00',NULL,NULL,NULL),
(193,405,120,'InternalApproval','Internal','InProgress','[DEMO-SEED C056 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-22 09:30:00',NULL,NULL,NULL),
(194,406,116,'InternalApproval','Internal','InProgress','[DEMO-SEED C057 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-21 09:30:00',NULL,NULL,NULL),
(195,407,115,'InternalApproval','Internal','InProgress','[DEMO-SEED C058 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00',NULL,NULL,NULL),
(196,408,114,'InternalApproval','Internal','InProgress','[DEMO-SEED C059 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-19 09:30:00',NULL,NULL,NULL),
(197,409,111,'InternalApproval','Internal','InProgress','[DEMO-SEED C060 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-18 09:30:00',NULL,NULL,NULL),
(198,410,120,'InternalApproval','Internal','InProgress','[DEMO-SEED C061 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-17 09:30:00',NULL,NULL,NULL),
(199,411,119,'InternalApproval','Internal','InProgress','[DEMO-SEED C062 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-16 09:30:00',NULL,NULL,NULL),
(200,356,115,'InternalApproval','Internal','Completed','[DEMO-SEED C007 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-11-01 16:00:00'),
(201,357,116,'InternalApproval','Internal','Completed','[DEMO-SEED C008 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-27 16:00:00'),
(202,358,111,'InternalApproval','Internal','Completed','[DEMO-SEED C009 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-22 16:00:00'),
(203,359,112,'InternalApproval','Internal','Completed','[DEMO-SEED C010 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-30 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-17 16:00:00'),
(204,360,113,'InternalApproval','Internal','Completed','[DEMO-SEED C011 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-07 16:00:00'),
(205,369,111,'InternalApproval','Internal','Completed','[DEMO-SEED C020 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-27 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-14 16:00:00'),
(206,370,112,'InternalApproval','Internal','Completed','[DEMO-SEED C021 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-10-12 16:00:00'),
(207,350,111,'InternalApproval','Internal','Completed','[DEMO-SEED C001 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-12-12 16:00:00'),
(208,351,112,'InternalApproval','Internal','Completed','[DEMO-SEED C002 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-12-07 16:00:00'),
(209,352,113,'InternalApproval','Internal','Completed','[DEMO-SEED C003 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-12-02 16:00:00'),
(210,353,114,'InternalApproval','Internal','Completed','[DEMO-SEED C004 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-11-27 16:00:00'),
(211,354,111,'InternalApproval','Internal','Completed','[DEMO-SEED C005 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-11-22 16:00:00'),
(212,355,112,'InternalApproval','Internal','Completed','[DEMO-SEED C006 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-26 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',107,'2026-11-12 16:00:00'),
(213,350,111,'Supplement','Counterparty','Pending','[DEMO-SEED C001 CR-1] [DEMO] Supplement change request created for the demonstration.','2026-12-30 10:00:00',NULL,NULL,NULL),
(214,351,112,'Revision','Internal','InProgress','[DEMO-SEED C002 CR-2] [DEMO] Revision change request created for the demonstration.','2026-12-29 10:00:00',NULL,NULL,NULL),
(215,352,113,'ExternalReview','Counterparty','Completed','[DEMO-SEED C003 CR-3] [DEMO] ExternalReview change request created for the demonstration.','2026-12-28 10:00:00','Demo completion: supporting documents received.',107,'2027-01-03 15:00:00'),
(216,353,114,'Supplement','Internal','Cancelled','[DEMO-SEED C004 CR-4] [DEMO] Supplement change request created for the demonstration.','2026-12-27 10:00:00',NULL,NULL,NULL),
(217,354,111,'Revision','Counterparty','Pending','[DEMO-SEED C005 CR-5] [DEMO] Revision change request created for the demonstration.','2026-12-26 10:00:00',NULL,NULL,NULL),
(218,355,112,'ExternalReview','Internal','InProgress','[DEMO-SEED C006 CR-6] [DEMO] ExternalReview change request created for the demonstration.','2026-12-20 10:00:00',NULL,NULL,NULL),
(219,361,112,'Supplement','Counterparty','Completed','[DEMO-SEED C012 CR-7] [DEMO] Supplement change request created for the demonstration.','2026-08-23 10:00:00','Demo completion: supporting documents received.',107,'2026-08-29 15:00:00'),
(220,362,113,'Revision','Internal','Cancelled','[DEMO-SEED C013 CR-8] [DEMO] Revision change request created for the demonstration.','2026-08-18 10:00:00',NULL,NULL,NULL),
(221,363,114,'ExternalReview','Counterparty','Pending','[DEMO-SEED C014 CR-9] [DEMO] ExternalReview change request created for the demonstration.','2026-08-13 10:00:00',NULL,NULL,NULL),
(222,364,111,'Supplement','Internal','InProgress','[DEMO-SEED C015 CR-10] [DEMO] Supplement change request created for the demonstration.','2026-08-08 10:00:00',NULL,NULL,NULL),
(223,365,112,'Revision','Counterparty','Completed','[DEMO-SEED C016 CR-11] [DEMO] Revision change request created for the demonstration.','2026-08-03 10:00:00','Demo completion: supporting documents received.',107,'2026-08-09 15:00:00'),
(224,366,113,'ExternalReview','Internal','Cancelled','[DEMO-SEED C017 CR-12] [DEMO] ExternalReview change request created for the demonstration.','2026-07-29 10:00:00',NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=860 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(39,34,1,'/storage/documents/VM-2026-009_MainContract_20261211_115748_388fb432.pdf',1084609,'0ce54f7aa4bfc4a40b01b4feff0ac08be23414613ca34bb295fc382727ab0e9b',1,'Generated from structured contract content',1,'2026-12-11 17:57:48'),
(696,679,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_MainContract_v1_DEMO.pdf',1054896,'8f7417f4891c9131173c67df72e941b3940c86e60cfebd4aaddfe32a0222e824',111,'Demo initial version.',1,'2026-11-26 12:00:00'),
(697,680,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_Appendix_v1_DEMO.pdf',1054919,'a99adea3ed28ac172ad2a1c37ab7077371030335ac92530e2cfb5b82cf6aece4',111,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(698,681,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_CargoInsurance_v1_DEMO.pdf',1054960,'22156812d72cb07fcf4363a0b1fb5943121a1f700bc8b83f22e98941f9c9c794',111,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(699,682,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_MainContract_v1_DEMO.pdf',1054980,'48701e332cf75338a6db53244ba874325435a5b0d32ef678167558f1ff7f6393',112,'Demo initial version.',1,'2026-11-21 12:00:00'),
(700,683,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_CargoInsurance_v1_DEMO.pdf',1055035,'555a23a4393f52bd784df20d5da2e231cda36766e2cd37a8f4c726d1f39568ae',112,'Demo supporting document.',1,'2026-11-29 15:30:00'),
(701,684,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_FoodSafetyCert_v1_DEMO.pdf',1055015,'23142d70f475d8f75c7d349244f44934cd5a7c5fac5c171461199da7fef716c7',112,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(702,685,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_MainContract_v1_DEMO.pdf',1054985,'b354b989b78a843fb1d99bb539a26644646dedcb532a291c88cdc4a99ef5367e',113,'Demo initial version.',1,'2026-11-16 12:00:00'),
(703,686,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_FoodSafetyCert_v1_DEMO.pdf',1055052,'2b57f4d236a2dbe266213c1318a2268f4657c961853afd88444290b97c2c42a8',113,'Demo supporting document.',1,'2026-11-24 15:30:00'),
(704,687,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_BankGuarantee_v1_DEMO.pdf',1054997,'d239f1bce46630c7a81ec5ed78b695517fdf9f548526609be4c8d08b98444d67',113,'Demo supporting document.',1,'2026-11-30 15:30:00'),
(705,688,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_MainContract_v1_DEMO.pdf',1054837,'55eaef1741d0e19aa4ab0f4e5d8bfe6667c06e4b65b43d8c8f70a35b4fa1ba9f',114,'Demo initial version.',1,'2026-11-11 12:00:00'),
(706,689,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_BankGuarantee_v1_DEMO.pdf',1054824,'81bf37eedb73aa0bb38d9cc6fe7177b03551b15dfda4dc5a27b544d8bf6b885e',114,'Demo supporting document.',1,'2026-11-19 15:30:00'),
(707,690,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_Other_v1_DEMO.pdf',1054808,'55a574fc0ffd2745206f71efa27e9eec3412e3b29ce73b1d5777604cad5495db',114,'Demo supporting document.',1,'2026-11-25 15:30:00'),
(708,691,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_MainContract_v1_DEMO.pdf',1054858,'a08cc0babce99233d8e072ca8ee9c38313d3e6fb23a834b6b6f9d05d027577d2',111,'Demo initial version.',1,'2026-11-06 12:00:00'),
(709,692,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_Other_v1_DEMO.pdf',1054865,'bfd7eef61300450dc98e59e228b95da5a67b7b360f20be1ae6b56c204a84c0ed',111,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(710,693,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_Appendix_v1_DEMO.pdf',1054869,'66d4526f61f4aaf7c1f14b78d336c837a31a8bbd4e37d049bd7eaa83bf4bfdd8',111,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(711,694,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_MainContract_v1_DEMO.pdf',1054854,'3b17e14964119c1310b6e6b36d91972fe3b83b6285516abb4fb135f792732583',112,'Demo initial version.',1,'2026-10-27 12:00:00'),
(712,695,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_Appendix_v1_DEMO.pdf',1054842,'da37fe11d8a0fd179d26e2f1fb6f58ad8445e45d9b47318f2a92f927bcd28345',112,'Demo supporting document.',1,'2026-11-04 15:30:00'),
(713,696,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_CargoInsurance_v1_DEMO.pdf',1054883,'2da93f46f9d4854a006ad9c1aff0efe3d259130765e0a0052ee7b2ecf3b48813',112,'Demo supporting document.',1,'2026-11-10 15:30:00'),
(714,697,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_MainContract_v1_DEMO.pdf',1054852,'387e73d142a04640f3d7a04c46e36daa964057c0f98eed7ab64ddad0170e8074',115,'Demo initial version.',1,'2026-10-16 12:00:00'),
(715,698,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_CargoInsurance_v1_DEMO.pdf',1054891,'0f318bee882d6e8355a29c9093e7f97bd2c6f7079246265ed02270cce71b5946',115,'Demo supporting document.',1,'2026-10-24 15:30:00'),
(716,699,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_MainContract_v1_DEMO.pdf',1054958,'9b3a4c63a27523a610652eca41c4ab97a82faefccfb0a1fb6d841170d39fc547',116,'Demo initial version.',1,'2026-10-11 12:00:00'),
(717,700,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_FoodSafetyCert_v1_DEMO.pdf',1054978,'078f3e25a58d99dc539b077c924afac3c06c91ca7bee855e9b3821b6eeb757d9',116,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(718,701,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_MainContract_v1_DEMO.pdf',1054904,'7231294188398b201250967d6da3eccd51f35f4197db1fe9f5f98f42cca7ea83',111,'Demo initial version.',1,'2026-10-06 12:00:00'),
(719,702,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_BankGuarantee_v1_DEMO.pdf',1054939,'25f3564811fa8526466ff7a80a7af7025a9e0c34ad8e6c9984234cd421ae8d1c',111,'Demo supporting document.',1,'2026-10-14 15:30:00'),
(720,703,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_MainContract_v1_DEMO.pdf',1054965,'396de45cb7c4e690d641a6b463a76efa74875a08f9abe856a87c60b3650ebe2c',112,'Demo initial version.',1,'2026-10-01 12:00:00'),
(721,704,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_Other_v1_DEMO.pdf',1054952,'3de4a85bb676846e8896b4ced82f1c7baddc86945ef16dac6899d2e8e8e7ef10',112,'Demo supporting document.',1,'2026-10-09 15:30:00'),
(722,705,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_MainContract_v1_DEMO.pdf',1055016,'d78f26b5e01bfee925d4f4965231451d049a2d92f1431910abb97fb3f2096892',113,'Demo initial version.',1,'2026-09-21 12:00:00'),
(723,706,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_Appendix_v1_DEMO.pdf',1055039,'cc4ba12b17ce00f59d54bde22d0cc56da3c8b66aa06de1a51c8914b06d6fb266',113,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(724,707,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf',1054928,'b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4',112,'Demo initial version.',1,'2026-06-21 12:00:00'),
(725,708,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_CargoInsurance_v1_DEMO.pdf',1054983,'7db5020c0bd4d33862613aa28bd42ecaddc04a6dfaed14de49e8d3a0d54895ea',112,'Demo supporting document.',1,'2026-06-29 15:30:00'),
(726,709,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_FoodSafetyCert_v1_DEMO.pdf',1054986,'76638186635f5966d15d30ec7faf317a0066bd6134481900cc92957097b774e5',112,'Demo supporting document.',1,'2026-07-05 15:30:00'),
(727,710,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_MainContract_v1_DEMO.pdf',1054948,'89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b',113,'Demo initial version.',1,'2026-06-12 12:00:00'),
(728,711,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_FoodSafetyCert_v1_DEMO.pdf',1054992,'4070c7cc451dda4bc37c5c08a9acc950ab33b5b3698f7f0b59725138eb03e0a4',113,'Demo supporting document.',1,'2026-06-20 15:30:00'),
(729,712,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_BankGuarantee_v1_DEMO.pdf',1054960,'a0c309c202ff5c7a39e44766b9577d5d7628e8f98e0244dca97d7d374a702521',113,'Demo supporting document.',1,'2026-06-26 15:30:00'),
(730,713,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_MainContract_v1_DEMO.pdf',1054962,'1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf',114,'Demo initial version.',1,'2026-06-03 12:00:00'),
(731,714,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_BankGuarantee_v1_DEMO.pdf',1054974,'901310ecc9123cd9d6cc7a0e620cdb9efb6eb3fa007ff1fd9735d269d8aeac81',114,'Demo supporting document.',1,'2026-06-11 15:30:00'),
(732,715,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_Other_v1_DEMO.pdf',1054981,'70a3ee09f1800d04d9f585d59cea9b4842fe2ee4397509bda9e75deb46fd9c49',114,'Demo supporting document.',1,'2026-06-17 15:30:00'),
(733,716,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_MainContract_v1_DEMO.pdf',1054824,'b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00',111,'Demo initial version.',1,'2026-05-25 12:00:00'),
(734,717,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_Other_v1_DEMO.pdf',1054785,'b083d340be074c2722f13b23c959fd2850486fff3b29dcb3eb9df723f0010b59',111,'Demo supporting document.',1,'2026-06-02 15:30:00'),
(735,718,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_Appendix_v1_DEMO.pdf',1054812,'6e6b55a039a7c2b3d7988cc6a8f821dba83b51fa6c4bf3faaac004f06a467a7c',111,'Demo supporting document.',1,'2026-06-08 15:30:00'),
(736,719,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_MainContract_v1_DEMO.pdf',1054881,'44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871',112,'Demo initial version.',1,'2026-05-16 12:00:00'),
(737,720,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_Appendix_v1_DEMO.pdf',1054915,'f404020a4ff34c2f2cfcdf117d58b9eec4a963a66788eed194c71265cd8d9dc9',112,'Demo supporting document.',1,'2026-05-24 15:30:00'),
(738,721,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_CargoInsurance_v1_DEMO.pdf',1054933,'8891fd1fd8354e9edce245037717c5d55b5a27f31b39a4d492a0723bc1131f0f',112,'Demo supporting document.',1,'2026-05-30 15:30:00'),
(739,722,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_MainContract_v1_DEMO.pdf',1054872,'26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd',113,'Demo initial version.',1,'2026-05-07 12:00:00'),
(740,723,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_CargoInsurance_v1_DEMO.pdf',1054906,'1ccd5db1eb90060d57fdc8fb51400cf3b4bcb8363ef65f58909cdc0fea0dda7a',113,'Demo supporting document.',1,'2026-05-15 15:30:00'),
(741,724,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_FoodSafetyCert_v1_DEMO.pdf',1054886,'a584aa4a0998e651f7e7f75f2594ab39d9221fade60b8586f70ccafca6477a63',113,'Demo supporting document.',1,'2026-05-21 15:30:00'),
(742,725,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_MainContract_v1_DEMO.pdf',1054889,'ea12feac21641f6b68c9d88efbfab206e6a1c959133883b34fe2bb7fad725466',116,'Demo initial version.',1,'2026-04-28 12:00:00'),
(743,726,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_FoodSafetyCert_v1_DEMO.pdf',1054886,'ecd4ddffdd39e892aae271024baa3c93f8ee5f3e8217608e0ea59af2d7a72956',116,'Demo supporting document.',1,'2026-05-06 15:30:00'),
(744,727,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_BankGuarantee_v1_DEMO.pdf',1054877,'5bda50449d4a5b6ead31bb7a459b4228a699b68a54e02673681edab9611cb565',116,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(745,728,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_MainContract_v1_DEMO.pdf',1054989,'bb7c9df51cb6ed01455fff1a31e097b06b0f0784830d75472c334f398aa0af03',115,'Demo initial version.',1,'2026-04-19 12:00:00'),
(746,729,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_BankGuarantee_v1_DEMO.pdf',1054984,'9326ecd54bacb217071bee33f43f294f598c11c00fd6e86e74736396f6c36059',115,'Demo supporting document.',1,'2026-04-27 15:30:00'),
(747,730,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_Other_v1_DEMO.pdf',1054899,'6c381afd6f55bf4327613b00bcf816ffb08927d409a4a147fde30acbec0fe496',115,'Demo supporting document.',1,'2026-05-03 15:30:00'),
(748,731,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_MainContract_v1_DEMO.pdf',1054927,'a5f81ef55d5e474deb707fa0d7cba5b5d62b252ebe1136b400b33ae7dd941d1a',111,'Demo initial version.',1,'2026-09-28 12:00:00'),
(749,732,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_Other_v1_DEMO.pdf',1054877,'f8847167b01fa2813ef80922dd3aa8e01c6d222f005045ff6ef3cb012037582c',111,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(750,733,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_MainContract_v1_DEMO.pdf',1055011,'d31b2ae4c2a806b7338b81b66d9ca972d2fda20d532a23b1f4ed212e40df8a08',112,'Demo initial version.',1,'2026-09-26 12:00:00'),
(751,734,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_Appendix_v1_DEMO.pdf',1054979,'948279adccbb64183a10e1cb3dbc0ca42496a1ccb06cdc59b60bf437a9f94353',112,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(752,735,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_MainContract_v1_DEMO.pdf',1055039,'fa2b10814b0de5bde797880703f9f7989c181418475a540842f419b49d41acd9',113,'Demo initial version.',1,'2026-09-24 12:00:00'),
(753,736,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_CargoInsurance_v1_DEMO.pdf',1055057,'95f74abf2924e0a0ad870312ed6be31f12733494383a5f8a2894bb713c8fec56',113,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(754,737,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_MainContract_v1_DEMO.pdf',1054868,'35f7cd9bd542144567b3ff2ed0c70e2a4e0b01208a9e308f0df1644e3b1b813c',114,'Demo initial version.',1,'2026-09-22 12:00:00'),
(755,738,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_FoodSafetyCert_v1_DEMO.pdf',1054864,'f5ad7f37dd60d359eac97e4dc7b6d6faea20a0f8e97bab2fa5a8fa32fc1424a2',114,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(756,739,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_MainContract_v1_DEMO.pdf',1054904,'3040d91dadb3e518ef0ce460a61ea3e9ccd245e52a0844a183f226623d521340',111,'Demo initial version.',1,'2026-09-20 12:00:00'),
(757,740,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_BankGuarantee_v1_DEMO.pdf',1054927,'8874d948df04dfd9a2fa0f872f8e6446d0689cedc4aaed4357626909780dd90f',111,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(758,741,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_Other_v1_DEMO.pdf',1054865,'30b78592fdbdfdbed3d064a873dc2a2b307f7ff13bf042ed4247691df1b3d8d7',111,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(759,742,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_MainContract_v1_DEMO.pdf',1054900,'d1fb00081c5068f5c02e27b86bc8c31996659d387b6e9f37cda2369bb1eb1558',112,'Demo initial version.',1,'2026-09-18 12:00:00'),
(760,743,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_Other_v1_DEMO.pdf',1054861,'09214b603576190d8a702d2835562498ea265272de10a6645bba2f11c2604b84',112,'Demo supporting document.',1,'2026-09-26 15:30:00'),
(761,744,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_Appendix_v1_DEMO.pdf',1054842,'d4428888b7a416f5b1cf7bf58bbaf1ae245b4bf0e73deb1dbea3d5ca63a3ea3e',112,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(762,745,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_MainContract_v1_DEMO.pdf',1054890,'bc5f12f79f705a368658eee6fc9a600b9af3c8ee4e63cf4b3a93e0d7e0e5e040',115,'Demo initial version.',1,'2026-09-16 12:00:00'),
(763,746,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_Appendix_v1_DEMO.pdf',1054842,'013bb94c80a41d54a2454a11eef357ac86629a970a2928111bfeced59071d1c2',115,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(764,747,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_CargoInsurance_v1_DEMO.pdf',1054906,'cec578b013f731b22f25b6505e2a28aa43f29a95fa09e4a34f13098020134c57',115,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(765,748,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_MainContract_v1_DEMO.pdf',1054973,'d617df7fde795dbb36aa21d9df2125d74f89d61ad1851eb3e8089bd1db0b1550',116,'Demo initial version.',1,'2026-09-14 12:00:00'),
(766,749,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_CargoInsurance_v1_DEMO.pdf',1054990,'4642cc374f77e9270268a62d7aa61ef8ea7ed20cc960c745e1a3bd634e734951',116,'Demo supporting document.',1,'2026-09-22 15:30:00'),
(767,750,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_FoodSafetyCert_v1_DEMO.pdf',1054993,'f64bc2f90c3b501148200b8f792d60a132370777c2aa9b967d24bbdafa8dd29e',116,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(768,751,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_MainContract_v1_DEMO.pdf',1054927,'2abdbef7a45f32f71b582f271b1176f07b469add6c60b69e5a72e4ef21f3b4c5',111,'Demo initial version.',1,'2026-09-12 12:00:00'),
(769,752,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_FoodSafetyCert_v1_DEMO.pdf',1054971,'fcede4a548b50f331ecc276556fcbd9539cf6d9454b404b3ac28fd1d298ae592',111,'Demo supporting document.',1,'2026-09-20 15:30:00'),
(770,753,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_MainContract_v1_DEMO.pdf',1054927,'f7fdf6981645fbb1807b88a5d9bc3689c2710b85e35b5285a7f8a1e3656f4539',112,'Demo initial version.',1,'2026-09-10 12:00:00'),
(771,754,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_BankGuarantee_v1_DEMO.pdf',1054950,'eb5d8baea36d89cf10b370aa56348fea1cb6729fc0bbcb6f721a1f10b8dee14f',112,'Demo supporting document.',1,'2026-09-18 15:30:00'),
(772,755,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_Other_v1_DEMO.pdf',1054911,'878139f469788995fc07d33e0344c6b1dbc8a57eb4bb87486cd6e7dab5352ab1',112,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(773,756,1,'/storage/demo_seed/contracts/VM-2026-046/VM-2026-046_MainContract_v1_DEMO.pdf',1054886,'1cef3d870041c7575c80dd0c6ca726e92fcc7ea98f6150343ce35bb80da16f96',115,'Demo initial version.',1,'2025-11-12 12:00:00'),
(774,757,1,'/storage/demo_seed/contracts/VM-2026-047/VM-2026-047_MainContract_v1_DEMO.pdf',1054990,'a7782334151119a361035575a55c8547bf9e5157b98d0dadedb5ec4e4058ea05',114,'Demo initial version.',1,'2025-10-30 12:00:00'),
(775,758,1,'/storage/demo_seed/contracts/VM-2026-048/VM-2026-048_MainContract_v1_DEMO.pdf',1055008,'68ae4d90166118b74e717be8b459f4df4f7790ddf130509ec2f13e014685349d',118,'Demo initial version.',1,'2025-10-17 12:00:00'),
(776,759,1,'/storage/demo_seed/contracts/VM-2026-049/VM-2026-049_MainContract_v1_DEMO.pdf',1054919,'854d3579ca706dd7187091cc4e8a6f095adfa0201e43879909c3e5fcd6635816',119,'Demo initial version.',1,'2026-11-28 12:00:00'),
(777,760,1,'/storage/demo_seed/contracts/VM-2026-050/VM-2026-050_MainContract_v1_DEMO.pdf',1054892,'58916a6eeed1bacc769f567c9bcb0c95a5600c1f0740617d2e57274b481a98a0',113,'Demo initial version.',1,'2026-11-15 12:00:00'),
(778,761,1,'/storage/demo_seed/contracts/VM-2026-051/VM-2026-051_MainContract_v1_DEMO.pdf',1054946,'bc3cd60157a502f869a1cdf772fcd3cff8d422bdba1c056bd60d3e5015453b44',116,'Demo initial version.',1,'2026-11-02 12:00:00'),
(779,762,1,'/storage/demo_seed/contracts/VM-2026-052/VM-2026-052_MainContract_v1_DEMO.pdf',1054947,'219bb9a85516076132ef1a5e54dacdaf51c1640ebe2d0cbe4216a14d129869cc',111,'Demo initial version.',1,'2026-10-20 12:00:00'),
(780,763,1,'/storage/demo_seed/contracts/VM-2026-053/VM-2026-053_MainContract_v1_DEMO.pdf',1054886,'0adfe1965d7f1d2a5923e4265382bcdd95002e13f0e751e395192a2107bad01c',118,'Demo initial version.',1,'2026-10-07 12:00:00'),
(781,764,1,'/storage/demo_seed/contracts/VM-2026-054/VM-2026-054_MainContract_v1_DEMO.pdf',1055023,'b0bc31ed7118dfc1fcf70c18f79ab9517fd985e9f79462f685ccbd418e60bb90',119,'Demo initial version.',1,'2026-09-24 12:00:00'),
(782,765,1,'/storage/demo_seed/contracts/VM-2026-055/VM-2026-055_MainContract_v1_DEMO.pdf',1054967,'9d6e8a6f66309df420c4eb7e8034145082cdd3631991a353c2e7f54149a34633',114,'Demo initial version.',1,'2026-09-11 12:00:00'),
(783,766,1,'/storage/demo_seed/contracts/VM-2026-056/VM-2026-056_MainContract_v1_DEMO.pdf',1054936,'5303cea18c0365d875d18062374146e46506409262b0560bdff609a27793beb5',115,'Demo initial version.',1,'2026-08-29 12:00:00'),
(784,767,1,'/storage/demo_seed/contracts/VM-2026-057/VM-2026-057_MainContract_v1_DEMO.pdf',1055022,'d2b701cf795272dc2cd8bd84c16c3717e818f12f8ca3ec08a5684be3574dd12e',112,'Demo initial version.',1,'2026-08-16 12:00:00'),
(785,768,1,'/storage/demo_seed/contracts/VM-2026-058/VM-2026-058_MainContract_v1_DEMO.pdf',1054922,'6fcc6cfed75d5bba95a7fed1749d4f87c23dd139b31a09684179c7664807e80c',118,'Demo initial version.',1,'2026-08-03 12:00:00'),
(786,769,1,'/storage/demo_seed/contracts/VM-2026-059/VM-2026-059_MainContract_v1_DEMO.pdf',1054925,'12324e1d3488dbf6956aa801a6db6f1d4f8fb784863fecefab3177db23903fdf',117,'Demo initial version.',1,'2026-07-21 12:00:00'),
(787,770,1,'/storage/demo_seed/contracts/VM-2026-060/VM-2026-060_MainContract_v1_DEMO.pdf',1055004,'042f47e4c78cdb1efc367867ddb3952f463b06ce44bf93292ad859edfcc8bc48',111,'Demo initial version.',1,'2026-07-08 12:00:00'),
(788,771,1,'/storage/demo_seed/contracts/VM-2026-061/VM-2026-061_MainContract_v1_DEMO.pdf',1054937,'67a226ba9f812ceb28308158509b89a6b1732715d8206c9f62c490d2042548c9',116,'Demo initial version.',1,'2026-12-07 12:00:00'),
(789,772,1,'/storage/demo_seed/contracts/VM-2026-062/VM-2026-062_MainContract_v1_DEMO.pdf',1054836,'6ec52994ad8705548d1c2a070d2caf0e4d5f5b990fc182e047a3b5694bac7381',120,'Demo initial version.',1,'2026-12-06 12:00:00'),
(790,773,1,'/storage/demo_seed/contracts/VM-2026-063/VM-2026-063_MainContract_v1_DEMO.pdf',1054761,'1cb10d53aa7a364913384bf1b1d336f0f268690b3db84e0fe1de5ddcbf5e44d6',116,'Demo initial version.',1,'2026-12-05 12:00:00'),
(791,774,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_MainContract_v1_DEMO.pdf',1054933,'6da10cae823f65fb7a8dacb6b4c0f5e2f2527498c5627541a33d3327b4777eea',117,'Demo initial version.',1,'2026-12-01 12:00:00'),
(792,775,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_FoodSafetyCert_v1_DEMO.pdf',1054952,'4ad7cf93ddefe6f6a3f5e6c164c216e1176dc062cd4fdd40e5b76187e3cab3f1',117,'Demo supporting document.',1,'2026-12-09 15:30:00'),
(793,776,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_MainContract_v1_DEMO.pdf',1054860,'11423ca1b4d38e8e1c00c257af19060ada14aa69adc0cc53807350190ad8a095',112,'Demo initial version.',1,'2026-11-30 12:00:00'),
(794,777,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_BankGuarantee_v1_DEMO.pdf',1054883,'c5511891763d621e0d46c2c0e6ab07ba2acbe2ae43ecf2a6e15b835c2e6694a4',112,'Demo supporting document.',1,'2026-12-08 15:30:00'),
(795,778,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_MainContract_v1_DEMO.pdf',1054868,'6e43d1117ca951015efb95f70afaee51c27f3ea3ddd173323d19f90bba17ed51',113,'Demo initial version.',1,'2026-11-29 12:00:00'),
(796,779,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_Other_v1_DEMO.pdf',1054868,'b46e0178e626570685d93d38a36f41638bdf91b806a40231bfb865ba3f60070e',113,'Demo supporting document.',1,'2026-12-07 15:30:00'),
(797,780,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_MainContract_v1_DEMO.pdf',1054930,'48fd0c477b28801d20753c3823abe296a74acd0400a758625bb674d9b5273e47',120,'Demo initial version.',1,'2026-11-28 12:00:00'),
(798,781,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_Appendix_v1_DEMO.pdf',1054918,'86c71bd754767ad728ec02442c5587023e17e678767f78da68f87f2f385d8fb5',120,'Demo supporting document.',1,'2026-12-06 15:30:00'),
(799,782,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_MainContract_v1_DEMO.pdf',1054917,'d64bfd442e89a303d4286cf1596828e37bdda6cd3540eb0c47842bb4226f0b27',115,'Demo initial version.',1,'2026-11-27 12:00:00'),
(800,783,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_CargoInsurance_v1_DEMO.pdf',1054953,'72a6b14f7f4083b2f2316d5627b2f6f5855f8ffe144635fb6fcd797301a545cd',115,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(801,784,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_MainContract_v1_DEMO.pdf',1054934,'a1d6c941ef339d0855bbdf82e8b6e9a21705afaad908dad2c78d44502c5c28df',116,'Demo initial version.',1,'2026-11-26 12:00:00'),
(802,785,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_FoodSafetyCert_v1_DEMO.pdf',1054981,'e5a51509e7e603f792e9109c46ef3ad7bce023c1871ae517988d4277120a6e54',116,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(803,786,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_MainContract_v1_DEMO.pdf',1054912,'7c19160b965c58aabfc7aa16e9d0ddfbd859761f8c50c37629b89954f0378d04',113,'Demo initial version.',1,'2026-11-25 12:00:00'),
(804,787,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_BankGuarantee_v1_DEMO.pdf',1054917,'020639c70d4f89599fc4e87419cdcfac6cca5c55980fc9ae9b0eb16b33b87e01',113,'Demo supporting document.',1,'2026-12-03 15:30:00'),
(805,788,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_MainContract_v1_DEMO.pdf',1055004,'c1cc0a74c5e72d112ab220dff8efc9f61189cfef38b8645cbf8fcd0e7e5d2a5e',114,'Demo initial version.',1,'2026-11-24 12:00:00'),
(806,789,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_Other_v1_DEMO.pdf',1054909,'7665c85c498aab29a4f27d34af8a3c1c82a2a0363c79cf28f363d941a273aa19',114,'Demo supporting document.',1,'2026-12-02 15:30:00'),
(807,790,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_MainContract_v1_DEMO.pdf',1054895,'ec47c304c706e36169a68c374b36651988a29a55bc2ac1fd1d5f491562be98a7',120,'Demo initial version.',1,'2026-11-23 12:00:00'),
(808,791,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_Appendix_v1_DEMO.pdf',1054910,'57441cf623c2b0a059cad65df1ab2fbebe52b67a631b4b95fdd14616d51d1216',120,'Demo supporting document.',1,'2026-12-01 15:30:00'),
(809,792,1,'/storage/demo_seed/contracts/VM-2026-073/VM-2026-073_MainContract_v1_DEMO.pdf',1054878,'169337455cf1778f474d54788dfc5651320d1befbac033f5530f256ae7e21e5d',116,'Demo initial version.',1,'2026-11-22 12:00:00'),
(810,793,1,'/storage/demo_seed/contracts/VM-2026-074/VM-2026-074_MainContract_v1_DEMO.pdf',1054998,'bed6c08d65c1439db673462b10cffe2cfa82821b7937a8b6239b0be83b03fd02',115,'Demo initial version.',1,'2026-11-21 12:00:00'),
(811,794,1,'/storage/demo_seed/contracts/VM-2026-075/VM-2026-075_MainContract_v1_DEMO.pdf',1054980,'e406ef50b1ade6b7d283e1b9f3f3efa1d9d292a9295dd8466af32a30fa728135',114,'Demo initial version.',1,'2026-11-20 12:00:00'),
(812,795,1,'/storage/demo_seed/contracts/VM-2026-076/VM-2026-076_MainContract_v1_DEMO.pdf',1055014,'386251a25d81287030d7dfdfc91dbece0c78f270a319e3d8139f2eb0e19d4546',111,'Demo initial version.',1,'2026-11-19 12:00:00'),
(813,796,1,'/storage/demo_seed/contracts/VM-2026-077/VM-2026-077_MainContract_v1_DEMO.pdf',1054907,'31c7f6b2f71b36f66a71423a7f642dc09123255614d4e6fa798f6f296a58e46d',120,'Demo initial version.',1,'2026-11-18 12:00:00'),
(814,797,1,'/storage/demo_seed/contracts/VM-2026-078/VM-2026-078_MainContract_v1_DEMO.pdf',1054986,'1a352b2f98e361ec1ee85287985a300a35e212306b4afa7bfc0d7146a80414f5',119,'Demo initial version.',1,'2026-11-17 12:00:00'),
(815,798,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_MainContract_v1_DEMO.pdf',1054932,'8cc4514b8821990702f5a99140afbbf034cecc9410e9ddac1e3010655ca7802c',116,'Demo initial version.',1,'2025-11-03 12:00:00'),
(816,799,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_FoodSafetyCert_v1_DEMO.pdf',1054980,'4b2a5a6aba9a43bfd540685ddfb4e1109334b83730783a00b8249057a4a5853b',116,'Demo supporting document.',1,'2025-11-11 15:30:00'),
(817,800,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_MainContract_v1_DEMO.pdf',1054890,'ed3a0dbafa4c3da13a18ca26f2abeb93258a0b6ebc8f335cdf492cc1c1e7cbe1',115,'Demo initial version.',1,'2025-10-21 12:00:00'),
(818,801,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_BankGuarantee_v1_DEMO.pdf',1054908,'215aaaac4a5f102b3e9968627742d641e31b2a64b6c3271e574cf5f379575c7a',115,'Demo supporting document.',1,'2025-10-29 15:30:00'),
(819,802,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_MainContract_v1_DEMO.pdf',1054936,'ae7bc6c5273ec50d3620d959a956acfa44dda26b7ec2501d23f6aed3c3b00932',112,'Demo initial version.',1,'2026-12-02 12:00:00'),
(820,803,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_Other_v1_DEMO.pdf',1054904,'cf9b7a4992fb47dda50aa57c42c03d92adca16197798ca8cca0ccd7981a02007',112,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(821,804,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v1_DEMO.pdf',1055017,'d624cf13dc0e79c528950ca6158a1eb7f360c50df09dd23a09d8c005711c421d',118,'Demo initial version.',0,'2026-11-19 12:00:00'),
(822,804,2,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v2_DEMO.pdf',1055046,'ed0737a883cc41f63c06b6a2bcfada9de3958c38a3a27262587ebddd66878bed',118,'Demo revised version.',1,'2026-11-28 12:00:00'),
(823,805,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_Appendix_v1_DEMO.pdf',1054962,'0e59640bc223151e6d7ba011538564a9a1dae98242effa864f7652e795d0369b',118,'Demo supporting document.',1,'2026-11-27 15:30:00'),
(824,806,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_MainContract_v1_DEMO.pdf',1054897,'1374fa0365a4c3b5abdbb26b62b2dfd128c39de36a6d54aee733adad1245caec',119,'Demo initial version.',1,'2026-11-06 12:00:00'),
(825,807,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_CargoInsurance_v1_DEMO.pdf',1054956,'1e7aed9e3af377f83121918114d03ef25a126a8fcb6c65e6defba9a54fc541ea',119,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(826,808,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_FoodSafetyCert_v1_DEMO.pdf',1054913,'e4a625479967b03bef84f81f2fc17836b14643b6ee6d75d858d86b2ebb4688d8',119,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(827,809,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_MainContract_v1_DEMO.pdf',1054919,'17f97e68711f1f63edb4d983e9db4598a51ef9f96c759cecb31097bd29e7ce32',111,'Demo initial version.',1,'2026-10-24 12:00:00'),
(828,810,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_FoodSafetyCert_v1_DEMO.pdf',1054963,'0300e04aa2c2167dd6f9cb28a1f956d9377f5cc2763f5c7dd6ee723f696544e5',111,'Demo supporting document.',1,'2026-11-01 15:30:00'),
(829,811,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_BankGuarantee_v1_DEMO.pdf',1054954,'10da5ca48ea9e78414eb7a42568ad91a721b366465ddd38679e9b1f6cd7d4837',111,'Demo supporting document.',1,'2026-11-07 15:30:00'),
(830,812,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_MainContract_v1_DEMO.pdf',1054966,'00626a0aeaf3458f0a49014e9dfb513e86b919cb76b35e3e1c521ab3e1430692',116,'Demo initial version.',1,'2026-10-11 12:00:00'),
(831,813,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_BankGuarantee_v1_DEMO.pdf',1054984,'a3146da4ea4ef107c11d4277c07341f0fd03159e0e056ae7f7cb9fc13e7bb0ad',116,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(832,814,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_Other_v1_DEMO.pdf',1054922,'0f69237944d06b78978434fceee7689240d5942213520c32fbba93e3424705cb',116,'Demo supporting document.',1,'2026-10-25 15:30:00'),
(833,815,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v1_DEMO.pdf',1054986,'45255486d341fe2f8aed1395e60215eba267c2f8ebd5e147d7b184a3bc5de12f',113,'Demo initial version.',0,'2026-09-28 12:00:00'),
(834,815,2,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v2_DEMO.pdf',1055038,'8bf991b52c5d3a18e0320086f0dd83f555d01c5206309ad72b809f984deab286',113,'Demo revised version.',1,'2026-10-07 12:00:00'),
(835,816,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_Other_v1_DEMO.pdf',1054911,'0732667d80be8c91e870fca8e2bb337d8cf39ad4b15a2a090c86c1badd9987bc',113,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(836,817,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_Appendix_v1_DEMO.pdf',1054938,'814d3991f72cb9457510965a25885d5c97566335feb710159154cb2e6dd8acd5',113,'Demo supporting document.',1,'2026-10-12 15:30:00'),
(837,818,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_MainContract_v1_DEMO.pdf',1054924,'5f54d3bcf99c12e267e103dbbd6ecb0e2b51bb1cbc14946ae4770e5dd0a4bb65',118,'Demo initial version.',1,'2026-09-15 12:00:00'),
(838,819,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_Appendix_v1_DEMO.pdf',1054912,'5dd951ac0ae2a1d4ff6643d4c3efc875ac21b336a92cb7321fd4856f382d3658',118,'Demo supporting document.',1,'2026-09-23 15:30:00'),
(839,820,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_CargoInsurance_v1_DEMO.pdf',1054953,'eca51141e22bf5f304659e0616631e28674ca2f25049e79ceeab22369ebad292',118,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(840,821,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_MainContract_v1_DEMO.pdf',1054980,'79c327c4a8cf98a149eeb538b117a46157fe9c209031bdb72ff4db67b212403e',119,'Demo initial version.',1,'2026-09-02 12:00:00'),
(841,822,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_CargoInsurance_v1_DEMO.pdf',1055036,'e8fc78bc40cd37ecd547d85268becd7fa9cfc7f6d9642a31d05c5600d78056dc',119,'Demo supporting document.',1,'2026-09-10 15:30:00'),
(842,823,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_FoodSafetyCert_v1_DEMO.pdf',1055016,'b882ae63740dd75fc52c2f951704782b76cdbea3c2592b10826734b5e17b000b',119,'Demo supporting document.',1,'2026-09-16 15:30:00'),
(843,824,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_MainContract_v1_DEMO.pdf',1055003,'113284ba3f139f481ae6b699c8c20a563e5c29cf06818d27256ca9a6c1b24f27',112,'Demo initial version.',1,'2026-08-20 12:00:00'),
(844,825,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_FoodSafetyCert_v1_DEMO.pdf',1055015,'f10d9bdfed3ca91b16d1027412607327eb0ffe653d15c885507b49c5c946af3d',112,'Demo supporting document.',1,'2026-08-28 15:30:00'),
(845,826,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_BankGuarantee_v1_DEMO.pdf',1054983,'fcfa2884f63c4d6a22efeb1e4e4edb0f15e5716830289a8fdab08abe0c533272',112,'Demo supporting document.',1,'2026-09-03 15:30:00'),
(846,827,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v1_DEMO.pdf',1054948,'28366eca1bddd209319035424e88bb768f805f8ead71ed3794373d09ea49745b',115,'Demo initial version.',0,'2026-08-07 12:00:00'),
(847,827,2,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v2_DEMO.pdf',1054977,'d0c4534717a2b11aedeb14751490d5179d70ab829e1a02fcaf67e8c9df9b4acf',115,'Demo revised version.',1,'2026-08-16 12:00:00'),
(848,828,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_BankGuarantee_v1_DEMO.pdf',1054912,'1ccf14635b1e95a83e779a64e009139c07b6977b0496fad50d5b6ba22620f3b1',115,'Demo supporting document.',1,'2026-08-15 15:30:00'),
(849,829,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_Other_v1_DEMO.pdf',1054873,'a7d11ecfee4271f343508f5853de3f26c0607e7c8c97b97a2bae92510cb641fd',115,'Demo supporting document.',1,'2026-08-21 15:30:00'),
(850,830,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_MainContract_v1_DEMO.pdf',1055034,'a8035e9d5448c9ba9b627dc853fd2132d9a00e84aa3842aa6f6a7aa393d7af3a',114,'Demo initial version.',1,'2026-07-25 12:00:00'),
(851,831,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_Other_v1_DEMO.pdf',1054971,'cca7970197ed32f6ccc7717d869a6369cb574b9b19724aaba34a6a262890bbb3',114,'Demo supporting document.',1,'2026-08-02 15:30:00'),
(852,832,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_Appendix_v1_DEMO.pdf',1054975,'82cb57b5b1303acfce8af85992708f01504e2750a1b0a6ac48ce663323a5be2a',114,'Demo supporting document.',1,'2026-08-08 15:30:00'),
(853,833,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_MainContract_v1_DEMO.pdf',1054895,'aae323212cc66357a529ebc5bdbe67bd7bfe34f76f9b76f325e8a69885aa1595',118,'Demo initial version.',1,'2026-07-12 12:00:00'),
(854,834,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_Appendix_v1_DEMO.pdf',1054894,'29a5cb2d69f7cc4b270c01b502f04e4ecfd63e7a5bbb892d0ad1fd5ce63df254',118,'Demo supporting document.',1,'2026-07-20 15:30:00'),
(855,835,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_CargoInsurance_v1_DEMO.pdf',1054935,'2a2e691cd0274a96811754e801cd2003c2eb7df65e1ae75c4f5c9c4a645a0b8d',118,'Demo supporting document.',1,'2026-07-26 15:30:00'),
(856,836,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_MainContract_v1_DEMO.pdf',1054929,'a7192b255f6a0f5a8e31f6bc4798ed59af2f647ab2ce3587ecf8d532ba3a18a8',117,'Demo initial version.',1,'2025-04-29 12:00:00'),
(857,837,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_CargoInsurance_v1_DEMO.pdf',1054969,'bcce09193b21768f7e33926df6a7837f7fb12b10ed6e7ed6ba14423a3c4c8493',117,'Demo supporting document.',1,'2025-05-07 15:30:00'),
(858,838,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_MainContract_v1_DEMO.pdf',1055054,'bd8ab715ef5b1e40fada97e33e287bc3aa3df2ed6ab5b7e702ccba3c4f4cecae',113,'Demo initial version.',1,'2025-04-28 12:00:00'),
(859,839,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_FoodSafetyCert_v1_DEMO.pdf',1055075,'db5f78525f848bb666c6373a53b8bbcf6a72673fc8739a9e9d0b56430b110557',113,'Demo supporting document.',1,'2025-05-06 15:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=184 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(13,'VNM-EXT-013','Công ty TNHH Bao bì Bình Dương','Supplier','3700640013','KCN Mỹ Phước 2, Thị xã Bến Cát, Tỉnh Bình Dương','phuong.tran@binhduong-packaging.example','(0274) 355 0013','Trần Thị Phương','3700640013 do Sở KH&ĐT Tỉnh Bình Dương cấp','Active',NULL,'VNM-104','2024-01-10 09:00:00','VNM-001','2024-01-11 10:00:00'),
(150,'VNM-DM-001','Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)','Supplier','DMTAX00000001','Số 11 Đường Đồng Khởi (địa chỉ hư cấu), Lâm Đồng','cp01@demo.partner.example','02838000001','Đại diện Hư cấu 1','DEMO-FICTIONAL-BL-0001','Active',NULL,'DM-PRC-01','2026-05-08 09:15:00','DM-ADM-01','2026-05-11 11:30:00'),
(151,'VNM-DM-002','Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)','Supplier','DMTAX00000002','Số 12 Đường Đồng Khởi (địa chỉ hư cấu), Sóc Trăng','cp02@demo.partner.example','02838000002','Đại diện Hư cấu 2','DEMO-FICTIONAL-BL-0002','Active',NULL,'DM-PRC-01','2026-05-11 09:15:00','DM-ADM-01','2026-05-14 11:30:00'),
(152,'VNM-DM-003','Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)','Supplier','DMTAX00000003','Số 13 Đường Đồng Khởi (địa chỉ hư cấu), Gia Lai','cp03@demo.partner.example','02838000003','Đại diện Hư cấu 3','DEMO-FICTIONAL-BL-0003','Active',NULL,'DM-PRC-01','2026-05-14 09:15:00','DM-ADM-01','2026-05-17 11:30:00'),
(153,'VNM-DM-004','Bao bì Sinh học Xanh Việt (Demo)','Supplier','DMTAX00000004','Số 14 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp04@demo.partner.example','02838000004','Đại diện Hư cấu 4','DEMO-FICTIONAL-BL-0004','Active',NULL,'DM-PRC-01','2026-05-17 09:15:00','DM-ADM-01','2026-05-20 11:30:00'),
(154,'VNM-DM-005','Công ty TNHH Bao bì Giấy Tân Tiến (Demo)','Supplier','DMTAX00000005','Số 15 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp05@demo.partner.example','02838000005','Đại diện Hư cấu 5','DEMO-FICTIONAL-BL-0005','Active',NULL,'DM-PRC-01','2026-05-20 09:15:00','DM-ADM-01','2026-05-23 11:30:00'),
(155,'VNM-DM-006','Nhựa Kỹ thuật Sài Gòn Xanh (Demo)','Supplier','DMTAX00000006','Số 16 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp06@demo.partner.example','02838000006','Đại diện Hư cấu 6','DEMO-FICTIONAL-BL-0006','Active',NULL,'DM-PRC-01','2026-05-23 09:15:00','DM-ADM-01','2026-05-26 11:30:00'),
(156,'VNM-DM-007','Vận tải Lạnh Miền Nam Xanh (Demo)','ServiceProvider','DMTAX00000007','Số 17 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp07@demo.partner.example','02838000007','Đại diện Hư cấu 7','DEMO-FICTIONAL-BL-0007','Active',NULL,'DM-PRC-01','2026-05-26 09:15:00','DM-ADM-01','2026-05-29 11:30:00'),
(157,'VNM-DM-008','Logistics Đường biển Hải Phòng Xanh (Demo)','ServiceProvider','DMTAX00000008','Số 18 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp08@demo.partner.example','02838000008','Đại diện Hư cấu 8','DEMO-FICTIONAL-BL-0008','Active',NULL,'DM-PRC-01','2026-05-29 09:15:00','DM-ADM-01','2026-06-01 11:30:00'),
(158,'VNM-DM-009','Kho vận Thông minh Bình Dương (Demo)','ServiceProvider','DMTAX00000009','Số 19 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp09@demo.partner.example','02838000009','Đại diện Hư cấu 9','DEMO-FICTIONAL-BL-0009','Active',NULL,'DM-PRC-01','2026-06-01 09:15:00','DM-ADM-01','2026-06-04 11:30:00'),
(159,'VNM-DM-010','Giao nhận Hàng không Tân Sơn Xanh (Demo)','ServiceProvider','DMTAX00000010','Số 20 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp10@demo.partner.example','02838000010','Đại diện Hư cấu 10','DEMO-FICTIONAL-BL-0010','Active',NULL,'DM-PRC-01','2026-06-04 09:15:00','DM-ADM-01','2026-06-07 11:30:00'),
(160,'VNM-DM-011','Thiết bị Chế biến Sữa Toàn Cầu (Demo)','Supplier','DMTAX00000011','Số 21 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp11@demo.partner.example','02838000011','Đại diện Hư cấu 11','DEMO-FICTIONAL-BL-0011','Active',NULL,'DM-PRC-01','2026-06-07 09:15:00','DM-ADM-01','2026-06-10 11:30:00'),
(161,'VNM-DM-012','Cơ khí Chính xác Đà Nẵng Xanh (Demo)','Supplier','DMTAX00000012','Số 22 Đường Đồng Khởi (địa chỉ hư cấu), Đà Nẵng','cp12@demo.partner.example','02838000012','Đại diện Hư cấu 12','DEMO-FICTIONAL-BL-0012','Active',NULL,'DM-PRC-01','2026-06-10 09:15:00','DM-ADM-01','2026-06-13 11:30:00'),
(162,'VNM-DM-013','Thiết bị Làm lạnh Công nghiệp Việt (Demo)','Supplier','DMTAX00000013','Số 23 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp13@demo.partner.example','02838000013','Đại diện Hư cấu 13','DEMO-FICTIONAL-BL-0013','Active',NULL,'DM-PRC-01','2026-06-13 09:15:00','DM-ADM-01','2026-06-16 11:30:00'),
(163,'VNM-DM-014','Bảo trì Công nghiệp Thăng Long Xanh (Demo)','ServiceProvider','DMTAX00000014','Số 24 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp14@demo.partner.example','02838000014','Đại diện Hư cấu 14','DEMO-FICTIONAL-BL-0014','Active',NULL,'DM-PRC-01','2026-06-16 09:15:00','DM-ADM-01','2026-06-19 11:30:00'),
(164,'VNM-DM-015','Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)','ServiceProvider','DMTAX00000015','Số 25 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp15@demo.partner.example','02838000015','Đại diện Hư cấu 15','DEMO-FICTIONAL-BL-0015','Active',NULL,'DM-PRC-01','2026-06-19 09:15:00','DM-ADM-01','2026-06-22 11:30:00'),
(165,'VNM-DM-016','Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)','ServiceProvider','DMTAX00000016','Số 26 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp16@demo.partner.example','02838000016','Đại diện Hư cấu 16','DEMO-FICTIONAL-BL-0016','Active',NULL,'DM-PRC-01','2026-06-22 09:15:00','DM-ADM-01','2026-06-25 11:30:00'),
(166,'VNM-DM-017','Công nghệ Phần mềm Sao Mai (Demo)','ServiceProvider','DMTAX00000017','Số 27 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp17@demo.partner.example','02838000017','Đại diện Hư cấu 17','DEMO-FICTIONAL-BL-0017','Active',NULL,'DM-PRC-01','2026-06-25 09:15:00','DM-ADM-01','2026-06-28 11:30:00'),
(167,'VNM-DM-018','Giải pháp Dữ liệu Đám mây Việt (Demo)','ServiceProvider','DMTAX00000018','Số 28 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp18@demo.partner.example','02838000018','Đại diện Hư cấu 18','DEMO-FICTIONAL-BL-0018','Active',NULL,'DM-PRC-01','2026-06-28 09:15:00','DM-ADM-01','2026-07-01 11:30:00'),
(168,'VNM-DM-019','Tự động hóa Nhà máy Số (Demo)','ServiceProvider','DMTAX00000019','Số 29 Đường Đồng Khởi (địa chỉ hư cấu), Bắc Ninh','cp19@demo.partner.example','02838000019','Đại diện Hư cấu 19','DEMO-FICTIONAL-BL-0019','Active',NULL,'DM-PRC-01','2026-07-01 09:15:00','DM-ADM-01','2026-07-04 11:30:00'),
(169,'VNM-DM-020','An ninh mạng Toàn Cầu Xanh (Demo)','ServiceProvider','DMTAX00000020','Số 30 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp20@demo.partner.example','02838000020','Đại diện Hư cấu 20','DEMO-FICTIONAL-BL-0020','Active',NULL,'DM-PRC-01','2026-07-04 09:15:00','DM-ADM-01','2026-07-07 11:30:00'),
(170,'VNM-DM-021','Truyền thông Thương hiệu Á Châu Xanh (Demo)','ServiceProvider','DMTAX00000021','Số 31 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp21@demo.partner.example','02838000021','Đại diện Hư cấu 21','DEMO-FICTIONAL-BL-0021','Active',NULL,'DM-PRC-01','2026-07-07 09:15:00','DM-ADM-01','2026-07-10 11:30:00'),
(171,'VNM-DM-022','Quảng cáo Số Sáng Tạo Việt (Demo)','ServiceProvider','DMTAX00000022','Số 32 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp22@demo.partner.example','02838000022','Đại diện Hư cấu 22','DEMO-FICTIONAL-BL-0022','Active',NULL,'DM-PRC-01','2026-07-10 09:15:00','DM-ADM-01','2026-07-13 11:30:00'),
(172,'VNM-DM-023','Nghiên cứu Thị trường Nam Á (Demo)','ServiceProvider','DMTAX00000023','Số 33 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp23@demo.partner.example','02838000023','Đại diện Hư cấu 23','DEMO-FICTIONAL-BL-0023','Active',NULL,'DM-PRC-01','2026-07-13 09:15:00','DM-ADM-01','2026-07-16 11:30:00'),
(173,'VNM-DM-024','Kho lạnh Thông minh Long An (Demo)','ServiceProvider','DMTAX00000024','Số 34 Đường Đồng Khởi (địa chỉ hư cấu), Long An','cp24@demo.partner.example','02838000024','Đại diện Hư cấu 24','DEMO-FICTIONAL-BL-0024','Active',NULL,'DM-PRC-01','2026-07-16 09:15:00','DM-ADM-01','2026-07-19 11:30:00'),
(174,'VNM-DM-025','Trung tâm Phân phối Miền Đông (Demo)','ServiceProvider','DMTAX00000025','Số 35 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp25@demo.partner.example','02838000025','Đại diện Hư cấu 25','DEMO-FICTIONAL-BL-0025','Active',NULL,'DM-PRC-01','2026-07-19 09:15:00','DM-ADM-01','2026-07-22 11:30:00'),
(175,'VNM-DM-026','Lưu kho Hàng khô Cần Thơ (Demo)','ServiceProvider','DMTAX00000026','Số 36 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp26@demo.partner.example','02838000026','Đại diện Hư cấu 26','DEMO-FICTIONAL-BL-0026','Active',NULL,'DM-PRC-01','2026-07-22 09:15:00','DM-ADM-01','2026-07-25 11:30:00'),
(176,'VNM-DM-027','Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)','ServiceProvider','DMTAX00000027','Số 37 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp27@demo.partner.example','02838000027','Đại diện Hư cấu 27','DEMO-FICTIONAL-BL-0027','Active',NULL,'DM-PRC-01','2026-07-25 09:15:00','DM-ADM-01','2026-07-28 11:30:00'),
(177,'VNM-DM-028','Phân tích Hóa lý Nguyên liệu Việt (Demo)','ServiceProvider','DMTAX00000028','Số 38 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp28@demo.partner.example','02838000028','Đại diện Hư cấu 28','DEMO-FICTIONAL-BL-0028','Active',NULL,'DM-PRC-01','2026-07-28 09:15:00','DM-ADM-01','2026-07-31 11:30:00'),
(178,'VNM-DM-029','Chứng nhận Chất lượng Quốc tế Xanh (Demo)','ServiceProvider','DMTAX00000029','Số 39 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp29@demo.partner.example','02838000029','Đại diện Hư cấu 29','DEMO-FICTIONAL-BL-0029','Active',NULL,'DM-PRC-01','2026-07-31 09:15:00','DM-ADM-01','2026-08-03 11:30:00'),
(179,'VNM-DM-030','Dịch vụ Hành chính Doanh nghiệp Việt (Demo)','ServiceProvider','DMTAX00000030','Số 40 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp30@demo.partner.example','02838000030','Đại diện Hư cấu 30','DEMO-FICTIONAL-BL-0030','Pending',NULL,'DM-PRC-01','2026-08-03 09:15:00',NULL,NULL),
(180,'VNM-DM-031','Tư vấn Nhân sự & Tiền lương (Demo)','ServiceProvider','DMTAX00000031','Số 41 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp31@demo.partner.example','02838000031','Đại diện Hư cấu 31','DEMO-FICTIONAL-BL-0031','Pending',NULL,'DM-PRC-01','2026-08-06 09:15:00',NULL,NULL),
(181,'VNM-DM-032','Phân phối Khu vực Đông Nam Bộ (Demo)','Customer','DMTAX00000032','Số 42 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp32@demo.partner.example','02838000032','Đại diện Hư cấu 32','DEMO-FICTIONAL-BL-0032','Active',NULL,'DM-PRC-01','2026-08-09 09:15:00','DM-ADM-01','2026-08-12 11:30:00'),
(182,'VNM-DM-033','Phân phối Kênh Hiện đại Miền Tây (Demo)','Customer','DMTAX00000033','Số 43 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp33@demo.partner.example','02838000033','Đại diện Hư cấu 33','DEMO-FICTIONAL-BL-0033','Active',NULL,'DM-PRC-01','2026-08-12 09:15:00','DM-ADM-01','2026-08-15 11:30:00'),
(183,'VNM-DM-034','Phân phối Kênh Truyền thống Miền Bắc (Demo)','Customer','DMTAX00000034','Số 44 Đường Đồng Khởi (địa chỉ hư cấu), Hải Dương','cp34@demo.partner.example','02838000034','Đại diện Hư cấu 34','DEMO-FICTIONAL-BL-0034','Rejected','Demo record: business license documentation incomplete.','DM-PRC-01','2026-08-15 09:15:00','DM-ADM-01','2026-08-18 11:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES
(1,'Legal','Ban Pháp chế & Quản trị Hợp đồng'),
(2,'Procurement','Ban Thu mua & Mua sắm'),
(3,'Logistics','Ban Logistics & Vận tải'),
(20,'Finance & Accounting','Demonstration department created by the demo seeder.'),
(21,'Marketing & Communications','Demonstration department created by the demo seeder.'),
(22,'Quality Assurance','Demonstration department created by the demo seeder.'),
(23,'IT & Digital','Demonstration department created by the demo seeder.');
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
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsignaturecertificate`
--

LOCK TABLES `digitalsignaturecertificate` WRITE;
/*!40000 ALTER TABLE `digitalsignaturecertificate` DISABLE KEYS */;
INSERT INTO `digitalsignaturecertificate` VALUES
(1,1,'Vinamilk Demo Signer A (VNPT)','DEMO-VNPT-0001','CN=Vinamilk Demo Signer A, O=Vinamilk, C=VN','CN=VNPT Demo CA, O=VNPT, C=VN','RSA',2048,NULL,'2026-10-12 20:40:27','2027-10-07 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(2,2,'Vinamilk Demo Signer B (Viettel)','DEMO-VIETTEL-0002','CN=Vinamilk Demo Signer B, O=Vinamilk, C=VN','CN=Viettel Demo CA, O=Viettel, C=VN','RSA',2048,NULL,'2026-01-05 20:40:27','2026-12-31 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(3,3,'Expired Demo Certificate C (FPT)','DEMO-FPT-0003','CN=Vinamilk Demo Signer C, O=Vinamilk, C=VN','CN=FPT Demo CA, O=FPT, C=VN','RSA',2048,NULL,'2025-11-06 20:40:27','2026-12-01 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(43,1,'VNPT SmartCA – Demo Partner 01','DEMO-SEED-0001','CN=VNPT SmartCA – Demo Partner 01, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,121,'2026-04-15 08:00:00','2029-03-10 18:00:00','Active',NULL,NULL,107,'2026-04-15 08:05:00','2026-04-15 08:05:00'),
(44,2,'Viettel MySign – Demo Partner 02','DEMO-SEED-0002','CN=Viettel MySign – Demo Partner 02, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,122,'2026-05-15 08:00:00','2029-01-09 18:00:00','Active',NULL,NULL,107,'2026-05-15 08:05:00','2026-05-15 08:05:00'),
(45,1,'VNPT SmartCA – Demo Partner 03','DEMO-SEED-0003','CN=VNPT SmartCA – Demo Partner 03, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,123,'2026-06-14 08:00:00','2028-11-10 18:00:00','Active',NULL,NULL,107,'2026-06-14 08:05:00','2026-06-14 08:05:00'),
(46,2,'Viettel MySign – Demo Partner 04','DEMO-SEED-0004','CN=Viettel MySign – Demo Partner 04, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,124,'2026-07-04 08:00:00','2028-10-21 18:00:00','Active',NULL,NULL,107,'2026-07-04 08:05:00','2026-07-04 08:05:00'),
(47,1,'VNPT SmartCA – Demo Admin','DEMO-SEED-0005','CN=VNPT SmartCA – Demo Admin, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,107,'2026-02-14 08:00:00','2029-05-29 18:00:00','Active',NULL,NULL,107,'2026-02-14 08:05:00','2026-02-14 08:05:00'),
(48,2,'Viettel MySign – Demo Manager','DEMO-SEED-0006','CN=Viettel MySign – Demo Manager, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,108,'2026-02-24 08:00:00','2029-05-09 18:00:00','Active',NULL,NULL,107,'2026-02-24 08:05:00','2026-02-24 08:05:00'),
(49,1,'VNPT SmartCA – Demo Shared Signer','DEMO-SEED-0007','CN=VNPT SmartCA – Demo Shared Signer, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-07-14 08:00:00','2028-08-02 18:00:00','Active',NULL,NULL,107,'2026-07-14 08:05:00','2026-07-14 08:05:00'),
(50,1,'VNPT SmartCA – Demo Expired Certificate','DEMO-SEED-0008','CN=VNPT SmartCA – Demo Expired Certificate, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2024-06-24 08:00:00','2026-06-14 18:00:00','Active',NULL,NULL,107,'2024-06-24 08:05:00','2024-06-24 08:05:00'),
(51,1,'VNPT SmartCA – Demo Certificate to Revoke','DEMO-SEED-0009','CN=VNPT SmartCA – Demo Certificate to Revoke, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-08-13 08:00:00','2028-04-24 18:00:00','Revoked','2026-11-05 09:00:00','Demo scenario: certificate revoked before confirmation.',107,'2026-08-13 08:05:00','2026-12-11 21:32:45');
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
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrecord`
--

LOCK TABLES `digitalsigningrecord` WRITE;
/*!40000 ALTER TABLE `digitalsigningrecord` DISABLE KEYS */;
INSERT INTO `digitalsigningrecord` VALUES
(73,113,43,121,'Phạm Đức Long','Giám đốc Điều hành','external','2026-11-21 14:30:00','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','DEMO-0A3FA9538D88CA3E3992A2328B336CB71D98BBB0D33603EDD6482A192203EA34','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00001_demo_20261211_153242_61380e.pdf','c5339b5e9b1f1fada6775d01ff1a6aa7365f0a30b6cc8851a46c04b82caea2b0','Integrity Verified (Demo)','2026-11-21 14:30:00','2026-12-11 21:32:42'),
(74,114,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-11-12 14:30:00','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','DEMO-AEADC649A794E30C7C82491CB6179B637352F22A6036F176907B4E5202AEB635','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00002_demo_20261211_153242_139a58.pdf','21ef79187617d185fb3fc347eb1a5753758c59f56b210f706acb4a26d81e3dd9','Integrity Verified (Demo)','2026-11-12 14:30:00','2026-12-11 21:32:42'),
(75,115,48,108,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-11-03 14:30:00','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','DEMO-F91D0D38DDE600C956169CED64C4FFB0A8FBB7E6D9C9683527BAB319429E18E7','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00003_demo_20261211_153242_7a7dd6.pdf','2acf6a20fa93570eebf15990291c42fb5ee7766ade106d3f6edf8775ff0738b0','Integrity Verified (Demo)','2026-11-03 14:30:00','2026-12-11 21:32:42'),
(76,116,44,122,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','external','2026-10-25 14:30:00','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','DEMO-54150CC6D8D81473B88BF7797E82639C42D15982C6AE5AAA9F25BA2BEF5E9B8B','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00004_demo_20261211_153243_78a487.pdf','c5e0b0ca0bcea2399e7b16fcbec12db6a506e1daa0582adc9029e74505c349dd','Integrity Verified (Demo)','2026-10-25 14:30:00','2026-12-11 21:32:43'),
(77,117,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-10-16 14:30:00','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','DEMO-6AE307F683FE553458B44279F68676D268CEB4AF0E081E676258350470646A2C','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00005_demo_20261211_153243_5f139d.pdf','8994a996be8a1e942d65b4fbac88a61f35425caa283ad6be23c4524df1f3cec9','Integrity Verified (Demo)','2026-10-16 14:30:00','2026-12-11 21:32:43'),
(78,118,48,108,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-10-07 14:30:00','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','DEMO-AE5000FF484C773EE33F87EFB17CB213EA56428CD7953A78B05448E5E09CA97E','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00006_demo_20261211_153243_b4ca8b.pdf','e8f6fb18a4484f2e667f24ceea8e781f6cdf98ef73bb9b06c77f1a263ffbb9f1','Integrity Verified (Demo)','2026-10-07 14:30:00','2026-12-11 21:32:43'),
(79,119,45,123,'Trần Văn Sơn','Giám đốc Tài chính','external','2026-09-28 14:30:00','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','DEMO-CAD537123E1A8793536B4CCAAB4A60662A36BE18CA07B954A785F96479050248','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00007_demo_20261211_153243_3b631d.pdf','765e33f20c15ee1dc27416132526e0d4d214ec36747ddca3b91305a1aeb291f7','Integrity Verified (Demo)','2026-09-28 14:30:00','2026-12-11 21:32:43'),
(80,120,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-09-19 14:30:00','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','DEMO-83AE8732A0D7E555AE72E68AF48F8A151CB73CFB29AC68CDA6D6F2F4B8670940','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00008_demo_20261211_153243_9a081d.pdf','18113465f8cd0bd1acd2bcb68f7bdf46a1f9654eaf34dd246e16371c810db9bf','Integrity Verified (Demo)','2026-09-19 14:30:00','2026-12-11 21:32:43'),
(81,121,48,108,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-09-10 14:30:00','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','DEMO-03EBBA5D06F911FFDCE18641B8843DE32D4072DBBD44D682B4F09BB1A89AC51D','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00009_demo_20261211_153243_90dfb0.pdf','072cc854e42e88400386c8ea2ee775e6dbc1e1fe21724f3d073eca42851b6a8c','Integrity Verified (Demo)','2026-09-10 14:30:00','2026-12-11 21:32:43'),
(82,122,46,124,'Lê Thị Mai Anh','Quản lý Hợp đồng','external','2026-09-01 14:30:00','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','DEMO-C2CED7839FD2E86426443E182756C40D991B3A39A98DBA36186048293DC57ECC','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00010_demo_20261211_153243_d5560c.pdf','aa266029a7c73fe8db98bd7d7ded467f938dd325726ccb38641347452dcf58b0','Integrity Verified (Demo)','2026-09-01 14:30:00','2026-12-11 21:32:43'),
(83,123,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-08-23 14:30:00','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','DEMO-2DF51B43D4F56270CC196322318D8370C043A50F159938124AC4364C5DF9C36F','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00011_demo_20261211_153243_f4eeb5.pdf','d462445873dd36993e4e1a32659ae2fcf1ba3807232ef95ab6ba34e29e8f5b69','Integrity Verified (Demo)','2026-08-23 14:30:00','2026-12-11 21:32:44'),
(84,124,48,108,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-08-14 14:30:00','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','DEMO-1A467B9D6F7F81B84988A6A0B37598B770412DCED049FC2A7D54BF955D00A930','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00012_demo_20261211_153244_874ae0.pdf','6fc07d94794543dd082c7943c33b7277a2eda00c276db986c5011a7febac4a3f','Integrity Verified (Demo)','2026-08-14 14:30:00','2026-12-11 21:32:44'),
(85,125,49,125,'Hoàng Minh Quân','Giám đốc Vận hành','external','2026-08-05 14:30:00','44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871','DEMO-2EFA9AC8AA3B803A3F936CCDF6B23069A6514A5B72DD3E0B68498A101D368CF0','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00013_demo_20261211_153244_58c104.pdf','21a6a4841ee4198796e64335fa36da268af77ef8c68f9dfebf5e90cdf96dc4d2','Integrity Verified (Demo)','2026-08-05 14:30:00','2026-12-11 21:32:44'),
(86,126,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-27 14:30:00','44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871','DEMO-49BB85BC77FE0F6919CBC96BF6566405805B1579FCB4E1D7550912BFEBAD3BED','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00014_demo_20261211_153244_efb53a.pdf','0190dd89a727fb50bc50a50cc393a1b241bd1069636155421dc3c63981e08f8f','Integrity Verified (Demo)','2026-07-27 14:30:00','2026-12-11 21:32:44'),
(87,127,49,126,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','external','2026-07-18 14:30:00','26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd','DEMO-8E11C28DF507EC4D0F8F4A87DE3DA6A5F074653B8C03B416D9ECD71808F80C8D','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00015_demo_20261211_153244_19fa60.pdf','30c4f61a136e4ae6b56c50c402a9b41137df82752a7937d61d02f6cadd3d8803','Integrity Verified (Demo)','2026-07-18 14:30:00','2026-12-11 21:32:44'),
(88,128,47,107,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-09 14:30:00','26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd','DEMO-4BD3CE97EBFDC2A711F9B8FE9C59DEB6F3B503BA5A238DF78D2080DE730B0BA4','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00016_demo_20261211_153244_a3a2a4.pdf','370e042d86a143438d313a447300fbe075ba163ad498741fe195176ba042510b','Integrity Verified (Demo)','2026-07-09 14:30:00','2026-12-11 21:32:44'),
(89,129,49,127,'Đinh Công Thành','Giám đốc Kỹ thuật','external','2026-06-30 14:30:00','ea12feac21641f6b68c9d88efbfab206e6a1c959133883b34fe2bb7fad725466','DEMO-C34289067F683584074B6A0AFF5CEFD127DF1F4F09F3A7A72D65FEB4D15B768A','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00017_demo_20261211_153244_ffa305.pdf','6ace50077825967c7ac1ec6b5d279974173528b11a91a6e9e8ee21040c7163dd','Integrity Verified (Demo)','2026-06-30 14:30:00','2026-12-11 21:32:44'),
(90,130,49,128,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','external','2026-06-21 14:30:00','bb7c9df51cb6ed01455fff1a31e097b06b0f0784830d75472c334f398aa0af03','DEMO-89F824C9A5594BEB04FABBFF3103FF8338666899330A115081EB3B839BC8E03B','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00018_demo_20261211_153244_161911.pdf','f7e7c60809115f4db2bee30e9b5365848af1f6766124056e7999680ffea5bd31','Integrity Verified (Demo)','2026-06-21 14:30:00','2026-12-11 21:32:45');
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
) ENGINE=InnoDB AUTO_INCREMENT=141 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrequest`
--

LOCK TABLES `digitalsigningrequest` WRITE;
/*!40000 ALTER TABLE `digitalsigningrequest` DISABLE KEYS */;
INSERT INTO `digitalsigningrequest` VALUES
(113,'DSR-2026-00001',361,724,707,121,'external',43,'Signed','SHA-256','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','file','361:724:121',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-11-21 10:30:00','2026-11-21 14:30:00','2026-11-17 09:15:00','2026-11-21 14:30:00'),
(114,'DSR-2026-00002',361,724,707,107,'internal',47,'Signed','SHA-256','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','file','361:724:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-11-12 10:30:00','2026-11-12 14:30:00','2026-11-08 09:15:00','2026-11-12 14:30:00'),
(115,'DSR-2026-00003',361,724,707,108,'internal',48,'Signed','SHA-256','b1ba547e42c3ec7ddfeb323f1b2bd490c432ff673a30eae5271ceef2e1e7c5b4','file','361:724:108',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-11-03 10:30:00','2026-11-03 14:30:00','2026-10-30 09:15:00','2026-11-03 14:30:00'),
(116,'DSR-2026-00004',362,727,710,122,'external',44,'Signed','SHA-256','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','file','362:727:122',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-10-25 10:30:00','2026-10-25 14:30:00','2026-10-21 09:15:00','2026-10-25 14:30:00'),
(117,'DSR-2026-00005',362,727,710,107,'internal',47,'Signed','SHA-256','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','file','362:727:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-10-16 10:30:00','2026-10-16 14:30:00','2026-10-12 09:15:00','2026-10-16 14:30:00'),
(118,'DSR-2026-00006',362,727,710,108,'internal',48,'Signed','SHA-256','89690ec0434d5debc47199a4960496d839be24e3899eaa1aab8bff3ede00e41b','file','362:727:108',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-10-07 10:30:00','2026-10-07 14:30:00','2026-10-03 09:15:00','2026-10-07 14:30:00'),
(119,'DSR-2026-00007',363,730,713,123,'external',45,'Signed','SHA-256','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','file','363:730:123',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-09-28 10:30:00','2026-09-28 14:30:00','2026-09-24 09:15:00','2026-09-28 14:30:00'),
(120,'DSR-2026-00008',363,730,713,107,'internal',47,'Signed','SHA-256','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','file','363:730:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-09-19 10:30:00','2026-09-19 14:30:00','2026-09-15 09:15:00','2026-09-19 14:30:00'),
(121,'DSR-2026-00009',363,730,713,108,'internal',48,'Signed','SHA-256','1529db8936ee43c20ef47109e9a770f5d4ffb2637bef33ed6355330d5fa5bdaf','file','363:730:108',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-09-10 10:30:00','2026-09-10 14:30:00','2026-09-06 09:15:00','2026-09-10 14:30:00'),
(122,'DSR-2026-00010',364,733,716,124,'external',46,'Signed','SHA-256','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','file','364:733:124',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-09-01 10:30:00','2026-09-01 14:30:00','2026-08-28 09:15:00','2026-09-01 14:30:00'),
(123,'DSR-2026-00011',364,733,716,107,'internal',47,'Signed','SHA-256','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','file','364:733:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-08-23 10:30:00','2026-08-23 14:30:00','2026-08-19 09:15:00','2026-08-23 14:30:00'),
(124,'DSR-2026-00012',364,733,716,108,'internal',48,'Signed','SHA-256','b0f5561676016d20d496c249fe3b33e1c193b53a6c2770b3992748271d97bb00','file','364:733:108',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-08-14 10:30:00','2026-08-14 14:30:00','2026-08-10 09:15:00','2026-08-14 14:30:00'),
(125,'DSR-2026-00013',365,736,719,125,'external',49,'Signed','SHA-256','44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871','file','365:736:125',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-08-05 10:30:00','2026-08-05 14:30:00','2026-08-01 09:15:00','2026-08-05 14:30:00'),
(126,'DSR-2026-00014',365,736,719,107,'internal',47,'Signed','SHA-256','44dfc55241e4a7a46751e283bf837055e6ac57458c78ac89c9b98044aed3b871','file','365:736:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-07-27 10:30:00','2026-07-27 14:30:00','2026-07-23 09:15:00','2026-07-27 14:30:00'),
(127,'DSR-2026-00015',366,739,722,126,'external',49,'Signed','SHA-256','26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd','file','366:739:126',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-07-18 10:30:00','2026-07-18 14:30:00','2026-07-14 09:15:00','2026-07-18 14:30:00'),
(128,'DSR-2026-00016',366,739,722,107,'internal',47,'Signed','SHA-256','26b9e33c986f50619dea227a1f13653e8eb9c078184c95cec4bc454c2cb76edd','file','366:739:107',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-07-09 10:30:00','2026-07-09 14:30:00','2026-07-05 09:15:00','2026-07-09 14:30:00'),
(129,'DSR-2026-00017',367,742,725,127,'external',49,'Signed','SHA-256','ea12feac21641f6b68c9d88efbfab206e6a1c959133883b34fe2bb7fad725466','file','367:742:127',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-06-30 10:30:00','2026-06-30 14:30:00','2026-06-26 09:15:00','2026-06-30 14:30:00'),
(130,'DSR-2026-00018',368,745,728,128,'external',49,'Signed','SHA-256','bb7c9df51cb6ed01455fff1a31e097b06b0f0784830d75472c334f398aa0af03','file','368:745:128',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',107,'2026-06-21 10:30:00','2026-06-21 14:30:00','2026-06-17 09:15:00','2026-06-21 14:30:00'),
(131,'DSR-2026-00019',369,748,731,121,'external',43,'Pending','SHA-256','a5f81ef55d5e474deb707fa0d7cba5b5d62b252ebe1136b400b33ae7dd941d1a','file','369:748:121',NULL,NULL,107,NULL,NULL,'2026-12-07 09:15:00','2026-12-07 09:15:00'),
(132,'DSR-2026-00020',370,750,733,122,'external',44,'Pending','SHA-256','d31b2ae4c2a806b7338b81b66d9ca972d2fda20d532a23b1f4ed212e40df8a08','file','370:750:122',NULL,NULL,107,NULL,NULL,'2026-12-06 09:15:00','2026-12-06 09:15:00'),
(133,'DSR-2026-00021',371,752,735,123,'external',45,'Pending','SHA-256','fa2b10814b0de5bde797880703f9f7989c181418475a540842f419b49d41acd9','file','371:752:123',NULL,NULL,107,NULL,NULL,'2026-12-09 09:15:00','2026-12-09 09:15:00'),
(134,'DSR-2026-00022',372,754,737,124,'external',46,'Pending','SHA-256','35f7cd9bd542144567b3ff2ed0c70e2a4e0b01208a9e308f0df1644e3b1b813c','file','372:754:124',NULL,NULL,107,NULL,NULL,'2026-12-08 09:15:00','2026-12-08 09:15:00'),
(135,'DSR-2026-00023',373,756,739,125,'external',49,'AwaitingConfirmation','SHA-256','3040d91dadb3e518ef0ce460a61ea3e9ccd245e52a0844a183f226623d521340','file','373:756:125',NULL,NULL,107,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(136,'DSR-2026-00024',374,759,742,126,'external',49,'AwaitingConfirmation','SHA-256','d1fb00081c5068f5c02e27b86bc8c31996659d387b6e9f37cda2369bb1eb1558','file','374:759:126',NULL,NULL,107,NULL,NULL,'2026-12-05 09:15:00','2026-12-06 10:20:00'),
(137,'DSR-2026-00025',375,762,745,127,'external',49,'AwaitingConfirmation','SHA-256','bc5f12f79f705a368658eee6fc9a600b9af3c8ee4e63cf4b3a93e0d7e0e5e040','file','375:762:127',NULL,NULL,107,NULL,NULL,'2026-12-07 09:15:00','2026-12-08 10:20:00'),
(138,'DSR-2026-00026',376,765,748,128,'external',49,'AwaitingConfirmation','SHA-256','d617df7fde795dbb36aa21d9df2125d74f89d61ad1851eb3e8089bd1db0b1550','file','376:765:128',NULL,NULL,107,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(139,'DSR-2026-00027',377,768,751,121,'external',43,'Rejected','SHA-256','2abdbef7a45f32f71b582f271b1176f07b469add6c60b69e5a72e4ef21f3b4c5','file',NULL,NULL,'Demo: the counterparty declined the simulated signing request.',107,'2026-11-19 10:30:00','2026-11-19 11:00:00','2026-11-14 09:15:00','2026-11-19 11:00:00'),
(140,'DSR-2026-00028',378,770,753,125,'external',51,'Failed','SHA-256','f7fdf6981645fbb1807b88a5d9bc3689c2710b85e35b5285a7f8a1e3656f4539','file',NULL,'This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.',NULL,107,'2026-11-06 10:30:00','2026-11-06 12:00:00','2026-10-31 09:15:00','2026-11-06 12:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=840 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(34,30,'MainContract','Hợp đồng chính (VM-2026-009)',1,'2026-12-11 17:57:48'),
(679,350,'MainContract','[DEMO] VM-2026-017 – Main Agreement',1,'2026-11-26 11:00:00'),
(680,350,'Appendix','[DEMO] VM-2026-017 – Appendix A – Commercial Terms',1,'2026-12-04 15:00:00'),
(681,350,'CargoInsurance','[DEMO] VM-2026-017 – Cargo & Liability Insurance Certificate',1,'2026-12-10 15:00:00'),
(682,351,'MainContract','[DEMO] VM-2026-018 – Main Agreement',1,'2026-11-21 11:00:00'),
(683,351,'CargoInsurance','[DEMO] VM-2026-018 – Cargo & Liability Insurance Certificate',1,'2026-11-29 15:00:00'),
(684,351,'FoodSafetyCert','[DEMO] VM-2026-018 – Food Safety Management Certificate',1,'2026-12-05 15:00:00'),
(685,352,'MainContract','[DEMO] VM-2026-019 – Main Agreement',1,'2026-11-16 11:00:00'),
(686,352,'FoodSafetyCert','[DEMO] VM-2026-019 – Food Safety Management Certificate',1,'2026-11-24 15:00:00'),
(687,352,'BankGuarantee','[DEMO] VM-2026-019 – Bank Guarantee Confirmation',1,'2026-11-30 15:00:00'),
(688,353,'MainContract','[DEMO] VM-2026-020 – Main Agreement',1,'2026-11-11 11:00:00'),
(689,353,'BankGuarantee','[DEMO] VM-2026-020 – Bank Guarantee Confirmation',1,'2026-11-19 15:00:00'),
(690,353,'Other','[DEMO] VM-2026-020 – Compliance & Reporting Schedule',0,'2026-11-25 15:00:00'),
(691,354,'MainContract','[DEMO] VM-2026-021 – Main Agreement',1,'2026-11-06 11:00:00'),
(692,354,'Other','[DEMO] VM-2026-021 – Compliance & Reporting Schedule',0,'2026-11-14 15:00:00'),
(693,354,'Appendix','[DEMO] VM-2026-021 – Appendix A – Commercial Terms',1,'2026-11-20 15:00:00'),
(694,355,'MainContract','[DEMO] VM-2026-022 – Main Agreement',1,'2026-10-27 11:00:00'),
(695,355,'Appendix','[DEMO] VM-2026-022 – Appendix A – Commercial Terms',1,'2026-11-04 15:00:00'),
(696,355,'CargoInsurance','[DEMO] VM-2026-022 – Cargo & Liability Insurance Certificate',1,'2026-11-10 15:00:00'),
(697,356,'MainContract','[DEMO] VM-2026-023 – Main Agreement',1,'2026-10-16 11:00:00'),
(698,356,'CargoInsurance','[DEMO] VM-2026-023 – Cargo & Liability Insurance Certificate',1,'2026-10-24 15:00:00'),
(699,357,'MainContract','[DEMO] VM-2026-024 – Main Agreement',1,'2026-10-11 11:00:00'),
(700,357,'FoodSafetyCert','[DEMO] VM-2026-024 – Food Safety Management Certificate',1,'2026-10-19 15:00:00'),
(701,358,'MainContract','[DEMO] VM-2026-025 – Main Agreement',1,'2026-10-06 11:00:00'),
(702,358,'BankGuarantee','[DEMO] VM-2026-025 – Bank Guarantee Confirmation',1,'2026-10-14 15:00:00'),
(703,359,'MainContract','[DEMO] VM-2026-026 – Main Agreement',1,'2026-10-01 11:00:00'),
(704,359,'Other','[DEMO] VM-2026-026 – Compliance & Reporting Schedule',0,'2026-10-09 15:00:00'),
(705,360,'MainContract','[DEMO] VM-2026-027 – Main Agreement',1,'2026-09-21 11:00:00'),
(706,360,'Appendix','[DEMO] VM-2026-027 – Appendix A – Commercial Terms',1,'2026-09-29 15:00:00'),
(707,361,'MainContract','[DEMO] VM-2026-028 – Main Agreement',1,'2026-06-21 11:00:00'),
(708,361,'CargoInsurance','[DEMO] VM-2026-028 – Cargo & Liability Insurance Certificate',1,'2026-06-29 15:00:00'),
(709,361,'FoodSafetyCert','[DEMO] VM-2026-028 – Food Safety Management Certificate',1,'2026-07-05 15:00:00'),
(710,362,'MainContract','[DEMO] VM-2026-029 – Main Agreement',1,'2026-06-12 11:00:00'),
(711,362,'FoodSafetyCert','[DEMO] VM-2026-029 – Food Safety Management Certificate',1,'2026-06-20 15:00:00'),
(712,362,'BankGuarantee','[DEMO] VM-2026-029 – Bank Guarantee Confirmation',1,'2026-06-26 15:00:00'),
(713,363,'MainContract','[DEMO] VM-2026-030 – Main Agreement',1,'2026-06-03 11:00:00'),
(714,363,'BankGuarantee','[DEMO] VM-2026-030 – Bank Guarantee Confirmation',1,'2026-06-11 15:00:00'),
(715,363,'Other','[DEMO] VM-2026-030 – Compliance & Reporting Schedule',0,'2026-06-17 15:00:00'),
(716,364,'MainContract','[DEMO] VM-2026-031 – Main Agreement',1,'2026-05-25 11:00:00'),
(717,364,'Other','[DEMO] VM-2026-031 – Compliance & Reporting Schedule',0,'2026-06-02 15:00:00'),
(718,364,'Appendix','[DEMO] VM-2026-031 – Appendix A – Commercial Terms',1,'2026-06-08 15:00:00'),
(719,365,'MainContract','[DEMO] VM-2026-032 – Main Agreement',1,'2026-05-16 11:00:00'),
(720,365,'Appendix','[DEMO] VM-2026-032 – Appendix A – Commercial Terms',1,'2026-05-24 15:00:00'),
(721,365,'CargoInsurance','[DEMO] VM-2026-032 – Cargo & Liability Insurance Certificate',1,'2026-05-30 15:00:00'),
(722,366,'MainContract','[DEMO] VM-2026-033 – Main Agreement',1,'2026-05-07 11:00:00'),
(723,366,'CargoInsurance','[DEMO] VM-2026-033 – Cargo & Liability Insurance Certificate',1,'2026-05-15 15:00:00'),
(724,366,'FoodSafetyCert','[DEMO] VM-2026-033 – Food Safety Management Certificate',1,'2026-05-21 15:00:00'),
(725,367,'MainContract','[DEMO] VM-2026-034 – Main Agreement',1,'2026-04-28 11:00:00'),
(726,367,'FoodSafetyCert','[DEMO] VM-2026-034 – Food Safety Management Certificate',1,'2026-05-06 15:00:00'),
(727,367,'BankGuarantee','[DEMO] VM-2026-034 – Bank Guarantee Confirmation',1,'2026-05-12 15:00:00'),
(728,368,'MainContract','[DEMO] VM-2026-035 – Main Agreement',1,'2026-04-19 11:00:00'),
(729,368,'BankGuarantee','[DEMO] VM-2026-035 – Bank Guarantee Confirmation',1,'2026-04-27 15:00:00'),
(730,368,'Other','[DEMO] VM-2026-035 – Compliance & Reporting Schedule',0,'2026-05-03 15:00:00'),
(731,369,'MainContract','[DEMO] VM-2026-036 – Main Agreement',1,'2026-09-28 11:00:00'),
(732,369,'Other','[DEMO] VM-2026-036 – Compliance & Reporting Schedule',0,'2026-10-06 15:00:00'),
(733,370,'MainContract','[DEMO] VM-2026-037 – Main Agreement',1,'2026-09-26 11:00:00'),
(734,370,'Appendix','[DEMO] VM-2026-037 – Appendix A – Commercial Terms',1,'2026-10-04 15:00:00'),
(735,371,'MainContract','[DEMO] VM-2026-038 – Main Agreement',1,'2026-09-24 11:00:00'),
(736,371,'CargoInsurance','[DEMO] VM-2026-038 – Cargo & Liability Insurance Certificate',1,'2026-10-02 15:00:00'),
(737,372,'MainContract','[DEMO] VM-2026-039 – Main Agreement',1,'2026-09-22 11:00:00'),
(738,372,'FoodSafetyCert','[DEMO] VM-2026-039 – Food Safety Management Certificate',1,'2026-09-30 15:00:00'),
(739,373,'MainContract','[DEMO] VM-2026-040 – Main Agreement',1,'2026-09-20 11:00:00'),
(740,373,'BankGuarantee','[DEMO] VM-2026-040 – Bank Guarantee Confirmation',1,'2026-09-28 15:00:00'),
(741,373,'Other','[DEMO] VM-2026-040 – Compliance & Reporting Schedule',0,'2026-10-04 15:00:00'),
(742,374,'MainContract','[DEMO] VM-2026-041 – Main Agreement',1,'2026-09-18 11:00:00'),
(743,374,'Other','[DEMO] VM-2026-041 – Compliance & Reporting Schedule',0,'2026-09-26 15:00:00'),
(744,374,'Appendix','[DEMO] VM-2026-041 – Appendix A – Commercial Terms',1,'2026-10-02 15:00:00'),
(745,375,'MainContract','[DEMO] VM-2026-042 – Main Agreement',1,'2026-09-16 11:00:00'),
(746,375,'Appendix','[DEMO] VM-2026-042 – Appendix A – Commercial Terms',1,'2026-09-24 15:00:00'),
(747,375,'CargoInsurance','[DEMO] VM-2026-042 – Cargo & Liability Insurance Certificate',1,'2026-09-30 15:00:00'),
(748,376,'MainContract','[DEMO] VM-2026-043 – Main Agreement',1,'2026-09-14 11:00:00'),
(749,376,'CargoInsurance','[DEMO] VM-2026-043 – Cargo & Liability Insurance Certificate',1,'2026-09-22 15:00:00'),
(750,376,'FoodSafetyCert','[DEMO] VM-2026-043 – Food Safety Management Certificate',1,'2026-09-28 15:00:00'),
(751,377,'MainContract','[DEMO] VM-2026-044 – Main Agreement',1,'2026-09-12 11:00:00'),
(752,377,'FoodSafetyCert','[DEMO] VM-2026-044 – Food Safety Management Certificate',1,'2026-09-20 15:00:00'),
(753,378,'MainContract','[DEMO] VM-2026-045 – Main Agreement',1,'2026-09-10 11:00:00'),
(754,378,'BankGuarantee','[DEMO] VM-2026-045 – Bank Guarantee Confirmation',1,'2026-09-18 15:00:00'),
(755,378,'Other','[DEMO] VM-2026-045 – Compliance & Reporting Schedule',0,'2026-09-24 15:00:00'),
(756,379,'MainContract','[DEMO] VM-2026-046 – Main Agreement',0,'2025-11-12 11:00:00'),
(757,380,'MainContract','[DEMO] VM-2026-047 – Main Agreement',0,'2025-10-30 11:00:00'),
(758,381,'MainContract','[DEMO] VM-2026-048 – Main Agreement',0,'2025-10-17 11:00:00'),
(759,382,'MainContract','[DEMO] VM-2026-049 – Main Agreement',0,'2026-11-28 11:00:00'),
(760,383,'MainContract','[DEMO] VM-2026-050 – Main Agreement',0,'2026-11-15 11:00:00'),
(761,384,'MainContract','[DEMO] VM-2026-051 – Main Agreement',0,'2026-11-02 11:00:00'),
(762,385,'MainContract','[DEMO] VM-2026-052 – Main Agreement',0,'2026-10-20 11:00:00'),
(763,386,'MainContract','[DEMO] VM-2026-053 – Main Agreement',0,'2026-10-07 11:00:00'),
(764,387,'MainContract','[DEMO] VM-2026-054 – Main Agreement',0,'2026-09-24 11:00:00'),
(765,388,'MainContract','[DEMO] VM-2026-055 – Main Agreement',0,'2026-09-11 11:00:00'),
(766,389,'MainContract','[DEMO] VM-2026-056 – Main Agreement',0,'2026-08-29 11:00:00'),
(767,390,'MainContract','[DEMO] VM-2026-057 – Main Agreement',0,'2026-08-16 11:00:00'),
(768,391,'MainContract','[DEMO] VM-2026-058 – Main Agreement',0,'2026-08-03 11:00:00'),
(769,392,'MainContract','[DEMO] VM-2026-059 – Main Agreement',0,'2026-07-21 11:00:00'),
(770,393,'MainContract','[DEMO] VM-2026-060 – Main Agreement',0,'2026-07-08 11:00:00'),
(771,394,'MainContract','[DEMO] VM-2026-061 – Main Agreement',0,'2026-12-07 11:00:00'),
(772,395,'MainContract','[DEMO] VM-2026-062 – Main Agreement',0,'2026-12-06 11:00:00'),
(773,396,'MainContract','[DEMO] VM-2026-063 – Main Agreement',0,'2026-12-05 11:00:00'),
(774,397,'MainContract','[DEMO] VM-2026-064 – Main Agreement',0,'2026-12-01 11:00:00'),
(775,397,'FoodSafetyCert','[DEMO] VM-2026-064 – Food Safety Management Certificate',0,'2026-12-09 15:00:00'),
(776,398,'MainContract','[DEMO] VM-2026-065 – Main Agreement',0,'2026-11-30 11:00:00'),
(777,398,'BankGuarantee','[DEMO] VM-2026-065 – Bank Guarantee Confirmation',0,'2026-12-08 15:00:00'),
(778,399,'MainContract','[DEMO] VM-2026-066 – Main Agreement',0,'2026-11-29 11:00:00'),
(779,399,'Other','[DEMO] VM-2026-066 – Compliance & Reporting Schedule',0,'2026-12-07 15:00:00'),
(780,400,'MainContract','[DEMO] VM-2026-067 – Main Agreement',0,'2026-11-28 11:00:00'),
(781,400,'Appendix','[DEMO] VM-2026-067 – Appendix A – Commercial Terms',0,'2026-12-06 15:00:00'),
(782,401,'MainContract','[DEMO] VM-2026-068 – Main Agreement',0,'2026-11-27 11:00:00'),
(783,401,'CargoInsurance','[DEMO] VM-2026-068 – Cargo & Liability Insurance Certificate',0,'2026-12-05 15:00:00'),
(784,402,'MainContract','[DEMO] VM-2026-069 – Main Agreement',0,'2026-11-26 11:00:00'),
(785,402,'FoodSafetyCert','[DEMO] VM-2026-069 – Food Safety Management Certificate',0,'2026-12-04 15:00:00'),
(786,403,'MainContract','[DEMO] VM-2026-070 – Main Agreement',0,'2026-11-25 11:00:00'),
(787,403,'BankGuarantee','[DEMO] VM-2026-070 – Bank Guarantee Confirmation',0,'2026-12-03 15:00:00'),
(788,404,'MainContract','[DEMO] VM-2026-071 – Main Agreement',0,'2026-11-24 11:00:00'),
(789,404,'Other','[DEMO] VM-2026-071 – Compliance & Reporting Schedule',0,'2026-12-02 15:00:00'),
(790,405,'MainContract','[DEMO] VM-2026-072 – Main Agreement',0,'2026-11-23 11:00:00'),
(791,405,'Appendix','[DEMO] VM-2026-072 – Appendix A – Commercial Terms',0,'2026-12-01 15:00:00'),
(792,406,'MainContract','[DEMO] VM-2026-073 – Main Agreement',0,'2026-11-22 11:00:00'),
(793,407,'MainContract','[DEMO] VM-2026-074 – Main Agreement',0,'2026-11-21 11:00:00'),
(794,408,'MainContract','[DEMO] VM-2026-075 – Main Agreement',0,'2026-11-20 11:00:00'),
(795,409,'MainContract','[DEMO] VM-2026-076 – Main Agreement',0,'2026-11-19 11:00:00'),
(796,410,'MainContract','[DEMO] VM-2026-077 – Main Agreement',0,'2026-11-18 11:00:00'),
(797,411,'MainContract','[DEMO] VM-2026-078 – Main Agreement',0,'2026-11-17 11:00:00'),
(798,412,'MainContract','[DEMO] VM-2026-079 – Main Agreement',1,'2025-11-03 11:00:00'),
(799,412,'FoodSafetyCert','[DEMO] VM-2026-079 – Food Safety Management Certificate',1,'2025-11-11 15:00:00'),
(800,413,'MainContract','[DEMO] VM-2026-080 – Main Agreement',1,'2025-10-21 11:00:00'),
(801,413,'BankGuarantee','[DEMO] VM-2026-080 – Bank Guarantee Confirmation',1,'2025-10-29 15:00:00'),
(802,414,'MainContract','[DEMO] VM-2026-081 – Main Agreement',1,'2026-12-02 11:00:00'),
(803,414,'Other','[DEMO] VM-2026-081 – Compliance & Reporting Schedule',0,'2026-12-10 15:00:00'),
(804,415,'MainContract','[DEMO] VM-2026-082 – Main Agreement',1,'2026-11-19 11:00:00'),
(805,415,'Appendix','[DEMO] VM-2026-082 – Appendix A – Commercial Terms',1,'2026-11-27 15:00:00'),
(806,416,'MainContract','[DEMO] VM-2026-083 – Main Agreement',1,'2026-11-06 11:00:00'),
(807,416,'CargoInsurance','[DEMO] VM-2026-083 – Cargo & Liability Insurance Certificate',1,'2026-11-14 15:00:00'),
(808,416,'FoodSafetyCert','[DEMO] VM-2026-083 – Food Safety Management Certificate',1,'2026-11-20 15:00:00'),
(809,417,'MainContract','[DEMO] VM-2026-084 – Main Agreement',1,'2026-10-24 11:00:00'),
(810,417,'FoodSafetyCert','[DEMO] VM-2026-084 – Food Safety Management Certificate',1,'2026-11-01 15:00:00'),
(811,417,'BankGuarantee','[DEMO] VM-2026-084 – Bank Guarantee Confirmation',1,'2026-11-07 15:00:00'),
(812,418,'MainContract','[DEMO] VM-2026-085 – Main Agreement',1,'2026-10-11 11:00:00'),
(813,418,'BankGuarantee','[DEMO] VM-2026-085 – Bank Guarantee Confirmation',1,'2026-10-19 15:00:00'),
(814,418,'Other','[DEMO] VM-2026-085 – Compliance & Reporting Schedule',0,'2026-10-25 15:00:00'),
(815,419,'MainContract','[DEMO] VM-2026-086 – Main Agreement',1,'2026-09-28 11:00:00'),
(816,419,'Other','[DEMO] VM-2026-086 – Compliance & Reporting Schedule',0,'2026-10-06 15:00:00'),
(817,419,'Appendix','[DEMO] VM-2026-086 – Appendix A – Commercial Terms',1,'2026-10-12 15:00:00'),
(818,420,'MainContract','[DEMO] VM-2026-087 – Main Agreement',1,'2026-09-15 11:00:00'),
(819,420,'Appendix','[DEMO] VM-2026-087 – Appendix A – Commercial Terms',1,'2026-09-23 15:00:00'),
(820,420,'CargoInsurance','[DEMO] VM-2026-087 – Cargo & Liability Insurance Certificate',1,'2026-09-29 15:00:00'),
(821,421,'MainContract','[DEMO] VM-2026-088 – Main Agreement',1,'2026-09-02 11:00:00'),
(822,421,'CargoInsurance','[DEMO] VM-2026-088 – Cargo & Liability Insurance Certificate',1,'2026-09-10 15:00:00'),
(823,421,'FoodSafetyCert','[DEMO] VM-2026-088 – Food Safety Management Certificate',1,'2026-09-16 15:00:00'),
(824,422,'MainContract','[DEMO] VM-2026-089 – Main Agreement',1,'2026-08-20 11:00:00'),
(825,422,'FoodSafetyCert','[DEMO] VM-2026-089 – Food Safety Management Certificate',1,'2026-08-28 15:00:00'),
(826,422,'BankGuarantee','[DEMO] VM-2026-089 – Bank Guarantee Confirmation',1,'2026-09-03 15:00:00'),
(827,423,'MainContract','[DEMO] VM-2026-090 – Main Agreement',1,'2026-08-07 11:00:00'),
(828,423,'BankGuarantee','[DEMO] VM-2026-090 – Bank Guarantee Confirmation',1,'2026-08-15 15:00:00'),
(829,423,'Other','[DEMO] VM-2026-090 – Compliance & Reporting Schedule',0,'2026-08-21 15:00:00'),
(830,424,'MainContract','[DEMO] VM-2026-091 – Main Agreement',1,'2026-07-25 11:00:00'),
(831,424,'Other','[DEMO] VM-2026-091 – Compliance & Reporting Schedule',0,'2026-08-02 15:00:00'),
(832,424,'Appendix','[DEMO] VM-2026-091 – Appendix A – Commercial Terms',1,'2026-08-08 15:00:00'),
(833,425,'MainContract','[DEMO] VM-2026-092 – Main Agreement',1,'2026-07-12 11:00:00'),
(834,425,'Appendix','[DEMO] VM-2026-092 – Appendix A – Commercial Terms',1,'2026-07-20 15:00:00'),
(835,425,'CargoInsurance','[DEMO] VM-2026-092 – Cargo & Liability Insurance Certificate',1,'2026-07-26 15:00:00'),
(836,426,'MainContract','[DEMO] VM-2026-093 – Main Agreement',1,'2025-04-29 11:00:00'),
(837,426,'CargoInsurance','[DEMO] VM-2026-093 – Cargo & Liability Insurance Certificate',1,'2025-05-07 15:00:00'),
(838,427,'MainContract','[DEMO] VM-2026-094 – Main Agreement',1,'2025-04-28 11:00:00'),
(839,427,'FoodSafetyCert','[DEMO] VM-2026-094 – Food Safety Management Certificate',1,'2025-05-06 15:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=500 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(114,2,37,12,NULL,'Official contract finalized','Contract VM-2026-016 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:35:29',NULL),
(423,107,397,NULL,180,'[DEMO] Manager approval required: VM-2026-064','The demonstration contract \"Corporate Administrative Services Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-09 09:00:00',NULL),
(424,117,397,NULL,180,'[DEMO] Your contract is awaiting manager approval: VM-2026-064','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-09 09:00:00','2026-12-10 10:00:00'),
(425,107,398,NULL,153,'[DEMO] Manager approval required: VM-2026-065','The demonstration contract \"Aseptic Carton Packaging Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-08 09:00:00','2026-12-09 10:00:00'),
(426,112,398,NULL,153,'[DEMO] Your contract is awaiting manager approval: VM-2026-065','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-08 09:00:00',NULL),
(427,107,399,NULL,160,'[DEMO] Manager approval required: VM-2026-066','The demonstration contract \"Filling Line Upgrade Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-07 09:00:00',NULL),
(428,113,399,NULL,160,'[DEMO] Your contract is awaiting manager approval: VM-2026-066','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-07 09:00:00','2026-12-08 10:00:00'),
(429,107,400,NULL,167,'[DEMO] Manager approval required: VM-2026-067','The demonstration contract \"Cybersecurity Monitoring Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-06 09:00:00','2026-12-07 10:00:00'),
(430,120,400,NULL,167,'[DEMO] Your contract is awaiting manager approval: VM-2026-067','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-06 09:00:00',NULL),
(431,107,401,NULL,174,'[DEMO] Manager approval required: VM-2026-068','The demonstration contract \"Regional Distribution Centre Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-05 09:00:00',NULL),
(432,115,401,NULL,174,'[DEMO] Your contract is awaiting manager approval: VM-2026-068','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-05 09:00:00','2026-12-06 10:00:00'),
(433,107,402,NULL,181,'[DEMO] Manager approval required: VM-2026-069','The demonstration contract \"General Trade Distribution Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-04 09:00:00','2026-12-05 10:00:00'),
(434,116,402,NULL,181,'[DEMO] Your contract is awaiting manager approval: VM-2026-069','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-04 09:00:00',NULL),
(435,107,403,NULL,154,'[DEMO] Manager approval required: VM-2026-070','The demonstration contract \"PET Bottle Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-03 09:00:00',NULL),
(436,113,403,NULL,154,'[DEMO] Your contract is awaiting manager approval: VM-2026-070','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-03 09:00:00','2026-12-04 10:00:00'),
(437,107,404,NULL,161,'[DEMO] Manager approval required: VM-2026-071','The demonstration contract \"Industrial Refrigeration System Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-02 09:00:00','2026-12-03 10:00:00'),
(438,114,404,NULL,161,'[DEMO] Your contract is awaiting manager approval: VM-2026-071','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-02 09:00:00',NULL),
(439,107,405,NULL,168,'[DEMO] Manager approval required: VM-2026-072','The demonstration contract \"ERP Application Support Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-01 09:00:00',NULL),
(440,120,405,NULL,168,'[DEMO] Your contract is awaiting manager approval: VM-2026-072','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-01 09:00:00','2026-12-02 10:00:00'),
(441,116,406,NULL,175,'[DEMO] Revision requested: VM-2026-073','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-25 14:00:00','2026-11-26 10:00:00'),
(442,107,406,NULL,175,'[DEMO] Revision history: VM-2026-073','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-25 14:00:00',NULL),
(443,115,407,NULL,182,'[DEMO] Revision requested: VM-2026-074','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-24 14:00:00',NULL),
(444,107,407,NULL,182,'[DEMO] Revision history: VM-2026-074','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-24 14:00:00','2026-11-25 10:00:00'),
(445,114,408,NULL,155,'[DEMO] Revision requested: VM-2026-075','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-23 14:00:00','2026-11-24 10:00:00'),
(446,107,408,NULL,155,'[DEMO] Revision history: VM-2026-075','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-23 14:00:00',NULL),
(447,111,409,NULL,162,'[DEMO] Revision requested: VM-2026-076','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-22 14:00:00',NULL),
(448,107,409,NULL,162,'[DEMO] Revision history: VM-2026-076','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-22 14:00:00','2026-11-23 10:00:00'),
(449,120,410,NULL,169,'[DEMO] Revision requested: VM-2026-077','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-21 14:00:00','2026-11-22 10:00:00'),
(450,107,410,NULL,169,'[DEMO] Revision history: VM-2026-077','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-21 14:00:00',NULL),
(451,119,411,NULL,176,'[DEMO] Revision requested: VM-2026-078','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-20 14:00:00',NULL),
(452,107,411,NULL,176,'[DEMO] Revision history: VM-2026-078','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-20 14:00:00','2026-11-21 10:00:00'),
(453,114,363,NULL,152,'[DEMO] Contract expiring soon: VM-2026-030','Demonstration contract \"Seasonal Milk Volume Commitment\" expires on 2026-12-22.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(454,107,363,NULL,152,'[DEMO] Expiry review required: VM-2026-030','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(455,113,366,NULL,155,'[DEMO] Contract expiring soon: VM-2026-033','Demonstration contract \"PET Bottle Supply Agreement\" expires on 2026-12-25.','Warning',0,'2026-12-08 08:00:00',NULL),
(456,107,366,NULL,155,'[DEMO] Expiry review required: VM-2026-033','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(457,116,418,NULL,157,'[DEMO] Contract expiring soon: VM-2026-085','Demonstration contract \"Regional Distribution Logistics Agreement\" expires on 2026-12-20.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(458,107,418,NULL,157,'[DEMO] Expiry review required: VM-2026-085','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(459,119,421,NULL,178,'[DEMO] Contract expiring soon: VM-2026-088','Demonstration contract \"Microbiological Testing Agreement\" expires on 2026-12-23.','Warning',0,'2026-12-08 08:00:00',NULL),
(460,107,421,NULL,178,'[DEMO] Expiry review required: VM-2026-088','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(461,114,424,NULL,165,'[DEMO] Contract expiring soon: VM-2026-091','Demonstration contract \"Preventive Maintenance Service Agreement\" expires on 2026-12-26.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(462,107,424,NULL,165,'[DEMO] Expiry review required: VM-2026-091','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(463,118,425,NULL,172,'[DEMO] Contract expiring soon: VM-2026-092','Demonstration contract \"Digital Campaign Production Agreement\" expires on 2026-12-27.','Warning',0,'2026-12-08 08:00:00',NULL),
(464,107,425,NULL,172,'[DEMO] Expiry review required: VM-2026-092','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(465,111,NULL,NULL,150,'[DEMO] Proposal update: CP-2026-002','Your demonstration contract request \"Raw Dairy Milk Supply Agreement\" has a new review decision.','Info',1,'2026-11-18 11:00:00','2026-11-19 10:00:00'),
(466,112,NULL,NULL,151,'[DEMO] Proposal update: CP-2026-003','Your demonstration contract request \"Organic Alfalfa & Feed Supply Agreement\" has a new review decision.','Info',0,'2026-11-11 11:00:00',NULL),
(467,113,NULL,NULL,152,'[DEMO] Proposal update: CP-2026-004','Your demonstration contract request \"Fresh Milk Collection Agreement\" has a new review decision.','Info',1,'2026-11-04 11:00:00','2026-11-05 10:00:00'),
(468,114,NULL,NULL,153,'[DEMO] Proposal update: CP-2026-005','Your demonstration contract request \"Sustainable Packaging Development Agreement\" has a new review decision.','Info',0,'2026-10-28 11:00:00',NULL),
(469,111,NULL,NULL,154,'[DEMO] Proposal update: CP-2026-006','Your demonstration contract request \"Primary Packaging Supply Agreement\" has a new review decision.','Info',1,'2026-10-21 11:00:00','2026-10-22 10:00:00'),
(470,112,NULL,NULL,155,'[DEMO] Proposal update: CP-2026-007','Your demonstration contract request \"Aseptic Carton Packaging Agreement\" has a new review decision.','Info',0,'2026-10-14 11:00:00',NULL),
(471,121,NULL,NULL,150,'[DEMO] Partner profile approved: VNM-DM-001','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-11-30 10:00:00','2026-12-11 21:35:40'),
(472,122,NULL,NULL,151,'[DEMO] Partner profile approved: VNM-DM-002','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-03 10:00:00','2026-12-04 10:00:00'),
(473,123,NULL,NULL,152,'[DEMO] Partner profile approved: VNM-DM-003','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-06 10:00:00',NULL),
(474,124,NULL,NULL,153,'[DEMO] Partner profile approved: VNM-DM-004','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-09 10:00:00','2026-12-10 10:00:00'),
(475,125,NULL,NULL,154,'[DEMO] Partner profile approved: VNM-DM-005','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-12 10:00:00',NULL),
(476,121,361,NULL,150,'[DEMO] Signing completed (demo): VM-2026-028','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-19 10:00:00','2026-08-20 10:00:00'),
(477,122,362,NULL,151,'[DEMO] Signing completed (demo): VM-2026-029','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-08-10 10:00:00',NULL),
(478,123,363,NULL,152,'[DEMO] Signing completed (demo): VM-2026-030','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-01 10:00:00','2026-08-02 10:00:00'),
(479,124,364,NULL,153,'[DEMO] Signing completed (demo): VM-2026-031','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-23 10:00:00',NULL),
(480,125,365,NULL,154,'[DEMO] Signing completed (demo): VM-2026-032','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-07-14 10:00:00','2026-07-15 10:00:00'),
(481,126,366,NULL,155,'[DEMO] Signing completed (demo): VM-2026-033','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-05 10:00:00',NULL),
(482,127,367,NULL,156,'[DEMO] Signing completed (demo): VM-2026-034','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-06-26 10:00:00','2026-06-27 10:00:00'),
(483,128,368,NULL,157,'[DEMO] Signing completed (demo): VM-2026-035','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-06-17 10:00:00',NULL),
(484,121,369,NULL,150,'[DEMO] Signing request pending: VM-2026-036','A demonstration signing request is waiting to be sent for confirmation.','Info',1,'2026-11-16 10:00:00','2026-12-11 21:35:40'),
(485,111,369,NULL,150,'[DEMO] Demo signing request created: VM-2026-036','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-16 10:00:00','2026-11-17 10:00:00'),
(486,122,370,NULL,151,'[DEMO] Signing request pending: VM-2026-037','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-14 10:00:00',NULL),
(487,112,370,NULL,151,'[DEMO] Demo signing request created: VM-2026-037','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-14 10:00:00','2026-11-15 10:00:00'),
(488,123,371,NULL,152,'[DEMO] Signing request pending: VM-2026-038','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-12 10:00:00',NULL),
(489,113,371,NULL,152,'[DEMO] Demo signing request created: VM-2026-038','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-12 10:00:00','2026-11-13 10:00:00'),
(490,124,372,NULL,153,'[DEMO] Signing request pending: VM-2026-039','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-10 10:00:00',NULL),
(491,114,372,NULL,153,'[DEMO] Demo signing request created: VM-2026-039','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-10 10:00:00','2026-11-11 10:00:00'),
(492,125,373,NULL,154,'[DEMO] Awaiting your confirmation (demo): VM-2026-040','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-08 10:00:00',NULL),
(493,126,374,NULL,155,'[DEMO] Awaiting your confirmation (demo): VM-2026-041','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-06 10:00:00',NULL),
(494,127,375,NULL,156,'[DEMO] Awaiting your confirmation (demo): VM-2026-042','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-04 10:00:00',NULL),
(495,128,376,NULL,157,'[DEMO] Awaiting your confirmation (demo): VM-2026-043','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-02 10:00:00',NULL),
(496,121,377,NULL,150,'[DEMO] Signing request rejected (demo): VM-2026-044','The designated signer rejected the demonstration signing request. No signature was produced.','Warning',1,'2026-10-31 10:00:00','2026-11-01 10:00:00'),
(497,111,377,NULL,150,'[DEMO] Signer rejected the demo request: VM-2026-044','The external signer rejected the simulated signing request.','Info',0,'2026-10-31 10:00:00',NULL),
(498,112,378,NULL,154,'[DEMO] Demo signing failed: VM-2026-045','The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.','Warning',0,'2026-10-29 10:00:00',NULL),
(499,107,378,NULL,154,'[DEMO] Signing failure recorded: VM-2026-045','A failed demonstration signing attempt is recorded for review.','Info',1,'2026-10-29 10:00:00','2026-10-30 10:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(17,37,12,4,'Approved',NULL,'2026-12-11 18:35:23','2026-12-11 18:35:29'),
(147,394,182,109,'Pending','[DEMO-SEED C045 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-06 09:30:00',NULL),
(148,395,183,110,'Pending','[DEMO-SEED C046 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-05 09:30:00',NULL),
(149,396,184,109,'Pending','[DEMO-SEED C047 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-04 09:30:00',NULL),
(150,397,185,109,'Approved','[DEMO-SEED C048 RV-1] Legal review approved. Awaiting the manager approval level.','2026-12-01 10:00:00','2026-12-04 14:00:00'),
(151,398,186,110,'Approved','[DEMO-SEED C049 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-30 10:00:00','2026-12-03 14:00:00'),
(152,399,187,109,'Approved','[DEMO-SEED C050 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-29 10:00:00','2026-12-02 14:00:00'),
(153,400,188,110,'Approved','[DEMO-SEED C051 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-28 10:00:00','2026-12-01 14:00:00'),
(154,401,189,109,'Approved','[DEMO-SEED C052 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-27 10:00:00','2026-11-30 14:00:00'),
(155,402,190,110,'Approved','[DEMO-SEED C053 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-26 10:00:00','2026-11-29 14:00:00'),
(156,403,191,109,'Approved','[DEMO-SEED C054 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-25 10:00:00','2026-11-28 14:00:00'),
(157,404,192,110,'Approved','[DEMO-SEED C055 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-24 10:00:00','2026-11-27 14:00:00'),
(158,405,193,109,'Approved','[DEMO-SEED C056 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-23 10:00:00','2026-11-26 14:00:00'),
(159,406,194,109,'RevisionRequired','[DEMO-SEED C057 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-22 10:00:00','2026-11-24 16:00:00'),
(160,406,194,109,'Approved','[DEMO-SEED C057 RV-0] Earlier demo review, superseded by a later revision request.','2026-11-18 09:00:00','2026-11-20 11:00:00'),
(161,407,195,110,'Rejected','[DEMO-SEED C058 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-11-21 10:00:00','2026-11-23 16:00:00'),
(162,407,195,110,'Approved','[DEMO-SEED C058 RV-0] Earlier demo review, superseded by a later revision request.','2026-11-17 09:00:00','2026-11-19 11:00:00'),
(163,408,196,109,'RevisionRequired','[DEMO-SEED C059 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-20 10:00:00','2026-11-22 16:00:00'),
(164,409,197,110,'RevisionRequired','[DEMO-SEED C060 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-19 10:00:00','2026-11-21 16:00:00'),
(165,410,198,109,'Rejected','[DEMO-SEED C061 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-11-18 10:00:00','2026-11-20 16:00:00'),
(166,411,199,110,'RevisionRequired','[DEMO-SEED C062 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-17 10:00:00','2026-11-19 16:00:00'),
(167,356,200,109,'Approved','[DEMO-SEED C007 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-16 10:00:00','2026-10-19 14:30:00'),
(168,357,201,110,'Approved','[DEMO-SEED C008 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-11 10:00:00','2026-10-14 14:30:00'),
(169,358,202,109,'Approved','[DEMO-SEED C009 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-06 10:00:00','2026-10-09 14:30:00'),
(170,359,203,110,'Approved','[DEMO-SEED C010 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-01 10:00:00','2026-10-04 14:30:00'),
(171,360,204,109,'Approved','[DEMO-SEED C011 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-21 10:00:00','2026-09-24 14:30:00'),
(172,369,205,110,'Approved','[DEMO-SEED C020 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-28 10:00:00','2026-10-01 14:30:00'),
(173,370,206,109,'Approved','[DEMO-SEED C021 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-26 10:00:00','2026-09-29 14:30:00'),
(174,350,207,110,'Approved','[DEMO-SEED C001 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-26 10:00:00','2026-11-29 14:30:00'),
(175,351,208,109,'Approved','[DEMO-SEED C002 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-21 10:00:00','2026-11-24 14:30:00'),
(176,352,209,110,'Approved','[DEMO-SEED C003 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-16 10:00:00','2026-11-19 14:30:00'),
(177,353,210,109,'Approved','[DEMO-SEED C004 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-11 10:00:00','2026-11-14 14:30:00'),
(178,354,211,110,'Approved','[DEMO-SEED C005 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-06 10:00:00','2026-11-09 14:30:00'),
(179,355,212,109,'Approved','[DEMO-SEED C006 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-27 10:00:00','2026-10-30 14:30:00');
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
('DM-ADM-01',107,1,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng'),
('DM-CON-01',113,2,'Bùi Thanh Hà','Chuyên viên Quản trị Hợp đồng'),
('DM-CON-02',114,2,'Nguyễn Đức Thịnh','Điều phối viên Hợp đồng'),
('DM-FIN-01',117,20,'Cao Thị Ngọc','Kế toán Hợp đồng'),
('DM-IT-01',120,23,'Nguyễn Bảo Châu','Chuyên viên Hệ thống'),
('DM-LEG-01',109,1,'Phạm Thùy Dương','Chuyên viên Pháp chế Cấp cao'),
('DM-LEG-02',110,1,'Đỗ Minh Khôi','Chuyên viên Pháp chế'),
('DM-LOG-01',115,3,'Trương Mỹ Linh','Chuyên viên Điều phối Vận tải'),
('DM-LOG-02',116,3,'Hồ Văn Kiên','Chuyên viên Kho vận'),
('DM-MGR-01',108,2,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng'),
('DM-MKT-01',118,21,'Đặng Quỳnh Trang','Chuyên viên Marketing'),
('DM-PRC-01',111,2,'Lê Ngọc Hân','Chuyên viên Thu mua'),
('DM-PRC-02',112,2,'Võ Anh Tuấn','Chuyên viên Thu mua Nguyên liệu'),
('DM-QA-01',119,22,'Phan Văn Lộc','Chuyên viên Đảm bảo Chất lượng'),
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
) ENGINE=InnoDB AUTO_INCREMENT=1544 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(71,37,4,'PendingReview','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #12)','2026-12-11 18:35:29'),
(1251,350,111,NULL,'Draft','[DEMO-SEED C001 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(1252,350,111,'Draft','PendingReview','[DEMO-SEED C001 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(1253,350,111,'PendingReview','PendingApproval','[DEMO-SEED C001 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(1254,350,107,'PendingApproval','Approved','[DEMO-SEED C001 SH-4] Demo status transition recorded by the seeder.','2026-12-04 13:52:00'),
(1255,350,107,'Approved','Active','[DEMO-SEED C001 SH-5] Demo status transition recorded by the seeder.','2026-12-07 14:05:00'),
(1256,351,112,NULL,'Draft','[DEMO-SEED C002 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(1257,351,112,'Draft','PendingReview','[DEMO-SEED C002 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(1258,351,112,'PendingReview','PendingApproval','[DEMO-SEED C002 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(1259,351,107,'PendingApproval','Approved','[DEMO-SEED C002 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(1260,351,107,'Approved','Active','[DEMO-SEED C002 SH-5] Demo status transition recorded by the seeder.','2026-12-02 14:05:00'),
(1261,352,113,NULL,'Draft','[DEMO-SEED C003 SH-1] Demo status transition recorded by the seeder.','2026-11-15 10:13:00'),
(1262,352,113,'Draft','PendingReview','[DEMO-SEED C003 SH-2] Demo status transition recorded by the seeder.','2026-11-18 11:26:00'),
(1263,352,113,'PendingReview','PendingApproval','[DEMO-SEED C003 SH-3] Demo status transition recorded by the seeder.','2026-11-21 12:39:00'),
(1264,352,107,'PendingApproval','Approved','[DEMO-SEED C003 SH-4] Demo status transition recorded by the seeder.','2026-11-24 13:52:00'),
(1265,352,107,'Approved','Active','[DEMO-SEED C003 SH-5] Demo status transition recorded by the seeder.','2026-11-27 14:05:00'),
(1266,353,114,NULL,'Draft','[DEMO-SEED C004 SH-1] Demo status transition recorded by the seeder.','2026-11-10 10:13:00'),
(1267,353,114,'Draft','PendingReview','[DEMO-SEED C004 SH-2] Demo status transition recorded by the seeder.','2026-11-13 11:26:00'),
(1268,353,114,'PendingReview','PendingApproval','[DEMO-SEED C004 SH-3] Demo status transition recorded by the seeder.','2026-11-16 12:39:00'),
(1269,353,107,'PendingApproval','Approved','[DEMO-SEED C004 SH-4] Demo status transition recorded by the seeder.','2026-11-19 13:52:00'),
(1270,353,107,'Approved','Active','[DEMO-SEED C004 SH-5] Demo status transition recorded by the seeder.','2026-11-22 14:05:00'),
(1271,354,111,NULL,'Draft','[DEMO-SEED C005 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(1272,354,111,'Draft','PendingReview','[DEMO-SEED C005 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(1273,354,111,'PendingReview','PendingApproval','[DEMO-SEED C005 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(1274,354,107,'PendingApproval','Approved','[DEMO-SEED C005 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(1275,354,107,'Approved','Active','[DEMO-SEED C005 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(1276,355,112,NULL,'Draft','[DEMO-SEED C006 SH-1] Demo status transition recorded by the seeder.','2026-10-26 10:13:00'),
(1277,355,112,'Draft','PendingReview','[DEMO-SEED C006 SH-2] Demo status transition recorded by the seeder.','2026-10-29 11:26:00'),
(1278,355,112,'PendingReview','PendingApproval','[DEMO-SEED C006 SH-3] Demo status transition recorded by the seeder.','2026-11-01 12:39:00'),
(1279,355,107,'PendingApproval','Approved','[DEMO-SEED C006 SH-4] Demo status transition recorded by the seeder.','2026-11-04 13:52:00'),
(1280,355,107,'Approved','Active','[DEMO-SEED C006 SH-5] Demo status transition recorded by the seeder.','2026-11-07 14:05:00'),
(1281,356,115,NULL,'Draft','[DEMO-SEED C007 SH-1] Demo status transition recorded by the seeder.','2026-10-15 10:13:00'),
(1282,356,115,'Draft','PendingReview','[DEMO-SEED C007 SH-2] Demo status transition recorded by the seeder.','2026-10-18 11:26:00'),
(1283,356,115,'PendingReview','PendingApproval','[DEMO-SEED C007 SH-3] Demo status transition recorded by the seeder.','2026-10-21 12:39:00'),
(1284,356,107,'PendingApproval','Approved','[DEMO-SEED C007 SH-4] Demo status transition recorded by the seeder.','2026-10-24 13:52:00'),
(1285,357,116,NULL,'Draft','[DEMO-SEED C008 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(1286,357,116,'Draft','PendingReview','[DEMO-SEED C008 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(1287,357,116,'PendingReview','PendingApproval','[DEMO-SEED C008 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(1288,357,107,'PendingApproval','Approved','[DEMO-SEED C008 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(1289,358,111,NULL,'Draft','[DEMO-SEED C009 SH-1] Demo status transition recorded by the seeder.','2026-10-05 10:13:00'),
(1290,358,111,'Draft','PendingReview','[DEMO-SEED C009 SH-2] Demo status transition recorded by the seeder.','2026-10-08 11:26:00'),
(1291,358,111,'PendingReview','PendingApproval','[DEMO-SEED C009 SH-3] Demo status transition recorded by the seeder.','2026-10-11 12:39:00'),
(1292,358,107,'PendingApproval','Approved','[DEMO-SEED C009 SH-4] Demo status transition recorded by the seeder.','2026-10-14 13:52:00'),
(1293,359,112,NULL,'Draft','[DEMO-SEED C010 SH-1] Demo status transition recorded by the seeder.','2026-09-30 10:13:00'),
(1294,359,112,'Draft','PendingReview','[DEMO-SEED C010 SH-2] Demo status transition recorded by the seeder.','2026-10-03 11:26:00'),
(1295,359,112,'PendingReview','PendingApproval','[DEMO-SEED C010 SH-3] Demo status transition recorded by the seeder.','2026-10-06 12:39:00'),
(1296,359,107,'PendingApproval','Approved','[DEMO-SEED C010 SH-4] Demo status transition recorded by the seeder.','2026-10-09 13:52:00'),
(1297,360,113,NULL,'Draft','[DEMO-SEED C011 SH-1] Demo status transition recorded by the seeder.','2026-09-20 10:13:00'),
(1298,360,113,'Draft','PendingReview','[DEMO-SEED C011 SH-2] Demo status transition recorded by the seeder.','2026-09-23 11:26:00'),
(1299,360,113,'PendingReview','PendingApproval','[DEMO-SEED C011 SH-3] Demo status transition recorded by the seeder.','2026-09-26 12:39:00'),
(1300,360,107,'PendingApproval','Approved','[DEMO-SEED C011 SH-4] Demo status transition recorded by the seeder.','2026-09-29 13:52:00'),
(1301,361,112,NULL,'Draft','[DEMO-SEED C012 SH-1] Demo status transition recorded by the seeder.','2026-06-20 10:13:00'),
(1302,361,112,'Draft','PendingReview','[DEMO-SEED C012 SH-2] Demo status transition recorded by the seeder.','2026-06-23 11:26:00'),
(1303,361,112,'PendingReview','PendingApproval','[DEMO-SEED C012 SH-3] Demo status transition recorded by the seeder.','2026-06-26 12:39:00'),
(1304,361,107,'PendingApproval','Approved','[DEMO-SEED C012 SH-4] Demo status transition recorded by the seeder.','2026-06-29 13:52:00'),
(1305,361,107,'Approved','Active','[DEMO-SEED C012 SH-5] Demo status transition recorded by the seeder.','2026-07-02 14:05:00'),
(1306,362,113,NULL,'Draft','[DEMO-SEED C013 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(1307,362,113,'Draft','PendingReview','[DEMO-SEED C013 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(1308,362,113,'PendingReview','PendingApproval','[DEMO-SEED C013 SH-3] Demo status transition recorded by the seeder.','2026-06-17 12:39:00'),
(1309,362,107,'PendingApproval','Approved','[DEMO-SEED C013 SH-4] Demo status transition recorded by the seeder.','2026-06-20 13:52:00'),
(1310,362,107,'Approved','Active','[DEMO-SEED C013 SH-5] Demo status transition recorded by the seeder.','2026-06-23 14:05:00'),
(1311,363,114,NULL,'Draft','[DEMO-SEED C014 SH-1] Demo status transition recorded by the seeder.','2026-06-02 10:13:00'),
(1312,363,114,'Draft','PendingReview','[DEMO-SEED C014 SH-2] Demo status transition recorded by the seeder.','2026-06-05 11:26:00'),
(1313,363,114,'PendingReview','PendingApproval','[DEMO-SEED C014 SH-3] Demo status transition recorded by the seeder.','2026-06-08 12:39:00'),
(1314,363,107,'PendingApproval','Approved','[DEMO-SEED C014 SH-4] Demo status transition recorded by the seeder.','2026-06-11 13:52:00'),
(1315,363,107,'Approved','Active','[DEMO-SEED C014 SH-5] Demo status transition recorded by the seeder.','2026-06-14 14:05:00'),
(1316,364,111,NULL,'Draft','[DEMO-SEED C015 SH-1] Demo status transition recorded by the seeder.','2026-05-24 10:13:00'),
(1317,364,111,'Draft','PendingReview','[DEMO-SEED C015 SH-2] Demo status transition recorded by the seeder.','2026-05-27 11:26:00'),
(1318,364,111,'PendingReview','PendingApproval','[DEMO-SEED C015 SH-3] Demo status transition recorded by the seeder.','2026-05-30 12:39:00'),
(1319,364,107,'PendingApproval','Approved','[DEMO-SEED C015 SH-4] Demo status transition recorded by the seeder.','2026-06-02 13:52:00'),
(1320,364,107,'Approved','Active','[DEMO-SEED C015 SH-5] Demo status transition recorded by the seeder.','2026-06-05 14:05:00'),
(1321,365,112,NULL,'Draft','[DEMO-SEED C016 SH-1] Demo status transition recorded by the seeder.','2026-05-15 10:13:00'),
(1322,365,112,'Draft','PendingReview','[DEMO-SEED C016 SH-2] Demo status transition recorded by the seeder.','2026-05-18 11:26:00'),
(1323,365,112,'PendingReview','PendingApproval','[DEMO-SEED C016 SH-3] Demo status transition recorded by the seeder.','2026-05-21 12:39:00'),
(1324,365,107,'PendingApproval','Approved','[DEMO-SEED C016 SH-4] Demo status transition recorded by the seeder.','2026-05-24 13:52:00'),
(1325,365,107,'Approved','Active','[DEMO-SEED C016 SH-5] Demo status transition recorded by the seeder.','2026-05-27 14:05:00'),
(1326,366,113,NULL,'Draft','[DEMO-SEED C017 SH-1] Demo status transition recorded by the seeder.','2026-05-06 10:13:00'),
(1327,366,113,'Draft','PendingReview','[DEMO-SEED C017 SH-2] Demo status transition recorded by the seeder.','2026-05-09 11:26:00'),
(1328,366,113,'PendingReview','PendingApproval','[DEMO-SEED C017 SH-3] Demo status transition recorded by the seeder.','2026-05-12 12:39:00'),
(1329,366,107,'PendingApproval','Approved','[DEMO-SEED C017 SH-4] Demo status transition recorded by the seeder.','2026-05-15 13:52:00'),
(1330,366,107,'Approved','Active','[DEMO-SEED C017 SH-5] Demo status transition recorded by the seeder.','2026-05-18 14:05:00'),
(1331,367,116,NULL,'Draft','[DEMO-SEED C018 SH-1] Demo status transition recorded by the seeder.','2026-04-27 10:13:00'),
(1332,367,116,'Draft','PendingReview','[DEMO-SEED C018 SH-2] Demo status transition recorded by the seeder.','2026-04-30 11:26:00'),
(1333,367,116,'PendingReview','PendingApproval','[DEMO-SEED C018 SH-3] Demo status transition recorded by the seeder.','2026-05-03 12:39:00'),
(1334,367,107,'PendingApproval','Approved','[DEMO-SEED C018 SH-4] Demo status transition recorded by the seeder.','2026-05-06 13:52:00'),
(1335,367,107,'Approved','Active','[DEMO-SEED C018 SH-5] Demo status transition recorded by the seeder.','2026-05-09 14:05:00'),
(1336,368,115,NULL,'Draft','[DEMO-SEED C019 SH-1] Demo status transition recorded by the seeder.','2026-04-18 10:13:00'),
(1337,368,115,'Draft','PendingReview','[DEMO-SEED C019 SH-2] Demo status transition recorded by the seeder.','2026-04-21 11:26:00'),
(1338,368,115,'PendingReview','PendingApproval','[DEMO-SEED C019 SH-3] Demo status transition recorded by the seeder.','2026-04-24 12:39:00'),
(1339,368,107,'PendingApproval','Approved','[DEMO-SEED C019 SH-4] Demo status transition recorded by the seeder.','2026-04-27 13:52:00'),
(1340,368,107,'Approved','Active','[DEMO-SEED C019 SH-5] Demo status transition recorded by the seeder.','2026-04-30 14:05:00'),
(1341,369,111,NULL,'Draft','[DEMO-SEED C020 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1342,369,111,'Draft','PendingReview','[DEMO-SEED C020 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1343,369,111,'PendingReview','PendingApproval','[DEMO-SEED C020 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1344,369,107,'PendingApproval','Approved','[DEMO-SEED C020 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1345,370,112,NULL,'Draft','[DEMO-SEED C021 SH-1] Demo status transition recorded by the seeder.','2026-09-25 10:13:00'),
(1346,370,112,'Draft','PendingReview','[DEMO-SEED C021 SH-2] Demo status transition recorded by the seeder.','2026-09-28 11:26:00'),
(1347,370,112,'PendingReview','PendingApproval','[DEMO-SEED C021 SH-3] Demo status transition recorded by the seeder.','2026-10-01 12:39:00'),
(1348,370,107,'PendingApproval','Approved','[DEMO-SEED C021 SH-4] Demo status transition recorded by the seeder.','2026-10-04 13:52:00'),
(1349,371,113,NULL,'Draft','[DEMO-SEED C022 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1350,371,113,'Draft','PendingReview','[DEMO-SEED C022 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(1351,371,113,'PendingReview','PendingApproval','[DEMO-SEED C022 SH-3] Demo status transition recorded by the seeder.','2026-09-29 12:39:00'),
(1352,371,107,'PendingApproval','Approved','[DEMO-SEED C022 SH-4] Demo status transition recorded by the seeder.','2026-10-02 13:52:00'),
(1353,372,114,NULL,'Draft','[DEMO-SEED C023 SH-1] Demo status transition recorded by the seeder.','2026-09-21 10:13:00'),
(1354,372,114,'Draft','PendingReview','[DEMO-SEED C023 SH-2] Demo status transition recorded by the seeder.','2026-09-24 11:26:00'),
(1355,372,114,'PendingReview','PendingApproval','[DEMO-SEED C023 SH-3] Demo status transition recorded by the seeder.','2026-09-27 12:39:00'),
(1356,372,107,'PendingApproval','Approved','[DEMO-SEED C023 SH-4] Demo status transition recorded by the seeder.','2026-09-30 13:52:00'),
(1357,373,111,NULL,'Draft','[DEMO-SEED C024 SH-1] Demo status transition recorded by the seeder.','2026-09-19 10:13:00'),
(1358,373,111,'Draft','PendingReview','[DEMO-SEED C024 SH-2] Demo status transition recorded by the seeder.','2026-09-22 11:26:00'),
(1359,373,111,'PendingReview','PendingApproval','[DEMO-SEED C024 SH-3] Demo status transition recorded by the seeder.','2026-09-25 12:39:00'),
(1360,373,107,'PendingApproval','Approved','[DEMO-SEED C024 SH-4] Demo status transition recorded by the seeder.','2026-09-28 13:52:00'),
(1361,373,107,'Approved','Active','[DEMO-SEED C024 SH-5] Demo status transition recorded by the seeder.','2026-10-01 14:05:00'),
(1362,374,112,NULL,'Draft','[DEMO-SEED C025 SH-1] Demo status transition recorded by the seeder.','2026-09-17 10:13:00'),
(1363,374,112,'Draft','PendingReview','[DEMO-SEED C025 SH-2] Demo status transition recorded by the seeder.','2026-09-20 11:26:00'),
(1364,374,112,'PendingReview','PendingApproval','[DEMO-SEED C025 SH-3] Demo status transition recorded by the seeder.','2026-09-23 12:39:00'),
(1365,374,107,'PendingApproval','Approved','[DEMO-SEED C025 SH-4] Demo status transition recorded by the seeder.','2026-09-26 13:52:00'),
(1366,374,107,'Approved','Active','[DEMO-SEED C025 SH-5] Demo status transition recorded by the seeder.','2026-09-29 14:05:00'),
(1367,375,115,NULL,'Draft','[DEMO-SEED C026 SH-1] Demo status transition recorded by the seeder.','2026-09-15 10:13:00'),
(1368,375,115,'Draft','PendingReview','[DEMO-SEED C026 SH-2] Demo status transition recorded by the seeder.','2026-09-18 11:26:00'),
(1369,375,115,'PendingReview','PendingApproval','[DEMO-SEED C026 SH-3] Demo status transition recorded by the seeder.','2026-09-21 12:39:00'),
(1370,375,107,'PendingApproval','Approved','[DEMO-SEED C026 SH-4] Demo status transition recorded by the seeder.','2026-09-24 13:52:00'),
(1371,375,107,'Approved','Active','[DEMO-SEED C026 SH-5] Demo status transition recorded by the seeder.','2026-09-27 14:05:00'),
(1372,376,116,NULL,'Draft','[DEMO-SEED C027 SH-1] Demo status transition recorded by the seeder.','2026-09-13 10:13:00'),
(1373,376,116,'Draft','PendingReview','[DEMO-SEED C027 SH-2] Demo status transition recorded by the seeder.','2026-09-16 11:26:00'),
(1374,376,116,'PendingReview','PendingApproval','[DEMO-SEED C027 SH-3] Demo status transition recorded by the seeder.','2026-09-19 12:39:00'),
(1375,376,107,'PendingApproval','Approved','[DEMO-SEED C027 SH-4] Demo status transition recorded by the seeder.','2026-09-22 13:52:00'),
(1376,376,107,'Approved','Active','[DEMO-SEED C027 SH-5] Demo status transition recorded by the seeder.','2026-09-25 14:05:00'),
(1377,377,111,NULL,'Draft','[DEMO-SEED C028 SH-1] Demo status transition recorded by the seeder.','2026-09-11 10:13:00'),
(1378,377,111,'Draft','PendingReview','[DEMO-SEED C028 SH-2] Demo status transition recorded by the seeder.','2026-09-14 11:26:00'),
(1379,377,111,'PendingReview','PendingApproval','[DEMO-SEED C028 SH-3] Demo status transition recorded by the seeder.','2026-09-17 12:39:00'),
(1380,377,107,'PendingApproval','Approved','[DEMO-SEED C028 SH-4] Demo status transition recorded by the seeder.','2026-09-20 13:52:00'),
(1381,378,112,NULL,'Draft','[DEMO-SEED C029 SH-1] Demo status transition recorded by the seeder.','2026-09-09 10:13:00'),
(1382,378,112,'Draft','PendingReview','[DEMO-SEED C029 SH-2] Demo status transition recorded by the seeder.','2026-09-12 11:26:00'),
(1383,378,112,'PendingReview','PendingApproval','[DEMO-SEED C029 SH-3] Demo status transition recorded by the seeder.','2026-09-15 12:39:00'),
(1384,378,107,'PendingApproval','Approved','[DEMO-SEED C029 SH-4] Demo status transition recorded by the seeder.','2026-09-18 13:52:00'),
(1385,378,107,'Approved','Active','[DEMO-SEED C029 SH-5] Demo status transition recorded by the seeder.','2026-09-21 14:05:00'),
(1386,379,115,NULL,'Draft','[DEMO-SEED C030 SH-1] Demo status transition recorded by the seeder.','2025-11-11 10:13:00'),
(1387,380,114,NULL,'Draft','[DEMO-SEED C031 SH-1] Demo status transition recorded by the seeder.','2025-10-29 10:13:00'),
(1388,381,118,NULL,'Draft','[DEMO-SEED C032 SH-1] Demo status transition recorded by the seeder.','2025-10-16 10:13:00'),
(1389,382,119,NULL,'Draft','[DEMO-SEED C033 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(1390,383,113,NULL,'Draft','[DEMO-SEED C034 SH-1] Demo status transition recorded by the seeder.','2026-11-14 10:13:00'),
(1391,384,116,NULL,'Draft','[DEMO-SEED C035 SH-1] Demo status transition recorded by the seeder.','2026-11-01 10:13:00'),
(1392,385,111,NULL,'Draft','[DEMO-SEED C036 SH-1] Demo status transition recorded by the seeder.','2026-10-19 10:13:00'),
(1393,386,118,NULL,'Draft','[DEMO-SEED C037 SH-1] Demo status transition recorded by the seeder.','2026-10-06 10:13:00'),
(1394,387,119,NULL,'Draft','[DEMO-SEED C038 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1395,388,114,NULL,'Draft','[DEMO-SEED C039 SH-1] Demo status transition recorded by the seeder.','2026-09-10 10:13:00'),
(1396,389,115,NULL,'Draft','[DEMO-SEED C040 SH-1] Demo status transition recorded by the seeder.','2026-08-28 10:13:00'),
(1397,390,112,NULL,'Draft','[DEMO-SEED C041 SH-1] Demo status transition recorded by the seeder.','2026-08-15 10:13:00'),
(1398,391,118,NULL,'Draft','[DEMO-SEED C042 SH-1] Demo status transition recorded by the seeder.','2026-08-02 10:13:00'),
(1399,392,117,NULL,'Draft','[DEMO-SEED C043 SH-1] Demo status transition recorded by the seeder.','2026-07-20 10:13:00'),
(1400,393,111,NULL,'Draft','[DEMO-SEED C044 SH-1] Demo status transition recorded by the seeder.','2026-07-07 10:13:00'),
(1401,394,116,NULL,'Draft','[DEMO-SEED C045 SH-1] Demo status transition recorded by the seeder.','2026-12-06 10:13:00'),
(1402,394,116,'Draft','PendingReview','[DEMO-SEED C045 SH-2] Demo status transition recorded by the seeder.','2026-12-09 11:26:00'),
(1403,395,120,NULL,'Draft','[DEMO-SEED C046 SH-1] Demo status transition recorded by the seeder.','2026-12-05 10:13:00'),
(1404,395,120,'Draft','PendingReview','[DEMO-SEED C046 SH-2] Demo status transition recorded by the seeder.','2026-12-08 11:26:00'),
(1405,396,116,NULL,'Draft','[DEMO-SEED C047 SH-1] Demo status transition recorded by the seeder.','2026-12-04 10:13:00'),
(1406,396,116,'Draft','PendingReview','[DEMO-SEED C047 SH-2] Demo status transition recorded by the seeder.','2026-12-07 11:26:00'),
(1407,397,117,NULL,'Draft','[DEMO-SEED C048 SH-1] Demo status transition recorded by the seeder.','2026-11-30 10:13:00'),
(1408,397,117,'Draft','PendingReview','[DEMO-SEED C048 SH-2] Demo status transition recorded by the seeder.','2026-12-03 11:26:00'),
(1409,397,117,'PendingReview','PendingApproval','[DEMO-SEED C048 SH-3] Demo status transition recorded by the seeder.','2026-12-06 12:39:00'),
(1410,398,112,NULL,'Draft','[DEMO-SEED C049 SH-1] Demo status transition recorded by the seeder.','2026-11-29 10:13:00'),
(1411,398,112,'Draft','PendingReview','[DEMO-SEED C049 SH-2] Demo status transition recorded by the seeder.','2026-12-02 11:26:00'),
(1412,398,112,'PendingReview','PendingApproval','[DEMO-SEED C049 SH-3] Demo status transition recorded by the seeder.','2026-12-05 12:39:00'),
(1413,399,113,NULL,'Draft','[DEMO-SEED C050 SH-1] Demo status transition recorded by the seeder.','2026-11-28 10:13:00'),
(1414,399,113,'Draft','PendingReview','[DEMO-SEED C050 SH-2] Demo status transition recorded by the seeder.','2026-12-01 11:26:00'),
(1415,399,113,'PendingReview','PendingApproval','[DEMO-SEED C050 SH-3] Demo status transition recorded by the seeder.','2026-12-04 12:39:00'),
(1416,400,120,NULL,'Draft','[DEMO-SEED C051 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(1417,400,120,'Draft','PendingReview','[DEMO-SEED C051 SH-2] Demo status transition recorded by the seeder.','2026-11-30 11:26:00'),
(1418,400,120,'PendingReview','PendingApproval','[DEMO-SEED C051 SH-3] Demo status transition recorded by the seeder.','2026-12-03 12:39:00'),
(1419,401,115,NULL,'Draft','[DEMO-SEED C052 SH-1] Demo status transition recorded by the seeder.','2026-11-26 10:13:00'),
(1420,401,115,'Draft','PendingReview','[DEMO-SEED C052 SH-2] Demo status transition recorded by the seeder.','2026-11-29 11:26:00'),
(1421,401,115,'PendingReview','PendingApproval','[DEMO-SEED C052 SH-3] Demo status transition recorded by the seeder.','2026-12-02 12:39:00'),
(1422,402,116,NULL,'Draft','[DEMO-SEED C053 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(1423,402,116,'Draft','PendingReview','[DEMO-SEED C053 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(1424,402,116,'PendingReview','PendingApproval','[DEMO-SEED C053 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(1425,403,113,NULL,'Draft','[DEMO-SEED C054 SH-1] Demo status transition recorded by the seeder.','2026-11-24 10:13:00'),
(1426,403,113,'Draft','PendingReview','[DEMO-SEED C054 SH-2] Demo status transition recorded by the seeder.','2026-11-27 11:26:00'),
(1427,403,113,'PendingReview','PendingApproval','[DEMO-SEED C054 SH-3] Demo status transition recorded by the seeder.','2026-11-30 12:39:00'),
(1428,404,114,NULL,'Draft','[DEMO-SEED C055 SH-1] Demo status transition recorded by the seeder.','2026-11-23 10:13:00'),
(1429,404,114,'Draft','PendingReview','[DEMO-SEED C055 SH-2] Demo status transition recorded by the seeder.','2026-11-26 11:26:00'),
(1430,404,114,'PendingReview','PendingApproval','[DEMO-SEED C055 SH-3] Demo status transition recorded by the seeder.','2026-11-29 12:39:00'),
(1431,405,120,NULL,'Draft','[DEMO-SEED C056 SH-1] Demo status transition recorded by the seeder.','2026-11-22 10:13:00'),
(1432,405,120,'Draft','PendingReview','[DEMO-SEED C056 SH-2] Demo status transition recorded by the seeder.','2026-11-25 11:26:00'),
(1433,405,120,'PendingReview','PendingApproval','[DEMO-SEED C056 SH-3] Demo status transition recorded by the seeder.','2026-11-28 12:39:00'),
(1434,406,116,NULL,'Draft','[DEMO-SEED C057 SH-1] Demo status transition recorded by the seeder.','2026-11-21 10:13:00'),
(1435,406,116,'Draft','PendingReview','[DEMO-SEED C057 SH-2] Demo status transition recorded by the seeder.','2026-11-24 11:26:00'),
(1436,406,116,'PendingReview','PendingApproval','[DEMO-SEED C057 SH-3] Demo status transition recorded by the seeder.','2026-11-27 12:39:00'),
(1437,406,116,'PendingApproval','RevisionRequested','[DEMO-SEED C057 SH-4] Demo status transition recorded by the seeder.','2026-11-30 13:52:00'),
(1438,407,115,NULL,'Draft','[DEMO-SEED C058 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(1439,407,115,'Draft','PendingReview','[DEMO-SEED C058 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(1440,407,115,'PendingReview','PendingApproval','[DEMO-SEED C058 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(1441,407,115,'PendingApproval','RevisionRequested','[DEMO-SEED C058 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(1442,408,114,NULL,'Draft','[DEMO-SEED C059 SH-1] Demo status transition recorded by the seeder.','2026-11-19 10:13:00'),
(1443,408,114,'Draft','PendingReview','[DEMO-SEED C059 SH-2] Demo status transition recorded by the seeder.','2026-11-22 11:26:00'),
(1444,408,114,'PendingReview','PendingApproval','[DEMO-SEED C059 SH-3] Demo status transition recorded by the seeder.','2026-11-25 12:39:00'),
(1445,408,114,'PendingApproval','RevisionRequested','[DEMO-SEED C059 SH-4] Demo status transition recorded by the seeder.','2026-11-28 13:52:00'),
(1446,409,111,NULL,'Draft','[DEMO-SEED C060 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(1447,409,111,'Draft','PendingReview','[DEMO-SEED C060 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(1448,409,111,'PendingReview','PendingApproval','[DEMO-SEED C060 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(1449,409,111,'PendingApproval','RevisionRequested','[DEMO-SEED C060 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(1450,410,120,NULL,'Draft','[DEMO-SEED C061 SH-1] Demo status transition recorded by the seeder.','2026-11-17 10:13:00'),
(1451,410,120,'Draft','PendingReview','[DEMO-SEED C061 SH-2] Demo status transition recorded by the seeder.','2026-11-20 11:26:00'),
(1452,410,120,'PendingReview','PendingApproval','[DEMO-SEED C061 SH-3] Demo status transition recorded by the seeder.','2026-11-23 12:39:00'),
(1453,410,120,'PendingApproval','RevisionRequested','[DEMO-SEED C061 SH-4] Demo status transition recorded by the seeder.','2026-11-26 13:52:00'),
(1454,411,119,NULL,'Draft','[DEMO-SEED C062 SH-1] Demo status transition recorded by the seeder.','2026-11-16 10:13:00'),
(1455,411,119,'Draft','PendingReview','[DEMO-SEED C062 SH-2] Demo status transition recorded by the seeder.','2026-11-19 11:26:00'),
(1456,411,119,'PendingReview','PendingApproval','[DEMO-SEED C062 SH-3] Demo status transition recorded by the seeder.','2026-11-22 12:39:00'),
(1457,411,119,'PendingApproval','RevisionRequested','[DEMO-SEED C062 SH-4] Demo status transition recorded by the seeder.','2026-11-25 13:52:00'),
(1458,412,116,NULL,'Draft','[DEMO-SEED C063 SH-1] Demo status transition recorded by the seeder.','2025-11-02 10:13:00'),
(1459,412,116,'Draft','PendingReview','[DEMO-SEED C063 SH-2] Demo status transition recorded by the seeder.','2025-11-05 11:26:00'),
(1460,412,116,'PendingReview','PendingApproval','[DEMO-SEED C063 SH-3] Demo status transition recorded by the seeder.','2025-11-08 12:39:00'),
(1461,412,107,'PendingApproval','Approved','[DEMO-SEED C063 SH-4] Demo status transition recorded by the seeder.','2025-11-11 13:52:00'),
(1462,413,115,NULL,'Draft','[DEMO-SEED C064 SH-1] Demo status transition recorded by the seeder.','2025-10-20 10:13:00'),
(1463,413,115,'Draft','PendingReview','[DEMO-SEED C064 SH-2] Demo status transition recorded by the seeder.','2025-10-23 11:26:00'),
(1464,413,115,'PendingReview','PendingApproval','[DEMO-SEED C064 SH-3] Demo status transition recorded by the seeder.','2025-10-26 12:39:00'),
(1465,413,107,'PendingApproval','Approved','[DEMO-SEED C064 SH-4] Demo status transition recorded by the seeder.','2025-10-29 13:52:00'),
(1466,414,112,NULL,'Draft','[DEMO-SEED C065 SH-1] Demo status transition recorded by the seeder.','2026-12-01 10:13:00'),
(1467,414,112,'Draft','PendingReview','[DEMO-SEED C065 SH-2] Demo status transition recorded by the seeder.','2026-12-04 11:26:00'),
(1468,414,112,'PendingReview','PendingApproval','[DEMO-SEED C065 SH-3] Demo status transition recorded by the seeder.','2026-12-07 12:39:00'),
(1469,414,107,'PendingApproval','Approved','[DEMO-SEED C065 SH-4] Demo status transition recorded by the seeder.','2026-12-10 13:52:00'),
(1470,415,118,NULL,'Draft','[DEMO-SEED C066 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(1471,415,118,'Draft','PendingReview','[DEMO-SEED C066 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(1472,415,118,'PendingReview','PendingApproval','[DEMO-SEED C066 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(1473,415,107,'PendingApproval','Approved','[DEMO-SEED C066 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(1474,416,119,NULL,'Draft','[DEMO-SEED C067 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(1475,416,119,'Draft','PendingReview','[DEMO-SEED C067 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(1476,416,119,'PendingReview','PendingApproval','[DEMO-SEED C067 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(1477,416,107,'PendingApproval','Approved','[DEMO-SEED C067 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(1478,416,107,'Approved','Active','[DEMO-SEED C067 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(1479,417,111,NULL,'Draft','[DEMO-SEED C068 SH-1] Demo status transition recorded by the seeder.','2026-10-23 10:13:00'),
(1480,417,111,'Draft','PendingReview','[DEMO-SEED C068 SH-2] Demo status transition recorded by the seeder.','2026-10-26 11:26:00'),
(1481,417,111,'PendingReview','PendingApproval','[DEMO-SEED C068 SH-3] Demo status transition recorded by the seeder.','2026-10-29 12:39:00'),
(1482,417,107,'PendingApproval','Approved','[DEMO-SEED C068 SH-4] Demo status transition recorded by the seeder.','2026-11-01 13:52:00'),
(1483,417,107,'Approved','Active','[DEMO-SEED C068 SH-5] Demo status transition recorded by the seeder.','2026-11-04 14:05:00'),
(1484,418,116,NULL,'Draft','[DEMO-SEED C069 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(1485,418,116,'Draft','PendingReview','[DEMO-SEED C069 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(1486,418,116,'PendingReview','PendingApproval','[DEMO-SEED C069 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(1487,418,107,'PendingApproval','Approved','[DEMO-SEED C069 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(1488,418,107,'Approved','Active','[DEMO-SEED C069 SH-5] Demo status transition recorded by the seeder.','2026-10-22 14:05:00'),
(1489,419,113,NULL,'Draft','[DEMO-SEED C070 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1490,419,113,'Draft','PendingReview','[DEMO-SEED C070 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1491,419,113,'PendingReview','PendingApproval','[DEMO-SEED C070 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1492,419,107,'PendingApproval','Approved','[DEMO-SEED C070 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1493,419,107,'Approved','Active','[DEMO-SEED C070 SH-5] Demo status transition recorded by the seeder.','2026-10-09 14:05:00'),
(1494,420,118,NULL,'Draft','[DEMO-SEED C071 SH-1] Demo status transition recorded by the seeder.','2026-09-14 10:13:00'),
(1495,420,118,'Draft','PendingReview','[DEMO-SEED C071 SH-2] Demo status transition recorded by the seeder.','2026-09-17 11:26:00'),
(1496,420,118,'PendingReview','PendingApproval','[DEMO-SEED C071 SH-3] Demo status transition recorded by the seeder.','2026-09-20 12:39:00'),
(1497,420,107,'PendingApproval','Approved','[DEMO-SEED C071 SH-4] Demo status transition recorded by the seeder.','2026-09-23 13:52:00'),
(1498,420,107,'Approved','Active','[DEMO-SEED C071 SH-5] Demo status transition recorded by the seeder.','2026-09-26 14:05:00'),
(1499,421,119,NULL,'Draft','[DEMO-SEED C072 SH-1] Demo status transition recorded by the seeder.','2026-09-01 10:13:00'),
(1500,421,119,'Draft','PendingReview','[DEMO-SEED C072 SH-2] Demo status transition recorded by the seeder.','2026-09-04 11:26:00'),
(1501,421,119,'PendingReview','PendingApproval','[DEMO-SEED C072 SH-3] Demo status transition recorded by the seeder.','2026-09-07 12:39:00'),
(1502,421,107,'PendingApproval','Approved','[DEMO-SEED C072 SH-4] Demo status transition recorded by the seeder.','2026-09-10 13:52:00'),
(1503,421,107,'Approved','Active','[DEMO-SEED C072 SH-5] Demo status transition recorded by the seeder.','2026-09-13 14:05:00'),
(1504,422,112,NULL,'Draft','[DEMO-SEED C073 SH-1] Demo status transition recorded by the seeder.','2026-08-19 10:13:00'),
(1505,422,112,'Draft','PendingReview','[DEMO-SEED C073 SH-2] Demo status transition recorded by the seeder.','2026-08-22 11:26:00'),
(1506,422,112,'PendingReview','PendingApproval','[DEMO-SEED C073 SH-3] Demo status transition recorded by the seeder.','2026-08-25 12:39:00'),
(1507,422,107,'PendingApproval','Approved','[DEMO-SEED C073 SH-4] Demo status transition recorded by the seeder.','2026-08-28 13:52:00'),
(1508,422,107,'Approved','Active','[DEMO-SEED C073 SH-5] Demo status transition recorded by the seeder.','2026-08-31 14:05:00'),
(1509,423,115,NULL,'Draft','[DEMO-SEED C074 SH-1] Demo status transition recorded by the seeder.','2026-08-06 10:13:00'),
(1510,423,115,'Draft','PendingReview','[DEMO-SEED C074 SH-2] Demo status transition recorded by the seeder.','2026-08-09 11:26:00'),
(1511,423,115,'PendingReview','PendingApproval','[DEMO-SEED C074 SH-3] Demo status transition recorded by the seeder.','2026-08-12 12:39:00'),
(1512,423,107,'PendingApproval','Approved','[DEMO-SEED C074 SH-4] Demo status transition recorded by the seeder.','2026-08-15 13:52:00'),
(1513,423,107,'Approved','Active','[DEMO-SEED C074 SH-5] Demo status transition recorded by the seeder.','2026-08-18 14:05:00'),
(1514,424,114,NULL,'Draft','[DEMO-SEED C075 SH-1] Demo status transition recorded by the seeder.','2026-07-24 10:13:00'),
(1515,424,114,'Draft','PendingReview','[DEMO-SEED C075 SH-2] Demo status transition recorded by the seeder.','2026-07-27 11:26:00'),
(1516,424,114,'PendingReview','PendingApproval','[DEMO-SEED C075 SH-3] Demo status transition recorded by the seeder.','2026-07-30 12:39:00'),
(1517,424,107,'PendingApproval','Approved','[DEMO-SEED C075 SH-4] Demo status transition recorded by the seeder.','2026-08-02 13:52:00'),
(1518,424,107,'Approved','Active','[DEMO-SEED C075 SH-5] Demo status transition recorded by the seeder.','2026-08-05 14:05:00'),
(1519,425,118,NULL,'Draft','[DEMO-SEED C076 SH-1] Demo status transition recorded by the seeder.','2026-07-11 10:13:00'),
(1520,425,118,'Draft','PendingReview','[DEMO-SEED C076 SH-2] Demo status transition recorded by the seeder.','2026-07-14 11:26:00'),
(1521,425,118,'PendingReview','PendingApproval','[DEMO-SEED C076 SH-3] Demo status transition recorded by the seeder.','2026-07-17 12:39:00'),
(1522,425,107,'PendingApproval','Approved','[DEMO-SEED C076 SH-4] Demo status transition recorded by the seeder.','2026-07-20 13:52:00'),
(1523,425,107,'Approved','Active','[DEMO-SEED C076 SH-5] Demo status transition recorded by the seeder.','2026-07-23 14:05:00'),
(1524,426,117,NULL,'Draft','[DEMO-SEED C077 SH-1] Demo status transition recorded by the seeder.','2025-04-28 10:13:00'),
(1525,426,117,'Draft','PendingReview','[DEMO-SEED C077 SH-2] Demo status transition recorded by the seeder.','2025-05-01 11:26:00'),
(1526,426,117,'PendingReview','PendingApproval','[DEMO-SEED C077 SH-3] Demo status transition recorded by the seeder.','2025-05-04 12:39:00'),
(1527,426,107,'PendingApproval','Approved','[DEMO-SEED C077 SH-4] Demo status transition recorded by the seeder.','2025-05-07 13:52:00'),
(1528,426,107,'Approved','Active','[DEMO-SEED C077 SH-5] Demo status transition recorded by the seeder.','2025-05-10 14:05:00'),
(1529,426,107,'Active','Closed','[DEMO-SEED C077 SH-6] Demo status transition recorded by the seeder.','2025-05-13 15:18:00'),
(1530,427,113,NULL,'Draft','[DEMO-SEED C078 SH-1] Demo status transition recorded by the seeder.','2025-04-27 10:13:00'),
(1531,427,113,'Draft','PendingReview','[DEMO-SEED C078 SH-2] Demo status transition recorded by the seeder.','2025-04-30 11:26:00'),
(1532,427,113,'PendingReview','PendingApproval','[DEMO-SEED C078 SH-3] Demo status transition recorded by the seeder.','2025-05-03 12:39:00'),
(1533,427,107,'PendingApproval','Approved','[DEMO-SEED C078 SH-4] Demo status transition recorded by the seeder.','2025-05-06 13:52:00'),
(1534,427,107,'Approved','Active','[DEMO-SEED C078 SH-5] Demo status transition recorded by the seeder.','2025-05-09 14:05:00'),
(1535,427,107,'Active','Closed','[DEMO-SEED C078 SH-6] Demo status transition recorded by the seeder.','2025-05-12 15:18:00'),
(1536,361,107,'Active','Signed','[DEMO-SEED C012 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-11-03 14:30:00'),
(1537,362,107,'Active','Signed','[DEMO-SEED C013 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-10-07 14:30:00'),
(1538,363,107,'Active','Signed','[DEMO-SEED C014 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-09-10 14:30:00'),
(1539,364,107,'Active','Signed','[DEMO-SEED C015 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-08-14 14:30:00'),
(1540,365,107,'Active','Signed','[DEMO-SEED C016 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-27 14:30:00'),
(1541,366,107,'Active','Signed','[DEMO-SEED C017 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-09 14:30:00'),
(1542,367,107,'Active','Signed','[DEMO-SEED C018 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-30 14:30:00'),
(1543,368,107,'Active','Signed','[DEMO-SEED C019 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-21 14:30:00');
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

-- Dump completed on 2026-12-11 21:38:08

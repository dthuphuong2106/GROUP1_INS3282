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
(18,3,'phuong.tran@binhduong-packaging.example','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Active','en','2026-01-15 10:00:00','2024-01-11 10:00:00'),
(129,1,'dm.adm01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:38:55','2026-04-10 09:00:00'),
(130,1,'dm.mgr01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:38:56','2026-03-23 09:00:00'),
(131,2,'dm.leg01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:38:57','2026-04-01 09:00:00'),
(132,2,'dm.leg02@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-16 09:00:00'),
(133,2,'dm.prc01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:38:58','2026-03-08 09:00:00'),
(134,2,'dm.prc02@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-28 09:00:00'),
(135,2,'dm.con01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:38:59','2026-03-25 09:00:00'),
(136,2,'dm.con02@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-21 09:00:00'),
(137,2,'dm.log01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:39:00','2026-03-02 09:00:00'),
(138,2,'dm.log02@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-03-24 09:00:00'),
(139,2,'dm.fin01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(140,2,'dm.mkt01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-25 09:00:00'),
(141,2,'dm.qa01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-04-22 09:00:00'),
(142,2,'dm.it01@demo.vinamilk.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(143,3,'partner01@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:39:01','2026-02-14 09:00:00'),
(144,3,'partner02@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-19 09:00:00'),
(145,3,'partner03@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-02-24 09:00:00'),
(146,3,'partner04@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-03-01 09:00:00'),
(147,3,'partner05@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-03-06 09:00:00'),
(148,3,'partner06@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-03-11 09:00:00'),
(149,3,'partner07@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-10 08:45:00','2026-03-16 09:00:00'),
(150,3,'partner08@demo.partner.example','$2y$12$Z8cCiiPjwQ.C4YjiXJ3s3O.NlHq3PgtESiHTSlXbQynOv9ZjorSMa','Active','en','2026-12-11 21:39:02','2026-03-21 09:00:00');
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
(15,37,12,1,1,NULL,'Approved','Approved first (scenario G)','2026-12-11 18:35:23','2026-12-11 18:35:28',NULL,NULL),
(483,472,225,130,1,NULL,'Pending','[DEMO-SEED C045 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-06 09:30:00',NULL,NULL,NULL),
(484,473,226,130,1,NULL,'Pending','[DEMO-SEED C046 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-05 09:30:00',NULL,NULL,NULL),
(485,474,227,130,1,NULL,'Pending','[DEMO-SEED C047 AP-1] Awaiting manager approval (opened together with the legal review).','2026-12-04 09:30:00',NULL,NULL,NULL),
(486,475,228,130,1,NULL,'Approved','[DEMO-SEED C048 AP-1] Budget owner approved the demonstration request.','2026-12-05 09:00:00','2026-12-06 10:00:00',NULL,NULL),
(487,475,228,129,2,NULL,'Approved','[DEMO-SEED C048 AP-2] Department director approved the demonstration request.','2026-12-07 09:00:00','2026-12-08 10:00:00',NULL,NULL),
(488,475,228,129,3,NULL,'Pending','[DEMO-SEED C048 AP-3] Awaiting final manager approval.','2026-12-09 09:00:00',NULL,NULL,NULL),
(489,476,229,130,1,NULL,'Approved','[DEMO-SEED C049 AP-1] Budget owner approved the demonstration request.','2026-12-04 09:00:00','2026-12-05 10:00:00',NULL,NULL),
(490,476,229,129,2,NULL,'Approved','[DEMO-SEED C049 AP-2] Department director approved the demonstration request.','2026-12-06 09:00:00','2026-12-07 10:00:00',NULL,NULL),
(491,476,229,129,3,NULL,'Pending','[DEMO-SEED C049 AP-3] Awaiting final manager approval.','2026-12-08 09:00:00',NULL,NULL,NULL),
(492,477,230,130,1,NULL,'Approved','[DEMO-SEED C050 AP-1] Budget owner approved the demonstration request.','2026-12-03 09:00:00','2026-12-04 10:00:00',NULL,NULL),
(493,477,230,129,2,NULL,'Approved','[DEMO-SEED C050 AP-2] Department director approved the demonstration request.','2026-12-05 09:00:00','2026-12-06 10:00:00',NULL,NULL),
(494,477,230,129,3,NULL,'Pending','[DEMO-SEED C050 AP-3] Awaiting final manager approval.','2026-12-07 09:00:00',NULL,NULL,NULL),
(495,478,231,130,1,NULL,'Approved','[DEMO-SEED C051 AP-1] Budget owner approved the demonstration request.','2026-12-02 09:00:00','2026-12-03 10:00:00',NULL,NULL),
(496,478,231,129,2,NULL,'Approved','[DEMO-SEED C051 AP-2] Department director approved the demonstration request.','2026-12-04 09:00:00','2026-12-05 10:00:00',NULL,NULL),
(497,478,231,129,3,NULL,'Pending','[DEMO-SEED C051 AP-3] Awaiting final manager approval.','2026-12-06 09:00:00',NULL,NULL,NULL),
(498,479,232,130,1,NULL,'Approved','[DEMO-SEED C052 AP-1] Budget owner approved the demonstration request.','2026-12-01 09:00:00','2026-12-02 10:00:00',NULL,NULL),
(499,479,232,129,2,NULL,'Approved','[DEMO-SEED C052 AP-2] Department director approved the demonstration request.','2026-12-03 09:00:00','2026-12-04 10:00:00',NULL,NULL),
(500,479,232,129,3,NULL,'Pending','[DEMO-SEED C052 AP-3] Awaiting final manager approval.','2026-12-05 09:00:00',NULL,NULL,NULL),
(501,480,233,130,1,NULL,'Approved','[DEMO-SEED C053 AP-1] Budget owner approved the demonstration request.','2026-11-30 09:00:00','2026-12-01 10:00:00',NULL,NULL),
(502,480,233,129,2,NULL,'Approved','[DEMO-SEED C053 AP-2] Department director approved the demonstration request.','2026-12-02 09:00:00','2026-12-03 10:00:00',NULL,NULL),
(503,480,233,129,3,NULL,'Pending','[DEMO-SEED C053 AP-3] Awaiting final manager approval.','2026-12-04 09:00:00',NULL,NULL,NULL),
(504,481,234,130,1,NULL,'Approved','[DEMO-SEED C054 AP-1] Budget owner approved the demonstration request.','2026-11-29 09:00:00','2026-11-30 10:00:00',NULL,NULL),
(505,481,234,129,2,NULL,'Approved','[DEMO-SEED C054 AP-2] Department director approved the demonstration request.','2026-12-01 09:00:00','2026-12-02 10:00:00',NULL,NULL),
(506,481,234,129,3,NULL,'Pending','[DEMO-SEED C054 AP-3] Awaiting final manager approval.','2026-12-03 09:00:00',NULL,NULL,NULL),
(507,482,235,130,1,NULL,'Approved','[DEMO-SEED C055 AP-1] Budget owner approved the demonstration request.','2026-11-28 09:00:00','2026-11-29 10:00:00',NULL,NULL),
(508,482,235,129,2,NULL,'Approved','[DEMO-SEED C055 AP-2] Department director approved the demonstration request.','2026-11-30 09:00:00','2026-12-01 10:00:00',NULL,NULL),
(509,482,235,129,3,NULL,'Pending','[DEMO-SEED C055 AP-3] Awaiting final manager approval.','2026-12-02 09:00:00',NULL,NULL,NULL),
(510,483,236,130,1,NULL,'Approved','[DEMO-SEED C056 AP-1] Budget owner approved the demonstration request.','2026-11-27 09:00:00','2026-11-28 10:00:00',NULL,NULL),
(511,483,236,129,2,NULL,'Approved','[DEMO-SEED C056 AP-2] Department director approved the demonstration request.','2026-11-29 09:00:00','2026-11-30 10:00:00',NULL,NULL),
(512,483,236,129,3,NULL,'Pending','[DEMO-SEED C056 AP-3] Awaiting final manager approval.','2026-12-01 09:00:00',NULL,NULL,NULL),
(513,484,237,130,1,NULL,'Approved','[DEMO-SEED C057 AP-1] Preliminary manager approval recorded.','2026-11-26 09:00:00','2026-11-27 10:00:00',NULL,NULL),
(514,484,237,129,2,NULL,'Rejected','[DEMO-SEED C057 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-28 09:00:00','2026-11-29 10:00:00',NULL,NULL),
(515,485,238,130,1,NULL,'Approved','[DEMO-SEED C058 AP-1] Preliminary manager approval recorded.','2026-11-25 09:00:00','2026-11-26 10:00:00',NULL,NULL),
(516,485,238,129,2,NULL,'Rejected','[DEMO-SEED C058 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-27 09:00:00','2026-11-28 10:00:00',NULL,NULL),
(517,486,239,130,1,NULL,'Approved','[DEMO-SEED C059 AP-1] Preliminary manager approval recorded.','2026-11-24 09:00:00','2026-11-25 10:00:00',NULL,NULL),
(518,486,239,129,2,NULL,'Rejected','[DEMO-SEED C059 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-26 09:00:00','2026-11-27 10:00:00',NULL,NULL),
(519,487,240,130,1,NULL,'Approved','[DEMO-SEED C060 AP-1] Preliminary manager approval recorded.','2026-11-23 09:00:00','2026-11-24 10:00:00',NULL,NULL),
(520,487,240,129,2,NULL,'Rejected','[DEMO-SEED C060 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-25 09:00:00','2026-11-26 10:00:00',NULL,NULL),
(521,488,241,130,1,NULL,'Approved','[DEMO-SEED C061 AP-1] Preliminary manager approval recorded.','2026-11-22 09:00:00','2026-11-23 10:00:00',NULL,NULL),
(522,488,241,129,2,NULL,'Rejected','[DEMO-SEED C061 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-24 09:00:00','2026-11-25 10:00:00',NULL,NULL),
(523,489,242,130,1,NULL,'Approved','[DEMO-SEED C062 AP-1] Preliminary manager approval recorded.','2026-11-21 09:00:00','2026-11-22 10:00:00',NULL,NULL),
(524,489,242,129,2,NULL,'Rejected','[DEMO-SEED C062 AP-2] Final approval withheld pending the revision requested by Legal.','2026-11-23 09:00:00','2026-11-24 10:00:00',NULL,NULL),
(525,434,243,129,1,NULL,'Approved','[DEMO-SEED C007 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-21 11:00:00','2026-10-22 15:00:00',NULL,NULL),
(526,434,243,130,2,NULL,'Approved','[DEMO-SEED C007 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-23 11:00:00','2026-10-24 15:00:00',NULL,NULL),
(527,434,243,129,3,NULL,'Approved','[DEMO-SEED C007 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-25 11:00:00','2026-10-26 15:00:00',NULL,NULL),
(528,434,243,130,4,NULL,'Approved','[DEMO-SEED C007 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-27 11:00:00','2026-10-28 15:00:00',NULL,NULL),
(529,435,244,129,1,NULL,'Approved','[DEMO-SEED C008 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-16 11:00:00','2026-10-17 15:00:00',NULL,NULL),
(530,435,244,130,2,NULL,'Approved','[DEMO-SEED C008 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-18 11:00:00','2026-10-19 15:00:00',NULL,NULL),
(531,435,244,129,3,NULL,'Approved','[DEMO-SEED C008 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-20 11:00:00','2026-10-21 15:00:00',NULL,NULL),
(532,435,244,130,4,NULL,'Approved','[DEMO-SEED C008 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-22 11:00:00','2026-10-23 15:00:00',NULL,NULL),
(533,436,245,129,1,NULL,'Approved','[DEMO-SEED C009 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-11 11:00:00','2026-10-12 15:00:00',NULL,NULL),
(534,436,245,130,2,NULL,'Approved','[DEMO-SEED C009 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-13 11:00:00','2026-10-14 15:00:00',NULL,NULL),
(535,436,245,129,3,NULL,'Approved','[DEMO-SEED C009 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-15 11:00:00','2026-10-16 15:00:00',NULL,NULL),
(536,436,245,130,4,NULL,'Approved','[DEMO-SEED C009 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-17 11:00:00','2026-10-18 15:00:00',NULL,NULL),
(537,437,246,129,1,NULL,'Approved','[DEMO-SEED C010 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-06 11:00:00','2026-10-07 15:00:00',NULL,NULL),
(538,437,246,130,2,NULL,'Approved','[DEMO-SEED C010 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-08 11:00:00','2026-10-09 15:00:00',NULL,NULL),
(539,437,246,129,3,NULL,'Approved','[DEMO-SEED C010 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-10 11:00:00','2026-10-11 15:00:00',NULL,NULL),
(540,437,246,130,4,NULL,'Approved','[DEMO-SEED C010 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-12 11:00:00','2026-10-13 15:00:00',NULL,NULL),
(541,438,247,129,1,NULL,'Approved','[DEMO-SEED C011 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-09-26 11:00:00','2026-09-27 15:00:00',NULL,NULL),
(542,438,247,130,2,NULL,'Approved','[DEMO-SEED C011 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-09-28 11:00:00','2026-09-29 15:00:00',NULL,NULL),
(543,438,247,129,3,NULL,'Approved','[DEMO-SEED C011 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-09-30 11:00:00','2026-10-01 15:00:00',NULL,NULL),
(544,438,247,130,4,NULL,'Approved','[DEMO-SEED C011 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-02 11:00:00','2026-10-03 15:00:00',NULL,NULL),
(545,447,248,129,1,NULL,'Approved','[DEMO-SEED C020 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(546,447,248,130,2,NULL,'Approved','[DEMO-SEED C020 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(547,447,248,129,3,NULL,'Approved','[DEMO-SEED C020 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(548,447,248,130,4,NULL,'Approved','[DEMO-SEED C020 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-09 11:00:00','2026-10-10 15:00:00',NULL,NULL),
(549,448,249,129,1,NULL,'Approved','[DEMO-SEED C021 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-01 11:00:00','2026-10-02 15:00:00',NULL,NULL),
(550,448,249,130,2,NULL,'Approved','[DEMO-SEED C021 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(551,448,249,129,3,NULL,'Approved','[DEMO-SEED C021 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(552,448,249,130,4,NULL,'Approved','[DEMO-SEED C021 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(553,428,250,129,1,NULL,'Approved','[DEMO-SEED C001 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-12-01 11:00:00','2026-12-02 15:00:00',NULL,NULL),
(554,428,250,130,2,NULL,'Approved','[DEMO-SEED C001 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-12-03 11:00:00','2026-12-04 15:00:00',NULL,NULL),
(555,428,250,129,3,NULL,'Approved','[DEMO-SEED C001 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-12-05 11:00:00','2026-12-06 15:00:00',NULL,NULL),
(556,428,250,130,4,NULL,'Approved','[DEMO-SEED C001 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-07 11:00:00','2026-12-08 15:00:00',NULL,NULL),
(557,429,251,129,1,NULL,'Approved','[DEMO-SEED C002 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-26 11:00:00','2026-11-27 15:00:00',NULL,NULL),
(558,429,251,130,2,NULL,'Approved','[DEMO-SEED C002 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-28 11:00:00','2026-11-29 15:00:00',NULL,NULL),
(559,429,251,129,3,NULL,'Approved','[DEMO-SEED C002 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-30 11:00:00','2026-12-01 15:00:00',NULL,NULL),
(560,429,251,130,4,NULL,'Approved','[DEMO-SEED C002 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-02 11:00:00','2026-12-03 15:00:00',NULL,NULL),
(561,430,252,129,1,NULL,'Approved','[DEMO-SEED C003 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-21 11:00:00','2026-11-22 15:00:00',NULL,NULL),
(562,430,252,130,2,NULL,'Approved','[DEMO-SEED C003 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-23 11:00:00','2026-11-24 15:00:00',NULL,NULL),
(563,430,252,129,3,NULL,'Approved','[DEMO-SEED C003 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-25 11:00:00','2026-11-26 15:00:00',NULL,NULL),
(564,430,252,130,4,NULL,'Approved','[DEMO-SEED C003 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-27 11:00:00','2026-11-28 15:00:00',NULL,NULL),
(565,431,253,129,1,NULL,'Approved','[DEMO-SEED C004 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-16 11:00:00','2026-11-17 15:00:00',NULL,NULL),
(566,431,253,130,2,NULL,'Approved','[DEMO-SEED C004 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-18 11:00:00','2026-11-19 15:00:00',NULL,NULL),
(567,431,253,129,3,NULL,'Approved','[DEMO-SEED C004 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-20 11:00:00','2026-11-21 15:00:00',NULL,NULL),
(568,431,253,130,4,NULL,'Approved','[DEMO-SEED C004 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-22 11:00:00','2026-11-23 15:00:00',NULL,NULL),
(569,432,254,129,1,NULL,'Approved','[DEMO-SEED C005 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-11 11:00:00','2026-11-12 15:00:00',NULL,NULL),
(570,432,254,130,2,NULL,'Approved','[DEMO-SEED C005 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-13 11:00:00','2026-11-14 15:00:00',NULL,NULL),
(571,432,254,129,3,NULL,'Approved','[DEMO-SEED C005 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-15 11:00:00','2026-11-16 15:00:00',NULL,NULL),
(572,432,254,130,4,NULL,'Approved','[DEMO-SEED C005 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-17 11:00:00','2026-11-18 15:00:00',NULL,NULL),
(573,433,255,129,1,NULL,'Approved','[DEMO-SEED C006 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-01 11:00:00','2026-11-02 15:00:00',NULL,NULL),
(574,433,255,130,2,NULL,'Approved','[DEMO-SEED C006 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-03 11:00:00','2026-11-04 15:00:00',NULL,NULL),
(575,433,255,129,3,NULL,'Approved','[DEMO-SEED C006 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-05 11:00:00','2026-11-06 15:00:00',NULL,NULL),
(576,433,255,130,4,NULL,'Approved','[DEMO-SEED C006 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-07 11:00:00','2026-11-08 15:00:00',NULL,NULL);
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
(222,2,'LOGIN','Account',2,'{\"role\":\"Staff\"}','::1','2026-12-11 20:36:52'),
(924,148,'PROPOSAL_DECISION','ContractProposal',223,'{\"seed_key\":\"AUD-P-5\",\"proposalCode\":\"CP-2026-007\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-13 15:20:00'),
(925,130,'APPROVAL_APPROVED','Contract',435,'{\"seed_key\":\"AUD-W-7\",\"contractCode\":\"VM-2026-024\",\"demo\":true}','127.0.0.1','2026-10-16 12:25:00'),
(926,129,'PROPOSAL_DECISION','ContractProposal',222,'{\"seed_key\":\"AUD-P-4\",\"proposalCode\":\"CP-2026-006\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-19 14:20:00'),
(927,131,'REVIEW_APPROVED','Contract',434,'{\"seed_key\":\"AUD-W-6\",\"contractCode\":\"VM-2026-023\",\"demo\":true}','127.0.0.1','2026-10-20 11:25:00'),
(928,134,'SUBMIT_REVIEW','Contract',433,'{\"seed_key\":\"AUD-C-5\",\"contractCode\":\"VM-2026-022\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-10-23 14:15:00'),
(929,146,'PROPOSAL_DECISION','ContractProposal',221,'{\"seed_key\":\"AUD-P-3\",\"proposalCode\":\"CP-2026-005\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-29 13:20:00'),
(930,130,'APPROVAL_APPROVED','Contract',433,'{\"seed_key\":\"AUD-W-5\",\"contractCode\":\"VM-2026-022\",\"demo\":true}','127.0.0.1','2026-10-30 16:25:00'),
(931,129,'APPROVE_COUNTERPARTY','Counterparty',184,'{\"seed_key\":\"AUD-CP-0\",\"code\":\"VNM-DM-001\",\"name\":\"Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-01 10:30:00'),
(932,133,'CREATE','Contract',432,'{\"seed_key\":\"AUD-C-4\",\"contractCode\":\"VM-2026-021\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-01 13:15:00'),
(933,129,'PROPOSAL_DECISION','ContractProposal',220,'{\"seed_key\":\"AUD-P-2\",\"proposalCode\":\"CP-2026-004\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-04 12:20:00'),
(934,129,'APPROVE_COUNTERPARTY','Counterparty',185,'{\"seed_key\":\"AUD-CP-1\",\"code\":\"VNM-DM-002\",\"name\":\"Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-05 10:30:00'),
(935,129,'APPROVE_COUNTERPARTY','Counterparty',186,'{\"seed_key\":\"AUD-CP-2\",\"code\":\"VNM-DM-003\",\"name\":\"Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)\",\"demo\":true}','127.0.0.1','2026-11-09 10:30:00'),
(936,136,'SUBMIT_REVIEW','Contract',431,'{\"seed_key\":\"AUD-C-3\",\"contractCode\":\"VM-2026-020\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-09 12:15:00'),
(937,144,'PROPOSAL_DECISION','ContractProposal',219,'{\"seed_key\":\"AUD-P-1\",\"proposalCode\":\"CP-2026-003\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-10 11:20:00'),
(938,133,'UPLOAD_VERSION','Document',840,'{\"seed_key\":\"AUD-D-0\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-11 14:10:00'),
(939,129,'APPROVE_COUNTERPARTY','Counterparty',187,'{\"seed_key\":\"AUD-CP-3\",\"code\":\"VNM-DM-004\",\"name\":\"Bao bì Sinh học Xanh Việt (Demo)\",\"demo\":true}','127.0.0.1','2026-11-13 10:30:00'),
(940,135,'CREATE','Contract',430,'{\"seed_key\":\"AUD-C-2\",\"contractCode\":\"VM-2026-019\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-13 11:15:00'),
(941,133,'UPLOAD_VERSION','Document',841,'{\"seed_key\":\"AUD-D-1\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-13 14:10:00'),
(942,131,'REVIEW_APPROVED','Contract',432,'{\"seed_key\":\"AUD-W-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-13 15:25:00'),
(943,133,'UPLOAD_VERSION','Document',842,'{\"seed_key\":\"AUD-D-2\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-15 14:10:00'),
(944,129,'PROPOSAL_DECISION','ContractProposal',218,'{\"seed_key\":\"AUD-P-0\",\"proposalCode\":\"CP-2026-002\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-16 10:20:00'),
(945,134,'SUBMIT_REVIEW','Contract',429,'{\"seed_key\":\"AUD-C-1\",\"contractCode\":\"VM-2026-018\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-17 10:15:00'),
(946,129,'APPROVE_COUNTERPARTY','Counterparty',188,'{\"seed_key\":\"AUD-CP-4\",\"code\":\"VNM-DM-005\",\"name\":\"Công ty TNHH Bao bì Giấy Tân Tiến (Demo)\",\"demo\":true}','127.0.0.1','2026-11-17 10:30:00'),
(947,134,'UPLOAD_VERSION','Document',843,'{\"seed_key\":\"AUD-D-3\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-17 14:10:00'),
(948,130,'APPROVAL_APPROVED','Contract',431,'{\"seed_key\":\"AUD-W-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-17 14:25:00'),
(949,134,'UPLOAD_VERSION','Document',844,'{\"seed_key\":\"AUD-D-4\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-19 14:10:00'),
(950,129,'SET_ACTIVE','Contract',432,'{\"seed_key\":\"AUD-A-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-20 09:45:00'),
(951,133,'CREATE','Contract',428,'{\"seed_key\":\"AUD-C-0\",\"contractCode\":\"VM-2026-017\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-21 09:15:00'),
(952,129,'APPROVE_COUNTERPARTY','Counterparty',189,'{\"seed_key\":\"AUD-CP-5\",\"code\":\"VNM-DM-006\",\"name\":\"Nhựa Kỹ thuật Sài Gòn Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 10:30:00'),
(953,131,'REVIEW_APPROVED','Contract',430,'{\"seed_key\":\"AUD-W-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-21 13:25:00'),
(954,134,'UPLOAD_VERSION','Document',845,'{\"seed_key\":\"AUD-D-5\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Appendix A – Commercial Terms\",\"demo\":true}','127.0.0.1','2026-11-21 14:10:00'),
(955,135,'UPLOAD_VERSION','Document',846,'{\"seed_key\":\"AUD-D-6\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-23 14:10:00'),
(956,129,'SET_ACTIVE','Contract',431,'{\"seed_key\":\"AUD-A-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-25 09:45:00'),
(957,130,'APPROVAL_APPROVED','Contract',429,'{\"seed_key\":\"AUD-W-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-11-25 12:25:00'),
(958,135,'UPLOAD_VERSION','Document',847,'{\"seed_key\":\"AUD-D-7\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Appendix A – Commercial Terms\",\"demo\":true}','127.0.0.1','2026-11-25 14:10:00'),
(959,131,'REVIEW_APPROVED','Contract',428,'{\"seed_key\":\"AUD-W-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-11-29 11:25:00'),
(960,129,'SET_ACTIVE','Contract',430,'{\"seed_key\":\"AUD-A-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-30 09:45:00'),
(961,129,'EXPIRY_ALERT','Contract',502,'{\"seed_key\":\"AUD-X-4\",\"contractCode\":\"VM-2026-091\",\"endDate\":\"2026-12-26\",\"demo\":true}','127.0.0.1','2026-12-05 08:05:00'),
(962,129,'SET_ACTIVE','Contract',429,'{\"seed_key\":\"AUD-A-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-12-05 09:45:00'),
(963,129,'EXPIRY_ALERT','Contract',499,'{\"seed_key\":\"AUD-X-3\",\"contractCode\":\"VM-2026-088\",\"endDate\":\"2026-12-23\",\"demo\":true}','127.0.0.1','2026-12-06 08:05:00'),
(964,129,'EXPIRY_ALERT','Contract',496,'{\"seed_key\":\"AUD-X-2\",\"contractCode\":\"VM-2026-085\",\"endDate\":\"2026-12-20\",\"demo\":true}','127.0.0.1','2026-12-07 08:05:00'),
(965,129,'EXPIRY_ALERT','Contract',444,'{\"seed_key\":\"AUD-X-1\",\"contractCode\":\"VM-2026-033\",\"endDate\":\"2026-12-25\",\"demo\":true}','127.0.0.1','2026-12-08 08:05:00'),
(966,129,'EXPIRY_ALERT','Contract',441,'{\"seed_key\":\"AUD-X-0\",\"contractCode\":\"VM-2026-030\",\"endDate\":\"2026-12-22\",\"demo\":true}','127.0.0.1','2026-12-09 08:05:00'),
(967,129,'SET_ACTIVE','Contract',428,'{\"seed_key\":\"AUD-A-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-12-10 09:45:00'),
(968,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',141,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-17 09:15:00'),
(969,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',141,'{\"requestCode\":\"DSR-2026-00001\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-18 10:20:00'),
(970,143,'SIGNING_SIMULATED','DigitalSigningRequest',141,'{\"requestCode\":\"DSR-2026-00001\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Phạm Đức Long\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"recordId\":91,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 14:30:00'),
(971,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',142,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-08 09:15:00'),
(972,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',142,'{\"requestCode\":\"DSR-2026-00002\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-11-09 10:20:00'),
(973,129,'SIGNING_SIMULATED','DigitalSigningRequest',142,'{\"requestCode\":\"DSR-2026-00002\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"recordId\":92,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-12 14:30:00'),
(974,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',143,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-30 09:15:00'),
(975,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',143,'{\"requestCode\":\"DSR-2026-00003\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-31 10:20:00'),
(976,130,'SIGNING_SIMULATED','DigitalSigningRequest',143,'{\"requestCode\":\"DSR-2026-00003\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d\",\"recordId\":93,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-03 14:30:00'),
(977,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',144,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-21 09:15:00'),
(978,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',144,'{\"requestCode\":\"DSR-2026-00004\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"demo\":true}','127.0.0.1','2026-10-22 10:20:00'),
(979,144,'SIGNING_SIMULATED','DigitalSigningRequest',144,'{\"requestCode\":\"DSR-2026-00004\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"recordId\":94,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-25 14:30:00'),
(980,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',145,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-12 09:15:00'),
(981,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',145,'{\"requestCode\":\"DSR-2026-00005\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-10-13 10:20:00'),
(982,129,'SIGNING_SIMULATED','DigitalSigningRequest',145,'{\"requestCode\":\"DSR-2026-00005\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"recordId\":95,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-16 14:30:00'),
(983,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',146,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-03 09:15:00'),
(984,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',146,'{\"requestCode\":\"DSR-2026-00006\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-04 10:20:00'),
(985,130,'SIGNING_SIMULATED','DigitalSigningRequest',146,'{\"requestCode\":\"DSR-2026-00006\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60\",\"recordId\":96,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-07 14:30:00'),
(986,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',147,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-24 09:15:00'),
(987,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',147,'{\"requestCode\":\"DSR-2026-00007\",\"signer\":\"Trần Văn Sơn\",\"demo\":true}','127.0.0.1','2026-09-25 10:20:00'),
(988,145,'SIGNING_SIMULATED','DigitalSigningRequest',147,'{\"requestCode\":\"DSR-2026-00007\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Văn Sơn\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"recordId\":97,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-28 14:30:00'),
(989,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',148,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-15 09:15:00'),
(990,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',148,'{\"requestCode\":\"DSR-2026-00008\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-09-16 10:20:00'),
(991,129,'SIGNING_SIMULATED','DigitalSigningRequest',148,'{\"requestCode\":\"DSR-2026-00008\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"recordId\":98,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-19 14:30:00'),
(992,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',149,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-06 09:15:00'),
(993,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',149,'{\"requestCode\":\"DSR-2026-00009\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-09-07 10:20:00'),
(994,130,'SIGNING_SIMULATED','DigitalSigningRequest',149,'{\"requestCode\":\"DSR-2026-00009\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd\",\"recordId\":99,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-10 14:30:00'),
(995,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',150,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-28 09:15:00'),
(996,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',150,'{\"requestCode\":\"DSR-2026-00010\",\"signer\":\"Lê Thị Mai Anh\",\"demo\":true}','127.0.0.1','2026-08-29 10:20:00'),
(997,146,'SIGNING_SIMULATED','DigitalSigningRequest',150,'{\"requestCode\":\"DSR-2026-00010\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Lê Thị Mai Anh\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"recordId\":100,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-01 14:30:00'),
(998,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',151,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-19 09:15:00'),
(999,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',151,'{\"requestCode\":\"DSR-2026-00011\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-08-20 10:20:00'),
(1000,129,'SIGNING_SIMULATED','DigitalSigningRequest',151,'{\"requestCode\":\"DSR-2026-00011\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"recordId\":101,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-23 14:30:00'),
(1001,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',152,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-10 09:15:00'),
(1002,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',152,'{\"requestCode\":\"DSR-2026-00012\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-08-11 10:20:00'),
(1003,130,'SIGNING_SIMULATED','DigitalSigningRequest',152,'{\"requestCode\":\"DSR-2026-00012\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940\",\"recordId\":102,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-14 14:30:00'),
(1004,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',153,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-01 09:15:00'),
(1005,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',153,'{\"requestCode\":\"DSR-2026-00013\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-08-02 10:20:00'),
(1006,147,'SIGNING_SIMULATED','DigitalSigningRequest',153,'{\"requestCode\":\"DSR-2026-00013\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Hoàng Minh Quân\",\"documentHash\":\"f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9\",\"recordId\":103,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-05 14:30:00'),
(1007,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',154,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-23 09:15:00'),
(1008,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',154,'{\"requestCode\":\"DSR-2026-00014\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-24 10:20:00'),
(1009,129,'SIGNING_SIMULATED','DigitalSigningRequest',154,'{\"requestCode\":\"DSR-2026-00014\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9\",\"recordId\":104,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-27 14:30:00'),
(1010,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',155,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-14 09:15:00'),
(1011,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',155,'{\"requestCode\":\"DSR-2026-00015\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-07-15 10:20:00'),
(1012,148,'SIGNING_SIMULATED','DigitalSigningRequest',155,'{\"requestCode\":\"DSR-2026-00015\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Vũ Thị Thanh Nga\",\"documentHash\":\"76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86\",\"recordId\":105,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-18 14:30:00'),
(1013,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',156,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-05 09:15:00'),
(1014,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',156,'{\"requestCode\":\"DSR-2026-00016\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-06 10:20:00'),
(1015,129,'SIGNING_SIMULATED','DigitalSigningRequest',156,'{\"requestCode\":\"DSR-2026-00016\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86\",\"recordId\":106,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-09 14:30:00'),
(1016,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',157,'{\"contractCode\":\"VM-2026-034\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"c18f8fe665bf9a37657bbcc5564951f9466208e0c237727956b5b1a5f30a43df\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-26 09:15:00'),
(1017,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',157,'{\"requestCode\":\"DSR-2026-00017\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-06-27 10:20:00'),
(1018,149,'SIGNING_SIMULATED','DigitalSigningRequest',157,'{\"requestCode\":\"DSR-2026-00017\",\"contractCode\":\"VM-2026-034\",\"signer\":\"Đinh Công Thành\",\"documentHash\":\"c18f8fe665bf9a37657bbcc5564951f9466208e0c237727956b5b1a5f30a43df\",\"recordId\":107,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-30 14:30:00'),
(1019,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',158,'{\"contractCode\":\"VM-2026-035\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"ed49a3e0f5797474d1653d271782a09c3a432a9a4e344bb3870d9344d149e344\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-17 09:15:00'),
(1020,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',158,'{\"requestCode\":\"DSR-2026-00018\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-06-18 10:20:00'),
(1021,150,'SIGNING_SIMULATED','DigitalSigningRequest',158,'{\"requestCode\":\"DSR-2026-00018\",\"contractCode\":\"VM-2026-035\",\"signer\":\"Ngô Thị Bích Ngọc\",\"documentHash\":\"ed49a3e0f5797474d1653d271782a09c3a432a9a4e344bb3870d9344d149e344\",\"recordId\":108,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-21 14:30:00'),
(1022,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',159,'{\"contractCode\":\"VM-2026-036\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"0b419151f84133018b52406b08c5428a0078a8beea92fb69a95cb9e8ec536f5a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(1023,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',160,'{\"contractCode\":\"VM-2026-037\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"6819868240f673460bae910fb36faeba5e25205b7a0aa669c3d2ec5d1a6a5bf4\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(1024,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',161,'{\"contractCode\":\"VM-2026-038\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"3564680c4261ad34d2c44fb0daaeb8e38b44f263155d10065e863e9c88d2daab\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-09 09:15:00'),
(1025,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',162,'{\"contractCode\":\"VM-2026-039\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"963c5dffd6807da870338537cbd7f7b6c4ff37138205175b0028c8d78982fce4\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-08 09:15:00'),
(1026,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',163,'{\"contractCode\":\"VM-2026-040\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"ad7f4b6d36faffaa2c81b7a8dd465aa821c46bcc262236dff9c58835da95bff2\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(1027,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',163,'{\"requestCode\":\"DSR-2026-00023\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(1028,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',164,'{\"contractCode\":\"VM-2026-041\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"57e21e85f014748c7f07c56d553b5653ad5e0b9a48d216154595706c0b121492\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-05 09:15:00'),
(1029,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',164,'{\"requestCode\":\"DSR-2026-00024\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-12-06 10:20:00'),
(1030,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',165,'{\"contractCode\":\"VM-2026-042\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"e6c4f31c6004fc7163fe908218fafed05d91fa02b53d841ab7ff7a80f4f48ff1\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(1031,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',165,'{\"requestCode\":\"DSR-2026-00025\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-12-08 10:20:00'),
(1032,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',166,'{\"contractCode\":\"VM-2026-043\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"decb36e59ef2f7f0d8f0a584c6cb0f86970abd6193bddd7d987f56800df1672d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(1033,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',166,'{\"requestCode\":\"DSR-2026-00026\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(1034,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',167,'{\"contractCode\":\"VM-2026-044\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"29d2a5bdfbbb64a5ddb513843fba5fb6c89976a750c4847e81ee90c3107cc1cb\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-14 09:15:00'),
(1035,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',167,'{\"requestCode\":\"DSR-2026-00027\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-15 10:20:00'),
(1036,143,'SIGNING_REJECTED','DigitalSigningRequest',167,'{\"requestCode\":\"DSR-2026-00027\",\"note\":\"Demo: the counterparty declined the simulated signing request.\",\"demo\":true}','127.0.0.1','2026-11-19 11:00:00'),
(1037,129,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',168,'{\"contractCode\":\"VM-2026-045\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0009\",\"documentHash\":\"05e46042692901d94905b067169eaf8c15b20f4564fd424b1be38d268b1916e8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-31 09:15:00'),
(1038,129,'SIGNING_REQUEST_SENT','DigitalSigningRequest',168,'{\"requestCode\":\"DSR-2026-00028\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-11-01 10:20:00'),
(1039,147,'SIGNING_FAILED','DigitalSigningRequest',168,'{\"requestCode\":\"DSR-2026-00028\",\"error\":\"This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.\",\"demo\":true}','127.0.0.1','2026-11-06 12:00:00'),
(1040,129,'SIGNING_COMPLETED','Contract',439,'{\"seed_key\":\"AUD-SIGN-C012\",\"demo\":true,\"contractCode\":\"VM-2026-028\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-11-03 14:30:00'),
(1041,129,'SIGNING_COMPLETED','Contract',440,'{\"seed_key\":\"AUD-SIGN-C013\",\"demo\":true,\"contractCode\":\"VM-2026-029\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-10-07 14:30:00'),
(1042,129,'SIGNING_COMPLETED','Contract',441,'{\"seed_key\":\"AUD-SIGN-C014\",\"demo\":true,\"contractCode\":\"VM-2026-030\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-09-10 14:30:00'),
(1043,129,'SIGNING_COMPLETED','Contract',442,'{\"seed_key\":\"AUD-SIGN-C015\",\"demo\":true,\"contractCode\":\"VM-2026-031\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-08-14 14:30:00'),
(1044,129,'SIGNING_COMPLETED','Contract',443,'{\"seed_key\":\"AUD-SIGN-C016\",\"demo\":true,\"contractCode\":\"VM-2026-032\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-27 14:30:00'),
(1045,129,'SIGNING_COMPLETED','Contract',444,'{\"seed_key\":\"AUD-SIGN-C017\",\"demo\":true,\"contractCode\":\"VM-2026-033\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-09 14:30:00'),
(1046,129,'SIGNING_COMPLETED','Contract',445,'{\"seed_key\":\"AUD-SIGN-C018\",\"demo\":true,\"contractCode\":\"VM-2026-034\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-30 14:30:00'),
(1047,129,'SIGNING_COMPLETED','Contract',446,'{\"seed_key\":\"AUD-SIGN-C019\",\"demo\":true,\"contractCode\":\"VM-2026-035\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-21 14:30:00'),
(1048,129,'DEMO_SEED_COMPLETED','DemoSeed',NULL,'{\"demo\":true,\"seed_version\":1,\"anchor\":\"2026-12-11\",\"core\":{\"documents\":161,\"versions\":164,\"reviews\":33,\"approvals\":94,\"history\":285,\"notifications\":77,\"audit\":44,\"backfilled_files\":16},\"signing\":{\"requests\":28,\"signed\":18,\"records\":18,\"rejected\":1,\"failed\":1,\"pending\":4,\"awaiting\":4,\"skipped\":0,\"errors\":[],\"finalised_contracts\":8},\"note\":\"All seeded records are fictional demonstration data.\"}','127.0.0.1','2026-12-11 21:38:30'),
(1049,129,'LOGIN','Account',129,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:38:55'),
(1050,130,'LOGIN','Account',130,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:38:56'),
(1051,131,'LOGIN','Account',131,'{\"role\":\"Staff\"}','::1','2026-12-11 21:38:57'),
(1052,133,'LOGIN','Account',133,'{\"role\":\"Staff\"}','::1','2026-12-11 21:38:58'),
(1053,135,'LOGIN','Account',135,'{\"role\":\"Staff\"}','::1','2026-12-11 21:38:59'),
(1054,137,'LOGIN','Account',137,'{\"role\":\"Staff\"}','::1','2026-12-11 21:39:00'),
(1055,143,'LOGIN','Account',143,'{\"role\":\"External\"}','::1','2026-12-11 21:39:01'),
(1056,150,'LOGIN','Account',150,'{\"role\":\"External\"}','::1','2026-12-11 21:39:02'),
(1057,129,'DOWNLOAD','Document',868,'{\"contractCode\":\"VM-2026-028\",\"fileName\":\"VM-2026-028_MainContract_v1_DEMO.pdf\"}','::1','2026-12-11 21:40:20'),
(1058,143,'DOWNLOAD','Document',868,'{\"contractCode\":\"VM-2026-028\",\"fileName\":\"VM-2026-028_MainContract_v1_DEMO.pdf\"}','::1','2026-12-11 21:40:20');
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
(13,18,13,'Trần Thị Phương','Phó Giám đốc','0901234013',1),
(54,143,184,'Phạm Đức Long','Giám đốc Điều hành','0901000001',1),
(55,144,185,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','0901000002',1),
(56,145,186,'Trần Văn Sơn','Giám đốc Tài chính','0901000003',1),
(57,146,187,'Lê Thị Mai Anh','Quản lý Hợp đồng','0901000004',1),
(58,147,188,'Hoàng Minh Quân','Giám đốc Vận hành','0901000005',1),
(59,148,189,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','0901000006',1),
(60,149,190,'Đinh Công Thành','Giám đốc Kỹ thuật','0901000007',1),
(61,150,191,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','0901000008',1);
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
(37,'VM-2026-016','Dual Approval Test G',2,2,2,'VNM-104','Scenario G: concurrent legal review.',330000000.00,'VND','2027-06-01','2028-06-01',NULL,0,'Approved','2026-12-11 18:35:23','2026-12-11 18:35:29'),
(428,'VM-2026-017','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED C001] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-12-10','2028-12-09','2028-11-09',1,'Active','2026-11-20 00:00:00','2026-12-07 14:05:00'),
(429,'VM-2026-018','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED C002] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-12-05','2029-12-04','2029-11-04',1,'Active','2026-11-15 00:00:00','2026-12-02 14:05:00'),
(430,'VM-2026-019','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED C003] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-11-30','2028-11-29','2028-10-30',1,'Active','2026-11-10 00:00:00','2026-11-27 14:05:00'),
(431,'VM-2026-020','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED C004] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-11-25','2029-11-24','2029-10-25',1,'Active','2026-11-05 00:00:00','2026-11-22 14:05:00'),
(432,'VM-2026-021','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED C005] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',23500000000.00,'VND','2026-11-20','2028-11-19','2028-10-20',1,'Active','2026-10-31 00:00:00','2026-11-17 14:05:00'),
(433,'VM-2026-022','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED C006] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',48000000000.00,'VND','2026-11-10','2029-11-09','2029-10-10',1,'Active','2026-10-21 00:00:00','2026-11-07 14:05:00'),
(434,'VM-2026-023','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED C007] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',92000000000.00,'VND','2026-10-30','2028-10-29','2028-09-29',0,'Approved','2026-10-10 00:00:00','2026-10-24 13:52:00'),
(435,'VM-2026-024','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED C008] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-10-25','2029-10-24','2029-09-24',0,'Approved','2026-10-05 00:00:00','2026-10-19 13:52:00'),
(436,'VM-2026-025','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED C009] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-10-20','2028-10-19','2028-09-19',0,'Approved','2026-09-30 00:00:00','2026-10-14 13:52:00'),
(437,'VM-2026-026','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED C010] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-10-15','2029-10-14','2029-09-14',0,'Approved','2026-09-25 00:00:00','2026-10-09 13:52:00'),
(438,'VM-2026-027','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED C011] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-10-05','2028-10-04','2028-09-04',0,'Approved','2026-09-15 00:00:00','2026-09-29 13:52:00'),
(439,'VM-2026-028','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,184,'DM-PRC-02','[DEMO-SEED C012] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-07-10','2027-05-20','2027-04-20',1,'Signed','2026-06-15 09:05:00','2026-11-03 14:30:00'),
(440,'VM-2026-029','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,185,'DM-CON-01','[DEMO-SEED C013] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-07-01','2027-06-29','2027-05-30',1,'Signed','2026-06-06 09:05:00','2026-10-07 14:30:00'),
(441,'VM-2026-030','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,186,'DM-CON-02','[DEMO-SEED C014] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',68000000000.00,'VND','2026-06-22','2026-12-22','2026-11-22',1,'Signed','2026-05-28 09:05:00','2026-09-10 14:30:00'),
(442,'VM-2026-031','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,187,'DM-PRC-01','[DEMO-SEED C015] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',95000000000.00,'VND','2026-06-13','2027-09-17','2027-08-18',1,'Signed','2026-05-19 09:05:00','2026-08-14 14:30:00'),
(443,'VM-2026-032','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,188,'DM-PRC-02','[DEMO-SEED C016] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',138000000000.00,'VND','2026-06-04','2027-10-27','2027-09-27',1,'Signed','2026-05-10 09:05:00','2026-07-27 14:30:00'),
(444,'VM-2026-033','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,189,'DM-CON-01','[DEMO-SEED C017] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',18000000000.00,'VND','2026-05-26','2026-12-25','2026-11-25',1,'Signed','2026-05-01 09:05:00','2026-07-09 14:30:00'),
(445,'VM-2026-034','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,190,'DM-LOG-02','[DEMO-SEED C018] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-05-17','2028-01-15','2027-12-16',1,'Signed','2026-04-22 09:05:00','2026-06-30 14:30:00'),
(446,'VM-2026-035','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,191,'DM-LOG-01','[DEMO-SEED C019] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-05-08','2028-02-24','2028-01-25',1,'Signed','2026-04-13 09:05:00','2026-06-21 14:30:00'),
(447,'VM-2026-036','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED C020] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-10-07','2027-09-27','2027-08-28',0,'Approved','2026-09-22 10:20:00','2026-10-06 13:52:00'),
(448,'VM-2026-037','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED C021] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-10-05','2027-10-04','2027-09-04',0,'Approved','2026-09-20 10:20:00','2026-10-04 13:52:00'),
(449,'VM-2026-038','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED C022] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-10-03','2027-10-11','2027-09-11',0,'Approved','2026-09-18 10:20:00','2026-10-02 13:52:00'),
(450,'VM-2026-039','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED C023] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-10-01','2027-10-18','2027-09-18',0,'Approved','2026-09-16 10:20:00','2026-09-30 13:52:00'),
(451,'VM-2026-040','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED C024] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-29','2027-10-25','2027-09-25',1,'Active','2026-09-14 10:20:00','2026-10-01 14:05:00'),
(452,'VM-2026-041','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED C025] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-27','2027-11-01','2027-10-02',1,'Active','2026-09-12 10:20:00','2026-09-29 14:05:00'),
(453,'VM-2026-042','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED C026] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-09-25','2027-11-08','2027-10-09',1,'Active','2026-09-10 10:20:00','2026-09-27 14:05:00'),
(454,'VM-2026-043','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED C027] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-09-23','2027-11-15','2027-10-16',1,'Active','2026-09-08 10:20:00','2026-09-25 14:05:00'),
(455,'VM-2026-044','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED C028] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-21','2027-11-22','2027-10-23',0,'Approved','2026-09-06 10:20:00','2026-09-20 13:52:00'),
(456,'VM-2026-045','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,188,'DM-PRC-02','[DEMO-SEED C029] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-19','2027-11-29','2027-10-30',1,'Active','2026-09-04 10:20:00','2026-09-21 14:05:00'),
(457,'VM-2026-046','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED C030] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-10','2028-01-10','2027-12-11',0,'Draft','2025-11-06 11:30:00','2025-11-11 10:13:00'),
(458,'VM-2026-047','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,197,'DM-CON-02','[DEMO-SEED C031] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-11','2028-01-11','2027-12-12',0,'Draft','2025-10-24 12:37:00','2025-10-29 10:13:00'),
(459,'VM-2026-048','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,25,204,'DM-MKT-01','[DEMO-SEED C032] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-12','2028-01-12','2027-12-13',0,'Draft','2025-10-11 13:44:00','2025-10-16 10:13:00'),
(460,'VM-2026-049','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,26,211,'DM-QA-01','[DEMO-SEED C033] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-13','2028-01-13','2027-12-14',0,'Draft','2026-11-22 14:51:00','2026-11-27 10:13:00'),
(461,'VM-2026-050','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,184,'DM-CON-01','[DEMO-SEED C034] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',950000.00,'USD','2027-01-14','2028-01-14','2027-12-15',0,'Draft','2026-11-09 15:58:00','2026-11-14 10:13:00'),
(462,'VM-2026-051','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED C035] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-15','2028-01-15','2027-12-16',0,'Draft','2026-10-27 16:05:00','2026-11-01 10:13:00'),
(463,'VM-2026-052','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,198,'DM-PRC-01','[DEMO-SEED C036] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2027-01-16','2028-01-16','2027-12-17',0,'Draft','2026-10-14 08:12:00','2026-10-19 10:13:00'),
(464,'VM-2026-053','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,25,205,'DM-MKT-01','[DEMO-SEED C037] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2027-01-17','2028-01-17','2027-12-18',0,'Draft','2026-10-01 09:19:00','2026-10-06 10:13:00'),
(465,'VM-2026-054','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,26,212,'DM-QA-01','[DEMO-SEED C038] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2027-01-18','2028-01-18','2027-12-19',0,'Draft','2026-09-18 10:26:00','2026-09-23 10:13:00'),
(466,'VM-2026-055','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,185,'DM-CON-02','[DEMO-SEED C039] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-19','2028-01-19','2027-12-20',0,'Draft','2026-09-05 11:33:00','2026-09-10 10:13:00'),
(467,'VM-2026-056','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,192,'DM-LOG-01','[DEMO-SEED C040] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-31','2027-12-31','2027-12-01',0,'Draft','2026-08-23 12:40:00','2026-08-28 10:13:00'),
(468,'VM-2026-057','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,199,'DM-PRC-02','[DEMO-SEED C041] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-01','2028-01-01','2027-12-02',0,'Draft','2026-08-10 13:47:00','2026-08-15 10:13:00'),
(469,'VM-2026-058','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,25,206,'DM-MKT-01','[DEMO-SEED C042] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-02','2028-01-02','2027-12-03',0,'Draft','2026-07-28 14:54:00','2026-08-02 10:13:00'),
(470,'VM-2026-059','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,24,213,'DM-FIN-01','[DEMO-SEED C043] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2027-01-03','2028-01-03','2027-12-04',0,'Draft','2026-07-15 15:01:00','2026-07-20 10:13:00'),
(471,'VM-2026-060','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,186,'DM-PRC-01','[DEMO-SEED C044] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-04','2028-01-04','2027-12-05',0,'Draft','2026-07-02 16:08:00','2026-07-07 10:13:00'),
(472,'VM-2026-061','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,193,'DM-LOG-02','[DEMO-SEED C045] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-23','2028-12-22','2028-11-22',0,'PendingReview','2026-12-01 08:15:00','2026-12-09 11:26:00'),
(473,'VM-2026-062','Factory Automation Integration Agreement (Hợp đồng Tích hợp Tự động hóa Nhà máy)',3,27,200,'DM-IT-01','[DEMO-SEED C046] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-24','2027-12-24','2027-11-24',0,'PendingReview','2026-11-30 09:22:00','2026-12-08 11:26:00'),
(474,'VM-2026-063','Dry Goods Storage Agreement (Hợp đồng Lưu kho Hàng khô)',3,3,207,'DM-LOG-02','[DEMO-SEED C047] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingReview','2026-11-29 10:29:00','2026-12-07 11:26:00'),
(475,'VM-2026-064','Corporate Administrative Services Agreement (Hợp đồng Dịch vụ Hành chính Doanh nghiệp)',3,24,214,'DM-FIN-01','[DEMO-SEED C048] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-24','2028-12-23','2028-11-23',0,'PendingApproval','2026-11-25 11:36:00','2026-12-06 12:39:00'),
(476,'VM-2026-065','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,187,'DM-PRC-02','[DEMO-SEED C049] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingApproval','2026-11-24 12:43:00','2026-12-05 12:39:00'),
(477,'VM-2026-066','Filling Line Upgrade Agreement (Hợp đồng Nâng cấp Dây chuyền Chiết rót)',1,2,194,'DM-CON-01','[DEMO-SEED C050] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2026-12-16','2028-12-15','2028-11-15',0,'PendingApproval','2026-11-23 13:50:00','2026-12-04 12:39:00'),
(478,'VM-2026-067','Cybersecurity Monitoring Agreement (Hợp đồng Giám sát An ninh mạng)',3,27,201,'DM-IT-01','[DEMO-SEED C051] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1250000.00,'USD','2026-12-17','2028-12-16','2028-11-16',0,'PendingApproval','2026-11-22 14:57:00','2026-12-03 12:39:00'),
(479,'VM-2026-068','Regional Distribution Centre Agreement (Hợp đồng Thuê Trung tâm Phân phối)',3,3,208,'DM-LOG-01','[DEMO-SEED C052] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'PendingApproval','2026-11-21 15:04:00','2026-12-02 12:39:00'),
(480,'VM-2026-069','General Trade Distribution Agreement (Hợp đồng Phân phối Kênh Truyền thống)',2,3,215,'DM-LOG-02','[DEMO-SEED C053] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'PendingApproval','2026-11-20 16:11:00','2026-12-01 12:39:00'),
(481,'VM-2026-070','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,188,'DM-CON-01','[DEMO-SEED C054] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'PendingApproval','2026-11-19 08:18:00','2026-11-30 12:39:00'),
(482,'VM-2026-071','Industrial Refrigeration System Supply Agreement (Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp)',1,2,195,'DM-CON-02','[DEMO-SEED C055] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-21','2028-12-20','2028-11-20',0,'PendingApproval','2026-11-18 09:25:00','2026-11-29 12:39:00'),
(483,'VM-2026-072','ERP Application Support Agreement (Hợp đồng Hỗ trợ Ứng dụng ERP)',3,27,202,'DM-IT-01','[DEMO-SEED C056] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-22','2028-12-21','2028-11-21',0,'PendingApproval','2026-11-17 10:32:00','2026-11-28 12:39:00'),
(484,'VM-2026-073','Cold Storage Capacity Agreement (Hợp đồng Thuê Kho lạnh)',3,3,209,'DM-LOG-02','[DEMO-SEED C057] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-31','2028-07-03','2028-06-03',0,'RevisionRequested','2026-11-16 11:39:00','2026-11-30 13:52:00'),
(485,'VM-2026-074','Modern Trade Distribution Agreement (Hợp đồng Phân phối Kênh Hiện đại)',2,3,216,'DM-LOG-01','[DEMO-SEED C058] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-01','2028-07-04','2028-06-04',0,'RevisionRequested','2026-11-15 12:46:00','2026-11-29 13:52:00'),
(486,'VM-2026-075','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,189,'DM-CON-02','[DEMO-SEED C059] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-02','2028-07-05','2028-06-05',0,'RevisionRequested','2026-11-14 13:53:00','2026-11-28 13:52:00'),
(487,'VM-2026-076','UHT Processing Equipment Purchase Agreement (Hợp đồng Mua sắm Thiết bị Chế biến UHT)',1,2,196,'DM-PRC-01','[DEMO-SEED C060] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-12-19','2028-06-21','2028-05-22',0,'RevisionRequested','2026-11-13 14:00:00','2026-11-27 13:52:00'),
(488,'VM-2026-077','Cloud Data Platform Service Agreement (Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây)',3,27,203,'DM-IT-01','[DEMO-SEED C061] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-20','2028-06-22','2028-05-23',0,'RevisionRequested','2026-11-12 15:07:00','2026-11-26 13:52:00'),
(489,'VM-2026-078','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,26,210,'DM-QA-01','[DEMO-SEED C062] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-21','2028-06-23','2028-05-24',0,'RevisionRequested','2026-11-11 16:14:00','2026-11-25 13:52:00'),
(490,'VM-2026-079','Regional Distributor Agreement (Hợp đồng Phân phối Khu vực)',2,3,217,'DM-LOG-02','[DEMO-SEED C063] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-17','2028-12-16','2028-11-16',0,'Approved','2025-10-28 08:21:00','2025-11-11 13:52:00'),
(491,'VM-2026-080','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,190,'DM-LOG-01','[DEMO-SEED C064] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'Approved','2025-10-15 09:28:00','2025-10-29 13:52:00'),
(492,'VM-2026-081','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,197,'DM-PRC-02','[DEMO-SEED C065] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'Approved','2026-11-26 10:35:00','2026-12-10 13:52:00'),
(493,'VM-2026-082','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,25,204,'DM-MKT-01','[DEMO-SEED C066] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'Approved','2026-11-13 11:42:00','2026-11-27 13:52:00'),
(494,'VM-2026-083','Chemical & Physical Analysis Agreement (Hợp đồng Phân tích Hóa lý)',3,26,211,'DM-QA-01','[DEMO-SEED C067] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-11-15','2028-04-21','2028-03-22',1,'Active','2026-10-31 12:49:00','2026-11-17 14:05:00'),
(495,'VM-2026-084','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED C068] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',420000.00,'USD','2026-11-03','2028-04-27','2028-03-28',1,'Active','2026-10-18 13:56:00','2026-11-04 14:05:00'),
(496,'VM-2026-085','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,191,'DM-LOG-02','[DEMO-SEED C069] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-10-22','2026-12-20','2026-11-20',1,'Active','2026-10-05 14:03:00','2026-10-22 14:05:00'),
(497,'VM-2026-086','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,198,'DM-CON-01','[DEMO-SEED C070] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-10-10','2028-05-09','2028-04-09',1,'Active','2026-09-22 15:10:00','2026-10-09 14:05:00'),
(498,'VM-2026-087','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,25,205,'DM-MKT-01','[DEMO-SEED C071] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-09-28','2028-05-15','2028-04-15',1,'Active','2026-09-09 16:17:00','2026-09-26 14:05:00'),
(499,'VM-2026-088','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,26,212,'DM-QA-01','[DEMO-SEED C072] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-09-16','2026-12-23','2026-11-23',1,'Active','2026-08-27 08:24:00','2026-09-13 14:05:00'),
(500,'VM-2026-089','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED C073] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-09-04','2028-05-27','2028-04-27',1,'Active','2026-08-14 09:31:00','2026-08-31 14:05:00'),
(501,'VM-2026-090','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,192,'DM-LOG-01','[DEMO-SEED C074] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-08-23','2028-06-02','2028-05-03',1,'Active','2026-08-01 10:38:00','2026-08-18 14:05:00'),
(502,'VM-2026-091','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,199,'DM-CON-02','[DEMO-SEED C075] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-08-11','2026-12-26','2026-11-26',1,'Active','2026-07-19 11:45:00','2026-08-05 14:05:00'),
(503,'VM-2026-092','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,25,206,'DM-MKT-01','[DEMO-SEED C076] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-07-30','2026-12-27','2026-11-27',1,'Active','2026-07-06 12:52:00','2026-07-23 14:05:00'),
(504,'VM-2026-093','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,24,213,'DM-FIN-01','[DEMO-SEED C077] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2025-05-08','2026-08-06',NULL,0,'Closed','2025-04-23 13:59:00','2025-05-13 15:18:00'),
(505,'VM-2026-094','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED C078] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2025-05-07','2026-08-05',NULL,0,'Closed','2025-04-22 14:06:00','2025-05-12 15:18:00');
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
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL),
(218,'CP-2026-002','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P01] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-12-06','2028-12-05','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',143,'2026-11-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-11-13 10:15:00',428,'2026-11-11 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-20 10:30:00','Demo conversion: both reviewers approved the request.'),
(219,'CP-2026-003','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P02] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-29','2029-11-28','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',144,'2026-11-10 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-11-07 10:15:00',429,'2026-11-04 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(220,'CP-2026-004','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED P03] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-22','2028-11-21','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',145,'2026-11-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-11-01 10:15:00',430,'2026-10-28 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(221,'CP-2026-005','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED P04] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-15','2029-11-14','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',146,'2026-10-29 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-10-26 10:15:00',431,'2026-10-21 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(222,'CP-2026-006','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED P05] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-08','2028-11-07','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',147,'2026-10-23 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-10-16 10:15:00',432,'2026-10-14 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-31 10:30:00','Demo conversion: both reviewers approved the request.'),
(223,'CP-2026-007','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED P06] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-11-01','2029-10-31','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',148,'2026-10-12 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-10-10 10:15:00',433,'2026-10-07 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-21 10:30:00','Demo conversion: both reviewers approved the request.'),
(224,'CP-2026-008','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED P07] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-25','2028-10-24','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',149,'2026-10-06 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-10-04 10:15:00',434,'2026-09-30 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(225,'CP-2026-009','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED P08] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-18','2029-10-17','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',150,'2026-09-30 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-09-28 10:15:00',435,'2026-09-23 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(226,'CP-2026-010','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P09] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-11','2028-10-10','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',143,'2026-09-24 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-09-18 10:15:00',436,'2026-09-16 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-30 10:30:00','Demo conversion: both reviewers approved the request.'),
(227,'CP-2026-011','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P10] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-10-04','2029-10-03','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',144,'2026-09-18 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-09-12 10:15:00',437,'2026-09-09 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-25 10:30:00','Demo conversion: both reviewers approved the request.'),
(228,'CP-2026-012','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED P11] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-27','2028-09-26','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',145,'2026-09-07 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-09-06 10:15:00',438,'2026-09-02 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(229,'CP-2026-013','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED P12] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-20','2029-09-19','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',146,'2026-09-01 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-08-31 10:15:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(230,'CP-2026-014','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED P13] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-13','2028-09-12','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',147,'2026-08-26 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-08-21 10:15:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(231,'CP-2026-015','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED P14] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-09-06','2029-09-05','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',148,'2026-08-20 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-08-15 10:15:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(232,'CP-2026-016','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED P15] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-30','2028-08-29','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',149,'2026-08-14 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-08-09 10:15:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(233,'CP-2026-017','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED P16] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-23','2029-08-22','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',150,'2026-08-03 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-08-03 10:15:00',NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(234,'CP-2026-018','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P17] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-16','2028-08-15','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',143,'2026-07-28 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-07-24 10:15:00',NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(235,'CP-2026-019','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P18] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-09','2029-08-08','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',144,'2026-07-22 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-07-18 10:15:00',NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(236,'CP-2026-020','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED P19] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-08-02','2028-08-01','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',145,'2026-07-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-07-12 10:15:00',NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(237,'CP-2026-021','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED P20] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-07-26','2029-07-25','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(238,'CP-2026-022','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED P21] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-12-06','2028-12-05','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(239,'CP-2026-023','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED P22] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-11-29','2029-11-28','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',129,'2026-11-07 11:00:00',NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(240,'CP-2026-024','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED P23] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-22','2028-11-21','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-28 09:10:00','2026-11-09 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(241,'CP-2026-025','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED P24] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-15','2029-11-14','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-21 09:10:00','2026-11-02 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(242,'CP-2026-026','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P25] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-08','2028-11-07','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',129,'2026-10-16 11:00:00',NULL,'2026-10-14 09:10:00','2026-10-26 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(243,'CP-2026-027','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P26] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-01','2029-10-31','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-07 09:10:00','2026-10-19 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(244,'CP-2026-028','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED P27] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-10-25','2028-10-24','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-30 09:10:00','2026-10-12 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(245,'CP-2026-029','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED P28] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-18','2029-10-17','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',129,'2026-09-28 11:00:00',NULL,'2026-09-23 09:10:00','2026-10-05 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(246,'CP-2026-030','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED P29] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-11','2028-10-10','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',147,'2026-09-24 14:30:00','Demo review: Admin decision recorded before the counterparty review.',129,'2026-09-18 11:00:00',NULL,'2026-09-16 09:10:00','2026-09-28 16:00:00','RevisionRequired','Approved',1,'partner','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL),
(247,'CP-2026-031','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED P30] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-04','2029-10-03','RevisionRequired',NULL,148,'2026-09-18 10:40:00','Demo comment: the estimated value requires an additional budget approval.',129,'2026-09-12 15:10:00',NULL,'2026-09-09 09:10:00','2026-09-21 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(248,'CP-2026-032','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED P31] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-09-27','2028-09-26','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',149,'2026-09-07 14:30:00','Demo review: Admin decision recorded before the counterparty review.',129,'2026-09-06 11:00:00',NULL,'2026-09-02 09:10:00','2026-09-14 16:00:00','RevisionRequired','Approved',1,'partner','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL),
(249,'CP-2026-033','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED P32] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-20','2029-09-19','RevisionRequired',NULL,150,'2026-09-01 10:40:00','Demo comment: the estimated value requires an additional budget approval.',129,'2026-08-31 15:10:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(250,'CP-2026-034','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P33] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-13','2028-09-12','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',143,'2026-08-26 14:30:00','Demo review: Admin decision recorded before the counterparty review.',129,'2026-08-21 11:00:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','RevisionRequired','Approved',1,'partner','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL),
(251,'CP-2026-035','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P34] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-06','2029-09-05','RevisionRequired',NULL,144,'2026-08-20 10:40:00','Demo comment: the estimated value requires an additional budget approval.',129,'2026-08-15 15:10:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(252,'CP-2026-036','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,186,'DM-CON-01','[DEMO-SEED P35] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-08-30','2028-08-29','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',145,'2026-08-14 14:30:00','Demo review: Admin decision recorded before the counterparty review.',129,'2026-08-09 11:00:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','RevisionRequired','Approved',1,'partner','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL),
(253,'CP-2026-037','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,187,'DM-CON-02','[DEMO-SEED P36] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-23','2029-08-22','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(254,'CP-2026-038','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,188,'DM-PRC-01','[DEMO-SEED P37] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-16','2028-08-15','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(255,'CP-2026-039','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,189,'DM-PRC-02','[DEMO-SEED P38] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-09','2029-08-08','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(256,'CP-2026-040','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,190,'DM-LOG-01','[DEMO-SEED P39] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-02','2028-08-01','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(257,'CP-2026-041','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,191,'DM-LOG-02','[DEMO-SEED P40] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-07-26','2029-07-25','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(258,'CP-2026-042','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,184,'DM-PRC-01','[DEMO-SEED P41] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-12-06','2028-12-05','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(259,'CP-2026-043','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,185,'DM-PRC-02','[DEMO-SEED P42] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-11-29','2029-11-28','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(260,'CP-2026-044','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,184,'DM-PRC-02','[DEMO-SEED P43] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',26500000000.00,'VND','2026-06-30','2028-06-29','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',143,'2026-06-13 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-06-08 10:15:00',439,'2026-06-05 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(261,'CP-2026-045','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,185,'DM-CON-01','[DEMO-SEED P44] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',42000000000.00,'VND','2026-06-21','2029-06-20','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',144,'2026-06-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',129,'2026-05-30 10:15:00',440,'2026-05-27 09:10:00','2026-12-11 21:38:15','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-06 10:30:00','Demo conversion: both reviewers approved the request.');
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
(6,1,1,'SignatureInitiated',NULL,1,'Waiting for a valid signing authorization from the counterparty for this exact content.','{\"contractId\":30,\"state\":\"InProgress\"}','2026-12-11 17:57:48'),
(606,218,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-11 10:00:00'),
(607,218,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-13 11:11:00'),
(608,218,1,'PartnerApproved','Partner',143,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-16 12:22:00'),
(609,218,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-20 13:33:00'),
(610,219,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-04 10:00:00'),
(611,219,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-07 11:11:00'),
(612,219,1,'PartnerApproved','Partner',144,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-10 12:22:00'),
(613,219,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-15 13:33:00'),
(614,220,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P03\"}','2026-10-28 10:00:00'),
(615,220,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-01 11:11:00'),
(616,220,1,'PartnerApproved','Partner',145,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-04 12:22:00'),
(617,220,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-10 13:33:00'),
(618,221,1,'Submitted',NULL,136,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-21 10:00:00'),
(619,221,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-26 11:11:00'),
(620,221,1,'PartnerApproved','Partner',146,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-29 12:22:00'),
(621,221,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P04\"}','2026-11-05 13:33:00'),
(622,222,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-14 10:00:00'),
(623,222,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-16 11:11:00'),
(624,222,1,'PartnerApproved','Partner',147,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-23 12:22:00'),
(625,222,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-31 13:33:00'),
(626,223,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-07 10:00:00'),
(627,223,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-10 11:11:00'),
(628,223,1,'PartnerApproved','Partner',148,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-12 12:22:00'),
(629,223,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-21 13:33:00'),
(630,224,1,'Submitted',NULL,137,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P07\"}','2026-09-30 10:00:00'),
(631,224,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-04 11:11:00'),
(632,224,1,'PartnerApproved','Partner',149,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-06 12:22:00'),
(633,224,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-10 13:33:00'),
(634,225,1,'Submitted',NULL,138,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-23 10:00:00'),
(635,225,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-28 11:11:00'),
(636,225,1,'PartnerApproved','Partner',150,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-30 12:22:00'),
(637,225,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P08\"}','2026-10-05 13:33:00'),
(638,226,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-16 10:00:00'),
(639,226,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-18 11:11:00'),
(640,226,1,'PartnerApproved','Partner',143,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-24 12:22:00'),
(641,226,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-30 13:33:00'),
(642,227,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-09 10:00:00'),
(643,227,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-12 11:11:00'),
(644,227,1,'PartnerApproved','Partner',144,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-18 12:22:00'),
(645,227,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-25 13:33:00'),
(646,228,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-02 10:00:00'),
(647,228,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-06 11:11:00'),
(648,228,1,'PartnerApproved','Partner',145,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-07 12:22:00'),
(649,228,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-15 13:33:00'),
(650,229,1,'Submitted',NULL,136,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-26 10:00:00'),
(651,229,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-31 11:11:00'),
(652,229,1,'PartnerApproved','Partner',146,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P12\"}','2026-09-01 12:22:00'),
(653,230,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-19 10:00:00'),
(654,230,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-21 11:11:00'),
(655,230,1,'PartnerApproved','Partner',147,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-26 12:22:00'),
(656,231,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-12 10:00:00'),
(657,231,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-15 11:11:00'),
(658,231,1,'PartnerApproved','Partner',148,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-20 12:22:00'),
(659,232,1,'Submitted',NULL,137,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-05 10:00:00'),
(660,232,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-09 11:11:00'),
(661,232,1,'PartnerApproved','Partner',149,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-14 12:22:00'),
(662,233,1,'Submitted',NULL,138,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P16\"}','2026-07-29 10:00:00'),
(663,233,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 11:11:00'),
(664,233,1,'PartnerApproved','Partner',150,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 12:22:00'),
(665,234,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-22 10:00:00'),
(666,234,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-24 11:11:00'),
(667,234,1,'PartnerApproved','Partner',143,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-28 12:22:00'),
(668,235,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-15 10:00:00'),
(669,235,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-18 11:11:00'),
(670,235,1,'PartnerApproved','Partner',144,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-22 12:22:00'),
(671,236,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-08 10:00:00'),
(672,236,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-12 11:11:00'),
(673,236,1,'PartnerApproved','Partner',145,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-16 12:22:00'),
(674,237,1,'Submitted',NULL,136,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P20\"}','2026-07-01 10:00:00'),
(675,238,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P21\"}','2026-11-11 10:00:00'),
(676,239,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-04 10:00:00'),
(677,239,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-07 11:11:00'),
(678,240,1,'Submitted',NULL,137,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P23\"}','2026-10-28 10:00:00'),
(679,241,1,'Submitted',NULL,138,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P24\"}','2026-10-21 10:00:00'),
(680,242,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-14 10:00:00'),
(681,242,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-16 11:11:00'),
(682,243,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P26\"}','2026-10-07 10:00:00'),
(683,244,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P27\"}','2026-09-30 10:00:00'),
(684,245,1,'Submitted',NULL,136,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-23 10:00:00'),
(685,245,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-28 11:11:00'),
(686,246,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-16 10:00:00'),
(687,246,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded before the counterparty review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-18 11:11:00'),
(688,246,1,'PartnerRevisionRequested','Partner',147,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-24 12:22:00'),
(689,247,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-09 10:00:00'),
(690,247,1,'AdminRevisionRequested','Admin',129,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-12 11:11:00'),
(691,247,1,'PartnerApproved','Partner',148,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-18 12:22:00'),
(692,248,1,'Submitted',NULL,137,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-02 10:00:00'),
(693,248,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded before the counterparty review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-06 11:11:00'),
(694,248,1,'PartnerRevisionRequested','Partner',149,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-07 12:22:00'),
(695,249,1,'Submitted',NULL,138,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-26 10:00:00'),
(696,249,1,'AdminRevisionRequested','Admin',129,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-31 11:11:00'),
(697,249,1,'PartnerApproved','Partner',150,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P32\"}','2026-09-01 12:22:00'),
(698,250,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-19 10:00:00'),
(699,250,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded before the counterparty review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-21 11:11:00'),
(700,250,1,'PartnerRevisionRequested','Partner',143,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-26 12:22:00'),
(701,251,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-12 10:00:00'),
(702,251,1,'AdminRevisionRequested','Admin',129,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-15 11:11:00'),
(703,251,1,'PartnerApproved','Partner',144,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-20 12:22:00'),
(704,252,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-05 10:00:00'),
(705,252,1,'AdminApproved','Admin',129,'Demo review: Admin decision recorded before the counterparty review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-09 11:11:00'),
(706,252,1,'PartnerRevisionRequested','Partner',145,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-14 12:22:00'),
(707,253,1,'Submitted',NULL,136,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P36\"}','2026-07-29 10:00:00'),
(708,253,1,'Withdrawn',NULL,136,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P36\"}','2026-08-12 11:11:00'),
(709,254,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P37\"}','2026-07-22 10:00:00'),
(710,254,1,'Withdrawn',NULL,133,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P37\"}','2026-08-05 11:11:00'),
(711,255,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-15 10:00:00'),
(712,255,1,'Withdrawn',NULL,134,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-29 11:11:00'),
(713,256,1,'Submitted',NULL,137,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-08 10:00:00'),
(714,256,1,'Withdrawn',NULL,137,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-22 11:11:00'),
(715,257,1,'Submitted',NULL,138,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-01 10:00:00'),
(716,257,1,'Withdrawn',NULL,138,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-15 11:11:00'),
(717,258,1,'Submitted',NULL,133,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-11 10:00:00'),
(718,258,1,'Withdrawn',NULL,133,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-25 11:11:00'),
(719,259,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-04 10:00:00'),
(720,259,1,'Withdrawn',NULL,134,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-18 11:11:00'),
(721,260,1,'Submitted',NULL,134,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-05 10:00:00'),
(722,260,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-08 11:11:00'),
(723,260,1,'PartnerApproved','Partner',143,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-13 12:22:00'),
(724,260,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-15 13:33:00'),
(725,261,1,'Submitted',NULL,135,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-27 10:00:00'),
(726,261,1,'AdminApproved','Admin',129,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-30 11:11:00'),
(727,261,1,'PartnerApproved','Partner',144,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-04 12:22:00'),
(728,261,1,'ContractCreated',NULL,129,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-06 13:33:00');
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
(12,37,2,'InternalApproval','Internal','Completed','Contract submitted for review: Dual Approval Test G','2026-12-11 18:35:23','Dual approval completed — converted to Official Contract',4,'2026-12-11 18:35:29'),
(225,472,138,'InternalApproval','Internal','InProgress','[DEMO-SEED C045 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-06 09:30:00',NULL,NULL,NULL),
(226,473,142,'InternalApproval','Internal','InProgress','[DEMO-SEED C046 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-05 09:30:00',NULL,NULL,NULL),
(227,474,138,'InternalApproval','Internal','InProgress','[DEMO-SEED C047 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-12-04 09:30:00',NULL,NULL,NULL),
(228,475,139,'InternalApproval','Internal','InProgress','[DEMO-SEED C048 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-30 09:30:00',NULL,NULL,NULL),
(229,476,134,'InternalApproval','Internal','InProgress','[DEMO-SEED C049 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-29 09:30:00',NULL,NULL,NULL),
(230,477,135,'InternalApproval','Internal','InProgress','[DEMO-SEED C050 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-28 09:30:00',NULL,NULL,NULL),
(231,478,142,'InternalApproval','Internal','InProgress','[DEMO-SEED C051 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-27 09:30:00',NULL,NULL,NULL),
(232,479,137,'InternalApproval','Internal','InProgress','[DEMO-SEED C052 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-26 09:30:00',NULL,NULL,NULL),
(233,480,138,'InternalApproval','Internal','InProgress','[DEMO-SEED C053 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00',NULL,NULL,NULL),
(234,481,135,'InternalApproval','Internal','InProgress','[DEMO-SEED C054 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-24 09:30:00',NULL,NULL,NULL),
(235,482,136,'InternalApproval','Internal','InProgress','[DEMO-SEED C055 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-23 09:30:00',NULL,NULL,NULL),
(236,483,142,'InternalApproval','Internal','InProgress','[DEMO-SEED C056 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-22 09:30:00',NULL,NULL,NULL),
(237,484,138,'InternalApproval','Internal','InProgress','[DEMO-SEED C057 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-21 09:30:00',NULL,NULL,NULL),
(238,485,137,'InternalApproval','Internal','InProgress','[DEMO-SEED C058 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00',NULL,NULL,NULL),
(239,486,136,'InternalApproval','Internal','InProgress','[DEMO-SEED C059 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-19 09:30:00',NULL,NULL,NULL),
(240,487,133,'InternalApproval','Internal','InProgress','[DEMO-SEED C060 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-18 09:30:00',NULL,NULL,NULL),
(241,488,142,'InternalApproval','Internal','InProgress','[DEMO-SEED C061 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-17 09:30:00',NULL,NULL,NULL),
(242,489,141,'InternalApproval','Internal','InProgress','[DEMO-SEED C062 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-16 09:30:00',NULL,NULL,NULL),
(243,434,137,'InternalApproval','Internal','Completed','[DEMO-SEED C007 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-11-01 16:00:00'),
(244,435,138,'InternalApproval','Internal','Completed','[DEMO-SEED C008 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-27 16:00:00'),
(245,436,133,'InternalApproval','Internal','Completed','[DEMO-SEED C009 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-22 16:00:00'),
(246,437,134,'InternalApproval','Internal','Completed','[DEMO-SEED C010 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-30 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-17 16:00:00'),
(247,438,135,'InternalApproval','Internal','Completed','[DEMO-SEED C011 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-07 16:00:00'),
(248,447,133,'InternalApproval','Internal','Completed','[DEMO-SEED C020 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-27 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-14 16:00:00'),
(249,448,134,'InternalApproval','Internal','Completed','[DEMO-SEED C021 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-10-12 16:00:00'),
(250,428,133,'InternalApproval','Internal','Completed','[DEMO-SEED C001 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-12-12 16:00:00'),
(251,429,134,'InternalApproval','Internal','Completed','[DEMO-SEED C002 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-12-07 16:00:00'),
(252,430,135,'InternalApproval','Internal','Completed','[DEMO-SEED C003 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-12-02 16:00:00'),
(253,431,136,'InternalApproval','Internal','Completed','[DEMO-SEED C004 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-11-27 16:00:00'),
(254,432,133,'InternalApproval','Internal','Completed','[DEMO-SEED C005 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-11-22 16:00:00'),
(255,433,134,'InternalApproval','Internal','Completed','[DEMO-SEED C006 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-26 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',129,'2026-11-12 16:00:00'),
(256,428,133,'Supplement','Counterparty','Pending','[DEMO-SEED C001 CR-1] [DEMO] Supplement change request created for the demonstration.','2026-12-30 10:00:00',NULL,NULL,NULL),
(257,429,134,'Revision','Internal','InProgress','[DEMO-SEED C002 CR-2] [DEMO] Revision change request created for the demonstration.','2026-12-29 10:00:00',NULL,NULL,NULL),
(258,430,135,'ExternalReview','Counterparty','Completed','[DEMO-SEED C003 CR-3] [DEMO] ExternalReview change request created for the demonstration.','2026-12-28 10:00:00','Demo completion: supporting documents received.',129,'2027-01-03 15:00:00'),
(259,431,136,'Supplement','Internal','Cancelled','[DEMO-SEED C004 CR-4] [DEMO] Supplement change request created for the demonstration.','2026-12-27 10:00:00',NULL,NULL,NULL),
(260,432,133,'Revision','Counterparty','Pending','[DEMO-SEED C005 CR-5] [DEMO] Revision change request created for the demonstration.','2026-12-26 10:00:00',NULL,NULL,NULL),
(261,433,134,'ExternalReview','Internal','InProgress','[DEMO-SEED C006 CR-6] [DEMO] ExternalReview change request created for the demonstration.','2026-12-20 10:00:00',NULL,NULL,NULL),
(262,439,134,'Supplement','Counterparty','Completed','[DEMO-SEED C012 CR-7] [DEMO] Supplement change request created for the demonstration.','2026-08-23 10:00:00','Demo completion: supporting documents received.',129,'2026-08-29 15:00:00'),
(263,440,135,'Revision','Internal','Cancelled','[DEMO-SEED C013 CR-8] [DEMO] Revision change request created for the demonstration.','2026-08-18 10:00:00',NULL,NULL,NULL),
(264,441,136,'ExternalReview','Counterparty','Pending','[DEMO-SEED C014 CR-9] [DEMO] ExternalReview change request created for the demonstration.','2026-08-13 10:00:00',NULL,NULL,NULL),
(265,442,133,'Supplement','Internal','InProgress','[DEMO-SEED C015 CR-10] [DEMO] Supplement change request created for the demonstration.','2026-08-08 10:00:00',NULL,NULL,NULL),
(266,443,134,'Revision','Counterparty','Completed','[DEMO-SEED C016 CR-11] [DEMO] Revision change request created for the demonstration.','2026-08-03 10:00:00','Demo completion: supporting documents received.',129,'2026-08-09 15:00:00'),
(267,444,135,'ExternalReview','Internal','Cancelled','[DEMO-SEED C017 CR-12] [DEMO] ExternalReview change request created for the demonstration.','2026-07-29 10:00:00',NULL,NULL,NULL);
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
(39,34,1,'/storage/documents/VM-2026-009_MainContract_20261211_115748_388fb432.pdf',1084609,'0ce54f7aa4bfc4a40b01b4feff0ac08be23414613ca34bb295fc382727ab0e9b',1,'Generated from structured contract content',1,'2026-12-11 17:57:48'),
(860,840,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_MainContract_v1_DEMO.pdf',1054896,'c0f57f14454619a4a4695165cfadfcde88865cac53d36d558d4714fc93c50fcf',133,'Demo initial version.',1,'2026-11-26 12:00:00'),
(861,841,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_BankGuarantee_v1_DEMO.pdf',1054931,'f55207583975db93f834c75a3fe6de2fc05f6680339ab4f0e68d8267b9572978',133,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(862,842,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_Other_v1_DEMO.pdf',1054892,'d4c3426d6f73f88ca9ddef911c9408ae81b1e9a2fb4f5d7e379a4a3938bf587c',133,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(863,843,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_MainContract_v1_DEMO.pdf',1054980,'94c238df61edfdfc87a8d8b5956a3f455a68c37659a6812679dec66ce27ec82c',134,'Demo initial version.',1,'2026-11-21 12:00:00'),
(864,844,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_Other_v1_DEMO.pdf',1054967,'c095ea24a45d9d69fcf781bfa66d3cef74238d134217a5eeae7da64116ee9ddc',134,'Demo supporting document.',1,'2026-11-29 15:30:00'),
(865,845,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_Appendix_v1_DEMO.pdf',1054971,'80b214cb24a21587fd6564a86cac49ce1311e5fe425e3a3c735a157c707e5621',134,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(866,846,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_MainContract_v1_DEMO.pdf',1054985,'eca1e3edecb54367d61f098204f87982d0b7752bc96ae8e06150f79d9a8b947c',135,'Demo initial version.',1,'2026-11-16 12:00:00'),
(867,847,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_Appendix_v1_DEMO.pdf',1055031,'c1bb91acc20d945790a34acdda01239d3c10b2cce3cb39a3cc0e52321b80621d',135,'Demo supporting document.',1,'2026-11-24 15:30:00'),
(868,848,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_CargoInsurance_v1_DEMO.pdf',1055049,'626378693e841bd022482ddee617384b12d2f45ad1e58e4b6eb34fc9721a300e',135,'Demo supporting document.',1,'2026-11-30 15:30:00'),
(869,849,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_MainContract_v1_DEMO.pdf',1054837,'8a0eaaccd9cb5d9d7ead1671801f2744ffe8bc7652bcf88ecda7187fbe62b779',136,'Demo initial version.',1,'2026-11-11 12:00:00'),
(870,850,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_CargoInsurance_v1_DEMO.pdf',1054876,'7bc35a9b5c9880a03f50acb5f1b38f6e65b451305f6fe0b018e2cfccc3c59bce',136,'Demo supporting document.',1,'2026-11-19 15:30:00'),
(871,851,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_FoodSafetyCert_v1_DEMO.pdf',1054856,'3999afe5767048e08c4cb8efe4d78cfd74d9d62a17bf944c30609c9ca4c0c4c5',136,'Demo supporting document.',1,'2026-11-25 15:30:00'),
(872,852,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_MainContract_v1_DEMO.pdf',1054858,'d9642b0b91253c68e8bb8d69cc6cebed40991c54a0dd695c219d74641dee7b20',133,'Demo initial version.',1,'2026-11-06 12:00:00'),
(873,853,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_FoodSafetyCert_v1_DEMO.pdf',1054913,'23e88f6a80052196b03d5b53c09b8de6f535bd3338c6cbaeb87609d4d70ce2d1',133,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(874,854,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_BankGuarantee_v1_DEMO.pdf',1054858,'deacaa227bce136725b611236f644cfd2b95007e2514e74e096c639a08b2585a',133,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(875,855,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_MainContract_v1_DEMO.pdf',1054854,'fcb8ac62d11f878ec08c0b1765e865ec45500f49f98bdcbdc1bffa11ee0a5e7e',134,'Demo initial version.',1,'2026-10-27 12:00:00'),
(876,856,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_BankGuarantee_v1_DEMO.pdf',1054877,'8f24fd4a9d025dae4d01acb552cd547e4904e0ab82cb3b369c041dd0985f3777',134,'Demo supporting document.',1,'2026-11-04 15:30:00'),
(877,857,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_Other_v1_DEMO.pdf',1054815,'7cecf99ab7c40ef997d936e27d73a7be45e707e1272538aa692224ba49c66a8d',134,'Demo supporting document.',1,'2026-11-10 15:30:00'),
(878,858,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_MainContract_v1_DEMO.pdf',1054852,'d6d5f460e20e8b72db4cea6429c4d9eb051d90af904391f5a518a4cae5b838fd',137,'Demo initial version.',1,'2026-10-16 12:00:00'),
(879,859,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_Other_v1_DEMO.pdf',1054823,'b65741950bab461807bd1b9392591ea29eec4dd12046ad4d9fa13180b7c9e351',137,'Demo supporting document.',1,'2026-10-24 15:30:00'),
(880,860,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_MainContract_v1_DEMO.pdf',1054958,'d848ae065b8f13a14d14645ee67da4ebdc4768a8c1c37477e5370bc249e38e18',138,'Demo initial version.',1,'2026-10-11 12:00:00'),
(881,861,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_Appendix_v1_DEMO.pdf',1054934,'b3a17e36380a25c291ff35f5a3f361f2ac38dcd515e63ac4d8b7f5e3f748cc74',138,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(882,862,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_MainContract_v1_DEMO.pdf',1054904,'1dd71232722939d96d40255c697b290bcd4d49d87ca0e8d26284ab3a2a784569',133,'Demo initial version.',1,'2026-10-06 12:00:00'),
(883,863,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_CargoInsurance_v1_DEMO.pdf',1054991,'84450263e2ea67a9fee225415e92fecfe1ff19ee0b911fc05d52fc89b6fbfb1e',133,'Demo supporting document.',1,'2026-10-14 15:30:00'),
(884,864,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_MainContract_v1_DEMO.pdf',1054965,'419dc83ca5b3f16ef467d573c4a8e00c58a8324ff2f17affb0db674ccd65edbd',134,'Demo initial version.',1,'2026-10-01 12:00:00'),
(885,865,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_FoodSafetyCert_v1_DEMO.pdf',1055000,'05d7ed717a00525ab66d16f89a4ee6cf51e08b71cb2f5460962d4f22b7a8c793',134,'Demo supporting document.',1,'2026-10-09 15:30:00'),
(886,866,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_MainContract_v1_DEMO.pdf',1055016,'bda3ba9d983c0fda0b10b09df11cbb11e81fdd0419e4f7dbdaad4742a632d671',135,'Demo initial version.',1,'2026-09-21 12:00:00'),
(887,867,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_BankGuarantee_v1_DEMO.pdf',1055028,'f3abb1fce06e60eb9faebeaedb74c2a9d2067f57a8c62db42c84cca35c686bdb',135,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(888,868,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf',1054928,'021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d',134,'Demo initial version.',1,'2026-06-21 12:00:00'),
(889,869,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_Other_v1_DEMO.pdf',1054915,'acae19acd757478656be7c9d0c6a47bf729d8aef483e1e0d10be4dcabfacdda6',134,'Demo supporting document.',1,'2026-06-29 15:30:00'),
(890,870,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_Appendix_v1_DEMO.pdf',1054942,'0bc53bfc1db15e6ede48740d8a91e3091becad8faf7e6c104eff48711386fd9b',134,'Demo supporting document.',1,'2026-07-05 15:30:00'),
(891,871,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_MainContract_v1_DEMO.pdf',1054948,'2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60',135,'Demo initial version.',1,'2026-06-12 12:00:00'),
(892,872,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_Appendix_v1_DEMO.pdf',1054948,'105d9302ae5488742a8dc8c312d232beabe12b9a8122b8154b76ff97e04fbdad',135,'Demo supporting document.',1,'2026-06-20 15:30:00'),
(893,873,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_CargoInsurance_v1_DEMO.pdf',1055012,'58544d9cdac3744c987b64408d7113e735b752d2f0072fbf3456a06404a39cd0',135,'Demo supporting document.',1,'2026-06-26 15:30:00'),
(894,874,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_MainContract_v1_DEMO.pdf',1054962,'6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd',136,'Demo initial version.',1,'2026-06-03 12:00:00'),
(895,875,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_CargoInsurance_v1_DEMO.pdf',1055026,'9a7cc28cf51b6943cc8d7e086efcf84c2666710b0e591a57345bb8500047b69b',136,'Demo supporting document.',1,'2026-06-11 15:30:00'),
(896,876,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_FoodSafetyCert_v1_DEMO.pdf',1055029,'0fa229d25df340ccebac73359cdba42d0395152cb09b8b0077df4a86da7e4a8a',136,'Demo supporting document.',1,'2026-06-17 15:30:00'),
(897,877,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_MainContract_v1_DEMO.pdf',1054824,'114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940',133,'Demo initial version.',1,'2026-05-25 12:00:00'),
(898,878,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_FoodSafetyCert_v1_DEMO.pdf',1054833,'052bac73c45e55a52fb89757ceb70f5d7092d079db188999e0fcaff29aab6f94',133,'Demo supporting document.',1,'2026-06-02 15:30:00'),
(899,879,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_BankGuarantee_v1_DEMO.pdf',1054824,'779b0792498465b43e8e96ab74751d5bbe572c66077b4b0d066f2fc2df02f97c',133,'Demo supporting document.',1,'2026-06-08 15:30:00'),
(900,880,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_MainContract_v1_DEMO.pdf',1054881,'f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9',134,'Demo initial version.',1,'2026-05-16 12:00:00'),
(901,881,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_BankGuarantee_v1_DEMO.pdf',1054904,'563c932318dabbd8edbb8777e194751548eb4eb0120cf14d77fd85a8072b019c',134,'Demo supporting document.',1,'2026-05-24 15:30:00'),
(902,882,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_Other_v1_DEMO.pdf',1054865,'8d7c29174f2365ce4265c223aabb1e757b25976f1c875747396ea3e5c93bd4c2',134,'Demo supporting document.',1,'2026-05-30 15:30:00'),
(903,883,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_MainContract_v1_DEMO.pdf',1054872,'76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86',135,'Demo initial version.',1,'2026-05-07 12:00:00'),
(904,884,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_Other_v1_DEMO.pdf',1054838,'6aba64d890bd2151938ef52ae367706b72dcac1dc6516ae9c40d130ae311a9fa',135,'Demo supporting document.',1,'2026-05-15 15:30:00'),
(905,885,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_Appendix_v1_DEMO.pdf',1054842,'0bc5f5a9e8d0e7595edc8588ef277fca4901e741187f16fb513270c4ad54cdbc',135,'Demo supporting document.',1,'2026-05-21 15:30:00'),
(906,886,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_MainContract_v1_DEMO.pdf',1054889,'c18f8fe665bf9a37657bbcc5564951f9466208e0c237727956b5b1a5f30a43df',138,'Demo initial version.',1,'2026-04-28 12:00:00'),
(907,887,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_Appendix_v1_DEMO.pdf',1054842,'24d79e3d77a5d612f03df69c05f9b3406a541da22b3e50673aedda8488ea0208',138,'Demo supporting document.',1,'2026-05-06 15:30:00'),
(908,888,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_CargoInsurance_v1_DEMO.pdf',1054906,'edb9566964812b19e42887b3a460ad292bdd966e8474982811fd336f2c11be2f',138,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(909,889,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_MainContract_v1_DEMO.pdf',1054989,'ed49a3e0f5797474d1653d271782a09c3a432a9a4e344bb3870d9344d149e344',137,'Demo initial version.',1,'2026-04-19 12:00:00'),
(910,890,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_CargoInsurance_v1_DEMO.pdf',1055013,'aa40012b39d9c83213fca01f4b5378b54b62bd091a1d14ade29c839f8050078a',137,'Demo supporting document.',1,'2026-04-27 15:30:00'),
(911,891,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_FoodSafetyCert_v1_DEMO.pdf',1054947,'5f1b9e28484497484e2f87af40a59d5c72c9c4e412f01652973c4d7c9f505a45',137,'Demo supporting document.',1,'2026-05-03 15:30:00'),
(912,892,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_MainContract_v1_DEMO.pdf',1054927,'0b419151f84133018b52406b08c5428a0078a8beea92fb69a95cb9e8ec536f5a',133,'Demo initial version.',1,'2026-09-28 12:00:00'),
(913,893,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_FoodSafetyCert_v1_DEMO.pdf',1054925,'d1b832caa52092af5c85833b81a643bbb4c43bece6d6fcaeef3a51c2823a54c7',133,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(914,894,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_MainContract_v1_DEMO.pdf',1055011,'6819868240f673460bae910fb36faeba5e25205b7a0aa669c3d2ec5d1a6a5bf4',134,'Demo initial version.',1,'2026-09-26 12:00:00'),
(915,895,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_BankGuarantee_v1_DEMO.pdf',1054991,'1da71b55a4239d09a1269365cbdc1d89433c16644aaf57aee06734a536e9836f',134,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(916,896,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_MainContract_v1_DEMO.pdf',1055039,'3564680c4261ad34d2c44fb0daaeb8e38b44f263155d10065e863e9c88d2daab',135,'Demo initial version.',1,'2026-09-24 12:00:00'),
(917,897,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_Other_v1_DEMO.pdf',1054989,'35af8f2a6c0c4896df14b987e884a692bbbf2f30d47e8519cae764a1e48d85f5',135,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(918,898,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_MainContract_v1_DEMO.pdf',1054868,'963c5dffd6807da870338537cbd7f7b6c4ff37138205175b0028c8d78982fce4',136,'Demo initial version.',1,'2026-09-22 12:00:00'),
(919,899,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_Appendix_v1_DEMO.pdf',1054820,'01b0d95eafda584b98cddc1bad44e243c6d1e72d7265dfaa4417128a1659b8f3',136,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(920,900,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_MainContract_v1_DEMO.pdf',1054904,'ad7f4b6d36faffaa2c81b7a8dd465aa821c46bcc262236dff9c58835da95bff2',133,'Demo initial version.',1,'2026-09-20 12:00:00'),
(921,901,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_CargoInsurance_v1_DEMO.pdf',1054979,'e7e0494655228a740e689ad9ac1b022125bb08208c998d7b7eebef9e4727a7f2',133,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(922,902,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_FoodSafetyCert_v1_DEMO.pdf',1054913,'53ec39970711c5f1045990e51f0a048cffb2bebae52b93362369ad90a895bfbc',133,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(923,903,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_MainContract_v1_DEMO.pdf',1054900,'57e21e85f014748c7f07c56d553b5653ad5e0b9a48d216154595706c0b121492',134,'Demo initial version.',1,'2026-09-18 12:00:00'),
(924,904,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_FoodSafetyCert_v1_DEMO.pdf',1054909,'b25407d9eb2d37a4f957a68e60b4ec76a4f29f170bda20b0f98451945e6bb49b',134,'Demo supporting document.',1,'2026-09-26 15:30:00'),
(925,905,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_BankGuarantee_v1_DEMO.pdf',1054877,'dff75ba2cd8d99243a78d395c2c0d75f86794966de2631ae7c3bab529b80bf4a',134,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(926,906,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_MainContract_v1_DEMO.pdf',1054890,'e6c4f31c6004fc7163fe908218fafed05d91fa02b53d841ab7ff7a80f4f48ff1',137,'Demo initial version.',1,'2026-09-16 12:00:00'),
(927,907,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_BankGuarantee_v1_DEMO.pdf',1054877,'5d18b08e0c21c38d50c5d7d5cccaeb2a8c0cfc02565a2ab6e0c6d5a092576d3c',137,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(928,908,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_Other_v1_DEMO.pdf',1054838,'e70315406d32eddb27018561a939cfab18da8e9a820f7a034381e830ffe71d46',137,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(929,909,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_MainContract_v1_DEMO.pdf',1054973,'decb36e59ef2f7f0d8f0a584c6cb0f86970abd6193bddd7d987f56800df1672d',138,'Demo initial version.',1,'2026-09-14 12:00:00'),
(930,910,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_Other_v1_DEMO.pdf',1054922,'c885f4617f739c080750d5c1aba5cb62483fbda9ef16c6e8a33dab6bf8a66e18',138,'Demo supporting document.',1,'2026-09-22 15:30:00'),
(931,911,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_Appendix_v1_DEMO.pdf',1054949,'d81c179f4aa414f631a716e2afdb072a57205396338eb96dade5d3f7681edf4e',138,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(932,912,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_MainContract_v1_DEMO.pdf',1054927,'29d2a5bdfbbb64a5ddb513843fba5fb6c89976a750c4847e81ee90c3107cc1cb',133,'Demo initial version.',1,'2026-09-12 12:00:00'),
(933,913,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_Appendix_v1_DEMO.pdf',1054927,'4ed2fdb1dcafee6051ab3b1c8750f41dca6435ca6684e6920956eb1b9c5147dd',133,'Demo supporting document.',1,'2026-09-20 15:30:00'),
(934,914,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_MainContract_v1_DEMO.pdf',1054927,'05e46042692901d94905b067169eaf8c15b20f4564fd424b1be38d268b1916e8',134,'Demo initial version.',1,'2026-09-10 12:00:00'),
(935,915,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_CargoInsurance_v1_DEMO.pdf',1055002,'0f925f2174ff3ef6ebbb213a220ce8c06d60c6c1100ccde1386d5e9fdf210b46',134,'Demo supporting document.',1,'2026-09-18 15:30:00'),
(936,916,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_FoodSafetyCert_v1_DEMO.pdf',1054959,'4e568f75a3f1f1f7959c605fa3352dcf1cabb00e0311d96269d2e977f441f334',134,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(937,917,1,'/storage/demo_seed/contracts/VM-2026-046/VM-2026-046_MainContract_v1_DEMO.pdf',1054886,'b99821a89425ebee0756299df36b8dc73d763d875aaf56e9374d8edb23c05243',137,'Demo initial version.',1,'2025-11-12 12:00:00'),
(938,918,1,'/storage/demo_seed/contracts/VM-2026-047/VM-2026-047_MainContract_v1_DEMO.pdf',1054990,'30155cdb5f380e26719b2095cfc429dea147e2e335c7a80e2fa78c243795676f',136,'Demo initial version.',1,'2025-10-30 12:00:00'),
(939,919,1,'/storage/demo_seed/contracts/VM-2026-048/VM-2026-048_MainContract_v1_DEMO.pdf',1055008,'6e92e87d231a20376bba630d9662087ff8e374b6a77c070547c5a1fa6b399e07',140,'Demo initial version.',1,'2025-10-17 12:00:00'),
(940,920,1,'/storage/demo_seed/contracts/VM-2026-049/VM-2026-049_MainContract_v1_DEMO.pdf',1054919,'cd9af0b58ee78c013f8e853289e69c8c4cbc420ea11fe1871d7382e6d8f34a6c',141,'Demo initial version.',1,'2026-11-28 12:00:00'),
(941,921,1,'/storage/demo_seed/contracts/VM-2026-050/VM-2026-050_MainContract_v1_DEMO.pdf',1054892,'4bc2dc36a3c2723f21304941db7341aca90e2f130ad7ead214c5ab4b352aefc7',135,'Demo initial version.',1,'2026-11-15 12:00:00'),
(942,922,1,'/storage/demo_seed/contracts/VM-2026-051/VM-2026-051_MainContract_v1_DEMO.pdf',1054946,'2bd53a93fb0fb467048d5600612b6d11aed1f5bae45644cbefa5ce53e6ccc3c7',138,'Demo initial version.',1,'2026-11-02 12:00:00'),
(943,923,1,'/storage/demo_seed/contracts/VM-2026-052/VM-2026-052_MainContract_v1_DEMO.pdf',1054947,'bd809cf43b288547d68bb5c71a4ec0284295561e48cc828819baed366dce501f',133,'Demo initial version.',1,'2026-10-20 12:00:00'),
(944,924,1,'/storage/demo_seed/contracts/VM-2026-053/VM-2026-053_MainContract_v1_DEMO.pdf',1054886,'4b0843567825c36fb9a30c520030291d19a027dd7c131303d7d29071a815cf7b',140,'Demo initial version.',1,'2026-10-07 12:00:00'),
(945,925,1,'/storage/demo_seed/contracts/VM-2026-054/VM-2026-054_MainContract_v1_DEMO.pdf',1055023,'27dee17cfad6562ebf2df1aa4e5a5627cb46d854976fa067c9ab03b38a7caf57',141,'Demo initial version.',1,'2026-09-24 12:00:00'),
(946,926,1,'/storage/demo_seed/contracts/VM-2026-055/VM-2026-055_MainContract_v1_DEMO.pdf',1054967,'68ecf9e7f4da6ec6650c59a5313d077555f9321b2f7404263f4dd6026c46d143',136,'Demo initial version.',1,'2026-09-11 12:00:00'),
(947,927,1,'/storage/demo_seed/contracts/VM-2026-056/VM-2026-056_MainContract_v1_DEMO.pdf',1054936,'0184ca9aeb31723cd0d512c66affafbb941487407b1349b9607481ecfdd7a892',137,'Demo initial version.',1,'2026-08-29 12:00:00'),
(948,928,1,'/storage/demo_seed/contracts/VM-2026-057/VM-2026-057_MainContract_v1_DEMO.pdf',1055022,'e1b0d6c7863c29911a800199d80169666d6cdf22216f0f0667af93da2addddb3',134,'Demo initial version.',1,'2026-08-16 12:00:00'),
(949,929,1,'/storage/demo_seed/contracts/VM-2026-058/VM-2026-058_MainContract_v1_DEMO.pdf',1054922,'ec0f75498ce5242431694f6ad6417c96ba50651a8a618293d4a9656b352c3670',140,'Demo initial version.',1,'2026-08-03 12:00:00'),
(950,930,1,'/storage/demo_seed/contracts/VM-2026-059/VM-2026-059_MainContract_v1_DEMO.pdf',1054925,'d44b8528eec207dc447715901486a0b93b78edf0ce37ac3f39d47d7f9021af27',139,'Demo initial version.',1,'2026-07-21 12:00:00'),
(951,931,1,'/storage/demo_seed/contracts/VM-2026-060/VM-2026-060_MainContract_v1_DEMO.pdf',1055004,'4d980f028beab0bbb09fa068a28ec62a92973a3899fdf9d3d4e6466ac53f57b6',133,'Demo initial version.',1,'2026-07-08 12:00:00'),
(952,932,1,'/storage/demo_seed/contracts/VM-2026-061/VM-2026-061_MainContract_v1_DEMO.pdf',1054937,'85cc804fb2ab3ced4d03186d167ae73144fbd968421888b2fc8b17035ada403f',138,'Demo initial version.',1,'2026-12-07 12:00:00'),
(953,933,1,'/storage/demo_seed/contracts/VM-2026-062/VM-2026-062_MainContract_v1_DEMO.pdf',1054836,'b5583fd702cc5aa6f0428dd7b89e965af917506b1be5bb01e57ba8e6513cb13d',142,'Demo initial version.',1,'2026-12-06 12:00:00'),
(954,934,1,'/storage/demo_seed/contracts/VM-2026-063/VM-2026-063_MainContract_v1_DEMO.pdf',1054761,'a46e03c6bae07eea9685e3f5a6e7d06f5e08c986689f2f37557db865c0a017fd',138,'Demo initial version.',1,'2026-12-05 12:00:00'),
(955,935,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_MainContract_v1_DEMO.pdf',1054933,'3fce2f49452d5f1037ff9597c5d2c66cdb25dab3a42cccb22f5c9c2b4a389fdf',139,'Demo initial version.',1,'2026-12-01 12:00:00'),
(956,936,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_Appendix_v1_DEMO.pdf',1054931,'86e43069de6830becc3747b0830624a38c8ec9089aeafd41f28cdcb675c28739',139,'Demo supporting document.',1,'2026-12-09 15:30:00'),
(957,937,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_MainContract_v1_DEMO.pdf',1054860,'2c7dd56e435feb7488cca4709c77476e6f8fbae2c0a6555bc1c8dacf371b1790',134,'Demo initial version.',1,'2026-11-30 12:00:00'),
(958,938,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_CargoInsurance_v1_DEMO.pdf',1054935,'040a50ea77e8d77d008f3b80afb6b795f143ecd8e4b87507fc1475046984e214',134,'Demo supporting document.',1,'2026-12-08 15:30:00'),
(959,939,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_MainContract_v1_DEMO.pdf',1054868,'ef4051478951b7d43866242e2d9db298661a0126b1ea45fb7c7f48a1722df13c',135,'Demo initial version.',1,'2026-11-29 12:00:00'),
(960,940,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_FoodSafetyCert_v1_DEMO.pdf',1054916,'bc97611e864a053602a5ad0d3e112a122707a74a58d956ab5cdb9c8725749d7b',135,'Demo supporting document.',1,'2026-12-07 15:30:00'),
(961,941,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_MainContract_v1_DEMO.pdf',1054930,'2d7261be1f7fbf9eabf8d0c975258f4807ed8e5ece8c987cfcd10ef8544887d1',142,'Demo initial version.',1,'2026-11-28 12:00:00'),
(962,942,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_BankGuarantee_v1_DEMO.pdf',1054930,'3c3ad607750cb2f41d2939074d35a97c2f95ad55294aae9448d1aecd80afd977',142,'Demo supporting document.',1,'2026-12-06 15:30:00'),
(963,943,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_MainContract_v1_DEMO.pdf',1054917,'66851377862646011b0a362e5a8a9cd67d3544566fbf8cd9820f9070f9eb356d',137,'Demo initial version.',1,'2026-11-27 12:00:00'),
(964,944,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_Other_v1_DEMO.pdf',1054885,'8240e3aba3337a42486fb820074d1fd0940ee2db6afb2c39d8747c657fff62f0',137,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(965,945,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_MainContract_v1_DEMO.pdf',1054934,'5dcc0a115336e1802401b05a0dcc1ae067afe41f82093c6206e8fbb2605b812e',138,'Demo initial version.',1,'2026-11-26 12:00:00'),
(966,946,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_Appendix_v1_DEMO.pdf',1054960,'f4ee57448c5e1ad22f8dedc0f87681f9cd42c307a36515bdda7461d0f35a8fb9',138,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(967,947,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_MainContract_v1_DEMO.pdf',1054912,'be98e786adc8ae80d715d2a104f903b5a5e00c35efbc680bef184f06dbee97c9',135,'Demo initial version.',1,'2026-11-25 12:00:00'),
(968,948,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_CargoInsurance_v1_DEMO.pdf',1054969,'40a700585b5b607d7006c2690bb6d6ee739d354a3a85086f99000beecc7e2979',135,'Demo supporting document.',1,'2026-12-03 15:30:00'),
(969,949,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_MainContract_v1_DEMO.pdf',1055004,'c040a337fe38454d56b3b8f3bc38c26f21836ff9a261f334d1abd16dbff3d695',136,'Demo initial version.',1,'2026-11-24 12:00:00'),
(970,950,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_FoodSafetyCert_v1_DEMO.pdf',1054957,'7650338d661b83c4d4d8ee82a313a14d8e51a4d8f0f9c2365ec63acd01b9a799',136,'Demo supporting document.',1,'2026-12-02 15:30:00'),
(971,951,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_MainContract_v1_DEMO.pdf',1054895,'44e95be0ccf3f38dc3a48a792772115a89395176be1b3b0c8857fc6bf489790d',142,'Demo initial version.',1,'2026-11-23 12:00:00'),
(972,952,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_BankGuarantee_v1_DEMO.pdf',1054922,'2a12f09641fd0b4cfbda510b616f92ac70f4658b987201a237e1c811faa7077e',142,'Demo supporting document.',1,'2026-12-01 15:30:00'),
(973,953,1,'/storage/demo_seed/contracts/VM-2026-073/VM-2026-073_MainContract_v1_DEMO.pdf',1054878,'5507dd680fe3ea4e8ed9338de7091950fde00969569890890823717302d23441',138,'Demo initial version.',1,'2026-11-22 12:00:00'),
(974,954,1,'/storage/demo_seed/contracts/VM-2026-074/VM-2026-074_MainContract_v1_DEMO.pdf',1054998,'fcce797ae7324ab77a6443224a70cece2256e163db97a95cd50f427b477d44d7',137,'Demo initial version.',1,'2026-11-21 12:00:00'),
(975,955,1,'/storage/demo_seed/contracts/VM-2026-075/VM-2026-075_MainContract_v1_DEMO.pdf',1054980,'c1e3a5b5215008f196779ca49ff76254625ae0822871085a6ab00be1fe3995e3',136,'Demo initial version.',1,'2026-11-20 12:00:00'),
(976,956,1,'/storage/demo_seed/contracts/VM-2026-076/VM-2026-076_MainContract_v1_DEMO.pdf',1055014,'5f2413518faddb341d828a37e0523cd2f41b2c9288e952eaac27c9a47a019382',133,'Demo initial version.',1,'2026-11-19 12:00:00'),
(977,957,1,'/storage/demo_seed/contracts/VM-2026-077/VM-2026-077_MainContract_v1_DEMO.pdf',1054907,'e91929a04306fb232b7cc0d74ed92db1e2899582eee71fae5ee97bd6d6379f02',142,'Demo initial version.',1,'2026-11-18 12:00:00'),
(978,958,1,'/storage/demo_seed/contracts/VM-2026-078/VM-2026-078_MainContract_v1_DEMO.pdf',1054986,'3f796952d4854746d537ddb73d0356417be664301119553e065cf4ec16442051',141,'Demo initial version.',1,'2026-11-17 12:00:00'),
(979,959,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_MainContract_v1_DEMO.pdf',1054932,'c5a24fb632a35c99708ac02f77fa705b69a70e8b72ba46bca81ebe0063af9a30',138,'Demo initial version.',1,'2025-11-03 12:00:00'),
(980,960,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_Appendix_v1_DEMO.pdf',1054959,'c6768f956d3172ddd59ece8f325a18934f4f6799995af3a3781afd2f28127de5',138,'Demo supporting document.',1,'2025-11-11 15:30:00'),
(981,961,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_MainContract_v1_DEMO.pdf',1054890,'5c22d21dee74cfca29bd9a18557b9781c5f4b7c9510ef2cb8fe5b1c658ad20f6',137,'Demo initial version.',1,'2025-10-21 12:00:00'),
(982,962,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_CargoInsurance_v1_DEMO.pdf',1054937,'d30ebf564fbe796ef5b3ff6c4a32494b3180168e9146d90d441f94d030ee5ed2',137,'Demo supporting document.',1,'2025-10-29 15:30:00'),
(983,963,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_MainContract_v1_DEMO.pdf',1054936,'0b705480db1978425ecf29ee0ff699b45c8ae580906094631dd779688c6ba504',134,'Demo initial version.',1,'2026-12-02 12:00:00'),
(984,964,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_FoodSafetyCert_v1_DEMO.pdf',1054952,'21e3c4a5f8d4f74f0ad048455dce0a7c8d92c7751f4249d3317f4b89116679f9',134,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(985,965,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v1_DEMO.pdf',1055017,'6d5d5461da5655ad23d48bc0bc2f89ab9de06d704465e8c2fce7791782b44af6',140,'Demo initial version.',0,'2026-11-19 12:00:00'),
(986,965,2,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v2_DEMO.pdf',1055046,'b046b913522ef2d99c29117d4fab66bd6532eabb439f242c0d0b1386e2fea9cb',140,'Demo revised version.',1,'2026-11-28 12:00:00'),
(987,966,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_BankGuarantee_v1_DEMO.pdf',1054997,'fedfdbaac0538a25724f7396b59acc47f10b0946475e99b4b17ba6dde4c3c847',140,'Demo supporting document.',1,'2026-11-27 15:30:00'),
(988,967,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_MainContract_v1_DEMO.pdf',1054897,'9097dcb72bc5ae031c50e63aac9b01022787482a5af4be9b0ac33930de4ad5dc',141,'Demo initial version.',1,'2026-11-06 12:00:00'),
(989,968,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_Other_v1_DEMO.pdf',1054888,'111c04c74fdcbb7d169d7dcbfa93e4897c4d3d0d4833b924608a562cf26dfa24',141,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(990,969,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_Appendix_v1_DEMO.pdf',1054892,'3915e7f857620fd3c4d4e9791bcfa5de4b7d4a137747f24eec03be2030f02522',141,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(991,970,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_MainContract_v1_DEMO.pdf',1054919,'46a2a9784590f293f761d9aa405ae3fc35393ba8f255650b448544262b1520bf',133,'Demo initial version.',1,'2026-10-24 12:00:00'),
(992,971,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_Appendix_v1_DEMO.pdf',1054919,'e31639d2025de021a7d5f66363fa91fda7f1400a2c679bc778b8b0e94be78749',133,'Demo supporting document.',1,'2026-11-01 15:30:00'),
(993,972,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_CargoInsurance_v1_DEMO.pdf',1055006,'bb2e52f65bdbc05cf80a28bcecbbc8ce3e08cf185614636c21af0b83ac536f4d',133,'Demo supporting document.',1,'2026-11-07 15:30:00'),
(994,973,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_MainContract_v1_DEMO.pdf',1054966,'3dd40af3086b271d97afa2dc6ff50cb7eeba1157247510622253a213eb6787cf',138,'Demo initial version.',1,'2026-10-11 12:00:00'),
(995,974,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_CargoInsurance_v1_DEMO.pdf',1055013,'d2689caac0e15d8d267dc9f9c8507d2fbeb1003e83112cae1015ac30c020da81',138,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(996,975,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_FoodSafetyCert_v1_DEMO.pdf',1054970,'b814ae437f5a807f346569667e2738a1764880958c945111238747fa6b26d684',138,'Demo supporting document.',1,'2026-10-25 15:30:00'),
(997,976,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v1_DEMO.pdf',1054986,'66ac196d684e2851cf29bbeea70b48a076137336ccfb02ede22124402ca9b5de',135,'Demo initial version.',0,'2026-09-28 12:00:00'),
(998,976,2,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v2_DEMO.pdf',1055038,'87ecd059fb1b815399c923e1e0641c67358f4f4f7da165ad5e5423c96ec898dc',135,'Demo revised version.',1,'2026-10-07 12:00:00'),
(999,977,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_FoodSafetyCert_v1_DEMO.pdf',1054959,'419e87b13c0e067a47d9cf42cd708a89671c8442123770bcdf3ce2a4459a44ab',135,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(1000,978,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_BankGuarantee_v1_DEMO.pdf',1054927,'2ee2947ec343ab4022c4b85805c28f1a8f1f5c5d64fe5bf69521aeaaabf4efba',135,'Demo supporting document.',1,'2026-10-12 15:30:00'),
(1001,979,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_MainContract_v1_DEMO.pdf',1054924,'74d542bc60a926b70a0ac43543dfada5787a7014cafcfd499f71dc0129e00b45',140,'Demo initial version.',1,'2026-09-15 12:00:00'),
(1002,980,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_BankGuarantee_v1_DEMO.pdf',1054924,'9e3cdc049a01cccdc1f49c8f57c7874bccbf25aa225d86f30066cc20ea5bf412',140,'Demo supporting document.',1,'2026-09-23 15:30:00'),
(1003,981,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_Other_v1_DEMO.pdf',1054885,'e477b02fbb048a3a90bb5db36c46e9b2f01d6e0948e6ec42a0b4f093dbb870a4',140,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(1004,982,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_MainContract_v1_DEMO.pdf',1054980,'8397ee8f1e7c7077a5453fa712c882e87949f13943576f002e5170b88c5a210d',141,'Demo initial version.',1,'2026-09-02 12:00:00'),
(1005,983,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_Other_v1_DEMO.pdf',1054968,'710f3cb63fe72a77ecbb403b77d284fcb539dfea419bed908a7612126432c860',141,'Demo supporting document.',1,'2026-09-10 15:30:00'),
(1006,984,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_Appendix_v1_DEMO.pdf',1054972,'3df53f9cf85f56c98b8bb3d8a95129cef5f967ad594428d0bda4c6a77f0ad012',141,'Demo supporting document.',1,'2026-09-16 15:30:00'),
(1007,985,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_MainContract_v1_DEMO.pdf',1055003,'bd0b5660d60ae2513ff71a42bc93ed461d00544fd3d966e4e8457ae895c5fe3f',134,'Demo initial version.',1,'2026-08-20 12:00:00'),
(1008,986,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_Appendix_v1_DEMO.pdf',1054971,'4a3b4f45e5c652a89a4a86d8adc8a0ed05e7bd0480aac862fafe938151fca208',134,'Demo supporting document.',1,'2026-08-28 15:30:00'),
(1009,987,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_CargoInsurance_v1_DEMO.pdf',1055035,'53424457efd2b742664b42aef1e28574ac356fe2369f58ac81236b84ff80bc59',134,'Demo supporting document.',1,'2026-09-03 15:30:00'),
(1010,988,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v1_DEMO.pdf',1054948,'156fe59748ff691aad5f9375b51700f2ad101f6fe0cdce0a795e5e075f09ff6d',137,'Demo initial version.',0,'2026-08-07 12:00:00'),
(1011,988,2,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v2_DEMO.pdf',1054977,'5b81733aba2cab5a6ca95e4ebc35f8aca2aa1ad3f640863adb2b90c9e9d276f7',137,'Demo revised version.',1,'2026-08-16 12:00:00'),
(1012,989,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_CargoInsurance_v1_DEMO.pdf',1054964,'11d4c36439104bd788abc272bd2d4cf652f7015933e31ff31c39cce6b2df69bc',137,'Demo supporting document.',1,'2026-08-15 15:30:00'),
(1013,990,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_FoodSafetyCert_v1_DEMO.pdf',1054921,'97fbc85cffbf503f93f1561e64de947f042a8a6b664e5aee10e0cae8505dbb3a',137,'Demo supporting document.',1,'2026-08-21 15:30:00'),
(1014,991,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_MainContract_v1_DEMO.pdf',1055034,'2883b3ae696b8b09f8402dce77c9ca625a9fd26b2454f481c26093e3e5a2bce4',136,'Demo initial version.',1,'2026-07-25 12:00:00'),
(1015,992,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_FoodSafetyCert_v1_DEMO.pdf',1055019,'4327c6faacb5f0e484fa20e458f46d4c0a679443e2962d5ed2065adfe80f2b71',136,'Demo supporting document.',1,'2026-08-02 15:30:00'),
(1016,993,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_BankGuarantee_v1_DEMO.pdf',1054987,'e7d63d6f46e5ac44742c4001afe8f3b7790432988e6954302de7c57c6a08b319',136,'Demo supporting document.',1,'2026-08-08 15:30:00'),
(1017,994,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_MainContract_v1_DEMO.pdf',1054895,'d31ab0f5eecbb6e0f5defa69da86b6925dd3e74bd78aed2edc292664d5d25bce',140,'Demo initial version.',1,'2026-07-12 12:00:00'),
(1018,995,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_BankGuarantee_v1_DEMO.pdf',1054906,'18803846198b888eed7869a8a2be3bd5ec5a057af0c76ca371744f90e950540c',140,'Demo supporting document.',1,'2026-07-20 15:30:00'),
(1019,996,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_Other_v1_DEMO.pdf',1054867,'ca9e5f5a52a5a90866a8b6a3a761b1b8c61550c843129f754a7da34b41a9db2a',140,'Demo supporting document.',1,'2026-07-26 15:30:00'),
(1020,997,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_MainContract_v1_DEMO.pdf',1054929,'5c079c3820fc72937d9e9dd3708478d3ea2977da216ae35e4d1bb14ef11b3c0f',139,'Demo initial version.',1,'2025-04-29 12:00:00'),
(1021,998,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_Other_v1_DEMO.pdf',1054901,'1364c45d14762bfab12b084c38964f786d7aa7b271c9282ab30f79ecaa881ad2',139,'Demo supporting document.',1,'2025-05-07 15:30:00'),
(1022,999,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_MainContract_v1_DEMO.pdf',1055054,'b084de91cdad2e7a6a56881173cb13800b8fca34a7b35644061ff46d528f114b',135,'Demo initial version.',1,'2025-04-28 12:00:00'),
(1023,1000,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_Appendix_v1_DEMO.pdf',1055054,'1cb353ad2cc80012b1131bae90b2f80d67a7d9461bb2d3153bdb76cf922df2bc',135,'Demo supporting document.',1,'2025-05-06 15:30:00');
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
(13,'VNM-EXT-013','Công ty TNHH Bao bì Bình Dương','Supplier','3700640013','KCN Mỹ Phước 2, Thị xã Bến Cát, Tỉnh Bình Dương','phuong.tran@binhduong-packaging.example','(0274) 355 0013','Trần Thị Phương','3700640013 do Sở KH&ĐT Tỉnh Bình Dương cấp','Active',NULL,'VNM-104','2024-01-10 09:00:00','VNM-001','2024-01-11 10:00:00'),
(184,'VNM-DM-001','Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)','Supplier','DMTAX00000001','Số 11 Đường Đồng Khởi (địa chỉ hư cấu), Lâm Đồng','cp01@demo.partner.example','02838000001','Đại diện Hư cấu 1','DEMO-FICTIONAL-BL-0001','Active',NULL,'DM-PRC-01','2026-05-08 09:15:00','DM-ADM-01','2026-05-11 11:30:00'),
(185,'VNM-DM-002','Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)','Supplier','DMTAX00000002','Số 12 Đường Đồng Khởi (địa chỉ hư cấu), Sóc Trăng','cp02@demo.partner.example','02838000002','Đại diện Hư cấu 2','DEMO-FICTIONAL-BL-0002','Active',NULL,'DM-PRC-01','2026-05-11 09:15:00','DM-ADM-01','2026-05-14 11:30:00'),
(186,'VNM-DM-003','Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)','Supplier','DMTAX00000003','Số 13 Đường Đồng Khởi (địa chỉ hư cấu), Gia Lai','cp03@demo.partner.example','02838000003','Đại diện Hư cấu 3','DEMO-FICTIONAL-BL-0003','Active',NULL,'DM-PRC-01','2026-05-14 09:15:00','DM-ADM-01','2026-05-17 11:30:00'),
(187,'VNM-DM-004','Bao bì Sinh học Xanh Việt (Demo)','Supplier','DMTAX00000004','Số 14 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp04@demo.partner.example','02838000004','Đại diện Hư cấu 4','DEMO-FICTIONAL-BL-0004','Active',NULL,'DM-PRC-01','2026-05-17 09:15:00','DM-ADM-01','2026-05-20 11:30:00'),
(188,'VNM-DM-005','Công ty TNHH Bao bì Giấy Tân Tiến (Demo)','Supplier','DMTAX00000005','Số 15 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp05@demo.partner.example','02838000005','Đại diện Hư cấu 5','DEMO-FICTIONAL-BL-0005','Active',NULL,'DM-PRC-01','2026-05-20 09:15:00','DM-ADM-01','2026-05-23 11:30:00'),
(189,'VNM-DM-006','Nhựa Kỹ thuật Sài Gòn Xanh (Demo)','Supplier','DMTAX00000006','Số 16 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp06@demo.partner.example','02838000006','Đại diện Hư cấu 6','DEMO-FICTIONAL-BL-0006','Active',NULL,'DM-PRC-01','2026-05-23 09:15:00','DM-ADM-01','2026-05-26 11:30:00'),
(190,'VNM-DM-007','Vận tải Lạnh Miền Nam Xanh (Demo)','ServiceProvider','DMTAX00000007','Số 17 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp07@demo.partner.example','02838000007','Đại diện Hư cấu 7','DEMO-FICTIONAL-BL-0007','Active',NULL,'DM-PRC-01','2026-05-26 09:15:00','DM-ADM-01','2026-05-29 11:30:00'),
(191,'VNM-DM-008','Logistics Đường biển Hải Phòng Xanh (Demo)','ServiceProvider','DMTAX00000008','Số 18 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp08@demo.partner.example','02838000008','Đại diện Hư cấu 8','DEMO-FICTIONAL-BL-0008','Active',NULL,'DM-PRC-01','2026-05-29 09:15:00','DM-ADM-01','2026-06-01 11:30:00'),
(192,'VNM-DM-009','Kho vận Thông minh Bình Dương (Demo)','ServiceProvider','DMTAX00000009','Số 19 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp09@demo.partner.example','02838000009','Đại diện Hư cấu 9','DEMO-FICTIONAL-BL-0009','Active',NULL,'DM-PRC-01','2026-06-01 09:15:00','DM-ADM-01','2026-06-04 11:30:00'),
(193,'VNM-DM-010','Giao nhận Hàng không Tân Sơn Xanh (Demo)','ServiceProvider','DMTAX00000010','Số 20 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp10@demo.partner.example','02838000010','Đại diện Hư cấu 10','DEMO-FICTIONAL-BL-0010','Active',NULL,'DM-PRC-01','2026-06-04 09:15:00','DM-ADM-01','2026-06-07 11:30:00'),
(194,'VNM-DM-011','Thiết bị Chế biến Sữa Toàn Cầu (Demo)','Supplier','DMTAX00000011','Số 21 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp11@demo.partner.example','02838000011','Đại diện Hư cấu 11','DEMO-FICTIONAL-BL-0011','Active',NULL,'DM-PRC-01','2026-06-07 09:15:00','DM-ADM-01','2026-06-10 11:30:00'),
(195,'VNM-DM-012','Cơ khí Chính xác Đà Nẵng Xanh (Demo)','Supplier','DMTAX00000012','Số 22 Đường Đồng Khởi (địa chỉ hư cấu), Đà Nẵng','cp12@demo.partner.example','02838000012','Đại diện Hư cấu 12','DEMO-FICTIONAL-BL-0012','Active',NULL,'DM-PRC-01','2026-06-10 09:15:00','DM-ADM-01','2026-06-13 11:30:00'),
(196,'VNM-DM-013','Thiết bị Làm lạnh Công nghiệp Việt (Demo)','Supplier','DMTAX00000013','Số 23 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp13@demo.partner.example','02838000013','Đại diện Hư cấu 13','DEMO-FICTIONAL-BL-0013','Active',NULL,'DM-PRC-01','2026-06-13 09:15:00','DM-ADM-01','2026-06-16 11:30:00'),
(197,'VNM-DM-014','Bảo trì Công nghiệp Thăng Long Xanh (Demo)','ServiceProvider','DMTAX00000014','Số 24 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp14@demo.partner.example','02838000014','Đại diện Hư cấu 14','DEMO-FICTIONAL-BL-0014','Active',NULL,'DM-PRC-01','2026-06-16 09:15:00','DM-ADM-01','2026-06-19 11:30:00'),
(198,'VNM-DM-015','Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)','ServiceProvider','DMTAX00000015','Số 25 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp15@demo.partner.example','02838000015','Đại diện Hư cấu 15','DEMO-FICTIONAL-BL-0015','Active',NULL,'DM-PRC-01','2026-06-19 09:15:00','DM-ADM-01','2026-06-22 11:30:00'),
(199,'VNM-DM-016','Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)','ServiceProvider','DMTAX00000016','Số 26 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp16@demo.partner.example','02838000016','Đại diện Hư cấu 16','DEMO-FICTIONAL-BL-0016','Active',NULL,'DM-PRC-01','2026-06-22 09:15:00','DM-ADM-01','2026-06-25 11:30:00'),
(200,'VNM-DM-017','Công nghệ Phần mềm Sao Mai (Demo)','ServiceProvider','DMTAX00000017','Số 27 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp17@demo.partner.example','02838000017','Đại diện Hư cấu 17','DEMO-FICTIONAL-BL-0017','Active',NULL,'DM-PRC-01','2026-06-25 09:15:00','DM-ADM-01','2026-06-28 11:30:00'),
(201,'VNM-DM-018','Giải pháp Dữ liệu Đám mây Việt (Demo)','ServiceProvider','DMTAX00000018','Số 28 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp18@demo.partner.example','02838000018','Đại diện Hư cấu 18','DEMO-FICTIONAL-BL-0018','Active',NULL,'DM-PRC-01','2026-06-28 09:15:00','DM-ADM-01','2026-07-01 11:30:00'),
(202,'VNM-DM-019','Tự động hóa Nhà máy Số (Demo)','ServiceProvider','DMTAX00000019','Số 29 Đường Đồng Khởi (địa chỉ hư cấu), Bắc Ninh','cp19@demo.partner.example','02838000019','Đại diện Hư cấu 19','DEMO-FICTIONAL-BL-0019','Active',NULL,'DM-PRC-01','2026-07-01 09:15:00','DM-ADM-01','2026-07-04 11:30:00'),
(203,'VNM-DM-020','An ninh mạng Toàn Cầu Xanh (Demo)','ServiceProvider','DMTAX00000020','Số 30 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp20@demo.partner.example','02838000020','Đại diện Hư cấu 20','DEMO-FICTIONAL-BL-0020','Active',NULL,'DM-PRC-01','2026-07-04 09:15:00','DM-ADM-01','2026-07-07 11:30:00'),
(204,'VNM-DM-021','Truyền thông Thương hiệu Á Châu Xanh (Demo)','ServiceProvider','DMTAX00000021','Số 31 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp21@demo.partner.example','02838000021','Đại diện Hư cấu 21','DEMO-FICTIONAL-BL-0021','Active',NULL,'DM-PRC-01','2026-07-07 09:15:00','DM-ADM-01','2026-07-10 11:30:00'),
(205,'VNM-DM-022','Quảng cáo Số Sáng Tạo Việt (Demo)','ServiceProvider','DMTAX00000022','Số 32 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp22@demo.partner.example','02838000022','Đại diện Hư cấu 22','DEMO-FICTIONAL-BL-0022','Active',NULL,'DM-PRC-01','2026-07-10 09:15:00','DM-ADM-01','2026-07-13 11:30:00'),
(206,'VNM-DM-023','Nghiên cứu Thị trường Nam Á (Demo)','ServiceProvider','DMTAX00000023','Số 33 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp23@demo.partner.example','02838000023','Đại diện Hư cấu 23','DEMO-FICTIONAL-BL-0023','Active',NULL,'DM-PRC-01','2026-07-13 09:15:00','DM-ADM-01','2026-07-16 11:30:00'),
(207,'VNM-DM-024','Kho lạnh Thông minh Long An (Demo)','ServiceProvider','DMTAX00000024','Số 34 Đường Đồng Khởi (địa chỉ hư cấu), Long An','cp24@demo.partner.example','02838000024','Đại diện Hư cấu 24','DEMO-FICTIONAL-BL-0024','Active',NULL,'DM-PRC-01','2026-07-16 09:15:00','DM-ADM-01','2026-07-19 11:30:00'),
(208,'VNM-DM-025','Trung tâm Phân phối Miền Đông (Demo)','ServiceProvider','DMTAX00000025','Số 35 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp25@demo.partner.example','02838000025','Đại diện Hư cấu 25','DEMO-FICTIONAL-BL-0025','Active',NULL,'DM-PRC-01','2026-07-19 09:15:00','DM-ADM-01','2026-07-22 11:30:00'),
(209,'VNM-DM-026','Lưu kho Hàng khô Cần Thơ (Demo)','ServiceProvider','DMTAX00000026','Số 36 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp26@demo.partner.example','02838000026','Đại diện Hư cấu 26','DEMO-FICTIONAL-BL-0026','Active',NULL,'DM-PRC-01','2026-07-22 09:15:00','DM-ADM-01','2026-07-25 11:30:00'),
(210,'VNM-DM-027','Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)','ServiceProvider','DMTAX00000027','Số 37 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp27@demo.partner.example','02838000027','Đại diện Hư cấu 27','DEMO-FICTIONAL-BL-0027','Active',NULL,'DM-PRC-01','2026-07-25 09:15:00','DM-ADM-01','2026-07-28 11:30:00'),
(211,'VNM-DM-028','Phân tích Hóa lý Nguyên liệu Việt (Demo)','ServiceProvider','DMTAX00000028','Số 38 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp28@demo.partner.example','02838000028','Đại diện Hư cấu 28','DEMO-FICTIONAL-BL-0028','Active',NULL,'DM-PRC-01','2026-07-28 09:15:00','DM-ADM-01','2026-07-31 11:30:00'),
(212,'VNM-DM-029','Chứng nhận Chất lượng Quốc tế Xanh (Demo)','ServiceProvider','DMTAX00000029','Số 39 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp29@demo.partner.example','02838000029','Đại diện Hư cấu 29','DEMO-FICTIONAL-BL-0029','Active',NULL,'DM-PRC-01','2026-07-31 09:15:00','DM-ADM-01','2026-08-03 11:30:00'),
(213,'VNM-DM-030','Dịch vụ Hành chính Doanh nghiệp Việt (Demo)','ServiceProvider','DMTAX00000030','Số 40 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp30@demo.partner.example','02838000030','Đại diện Hư cấu 30','DEMO-FICTIONAL-BL-0030','Pending',NULL,'DM-PRC-01','2026-08-03 09:15:00',NULL,NULL),
(214,'VNM-DM-031','Tư vấn Nhân sự & Tiền lương (Demo)','ServiceProvider','DMTAX00000031','Số 41 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp31@demo.partner.example','02838000031','Đại diện Hư cấu 31','DEMO-FICTIONAL-BL-0031','Pending',NULL,'DM-PRC-01','2026-08-06 09:15:00',NULL,NULL),
(215,'VNM-DM-032','Phân phối Khu vực Đông Nam Bộ (Demo)','Customer','DMTAX00000032','Số 42 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp32@demo.partner.example','02838000032','Đại diện Hư cấu 32','DEMO-FICTIONAL-BL-0032','Active',NULL,'DM-PRC-01','2026-08-09 09:15:00','DM-ADM-01','2026-08-12 11:30:00'),
(216,'VNM-DM-033','Phân phối Kênh Hiện đại Miền Tây (Demo)','Customer','DMTAX00000033','Số 43 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp33@demo.partner.example','02838000033','Đại diện Hư cấu 33','DEMO-FICTIONAL-BL-0033','Active',NULL,'DM-PRC-01','2026-08-12 09:15:00','DM-ADM-01','2026-08-15 11:30:00'),
(217,'VNM-DM-034','Phân phối Kênh Truyền thống Miền Bắc (Demo)','Customer','DMTAX00000034','Số 44 Đường Đồng Khởi (địa chỉ hư cấu), Hải Dương','cp34@demo.partner.example','02838000034','Đại diện Hư cấu 34','DEMO-FICTIONAL-BL-0034','Rejected','Demo record: business license documentation incomplete.','DM-PRC-01','2026-08-15 09:15:00','DM-ADM-01','2026-08-18 11:30:00');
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
(3,'Logistics','Ban Logistics & Vận tải'),
(24,'Finance & Accounting','Demonstration department created by the demo seeder.'),
(25,'Marketing & Communications','Demonstration department created by the demo seeder.'),
(26,'Quality Assurance','Demonstration department created by the demo seeder.'),
(27,'IT & Digital','Demonstration department created by the demo seeder.');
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
(3,3,'Expired Demo Certificate C (FPT)','DEMO-FPT-0003','CN=Vinamilk Demo Signer C, O=Vinamilk, C=VN','CN=FPT Demo CA, O=FPT, C=VN','RSA',2048,NULL,'2025-11-06 20:40:27','2026-12-01 20:40:27','Active',NULL,NULL,NULL,'2026-12-11 20:40:27','2026-12-11 20:40:27'),
(52,1,'VNPT SmartCA – Demo Partner 01','DEMO-SEED-0001','CN=VNPT SmartCA – Demo Partner 01, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,143,'2026-04-15 08:00:00','2029-03-10 18:00:00','Active',NULL,NULL,129,'2026-04-15 08:05:00','2026-04-15 08:05:00'),
(53,2,'Viettel MySign – Demo Partner 02','DEMO-SEED-0002','CN=Viettel MySign – Demo Partner 02, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,144,'2026-05-15 08:00:00','2029-01-09 18:00:00','Active',NULL,NULL,129,'2026-05-15 08:05:00','2026-05-15 08:05:00'),
(54,1,'VNPT SmartCA – Demo Partner 03','DEMO-SEED-0003','CN=VNPT SmartCA – Demo Partner 03, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,145,'2026-06-14 08:00:00','2028-11-10 18:00:00','Active',NULL,NULL,129,'2026-06-14 08:05:00','2026-06-14 08:05:00'),
(55,2,'Viettel MySign – Demo Partner 04','DEMO-SEED-0004','CN=Viettel MySign – Demo Partner 04, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,146,'2026-07-04 08:00:00','2028-10-21 18:00:00','Active',NULL,NULL,129,'2026-07-04 08:05:00','2026-07-04 08:05:00'),
(56,1,'VNPT SmartCA – Demo Admin','DEMO-SEED-0005','CN=VNPT SmartCA – Demo Admin, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,129,'2026-02-14 08:00:00','2029-05-29 18:00:00','Active',NULL,NULL,129,'2026-02-14 08:05:00','2026-02-14 08:05:00'),
(57,2,'Viettel MySign – Demo Manager','DEMO-SEED-0006','CN=Viettel MySign – Demo Manager, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,130,'2026-02-24 08:00:00','2029-05-09 18:00:00','Active',NULL,NULL,129,'2026-02-24 08:05:00','2026-02-24 08:05:00'),
(58,1,'VNPT SmartCA – Demo Shared Signer','DEMO-SEED-0007','CN=VNPT SmartCA – Demo Shared Signer, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-07-14 08:00:00','2028-08-02 18:00:00','Active',NULL,NULL,129,'2026-07-14 08:05:00','2026-07-14 08:05:00'),
(59,1,'VNPT SmartCA – Demo Expired Certificate','DEMO-SEED-0008','CN=VNPT SmartCA – Demo Expired Certificate, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2024-06-24 08:00:00','2026-06-14 18:00:00','Active',NULL,NULL,129,'2024-06-24 08:05:00','2024-06-24 08:05:00'),
(60,1,'VNPT SmartCA – Demo Certificate to Revoke','DEMO-SEED-0009','CN=VNPT SmartCA – Demo Certificate to Revoke, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-08-13 08:00:00','2028-04-24 18:00:00','Revoked','2026-11-05 09:00:00','Demo scenario: certificate revoked before confirmation.',129,'2026-08-13 08:05:00','2026-12-11 21:38:30');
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
INSERT INTO `digitalsigningrecord` VALUES
(91,141,52,143,'Phạm Đức Long','Giám đốc Điều hành','external','2026-11-21 14:30:00','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','DEMO-A0A350ADC52C7DCF2DEEF6B001562AAFDB922D26431742110FA9E6F30AA70FAA','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00001_demo_20261211_153827_328718.pdf','b0c0282b3b14d73a475e83b288268ba797e931e2871249e5100b0b4bb95b0c77','Integrity Verified (Demo)','2026-11-21 14:30:00','2026-12-11 21:38:27'),
(92,142,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-11-12 14:30:00','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','DEMO-7D9FB4F0C4648F78C66E70B8F701A48B533E263E4DE2723E9A1AB57FBA4B4A59','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00002_demo_20261211_153827_9e7fe4.pdf','9d7c7a6e25c0a33242149631eb4d7757b1b32f752fc782282dbcb945bceb71eb','Integrity Verified (Demo)','2026-11-12 14:30:00','2026-12-11 21:38:27'),
(93,143,57,130,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-11-03 14:30:00','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','DEMO-947F253A51CC7E3FDFEEAB862B4C3E3B76A46BC417C13C2D883FDF81DE25B8A9','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00003_demo_20261211_153827_d11fce.pdf','0bf5285b326b1072cad3c5e727dade46fc38061f2b039b4cb85917cb571a002e','Integrity Verified (Demo)','2026-11-03 14:30:00','2026-12-11 21:38:28'),
(94,144,53,144,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','external','2026-10-25 14:30:00','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','DEMO-3FFB58875BF9C5808C1B9AD34F41E94E6DB3A1222096956C2C873CD26E5DC280','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00004_demo_20261211_153828_597999.pdf','8f7c5695f8f000edeb9ef31f0ca53dc791bae635094e42061bb8d13ca72e3bfc','Integrity Verified (Demo)','2026-10-25 14:30:00','2026-12-11 21:38:28'),
(95,145,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-10-16 14:30:00','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','DEMO-D1735074A08BB3C51CF0EBD967ECD68FBCB14D4B367DCE717D15CD53F1B83996','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00005_demo_20261211_153828_de2e85.pdf','bad0150ef6d47e0ff9d4ffb79adecb3fcb6779eeb195be0073656d06e6f5a53e','Integrity Verified (Demo)','2026-10-16 14:30:00','2026-12-11 21:38:28'),
(96,146,57,130,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-10-07 14:30:00','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','DEMO-ADBB40465A4DA4B1D5C4C6E4128D380F9043EB4C51EBDAE9E4AEA75A3B05D30F','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00006_demo_20261211_153828_29f7ac.pdf','85bcb40deb69ec4aa8e468877c8ee4b7aaa08bb1434d8448c8605235b260c88e','Integrity Verified (Demo)','2026-10-07 14:30:00','2026-12-11 21:38:28'),
(97,147,54,145,'Trần Văn Sơn','Giám đốc Tài chính','external','2026-09-28 14:30:00','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','DEMO-8837373CDDB236D9628099FBB209B6C81FAA0CE7E144FF4F8B050E13EC93A326','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00007_demo_20261211_153828_7a94f8.pdf','d8101656088d8ef0c2cf9014edf4a9d7c2a923f36f2575e75163e07b01c8036e','Integrity Verified (Demo)','2026-09-28 14:30:00','2026-12-11 21:38:28'),
(98,148,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-09-19 14:30:00','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','DEMO-ACD43631ED520325508335A9C6D4CAF945EDF201AC43476EE6D17808496544E1','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00008_demo_20261211_153828_7a03c2.pdf','de5e9cba875509e0e23805aea90eb2d0456994a59366e48bfd35f228bea3d4da','Integrity Verified (Demo)','2026-09-19 14:30:00','2026-12-11 21:38:28'),
(99,149,57,130,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-09-10 14:30:00','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','DEMO-63802BC3AE9EC7A059D62F971EE33566A5CE1A9557C5904913F549FCB8F81A40','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00009_demo_20261211_153828_b68e1e.pdf','c9ee2d6924fe1943f746879195807684f635834a2d9f1dfd0fe1743309fb79d9','Integrity Verified (Demo)','2026-09-10 14:30:00','2026-12-11 21:38:29'),
(100,150,55,146,'Lê Thị Mai Anh','Quản lý Hợp đồng','external','2026-09-01 14:30:00','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','DEMO-D7963FBEFCB2B174B16EE62FAB8F8B8CCCC3CCA275DC669DB0E00608E77EECD8','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00010_demo_20261211_153829_795a1d.pdf','8a58dab3a4fa293a50f4d0afa932e71a1d5495c963a70b40cc2cbe93016c63b5','Integrity Verified (Demo)','2026-09-01 14:30:00','2026-12-11 21:38:29'),
(101,151,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-08-23 14:30:00','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','DEMO-4D1800D2D03AEE920A492DBB1C3B9DC5C5968DE4DEF648F32303096D2AD1B891','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00011_demo_20261211_153829_2fcbbf.pdf','3e84fa335a459667699bd57d4a6b0a1b69e75cdadae8b7687763c0580022b674','Integrity Verified (Demo)','2026-08-23 14:30:00','2026-12-11 21:38:29'),
(102,152,57,130,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-08-14 14:30:00','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','DEMO-5C977C2D505972BCF920FF847626405A2CEF83E8CEC3607C97E82BAA2AAA7E28','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00012_demo_20261211_153829_6117fa.pdf','cfb7cf09f1072d98c7dda8d519a6e3ccd2b33222804e3f1858f5b22702e2a800','Integrity Verified (Demo)','2026-08-14 14:30:00','2026-12-11 21:38:29'),
(103,153,58,147,'Hoàng Minh Quân','Giám đốc Vận hành','external','2026-08-05 14:30:00','f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9','DEMO-F7ADE596CB6597664747E43A13D88DA19B5FA1D1996BA317D8A6238A9A47DDD4','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00013_demo_20261211_153829_33f8fa.pdf','a46408f4a990c9bb3a065f4082532e6ea6d6557533dae0ddac24cffa98201985','Integrity Verified (Demo)','2026-08-05 14:30:00','2026-12-11 21:38:29'),
(104,154,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-27 14:30:00','f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9','DEMO-574A57822338588F05367803A975DD003F875AF910C486B0D00C32F86BB08397','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00014_demo_20261211_153829_0fb9cb.pdf','00719f3647b27b6b7ec1e46f8c947feca26b0e1496d9c5b909ad52f897ba00b5','Integrity Verified (Demo)','2026-07-27 14:30:00','2026-12-11 21:38:29'),
(105,155,58,148,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','external','2026-07-18 14:30:00','76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86','DEMO-224FE0F9FF80FFC23CEC884308FDD23178E40B86D32DDB7C58BA1054BAA04188','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00015_demo_20261211_153829_f3557e.pdf','b4874108d4c82001882e5fd945f7ef382cbce1778d6850549975db2d97302390','Integrity Verified (Demo)','2026-07-18 14:30:00','2026-12-11 21:38:29'),
(106,156,56,129,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-09 14:30:00','76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86','DEMO-479C0AEE8E4A488540BB565D5493B6F738848A61830717231FA7F5ED71E8DA99','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00016_demo_20261211_153830_8282dd.pdf','6af7b39703e8daaf46312d960527be179aa8e1e758aae0ec59713b02c7ba7479','Integrity Verified (Demo)','2026-07-09 14:30:00','2026-12-11 21:38:30'),
(107,157,58,149,'Đinh Công Thành','Giám đốc Kỹ thuật','external','2026-06-30 14:30:00','c18f8fe665bf9a37657bbcc5564951f9466208e0c237727956b5b1a5f30a43df','DEMO-81D8AD4C71291C22FFD76ADC8A416F5918B515146B410C759AD97BACF07C4610','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00017_demo_20261211_153830_a51ea3.pdf','d4b86fe513fec287da93edf5b6c45dbc9b572603dae37b9907c1f0df5d48791b','Integrity Verified (Demo)','2026-06-30 14:30:00','2026-12-11 21:38:30'),
(108,158,58,150,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','external','2026-06-21 14:30:00','ed49a3e0f5797474d1653d271782a09c3a432a9a4e344bb3870d9344d149e344','DEMO-4AA2073C6F21384C9DCC05FA8E4E19CD8E57419FFDAAB4B5CD4E36EA95E7F56E','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00018_demo_20261211_153830_c24d2e.pdf','085b0ab075ad5fc1d792b9a04f64dbf4987c7cbf2a9ef7d79541e33b764200c2','Integrity Verified (Demo)','2026-06-21 14:30:00','2026-12-11 21:38:30');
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
INSERT INTO `digitalsigningrequest` VALUES
(141,'DSR-2026-00001',439,888,868,143,'external',52,'Signed','SHA-256','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','file','439:888:143',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-11-21 10:30:00','2026-11-21 14:30:00','2026-11-17 09:15:00','2026-11-21 14:30:00'),
(142,'DSR-2026-00002',439,888,868,129,'internal',56,'Signed','SHA-256','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','file','439:888:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-11-12 10:30:00','2026-11-12 14:30:00','2026-11-08 09:15:00','2026-11-12 14:30:00'),
(143,'DSR-2026-00003',439,888,868,130,'internal',57,'Signed','SHA-256','021b865da8dccaf1bd3c73dbb9ff8ae7d83b21b15452c374b634c0a4d6d5e91d','file','439:888:130',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-11-03 10:30:00','2026-11-03 14:30:00','2026-10-30 09:15:00','2026-11-03 14:30:00'),
(144,'DSR-2026-00004',440,891,871,144,'external',53,'Signed','SHA-256','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','file','440:891:144',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-10-25 10:30:00','2026-10-25 14:30:00','2026-10-21 09:15:00','2026-10-25 14:30:00'),
(145,'DSR-2026-00005',440,891,871,129,'internal',56,'Signed','SHA-256','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','file','440:891:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-10-16 10:30:00','2026-10-16 14:30:00','2026-10-12 09:15:00','2026-10-16 14:30:00'),
(146,'DSR-2026-00006',440,891,871,130,'internal',57,'Signed','SHA-256','2e049aef5c427dc9179515cc86e8c6b9c3cb69f3f54631cd77233c60d5cb7b60','file','440:891:130',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-10-07 10:30:00','2026-10-07 14:30:00','2026-10-03 09:15:00','2026-10-07 14:30:00'),
(147,'DSR-2026-00007',441,894,874,145,'external',54,'Signed','SHA-256','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','file','441:894:145',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-09-28 10:30:00','2026-09-28 14:30:00','2026-09-24 09:15:00','2026-09-28 14:30:00'),
(148,'DSR-2026-00008',441,894,874,129,'internal',56,'Signed','SHA-256','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','file','441:894:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-09-19 10:30:00','2026-09-19 14:30:00','2026-09-15 09:15:00','2026-09-19 14:30:00'),
(149,'DSR-2026-00009',441,894,874,130,'internal',57,'Signed','SHA-256','6f761b300f5267aa520f23a98bbdc6aaecb8a4254e2e3616bdd45639311550bd','file','441:894:130',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-09-10 10:30:00','2026-09-10 14:30:00','2026-09-06 09:15:00','2026-09-10 14:30:00'),
(150,'DSR-2026-00010',442,897,877,146,'external',55,'Signed','SHA-256','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','file','442:897:146',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-09-01 10:30:00','2026-09-01 14:30:00','2026-08-28 09:15:00','2026-09-01 14:30:00'),
(151,'DSR-2026-00011',442,897,877,129,'internal',56,'Signed','SHA-256','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','file','442:897:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-08-23 10:30:00','2026-08-23 14:30:00','2026-08-19 09:15:00','2026-08-23 14:30:00'),
(152,'DSR-2026-00012',442,897,877,130,'internal',57,'Signed','SHA-256','114352a2adc2061fc923f5e552e0dde31dace0dca7ea85c46b64edf607bc6940','file','442:897:130',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-08-14 10:30:00','2026-08-14 14:30:00','2026-08-10 09:15:00','2026-08-14 14:30:00'),
(153,'DSR-2026-00013',443,900,880,147,'external',58,'Signed','SHA-256','f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9','file','443:900:147',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-08-05 10:30:00','2026-08-05 14:30:00','2026-08-01 09:15:00','2026-08-05 14:30:00'),
(154,'DSR-2026-00014',443,900,880,129,'internal',56,'Signed','SHA-256','f37fe651e669acee2439fb3b07aaec5355b0e398c3708e9a00881ad41dacf5c9','file','443:900:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-07-27 10:30:00','2026-07-27 14:30:00','2026-07-23 09:15:00','2026-07-27 14:30:00'),
(155,'DSR-2026-00015',444,903,883,148,'external',58,'Signed','SHA-256','76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86','file','444:903:148',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-07-18 10:30:00','2026-07-18 14:30:00','2026-07-14 09:15:00','2026-07-18 14:30:00'),
(156,'DSR-2026-00016',444,903,883,129,'internal',56,'Signed','SHA-256','76341d7dd990f7871a4dc277d645a9fabdccdad56c072a45d054d00b5edc8b86','file','444:903:129',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-07-09 10:30:00','2026-07-09 14:30:00','2026-07-05 09:15:00','2026-07-09 14:30:00'),
(157,'DSR-2026-00017',445,906,886,149,'external',58,'Signed','SHA-256','c18f8fe665bf9a37657bbcc5564951f9466208e0c237727956b5b1a5f30a43df','file','445:906:149',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-06-30 10:30:00','2026-06-30 14:30:00','2026-06-26 09:15:00','2026-06-30 14:30:00'),
(158,'DSR-2026-00018',446,909,889,150,'external',58,'Signed','SHA-256','ed49a3e0f5797474d1653d271782a09c3a432a9a4e344bb3870d9344d149e344','file','446:909:150',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',129,'2026-06-21 10:30:00','2026-06-21 14:30:00','2026-06-17 09:15:00','2026-06-21 14:30:00'),
(159,'DSR-2026-00019',447,912,892,143,'external',52,'Pending','SHA-256','0b419151f84133018b52406b08c5428a0078a8beea92fb69a95cb9e8ec536f5a','file','447:912:143',NULL,NULL,129,NULL,NULL,'2026-12-07 09:15:00','2026-12-07 09:15:00'),
(160,'DSR-2026-00020',448,914,894,144,'external',53,'Pending','SHA-256','6819868240f673460bae910fb36faeba5e25205b7a0aa669c3d2ec5d1a6a5bf4','file','448:914:144',NULL,NULL,129,NULL,NULL,'2026-12-06 09:15:00','2026-12-06 09:15:00'),
(161,'DSR-2026-00021',449,916,896,145,'external',54,'Pending','SHA-256','3564680c4261ad34d2c44fb0daaeb8e38b44f263155d10065e863e9c88d2daab','file','449:916:145',NULL,NULL,129,NULL,NULL,'2026-12-09 09:15:00','2026-12-09 09:15:00'),
(162,'DSR-2026-00022',450,918,898,146,'external',55,'Pending','SHA-256','963c5dffd6807da870338537cbd7f7b6c4ff37138205175b0028c8d78982fce4','file','450:918:146',NULL,NULL,129,NULL,NULL,'2026-12-08 09:15:00','2026-12-08 09:15:00'),
(163,'DSR-2026-00023',451,920,900,147,'external',58,'AwaitingConfirmation','SHA-256','ad7f4b6d36faffaa2c81b7a8dd465aa821c46bcc262236dff9c58835da95bff2','file','451:920:147',NULL,NULL,129,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(164,'DSR-2026-00024',452,923,903,148,'external',58,'AwaitingConfirmation','SHA-256','57e21e85f014748c7f07c56d553b5653ad5e0b9a48d216154595706c0b121492','file','452:923:148',NULL,NULL,129,NULL,NULL,'2026-12-05 09:15:00','2026-12-06 10:20:00'),
(165,'DSR-2026-00025',453,926,906,149,'external',58,'AwaitingConfirmation','SHA-256','e6c4f31c6004fc7163fe908218fafed05d91fa02b53d841ab7ff7a80f4f48ff1','file','453:926:149',NULL,NULL,129,NULL,NULL,'2026-12-07 09:15:00','2026-12-08 10:20:00'),
(166,'DSR-2026-00026',454,929,909,150,'external',58,'AwaitingConfirmation','SHA-256','decb36e59ef2f7f0d8f0a584c6cb0f86970abd6193bddd7d987f56800df1672d','file','454:929:150',NULL,NULL,129,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(167,'DSR-2026-00027',455,932,912,143,'external',52,'Rejected','SHA-256','29d2a5bdfbbb64a5ddb513843fba5fb6c89976a750c4847e81ee90c3107cc1cb','file',NULL,NULL,'Demo: the counterparty declined the simulated signing request.',129,'2026-11-19 10:30:00','2026-11-19 11:00:00','2026-11-14 09:15:00','2026-11-19 11:00:00'),
(168,'DSR-2026-00028',456,934,914,147,'external',60,'Failed','SHA-256','05e46042692901d94905b067169eaf8c15b20f4564fd424b1be38d268b1916e8','file',NULL,'This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.',NULL,129,'2026-11-06 10:30:00','2026-11-06 12:00:00','2026-10-31 09:15:00','2026-11-06 12:00:00');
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
(34,30,'MainContract','Hợp đồng chính (VM-2026-009)',1,'2026-12-11 17:57:48'),
(840,428,'MainContract','[DEMO] VM-2026-017 – Main Agreement',1,'2026-11-26 11:00:00'),
(841,428,'BankGuarantee','[DEMO] VM-2026-017 – Bank Guarantee Confirmation',1,'2026-12-04 15:00:00'),
(842,428,'Other','[DEMO] VM-2026-017 – Compliance & Reporting Schedule',0,'2026-12-10 15:00:00'),
(843,429,'MainContract','[DEMO] VM-2026-018 – Main Agreement',1,'2026-11-21 11:00:00'),
(844,429,'Other','[DEMO] VM-2026-018 – Compliance & Reporting Schedule',0,'2026-11-29 15:00:00'),
(845,429,'Appendix','[DEMO] VM-2026-018 – Appendix A – Commercial Terms',1,'2026-12-05 15:00:00'),
(846,430,'MainContract','[DEMO] VM-2026-019 – Main Agreement',1,'2026-11-16 11:00:00'),
(847,430,'Appendix','[DEMO] VM-2026-019 – Appendix A – Commercial Terms',1,'2026-11-24 15:00:00'),
(848,430,'CargoInsurance','[DEMO] VM-2026-019 – Cargo & Liability Insurance Certificate',1,'2026-11-30 15:00:00'),
(849,431,'MainContract','[DEMO] VM-2026-020 – Main Agreement',1,'2026-11-11 11:00:00'),
(850,431,'CargoInsurance','[DEMO] VM-2026-020 – Cargo & Liability Insurance Certificate',1,'2026-11-19 15:00:00'),
(851,431,'FoodSafetyCert','[DEMO] VM-2026-020 – Food Safety Management Certificate',1,'2026-11-25 15:00:00'),
(852,432,'MainContract','[DEMO] VM-2026-021 – Main Agreement',1,'2026-11-06 11:00:00'),
(853,432,'FoodSafetyCert','[DEMO] VM-2026-021 – Food Safety Management Certificate',1,'2026-11-14 15:00:00'),
(854,432,'BankGuarantee','[DEMO] VM-2026-021 – Bank Guarantee Confirmation',1,'2026-11-20 15:00:00'),
(855,433,'MainContract','[DEMO] VM-2026-022 – Main Agreement',1,'2026-10-27 11:00:00'),
(856,433,'BankGuarantee','[DEMO] VM-2026-022 – Bank Guarantee Confirmation',1,'2026-11-04 15:00:00'),
(857,433,'Other','[DEMO] VM-2026-022 – Compliance & Reporting Schedule',0,'2026-11-10 15:00:00'),
(858,434,'MainContract','[DEMO] VM-2026-023 – Main Agreement',1,'2026-10-16 11:00:00'),
(859,434,'Other','[DEMO] VM-2026-023 – Compliance & Reporting Schedule',0,'2026-10-24 15:00:00'),
(860,435,'MainContract','[DEMO] VM-2026-024 – Main Agreement',1,'2026-10-11 11:00:00'),
(861,435,'Appendix','[DEMO] VM-2026-024 – Appendix A – Commercial Terms',1,'2026-10-19 15:00:00'),
(862,436,'MainContract','[DEMO] VM-2026-025 – Main Agreement',1,'2026-10-06 11:00:00'),
(863,436,'CargoInsurance','[DEMO] VM-2026-025 – Cargo & Liability Insurance Certificate',1,'2026-10-14 15:00:00'),
(864,437,'MainContract','[DEMO] VM-2026-026 – Main Agreement',1,'2026-10-01 11:00:00'),
(865,437,'FoodSafetyCert','[DEMO] VM-2026-026 – Food Safety Management Certificate',1,'2026-10-09 15:00:00'),
(866,438,'MainContract','[DEMO] VM-2026-027 – Main Agreement',1,'2026-09-21 11:00:00'),
(867,438,'BankGuarantee','[DEMO] VM-2026-027 – Bank Guarantee Confirmation',1,'2026-09-29 15:00:00'),
(868,439,'MainContract','[DEMO] VM-2026-028 – Main Agreement',1,'2026-06-21 11:00:00'),
(869,439,'Other','[DEMO] VM-2026-028 – Compliance & Reporting Schedule',0,'2026-06-29 15:00:00'),
(870,439,'Appendix','[DEMO] VM-2026-028 – Appendix A – Commercial Terms',1,'2026-07-05 15:00:00'),
(871,440,'MainContract','[DEMO] VM-2026-029 – Main Agreement',1,'2026-06-12 11:00:00'),
(872,440,'Appendix','[DEMO] VM-2026-029 – Appendix A – Commercial Terms',1,'2026-06-20 15:00:00'),
(873,440,'CargoInsurance','[DEMO] VM-2026-029 – Cargo & Liability Insurance Certificate',1,'2026-06-26 15:00:00'),
(874,441,'MainContract','[DEMO] VM-2026-030 – Main Agreement',1,'2026-06-03 11:00:00'),
(875,441,'CargoInsurance','[DEMO] VM-2026-030 – Cargo & Liability Insurance Certificate',1,'2026-06-11 15:00:00'),
(876,441,'FoodSafetyCert','[DEMO] VM-2026-030 – Food Safety Management Certificate',1,'2026-06-17 15:00:00'),
(877,442,'MainContract','[DEMO] VM-2026-031 – Main Agreement',1,'2026-05-25 11:00:00'),
(878,442,'FoodSafetyCert','[DEMO] VM-2026-031 – Food Safety Management Certificate',1,'2026-06-02 15:00:00'),
(879,442,'BankGuarantee','[DEMO] VM-2026-031 – Bank Guarantee Confirmation',1,'2026-06-08 15:00:00'),
(880,443,'MainContract','[DEMO] VM-2026-032 – Main Agreement',1,'2026-05-16 11:00:00'),
(881,443,'BankGuarantee','[DEMO] VM-2026-032 – Bank Guarantee Confirmation',1,'2026-05-24 15:00:00'),
(882,443,'Other','[DEMO] VM-2026-032 – Compliance & Reporting Schedule',0,'2026-05-30 15:00:00'),
(883,444,'MainContract','[DEMO] VM-2026-033 – Main Agreement',1,'2026-05-07 11:00:00'),
(884,444,'Other','[DEMO] VM-2026-033 – Compliance & Reporting Schedule',0,'2026-05-15 15:00:00'),
(885,444,'Appendix','[DEMO] VM-2026-033 – Appendix A – Commercial Terms',1,'2026-05-21 15:00:00'),
(886,445,'MainContract','[DEMO] VM-2026-034 – Main Agreement',1,'2026-04-28 11:00:00'),
(887,445,'Appendix','[DEMO] VM-2026-034 – Appendix A – Commercial Terms',1,'2026-05-06 15:00:00'),
(888,445,'CargoInsurance','[DEMO] VM-2026-034 – Cargo & Liability Insurance Certificate',1,'2026-05-12 15:00:00'),
(889,446,'MainContract','[DEMO] VM-2026-035 – Main Agreement',1,'2026-04-19 11:00:00'),
(890,446,'CargoInsurance','[DEMO] VM-2026-035 – Cargo & Liability Insurance Certificate',1,'2026-04-27 15:00:00'),
(891,446,'FoodSafetyCert','[DEMO] VM-2026-035 – Food Safety Management Certificate',1,'2026-05-03 15:00:00'),
(892,447,'MainContract','[DEMO] VM-2026-036 – Main Agreement',1,'2026-09-28 11:00:00'),
(893,447,'FoodSafetyCert','[DEMO] VM-2026-036 – Food Safety Management Certificate',1,'2026-10-06 15:00:00'),
(894,448,'MainContract','[DEMO] VM-2026-037 – Main Agreement',1,'2026-09-26 11:00:00'),
(895,448,'BankGuarantee','[DEMO] VM-2026-037 – Bank Guarantee Confirmation',1,'2026-10-04 15:00:00'),
(896,449,'MainContract','[DEMO] VM-2026-038 – Main Agreement',1,'2026-09-24 11:00:00'),
(897,449,'Other','[DEMO] VM-2026-038 – Compliance & Reporting Schedule',0,'2026-10-02 15:00:00'),
(898,450,'MainContract','[DEMO] VM-2026-039 – Main Agreement',1,'2026-09-22 11:00:00'),
(899,450,'Appendix','[DEMO] VM-2026-039 – Appendix A – Commercial Terms',1,'2026-09-30 15:00:00'),
(900,451,'MainContract','[DEMO] VM-2026-040 – Main Agreement',1,'2026-09-20 11:00:00'),
(901,451,'CargoInsurance','[DEMO] VM-2026-040 – Cargo & Liability Insurance Certificate',1,'2026-09-28 15:00:00'),
(902,451,'FoodSafetyCert','[DEMO] VM-2026-040 – Food Safety Management Certificate',1,'2026-10-04 15:00:00'),
(903,452,'MainContract','[DEMO] VM-2026-041 – Main Agreement',1,'2026-09-18 11:00:00'),
(904,452,'FoodSafetyCert','[DEMO] VM-2026-041 – Food Safety Management Certificate',1,'2026-09-26 15:00:00'),
(905,452,'BankGuarantee','[DEMO] VM-2026-041 – Bank Guarantee Confirmation',1,'2026-10-02 15:00:00'),
(906,453,'MainContract','[DEMO] VM-2026-042 – Main Agreement',1,'2026-09-16 11:00:00'),
(907,453,'BankGuarantee','[DEMO] VM-2026-042 – Bank Guarantee Confirmation',1,'2026-09-24 15:00:00'),
(908,453,'Other','[DEMO] VM-2026-042 – Compliance & Reporting Schedule',0,'2026-09-30 15:00:00'),
(909,454,'MainContract','[DEMO] VM-2026-043 – Main Agreement',1,'2026-09-14 11:00:00'),
(910,454,'Other','[DEMO] VM-2026-043 – Compliance & Reporting Schedule',0,'2026-09-22 15:00:00'),
(911,454,'Appendix','[DEMO] VM-2026-043 – Appendix A – Commercial Terms',1,'2026-09-28 15:00:00'),
(912,455,'MainContract','[DEMO] VM-2026-044 – Main Agreement',1,'2026-09-12 11:00:00'),
(913,455,'Appendix','[DEMO] VM-2026-044 – Appendix A – Commercial Terms',1,'2026-09-20 15:00:00'),
(914,456,'MainContract','[DEMO] VM-2026-045 – Main Agreement',1,'2026-09-10 11:00:00'),
(915,456,'CargoInsurance','[DEMO] VM-2026-045 – Cargo & Liability Insurance Certificate',1,'2026-09-18 15:00:00'),
(916,456,'FoodSafetyCert','[DEMO] VM-2026-045 – Food Safety Management Certificate',1,'2026-09-24 15:00:00'),
(917,457,'MainContract','[DEMO] VM-2026-046 – Main Agreement',0,'2025-11-12 11:00:00'),
(918,458,'MainContract','[DEMO] VM-2026-047 – Main Agreement',0,'2025-10-30 11:00:00'),
(919,459,'MainContract','[DEMO] VM-2026-048 – Main Agreement',0,'2025-10-17 11:00:00'),
(920,460,'MainContract','[DEMO] VM-2026-049 – Main Agreement',0,'2026-11-28 11:00:00'),
(921,461,'MainContract','[DEMO] VM-2026-050 – Main Agreement',0,'2026-11-15 11:00:00'),
(922,462,'MainContract','[DEMO] VM-2026-051 – Main Agreement',0,'2026-11-02 11:00:00'),
(923,463,'MainContract','[DEMO] VM-2026-052 – Main Agreement',0,'2026-10-20 11:00:00'),
(924,464,'MainContract','[DEMO] VM-2026-053 – Main Agreement',0,'2026-10-07 11:00:00'),
(925,465,'MainContract','[DEMO] VM-2026-054 – Main Agreement',0,'2026-09-24 11:00:00'),
(926,466,'MainContract','[DEMO] VM-2026-055 – Main Agreement',0,'2026-09-11 11:00:00'),
(927,467,'MainContract','[DEMO] VM-2026-056 – Main Agreement',0,'2026-08-29 11:00:00'),
(928,468,'MainContract','[DEMO] VM-2026-057 – Main Agreement',0,'2026-08-16 11:00:00'),
(929,469,'MainContract','[DEMO] VM-2026-058 – Main Agreement',0,'2026-08-03 11:00:00'),
(930,470,'MainContract','[DEMO] VM-2026-059 – Main Agreement',0,'2026-07-21 11:00:00'),
(931,471,'MainContract','[DEMO] VM-2026-060 – Main Agreement',0,'2026-07-08 11:00:00'),
(932,472,'MainContract','[DEMO] VM-2026-061 – Main Agreement',0,'2026-12-07 11:00:00'),
(933,473,'MainContract','[DEMO] VM-2026-062 – Main Agreement',0,'2026-12-06 11:00:00'),
(934,474,'MainContract','[DEMO] VM-2026-063 – Main Agreement',0,'2026-12-05 11:00:00'),
(935,475,'MainContract','[DEMO] VM-2026-064 – Main Agreement',0,'2026-12-01 11:00:00'),
(936,475,'Appendix','[DEMO] VM-2026-064 – Appendix A – Commercial Terms',0,'2026-12-09 15:00:00'),
(937,476,'MainContract','[DEMO] VM-2026-065 – Main Agreement',0,'2026-11-30 11:00:00'),
(938,476,'CargoInsurance','[DEMO] VM-2026-065 – Cargo & Liability Insurance Certificate',0,'2026-12-08 15:00:00'),
(939,477,'MainContract','[DEMO] VM-2026-066 – Main Agreement',0,'2026-11-29 11:00:00'),
(940,477,'FoodSafetyCert','[DEMO] VM-2026-066 – Food Safety Management Certificate',0,'2026-12-07 15:00:00'),
(941,478,'MainContract','[DEMO] VM-2026-067 – Main Agreement',0,'2026-11-28 11:00:00'),
(942,478,'BankGuarantee','[DEMO] VM-2026-067 – Bank Guarantee Confirmation',0,'2026-12-06 15:00:00'),
(943,479,'MainContract','[DEMO] VM-2026-068 – Main Agreement',0,'2026-11-27 11:00:00'),
(944,479,'Other','[DEMO] VM-2026-068 – Compliance & Reporting Schedule',0,'2026-12-05 15:00:00'),
(945,480,'MainContract','[DEMO] VM-2026-069 – Main Agreement',0,'2026-11-26 11:00:00'),
(946,480,'Appendix','[DEMO] VM-2026-069 – Appendix A – Commercial Terms',0,'2026-12-04 15:00:00'),
(947,481,'MainContract','[DEMO] VM-2026-070 – Main Agreement',0,'2026-11-25 11:00:00'),
(948,481,'CargoInsurance','[DEMO] VM-2026-070 – Cargo & Liability Insurance Certificate',0,'2026-12-03 15:00:00'),
(949,482,'MainContract','[DEMO] VM-2026-071 – Main Agreement',0,'2026-11-24 11:00:00'),
(950,482,'FoodSafetyCert','[DEMO] VM-2026-071 – Food Safety Management Certificate',0,'2026-12-02 15:00:00'),
(951,483,'MainContract','[DEMO] VM-2026-072 – Main Agreement',0,'2026-11-23 11:00:00'),
(952,483,'BankGuarantee','[DEMO] VM-2026-072 – Bank Guarantee Confirmation',0,'2026-12-01 15:00:00'),
(953,484,'MainContract','[DEMO] VM-2026-073 – Main Agreement',0,'2026-11-22 11:00:00'),
(954,485,'MainContract','[DEMO] VM-2026-074 – Main Agreement',0,'2026-11-21 11:00:00'),
(955,486,'MainContract','[DEMO] VM-2026-075 – Main Agreement',0,'2026-11-20 11:00:00'),
(956,487,'MainContract','[DEMO] VM-2026-076 – Main Agreement',0,'2026-11-19 11:00:00'),
(957,488,'MainContract','[DEMO] VM-2026-077 – Main Agreement',0,'2026-11-18 11:00:00'),
(958,489,'MainContract','[DEMO] VM-2026-078 – Main Agreement',0,'2026-11-17 11:00:00'),
(959,490,'MainContract','[DEMO] VM-2026-079 – Main Agreement',1,'2025-11-03 11:00:00'),
(960,490,'Appendix','[DEMO] VM-2026-079 – Appendix A – Commercial Terms',1,'2025-11-11 15:00:00'),
(961,491,'MainContract','[DEMO] VM-2026-080 – Main Agreement',1,'2025-10-21 11:00:00'),
(962,491,'CargoInsurance','[DEMO] VM-2026-080 – Cargo & Liability Insurance Certificate',1,'2025-10-29 15:00:00'),
(963,492,'MainContract','[DEMO] VM-2026-081 – Main Agreement',1,'2026-12-02 11:00:00'),
(964,492,'FoodSafetyCert','[DEMO] VM-2026-081 – Food Safety Management Certificate',1,'2026-12-10 15:00:00'),
(965,493,'MainContract','[DEMO] VM-2026-082 – Main Agreement',1,'2026-11-19 11:00:00'),
(966,493,'BankGuarantee','[DEMO] VM-2026-082 – Bank Guarantee Confirmation',1,'2026-11-27 15:00:00'),
(967,494,'MainContract','[DEMO] VM-2026-083 – Main Agreement',1,'2026-11-06 11:00:00'),
(968,494,'Other','[DEMO] VM-2026-083 – Compliance & Reporting Schedule',0,'2026-11-14 15:00:00'),
(969,494,'Appendix','[DEMO] VM-2026-083 – Appendix A – Commercial Terms',1,'2026-11-20 15:00:00'),
(970,495,'MainContract','[DEMO] VM-2026-084 – Main Agreement',1,'2026-10-24 11:00:00'),
(971,495,'Appendix','[DEMO] VM-2026-084 – Appendix A – Commercial Terms',1,'2026-11-01 15:00:00'),
(972,495,'CargoInsurance','[DEMO] VM-2026-084 – Cargo & Liability Insurance Certificate',1,'2026-11-07 15:00:00'),
(973,496,'MainContract','[DEMO] VM-2026-085 – Main Agreement',1,'2026-10-11 11:00:00'),
(974,496,'CargoInsurance','[DEMO] VM-2026-085 – Cargo & Liability Insurance Certificate',1,'2026-10-19 15:00:00'),
(975,496,'FoodSafetyCert','[DEMO] VM-2026-085 – Food Safety Management Certificate',1,'2026-10-25 15:00:00'),
(976,497,'MainContract','[DEMO] VM-2026-086 – Main Agreement',1,'2026-09-28 11:00:00'),
(977,497,'FoodSafetyCert','[DEMO] VM-2026-086 – Food Safety Management Certificate',1,'2026-10-06 15:00:00'),
(978,497,'BankGuarantee','[DEMO] VM-2026-086 – Bank Guarantee Confirmation',1,'2026-10-12 15:00:00'),
(979,498,'MainContract','[DEMO] VM-2026-087 – Main Agreement',1,'2026-09-15 11:00:00'),
(980,498,'BankGuarantee','[DEMO] VM-2026-087 – Bank Guarantee Confirmation',1,'2026-09-23 15:00:00'),
(981,498,'Other','[DEMO] VM-2026-087 – Compliance & Reporting Schedule',0,'2026-09-29 15:00:00'),
(982,499,'MainContract','[DEMO] VM-2026-088 – Main Agreement',1,'2026-09-02 11:00:00'),
(983,499,'Other','[DEMO] VM-2026-088 – Compliance & Reporting Schedule',0,'2026-09-10 15:00:00'),
(984,499,'Appendix','[DEMO] VM-2026-088 – Appendix A – Commercial Terms',1,'2026-09-16 15:00:00'),
(985,500,'MainContract','[DEMO] VM-2026-089 – Main Agreement',1,'2026-08-20 11:00:00'),
(986,500,'Appendix','[DEMO] VM-2026-089 – Appendix A – Commercial Terms',1,'2026-08-28 15:00:00'),
(987,500,'CargoInsurance','[DEMO] VM-2026-089 – Cargo & Liability Insurance Certificate',1,'2026-09-03 15:00:00'),
(988,501,'MainContract','[DEMO] VM-2026-090 – Main Agreement',1,'2026-08-07 11:00:00'),
(989,501,'CargoInsurance','[DEMO] VM-2026-090 – Cargo & Liability Insurance Certificate',1,'2026-08-15 15:00:00'),
(990,501,'FoodSafetyCert','[DEMO] VM-2026-090 – Food Safety Management Certificate',1,'2026-08-21 15:00:00'),
(991,502,'MainContract','[DEMO] VM-2026-091 – Main Agreement',1,'2026-07-25 11:00:00'),
(992,502,'FoodSafetyCert','[DEMO] VM-2026-091 – Food Safety Management Certificate',1,'2026-08-02 15:00:00'),
(993,502,'BankGuarantee','[DEMO] VM-2026-091 – Bank Guarantee Confirmation',1,'2026-08-08 15:00:00'),
(994,503,'MainContract','[DEMO] VM-2026-092 – Main Agreement',1,'2026-07-12 11:00:00'),
(995,503,'BankGuarantee','[DEMO] VM-2026-092 – Bank Guarantee Confirmation',1,'2026-07-20 15:00:00'),
(996,503,'Other','[DEMO] VM-2026-092 – Compliance & Reporting Schedule',0,'2026-07-26 15:00:00'),
(997,504,'MainContract','[DEMO] VM-2026-093 – Main Agreement',1,'2025-04-29 11:00:00'),
(998,504,'Other','[DEMO] VM-2026-093 – Compliance & Reporting Schedule',0,'2025-05-07 15:00:00'),
(999,505,'MainContract','[DEMO] VM-2026-094 – Main Agreement',1,'2025-04-28 11:00:00'),
(1000,505,'Appendix','[DEMO] VM-2026-094 – Appendix A – Commercial Terms',1,'2025-05-06 15:00:00');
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
(114,2,37,12,NULL,'Official contract finalized','Contract VM-2026-016 is now the Official Contract. Legal review and Admin/Manager approval are complete.','Success',0,'2026-12-11 18:35:29',NULL),
(500,129,475,NULL,214,'[DEMO] Manager approval required: VM-2026-064','The demonstration contract \"Corporate Administrative Services Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-09 09:00:00',NULL),
(501,139,475,NULL,214,'[DEMO] Your contract is awaiting manager approval: VM-2026-064','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-09 09:00:00','2026-12-10 10:00:00'),
(502,129,476,NULL,187,'[DEMO] Manager approval required: VM-2026-065','The demonstration contract \"Aseptic Carton Packaging Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-08 09:00:00','2026-12-09 10:00:00'),
(503,134,476,NULL,187,'[DEMO] Your contract is awaiting manager approval: VM-2026-065','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-08 09:00:00',NULL),
(504,129,477,NULL,194,'[DEMO] Manager approval required: VM-2026-066','The demonstration contract \"Filling Line Upgrade Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-07 09:00:00',NULL),
(505,135,477,NULL,194,'[DEMO] Your contract is awaiting manager approval: VM-2026-066','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-07 09:00:00','2026-12-08 10:00:00'),
(506,129,478,NULL,201,'[DEMO] Manager approval required: VM-2026-067','The demonstration contract \"Cybersecurity Monitoring Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-06 09:00:00','2026-12-07 10:00:00'),
(507,142,478,NULL,201,'[DEMO] Your contract is awaiting manager approval: VM-2026-067','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-06 09:00:00',NULL),
(508,129,479,NULL,208,'[DEMO] Manager approval required: VM-2026-068','The demonstration contract \"Regional Distribution Centre Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-05 09:00:00',NULL),
(509,137,479,NULL,208,'[DEMO] Your contract is awaiting manager approval: VM-2026-068','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-05 09:00:00','2026-12-06 10:00:00'),
(510,129,480,NULL,215,'[DEMO] Manager approval required: VM-2026-069','The demonstration contract \"General Trade Distribution Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-04 09:00:00','2026-12-05 10:00:00'),
(511,138,480,NULL,215,'[DEMO] Your contract is awaiting manager approval: VM-2026-069','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-04 09:00:00',NULL),
(512,129,481,NULL,188,'[DEMO] Manager approval required: VM-2026-070','The demonstration contract \"PET Bottle Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-03 09:00:00',NULL),
(513,135,481,NULL,188,'[DEMO] Your contract is awaiting manager approval: VM-2026-070','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-03 09:00:00','2026-12-04 10:00:00'),
(514,129,482,NULL,195,'[DEMO] Manager approval required: VM-2026-071','The demonstration contract \"Industrial Refrigeration System Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-12-02 09:00:00','2026-12-03 10:00:00'),
(515,136,482,NULL,195,'[DEMO] Your contract is awaiting manager approval: VM-2026-071','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-12-02 09:00:00',NULL),
(516,129,483,NULL,202,'[DEMO] Manager approval required: VM-2026-072','The demonstration contract \"ERP Application Support Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-12-01 09:00:00',NULL),
(517,142,483,NULL,202,'[DEMO] Your contract is awaiting manager approval: VM-2026-072','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-12-01 09:00:00','2026-12-02 10:00:00'),
(518,138,484,NULL,209,'[DEMO] Revision requested: VM-2026-073','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-25 14:00:00','2026-11-26 10:00:00'),
(519,129,484,NULL,209,'[DEMO] Revision history: VM-2026-073','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-25 14:00:00',NULL),
(520,137,485,NULL,216,'[DEMO] Revision requested: VM-2026-074','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-24 14:00:00',NULL),
(521,129,485,NULL,216,'[DEMO] Revision history: VM-2026-074','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-24 14:00:00','2026-11-25 10:00:00'),
(522,136,486,NULL,189,'[DEMO] Revision requested: VM-2026-075','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-23 14:00:00','2026-11-24 10:00:00'),
(523,129,486,NULL,189,'[DEMO] Revision history: VM-2026-075','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-23 14:00:00',NULL),
(524,133,487,NULL,196,'[DEMO] Revision requested: VM-2026-076','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-22 14:00:00',NULL),
(525,129,487,NULL,196,'[DEMO] Revision history: VM-2026-076','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-22 14:00:00','2026-11-23 10:00:00'),
(526,142,488,NULL,203,'[DEMO] Revision requested: VM-2026-077','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-11-21 14:00:00','2026-11-22 10:00:00'),
(527,129,488,NULL,203,'[DEMO] Revision history: VM-2026-077','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-11-21 14:00:00',NULL),
(528,141,489,NULL,210,'[DEMO] Revision requested: VM-2026-078','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-11-20 14:00:00',NULL),
(529,129,489,NULL,210,'[DEMO] Revision history: VM-2026-078','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-11-20 14:00:00','2026-11-21 10:00:00'),
(530,136,441,NULL,186,'[DEMO] Contract expiring soon: VM-2026-030','Demonstration contract \"Seasonal Milk Volume Commitment\" expires on 2026-12-22.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(531,129,441,NULL,186,'[DEMO] Expiry review required: VM-2026-030','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(532,135,444,NULL,189,'[DEMO] Contract expiring soon: VM-2026-033','Demonstration contract \"PET Bottle Supply Agreement\" expires on 2026-12-25.','Warning',0,'2026-12-08 08:00:00',NULL),
(533,129,444,NULL,189,'[DEMO] Expiry review required: VM-2026-033','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(534,138,496,NULL,191,'[DEMO] Contract expiring soon: VM-2026-085','Demonstration contract \"Regional Distribution Logistics Agreement\" expires on 2026-12-20.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(535,129,496,NULL,191,'[DEMO] Expiry review required: VM-2026-085','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(536,141,499,NULL,212,'[DEMO] Contract expiring soon: VM-2026-088','Demonstration contract \"Microbiological Testing Agreement\" expires on 2026-12-23.','Warning',0,'2026-12-08 08:00:00',NULL),
(537,129,499,NULL,212,'[DEMO] Expiry review required: VM-2026-088','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(538,136,502,NULL,199,'[DEMO] Contract expiring soon: VM-2026-091','Demonstration contract \"Preventive Maintenance Service Agreement\" expires on 2026-12-26.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(539,129,502,NULL,199,'[DEMO] Expiry review required: VM-2026-091','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(540,140,503,NULL,206,'[DEMO] Contract expiring soon: VM-2026-092','Demonstration contract \"Digital Campaign Production Agreement\" expires on 2026-12-27.','Warning',0,'2026-12-08 08:00:00',NULL),
(541,129,503,NULL,206,'[DEMO] Expiry review required: VM-2026-092','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(542,133,NULL,NULL,184,'[DEMO] Proposal update: CP-2026-002','Your demonstration contract request \"Raw Dairy Milk Supply Agreement\" has a new review decision.','Info',1,'2026-11-18 11:00:00','2026-11-19 10:00:00'),
(543,134,NULL,NULL,185,'[DEMO] Proposal update: CP-2026-003','Your demonstration contract request \"Organic Alfalfa & Feed Supply Agreement\" has a new review decision.','Info',0,'2026-11-11 11:00:00',NULL),
(544,135,NULL,NULL,186,'[DEMO] Proposal update: CP-2026-004','Your demonstration contract request \"Fresh Milk Collection Agreement\" has a new review decision.','Info',1,'2026-11-04 11:00:00','2026-11-05 10:00:00'),
(545,136,NULL,NULL,187,'[DEMO] Proposal update: CP-2026-005','Your demonstration contract request \"Sustainable Packaging Development Agreement\" has a new review decision.','Info',0,'2026-10-28 11:00:00',NULL),
(546,133,NULL,NULL,188,'[DEMO] Proposal update: CP-2026-006','Your demonstration contract request \"Primary Packaging Supply Agreement\" has a new review decision.','Info',1,'2026-10-21 11:00:00','2026-10-22 10:00:00'),
(547,134,NULL,NULL,189,'[DEMO] Proposal update: CP-2026-007','Your demonstration contract request \"Aseptic Carton Packaging Agreement\" has a new review decision.','Info',0,'2026-10-14 11:00:00',NULL),
(548,143,NULL,NULL,184,'[DEMO] Partner profile approved: VNM-DM-001','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-11-30 10:00:00','2026-12-11 21:39:50'),
(549,144,NULL,NULL,185,'[DEMO] Partner profile approved: VNM-DM-002','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-03 10:00:00','2026-12-04 10:00:00'),
(550,145,NULL,NULL,186,'[DEMO] Partner profile approved: VNM-DM-003','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-06 10:00:00',NULL),
(551,146,NULL,NULL,187,'[DEMO] Partner profile approved: VNM-DM-004','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-09 10:00:00','2026-12-10 10:00:00'),
(552,147,NULL,NULL,188,'[DEMO] Partner profile approved: VNM-DM-005','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-12 10:00:00',NULL),
(553,143,439,NULL,184,'[DEMO] Signing completed (demo): VM-2026-028','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-19 10:00:00','2026-08-20 10:00:00'),
(554,144,440,NULL,185,'[DEMO] Signing completed (demo): VM-2026-029','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-08-10 10:00:00',NULL),
(555,145,441,NULL,186,'[DEMO] Signing completed (demo): VM-2026-030','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-01 10:00:00','2026-08-02 10:00:00'),
(556,146,442,NULL,187,'[DEMO] Signing completed (demo): VM-2026-031','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-23 10:00:00',NULL),
(557,147,443,NULL,188,'[DEMO] Signing completed (demo): VM-2026-032','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-07-14 10:00:00','2026-07-15 10:00:00'),
(558,148,444,NULL,189,'[DEMO] Signing completed (demo): VM-2026-033','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-05 10:00:00',NULL),
(559,149,445,NULL,190,'[DEMO] Signing completed (demo): VM-2026-034','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-06-26 10:00:00','2026-06-27 10:00:00'),
(560,150,446,NULL,191,'[DEMO] Signing completed (demo): VM-2026-035','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-06-17 10:00:00',NULL),
(561,143,447,NULL,184,'[DEMO] Signing request pending: VM-2026-036','A demonstration signing request is waiting to be sent for confirmation.','Info',1,'2026-11-16 10:00:00','2026-12-11 21:39:50'),
(562,133,447,NULL,184,'[DEMO] Demo signing request created: VM-2026-036','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-16 10:00:00','2026-11-17 10:00:00'),
(563,144,448,NULL,185,'[DEMO] Signing request pending: VM-2026-037','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-14 10:00:00',NULL),
(564,134,448,NULL,185,'[DEMO] Demo signing request created: VM-2026-037','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-14 10:00:00','2026-11-15 10:00:00'),
(565,145,449,NULL,186,'[DEMO] Signing request pending: VM-2026-038','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-12 10:00:00',NULL),
(566,135,449,NULL,186,'[DEMO] Demo signing request created: VM-2026-038','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-12 10:00:00','2026-11-13 10:00:00'),
(567,146,450,NULL,187,'[DEMO] Signing request pending: VM-2026-039','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-10 10:00:00',NULL),
(568,136,450,NULL,187,'[DEMO] Demo signing request created: VM-2026-039','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-10 10:00:00','2026-11-11 10:00:00'),
(569,147,451,NULL,188,'[DEMO] Awaiting your confirmation (demo): VM-2026-040','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-08 10:00:00',NULL),
(570,148,452,NULL,189,'[DEMO] Awaiting your confirmation (demo): VM-2026-041','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-06 10:00:00',NULL),
(571,149,453,NULL,190,'[DEMO] Awaiting your confirmation (demo): VM-2026-042','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-04 10:00:00',NULL),
(572,150,454,NULL,191,'[DEMO] Awaiting your confirmation (demo): VM-2026-043','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-02 10:00:00',NULL),
(573,143,455,NULL,184,'[DEMO] Signing request rejected (demo): VM-2026-044','The designated signer rejected the demonstration signing request. No signature was produced.','Warning',1,'2026-10-31 10:00:00','2026-11-01 10:00:00'),
(574,133,455,NULL,184,'[DEMO] Signer rejected the demo request: VM-2026-044','The external signer rejected the simulated signing request.','Info',0,'2026-10-31 10:00:00',NULL),
(575,134,456,NULL,188,'[DEMO] Demo signing failed: VM-2026-045','The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.','Warning',0,'2026-10-29 10:00:00',NULL),
(576,129,456,NULL,188,'[DEMO] Signing failure recorded: VM-2026-045','A failed demonstration signing attempt is recorded for review.','Info',1,'2026-10-29 10:00:00','2026-10-30 10:00:00');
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
(17,37,12,4,'Approved',NULL,'2026-12-11 18:35:23','2026-12-11 18:35:29'),
(180,472,225,131,'Pending','[DEMO-SEED C045 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-06 09:30:00',NULL),
(181,473,226,132,'Pending','[DEMO-SEED C046 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-05 09:30:00',NULL),
(182,474,227,131,'Pending','[DEMO-SEED C047 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-12-04 09:30:00',NULL),
(183,475,228,131,'Approved','[DEMO-SEED C048 RV-1] Legal review approved. Awaiting the manager approval level.','2026-12-01 10:00:00','2026-12-04 14:00:00'),
(184,476,229,132,'Approved','[DEMO-SEED C049 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-30 10:00:00','2026-12-03 14:00:00'),
(185,477,230,131,'Approved','[DEMO-SEED C050 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-29 10:00:00','2026-12-02 14:00:00'),
(186,478,231,132,'Approved','[DEMO-SEED C051 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-28 10:00:00','2026-12-01 14:00:00'),
(187,479,232,131,'Approved','[DEMO-SEED C052 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-27 10:00:00','2026-11-30 14:00:00'),
(188,480,233,132,'Approved','[DEMO-SEED C053 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-26 10:00:00','2026-11-29 14:00:00'),
(189,481,234,131,'Approved','[DEMO-SEED C054 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-25 10:00:00','2026-11-28 14:00:00'),
(190,482,235,132,'Approved','[DEMO-SEED C055 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-24 10:00:00','2026-11-27 14:00:00'),
(191,483,236,131,'Approved','[DEMO-SEED C056 RV-1] Legal review approved. Awaiting the manager approval level.','2026-11-23 10:00:00','2026-11-26 14:00:00'),
(192,484,237,131,'RevisionRequired','[DEMO-SEED C057 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-22 10:00:00','2026-11-24 16:00:00'),
(193,484,237,131,'Approved','[DEMO-SEED C057 RV-0] Earlier demo review, superseded by a later revision request.','2026-11-18 09:00:00','2026-11-20 11:00:00'),
(194,485,238,132,'Rejected','[DEMO-SEED C058 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-11-21 10:00:00','2026-11-23 16:00:00'),
(195,485,238,132,'Approved','[DEMO-SEED C058 RV-0] Earlier demo review, superseded by a later revision request.','2026-11-17 09:00:00','2026-11-19 11:00:00'),
(196,486,239,131,'RevisionRequired','[DEMO-SEED C059 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-20 10:00:00','2026-11-22 16:00:00'),
(197,487,240,132,'RevisionRequired','[DEMO-SEED C060 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-19 10:00:00','2026-11-21 16:00:00'),
(198,488,241,131,'Rejected','[DEMO-SEED C061 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-11-18 10:00:00','2026-11-20 16:00:00'),
(199,489,242,132,'RevisionRequired','[DEMO-SEED C062 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-11-17 10:00:00','2026-11-19 16:00:00'),
(200,434,243,131,'Approved','[DEMO-SEED C007 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-16 10:00:00','2026-10-19 14:30:00'),
(201,435,244,132,'Approved','[DEMO-SEED C008 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-11 10:00:00','2026-10-14 14:30:00'),
(202,436,245,131,'Approved','[DEMO-SEED C009 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-06 10:00:00','2026-10-09 14:30:00'),
(203,437,246,132,'Approved','[DEMO-SEED C010 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-01 10:00:00','2026-10-04 14:30:00'),
(204,438,247,131,'Approved','[DEMO-SEED C011 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-21 10:00:00','2026-09-24 14:30:00'),
(205,447,248,132,'Approved','[DEMO-SEED C020 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-28 10:00:00','2026-10-01 14:30:00'),
(206,448,249,131,'Approved','[DEMO-SEED C021 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-26 10:00:00','2026-09-29 14:30:00'),
(207,428,250,132,'Approved','[DEMO-SEED C001 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-26 10:00:00','2026-11-29 14:30:00'),
(208,429,251,131,'Approved','[DEMO-SEED C002 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-21 10:00:00','2026-11-24 14:30:00'),
(209,430,252,132,'Approved','[DEMO-SEED C003 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-16 10:00:00','2026-11-19 14:30:00'),
(210,431,253,131,'Approved','[DEMO-SEED C004 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-11 10:00:00','2026-11-14 14:30:00'),
(211,432,254,132,'Approved','[DEMO-SEED C005 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-06 10:00:00','2026-11-09 14:30:00'),
(212,433,255,131,'Approved','[DEMO-SEED C006 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-27 10:00:00','2026-10-30 14:30:00');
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
('DM-ADM-01',129,1,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng'),
('DM-CON-01',135,2,'Bùi Thanh Hà','Chuyên viên Quản trị Hợp đồng'),
('DM-CON-02',136,2,'Nguyễn Đức Thịnh','Điều phối viên Hợp đồng'),
('DM-FIN-01',139,24,'Cao Thị Ngọc','Kế toán Hợp đồng'),
('DM-IT-01',142,27,'Nguyễn Bảo Châu','Chuyên viên Hệ thống'),
('DM-LEG-01',131,1,'Phạm Thùy Dương','Chuyên viên Pháp chế Cấp cao'),
('DM-LEG-02',132,1,'Đỗ Minh Khôi','Chuyên viên Pháp chế'),
('DM-LOG-01',137,3,'Trương Mỹ Linh','Chuyên viên Điều phối Vận tải'),
('DM-LOG-02',138,3,'Hồ Văn Kiên','Chuyên viên Kho vận'),
('DM-MGR-01',130,2,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng'),
('DM-MKT-01',140,25,'Đặng Quỳnh Trang','Chuyên viên Marketing'),
('DM-PRC-01',133,2,'Lê Ngọc Hân','Chuyên viên Thu mua'),
('DM-PRC-02',134,2,'Võ Anh Tuấn','Chuyên viên Thu mua Nguyên liệu'),
('DM-QA-01',141,26,'Phan Văn Lộc','Chuyên viên Đảm bảo Chất lượng'),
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
(71,37,4,'PendingReview','Approved','Converted to Official Contract: legal review and Admin/Manager approval both satisfied (request #12)','2026-12-11 18:35:29'),
(1544,428,133,NULL,'Draft','[DEMO-SEED C001 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(1545,428,133,'Draft','PendingReview','[DEMO-SEED C001 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(1546,428,133,'PendingReview','PendingApproval','[DEMO-SEED C001 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(1547,428,129,'PendingApproval','Approved','[DEMO-SEED C001 SH-4] Demo status transition recorded by the seeder.','2026-12-04 13:52:00'),
(1548,428,129,'Approved','Active','[DEMO-SEED C001 SH-5] Demo status transition recorded by the seeder.','2026-12-07 14:05:00'),
(1549,429,134,NULL,'Draft','[DEMO-SEED C002 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(1550,429,134,'Draft','PendingReview','[DEMO-SEED C002 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(1551,429,134,'PendingReview','PendingApproval','[DEMO-SEED C002 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(1552,429,129,'PendingApproval','Approved','[DEMO-SEED C002 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(1553,429,129,'Approved','Active','[DEMO-SEED C002 SH-5] Demo status transition recorded by the seeder.','2026-12-02 14:05:00'),
(1554,430,135,NULL,'Draft','[DEMO-SEED C003 SH-1] Demo status transition recorded by the seeder.','2026-11-15 10:13:00'),
(1555,430,135,'Draft','PendingReview','[DEMO-SEED C003 SH-2] Demo status transition recorded by the seeder.','2026-11-18 11:26:00'),
(1556,430,135,'PendingReview','PendingApproval','[DEMO-SEED C003 SH-3] Demo status transition recorded by the seeder.','2026-11-21 12:39:00'),
(1557,430,129,'PendingApproval','Approved','[DEMO-SEED C003 SH-4] Demo status transition recorded by the seeder.','2026-11-24 13:52:00'),
(1558,430,129,'Approved','Active','[DEMO-SEED C003 SH-5] Demo status transition recorded by the seeder.','2026-11-27 14:05:00'),
(1559,431,136,NULL,'Draft','[DEMO-SEED C004 SH-1] Demo status transition recorded by the seeder.','2026-11-10 10:13:00'),
(1560,431,136,'Draft','PendingReview','[DEMO-SEED C004 SH-2] Demo status transition recorded by the seeder.','2026-11-13 11:26:00'),
(1561,431,136,'PendingReview','PendingApproval','[DEMO-SEED C004 SH-3] Demo status transition recorded by the seeder.','2026-11-16 12:39:00'),
(1562,431,129,'PendingApproval','Approved','[DEMO-SEED C004 SH-4] Demo status transition recorded by the seeder.','2026-11-19 13:52:00'),
(1563,431,129,'Approved','Active','[DEMO-SEED C004 SH-5] Demo status transition recorded by the seeder.','2026-11-22 14:05:00'),
(1564,432,133,NULL,'Draft','[DEMO-SEED C005 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(1565,432,133,'Draft','PendingReview','[DEMO-SEED C005 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(1566,432,133,'PendingReview','PendingApproval','[DEMO-SEED C005 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(1567,432,129,'PendingApproval','Approved','[DEMO-SEED C005 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(1568,432,129,'Approved','Active','[DEMO-SEED C005 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(1569,433,134,NULL,'Draft','[DEMO-SEED C006 SH-1] Demo status transition recorded by the seeder.','2026-10-26 10:13:00'),
(1570,433,134,'Draft','PendingReview','[DEMO-SEED C006 SH-2] Demo status transition recorded by the seeder.','2026-10-29 11:26:00'),
(1571,433,134,'PendingReview','PendingApproval','[DEMO-SEED C006 SH-3] Demo status transition recorded by the seeder.','2026-11-01 12:39:00'),
(1572,433,129,'PendingApproval','Approved','[DEMO-SEED C006 SH-4] Demo status transition recorded by the seeder.','2026-11-04 13:52:00'),
(1573,433,129,'Approved','Active','[DEMO-SEED C006 SH-5] Demo status transition recorded by the seeder.','2026-11-07 14:05:00'),
(1574,434,137,NULL,'Draft','[DEMO-SEED C007 SH-1] Demo status transition recorded by the seeder.','2026-10-15 10:13:00'),
(1575,434,137,'Draft','PendingReview','[DEMO-SEED C007 SH-2] Demo status transition recorded by the seeder.','2026-10-18 11:26:00'),
(1576,434,137,'PendingReview','PendingApproval','[DEMO-SEED C007 SH-3] Demo status transition recorded by the seeder.','2026-10-21 12:39:00'),
(1577,434,129,'PendingApproval','Approved','[DEMO-SEED C007 SH-4] Demo status transition recorded by the seeder.','2026-10-24 13:52:00'),
(1578,435,138,NULL,'Draft','[DEMO-SEED C008 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(1579,435,138,'Draft','PendingReview','[DEMO-SEED C008 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(1580,435,138,'PendingReview','PendingApproval','[DEMO-SEED C008 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(1581,435,129,'PendingApproval','Approved','[DEMO-SEED C008 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(1582,436,133,NULL,'Draft','[DEMO-SEED C009 SH-1] Demo status transition recorded by the seeder.','2026-10-05 10:13:00'),
(1583,436,133,'Draft','PendingReview','[DEMO-SEED C009 SH-2] Demo status transition recorded by the seeder.','2026-10-08 11:26:00'),
(1584,436,133,'PendingReview','PendingApproval','[DEMO-SEED C009 SH-3] Demo status transition recorded by the seeder.','2026-10-11 12:39:00'),
(1585,436,129,'PendingApproval','Approved','[DEMO-SEED C009 SH-4] Demo status transition recorded by the seeder.','2026-10-14 13:52:00'),
(1586,437,134,NULL,'Draft','[DEMO-SEED C010 SH-1] Demo status transition recorded by the seeder.','2026-09-30 10:13:00'),
(1587,437,134,'Draft','PendingReview','[DEMO-SEED C010 SH-2] Demo status transition recorded by the seeder.','2026-10-03 11:26:00'),
(1588,437,134,'PendingReview','PendingApproval','[DEMO-SEED C010 SH-3] Demo status transition recorded by the seeder.','2026-10-06 12:39:00'),
(1589,437,129,'PendingApproval','Approved','[DEMO-SEED C010 SH-4] Demo status transition recorded by the seeder.','2026-10-09 13:52:00'),
(1590,438,135,NULL,'Draft','[DEMO-SEED C011 SH-1] Demo status transition recorded by the seeder.','2026-09-20 10:13:00'),
(1591,438,135,'Draft','PendingReview','[DEMO-SEED C011 SH-2] Demo status transition recorded by the seeder.','2026-09-23 11:26:00'),
(1592,438,135,'PendingReview','PendingApproval','[DEMO-SEED C011 SH-3] Demo status transition recorded by the seeder.','2026-09-26 12:39:00'),
(1593,438,129,'PendingApproval','Approved','[DEMO-SEED C011 SH-4] Demo status transition recorded by the seeder.','2026-09-29 13:52:00'),
(1594,439,134,NULL,'Draft','[DEMO-SEED C012 SH-1] Demo status transition recorded by the seeder.','2026-06-20 10:13:00'),
(1595,439,134,'Draft','PendingReview','[DEMO-SEED C012 SH-2] Demo status transition recorded by the seeder.','2026-06-23 11:26:00'),
(1596,439,134,'PendingReview','PendingApproval','[DEMO-SEED C012 SH-3] Demo status transition recorded by the seeder.','2026-06-26 12:39:00'),
(1597,439,129,'PendingApproval','Approved','[DEMO-SEED C012 SH-4] Demo status transition recorded by the seeder.','2026-06-29 13:52:00'),
(1598,439,129,'Approved','Active','[DEMO-SEED C012 SH-5] Demo status transition recorded by the seeder.','2026-07-02 14:05:00'),
(1599,440,135,NULL,'Draft','[DEMO-SEED C013 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(1600,440,135,'Draft','PendingReview','[DEMO-SEED C013 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(1601,440,135,'PendingReview','PendingApproval','[DEMO-SEED C013 SH-3] Demo status transition recorded by the seeder.','2026-06-17 12:39:00'),
(1602,440,129,'PendingApproval','Approved','[DEMO-SEED C013 SH-4] Demo status transition recorded by the seeder.','2026-06-20 13:52:00'),
(1603,440,129,'Approved','Active','[DEMO-SEED C013 SH-5] Demo status transition recorded by the seeder.','2026-06-23 14:05:00'),
(1604,441,136,NULL,'Draft','[DEMO-SEED C014 SH-1] Demo status transition recorded by the seeder.','2026-06-02 10:13:00'),
(1605,441,136,'Draft','PendingReview','[DEMO-SEED C014 SH-2] Demo status transition recorded by the seeder.','2026-06-05 11:26:00'),
(1606,441,136,'PendingReview','PendingApproval','[DEMO-SEED C014 SH-3] Demo status transition recorded by the seeder.','2026-06-08 12:39:00'),
(1607,441,129,'PendingApproval','Approved','[DEMO-SEED C014 SH-4] Demo status transition recorded by the seeder.','2026-06-11 13:52:00'),
(1608,441,129,'Approved','Active','[DEMO-SEED C014 SH-5] Demo status transition recorded by the seeder.','2026-06-14 14:05:00'),
(1609,442,133,NULL,'Draft','[DEMO-SEED C015 SH-1] Demo status transition recorded by the seeder.','2026-05-24 10:13:00'),
(1610,442,133,'Draft','PendingReview','[DEMO-SEED C015 SH-2] Demo status transition recorded by the seeder.','2026-05-27 11:26:00'),
(1611,442,133,'PendingReview','PendingApproval','[DEMO-SEED C015 SH-3] Demo status transition recorded by the seeder.','2026-05-30 12:39:00'),
(1612,442,129,'PendingApproval','Approved','[DEMO-SEED C015 SH-4] Demo status transition recorded by the seeder.','2026-06-02 13:52:00'),
(1613,442,129,'Approved','Active','[DEMO-SEED C015 SH-5] Demo status transition recorded by the seeder.','2026-06-05 14:05:00'),
(1614,443,134,NULL,'Draft','[DEMO-SEED C016 SH-1] Demo status transition recorded by the seeder.','2026-05-15 10:13:00'),
(1615,443,134,'Draft','PendingReview','[DEMO-SEED C016 SH-2] Demo status transition recorded by the seeder.','2026-05-18 11:26:00'),
(1616,443,134,'PendingReview','PendingApproval','[DEMO-SEED C016 SH-3] Demo status transition recorded by the seeder.','2026-05-21 12:39:00'),
(1617,443,129,'PendingApproval','Approved','[DEMO-SEED C016 SH-4] Demo status transition recorded by the seeder.','2026-05-24 13:52:00'),
(1618,443,129,'Approved','Active','[DEMO-SEED C016 SH-5] Demo status transition recorded by the seeder.','2026-05-27 14:05:00'),
(1619,444,135,NULL,'Draft','[DEMO-SEED C017 SH-1] Demo status transition recorded by the seeder.','2026-05-06 10:13:00'),
(1620,444,135,'Draft','PendingReview','[DEMO-SEED C017 SH-2] Demo status transition recorded by the seeder.','2026-05-09 11:26:00'),
(1621,444,135,'PendingReview','PendingApproval','[DEMO-SEED C017 SH-3] Demo status transition recorded by the seeder.','2026-05-12 12:39:00'),
(1622,444,129,'PendingApproval','Approved','[DEMO-SEED C017 SH-4] Demo status transition recorded by the seeder.','2026-05-15 13:52:00'),
(1623,444,129,'Approved','Active','[DEMO-SEED C017 SH-5] Demo status transition recorded by the seeder.','2026-05-18 14:05:00'),
(1624,445,138,NULL,'Draft','[DEMO-SEED C018 SH-1] Demo status transition recorded by the seeder.','2026-04-27 10:13:00'),
(1625,445,138,'Draft','PendingReview','[DEMO-SEED C018 SH-2] Demo status transition recorded by the seeder.','2026-04-30 11:26:00'),
(1626,445,138,'PendingReview','PendingApproval','[DEMO-SEED C018 SH-3] Demo status transition recorded by the seeder.','2026-05-03 12:39:00'),
(1627,445,129,'PendingApproval','Approved','[DEMO-SEED C018 SH-4] Demo status transition recorded by the seeder.','2026-05-06 13:52:00'),
(1628,445,129,'Approved','Active','[DEMO-SEED C018 SH-5] Demo status transition recorded by the seeder.','2026-05-09 14:05:00'),
(1629,446,137,NULL,'Draft','[DEMO-SEED C019 SH-1] Demo status transition recorded by the seeder.','2026-04-18 10:13:00'),
(1630,446,137,'Draft','PendingReview','[DEMO-SEED C019 SH-2] Demo status transition recorded by the seeder.','2026-04-21 11:26:00'),
(1631,446,137,'PendingReview','PendingApproval','[DEMO-SEED C019 SH-3] Demo status transition recorded by the seeder.','2026-04-24 12:39:00'),
(1632,446,129,'PendingApproval','Approved','[DEMO-SEED C019 SH-4] Demo status transition recorded by the seeder.','2026-04-27 13:52:00'),
(1633,446,129,'Approved','Active','[DEMO-SEED C019 SH-5] Demo status transition recorded by the seeder.','2026-04-30 14:05:00'),
(1634,447,133,NULL,'Draft','[DEMO-SEED C020 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1635,447,133,'Draft','PendingReview','[DEMO-SEED C020 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1636,447,133,'PendingReview','PendingApproval','[DEMO-SEED C020 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1637,447,129,'PendingApproval','Approved','[DEMO-SEED C020 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1638,448,134,NULL,'Draft','[DEMO-SEED C021 SH-1] Demo status transition recorded by the seeder.','2026-09-25 10:13:00'),
(1639,448,134,'Draft','PendingReview','[DEMO-SEED C021 SH-2] Demo status transition recorded by the seeder.','2026-09-28 11:26:00'),
(1640,448,134,'PendingReview','PendingApproval','[DEMO-SEED C021 SH-3] Demo status transition recorded by the seeder.','2026-10-01 12:39:00'),
(1641,448,129,'PendingApproval','Approved','[DEMO-SEED C021 SH-4] Demo status transition recorded by the seeder.','2026-10-04 13:52:00'),
(1642,449,135,NULL,'Draft','[DEMO-SEED C022 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1643,449,135,'Draft','PendingReview','[DEMO-SEED C022 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(1644,449,135,'PendingReview','PendingApproval','[DEMO-SEED C022 SH-3] Demo status transition recorded by the seeder.','2026-09-29 12:39:00'),
(1645,449,129,'PendingApproval','Approved','[DEMO-SEED C022 SH-4] Demo status transition recorded by the seeder.','2026-10-02 13:52:00'),
(1646,450,136,NULL,'Draft','[DEMO-SEED C023 SH-1] Demo status transition recorded by the seeder.','2026-09-21 10:13:00'),
(1647,450,136,'Draft','PendingReview','[DEMO-SEED C023 SH-2] Demo status transition recorded by the seeder.','2026-09-24 11:26:00'),
(1648,450,136,'PendingReview','PendingApproval','[DEMO-SEED C023 SH-3] Demo status transition recorded by the seeder.','2026-09-27 12:39:00'),
(1649,450,129,'PendingApproval','Approved','[DEMO-SEED C023 SH-4] Demo status transition recorded by the seeder.','2026-09-30 13:52:00'),
(1650,451,133,NULL,'Draft','[DEMO-SEED C024 SH-1] Demo status transition recorded by the seeder.','2026-09-19 10:13:00'),
(1651,451,133,'Draft','PendingReview','[DEMO-SEED C024 SH-2] Demo status transition recorded by the seeder.','2026-09-22 11:26:00'),
(1652,451,133,'PendingReview','PendingApproval','[DEMO-SEED C024 SH-3] Demo status transition recorded by the seeder.','2026-09-25 12:39:00'),
(1653,451,129,'PendingApproval','Approved','[DEMO-SEED C024 SH-4] Demo status transition recorded by the seeder.','2026-09-28 13:52:00'),
(1654,451,129,'Approved','Active','[DEMO-SEED C024 SH-5] Demo status transition recorded by the seeder.','2026-10-01 14:05:00'),
(1655,452,134,NULL,'Draft','[DEMO-SEED C025 SH-1] Demo status transition recorded by the seeder.','2026-09-17 10:13:00'),
(1656,452,134,'Draft','PendingReview','[DEMO-SEED C025 SH-2] Demo status transition recorded by the seeder.','2026-09-20 11:26:00'),
(1657,452,134,'PendingReview','PendingApproval','[DEMO-SEED C025 SH-3] Demo status transition recorded by the seeder.','2026-09-23 12:39:00'),
(1658,452,129,'PendingApproval','Approved','[DEMO-SEED C025 SH-4] Demo status transition recorded by the seeder.','2026-09-26 13:52:00'),
(1659,452,129,'Approved','Active','[DEMO-SEED C025 SH-5] Demo status transition recorded by the seeder.','2026-09-29 14:05:00'),
(1660,453,137,NULL,'Draft','[DEMO-SEED C026 SH-1] Demo status transition recorded by the seeder.','2026-09-15 10:13:00'),
(1661,453,137,'Draft','PendingReview','[DEMO-SEED C026 SH-2] Demo status transition recorded by the seeder.','2026-09-18 11:26:00'),
(1662,453,137,'PendingReview','PendingApproval','[DEMO-SEED C026 SH-3] Demo status transition recorded by the seeder.','2026-09-21 12:39:00'),
(1663,453,129,'PendingApproval','Approved','[DEMO-SEED C026 SH-4] Demo status transition recorded by the seeder.','2026-09-24 13:52:00'),
(1664,453,129,'Approved','Active','[DEMO-SEED C026 SH-5] Demo status transition recorded by the seeder.','2026-09-27 14:05:00'),
(1665,454,138,NULL,'Draft','[DEMO-SEED C027 SH-1] Demo status transition recorded by the seeder.','2026-09-13 10:13:00'),
(1666,454,138,'Draft','PendingReview','[DEMO-SEED C027 SH-2] Demo status transition recorded by the seeder.','2026-09-16 11:26:00'),
(1667,454,138,'PendingReview','PendingApproval','[DEMO-SEED C027 SH-3] Demo status transition recorded by the seeder.','2026-09-19 12:39:00'),
(1668,454,129,'PendingApproval','Approved','[DEMO-SEED C027 SH-4] Demo status transition recorded by the seeder.','2026-09-22 13:52:00'),
(1669,454,129,'Approved','Active','[DEMO-SEED C027 SH-5] Demo status transition recorded by the seeder.','2026-09-25 14:05:00'),
(1670,455,133,NULL,'Draft','[DEMO-SEED C028 SH-1] Demo status transition recorded by the seeder.','2026-09-11 10:13:00'),
(1671,455,133,'Draft','PendingReview','[DEMO-SEED C028 SH-2] Demo status transition recorded by the seeder.','2026-09-14 11:26:00'),
(1672,455,133,'PendingReview','PendingApproval','[DEMO-SEED C028 SH-3] Demo status transition recorded by the seeder.','2026-09-17 12:39:00'),
(1673,455,129,'PendingApproval','Approved','[DEMO-SEED C028 SH-4] Demo status transition recorded by the seeder.','2026-09-20 13:52:00'),
(1674,456,134,NULL,'Draft','[DEMO-SEED C029 SH-1] Demo status transition recorded by the seeder.','2026-09-09 10:13:00'),
(1675,456,134,'Draft','PendingReview','[DEMO-SEED C029 SH-2] Demo status transition recorded by the seeder.','2026-09-12 11:26:00'),
(1676,456,134,'PendingReview','PendingApproval','[DEMO-SEED C029 SH-3] Demo status transition recorded by the seeder.','2026-09-15 12:39:00'),
(1677,456,129,'PendingApproval','Approved','[DEMO-SEED C029 SH-4] Demo status transition recorded by the seeder.','2026-09-18 13:52:00'),
(1678,456,129,'Approved','Active','[DEMO-SEED C029 SH-5] Demo status transition recorded by the seeder.','2026-09-21 14:05:00'),
(1679,457,137,NULL,'Draft','[DEMO-SEED C030 SH-1] Demo status transition recorded by the seeder.','2025-11-11 10:13:00'),
(1680,458,136,NULL,'Draft','[DEMO-SEED C031 SH-1] Demo status transition recorded by the seeder.','2025-10-29 10:13:00'),
(1681,459,140,NULL,'Draft','[DEMO-SEED C032 SH-1] Demo status transition recorded by the seeder.','2025-10-16 10:13:00'),
(1682,460,141,NULL,'Draft','[DEMO-SEED C033 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(1683,461,135,NULL,'Draft','[DEMO-SEED C034 SH-1] Demo status transition recorded by the seeder.','2026-11-14 10:13:00'),
(1684,462,138,NULL,'Draft','[DEMO-SEED C035 SH-1] Demo status transition recorded by the seeder.','2026-11-01 10:13:00'),
(1685,463,133,NULL,'Draft','[DEMO-SEED C036 SH-1] Demo status transition recorded by the seeder.','2026-10-19 10:13:00'),
(1686,464,140,NULL,'Draft','[DEMO-SEED C037 SH-1] Demo status transition recorded by the seeder.','2026-10-06 10:13:00'),
(1687,465,141,NULL,'Draft','[DEMO-SEED C038 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1688,466,136,NULL,'Draft','[DEMO-SEED C039 SH-1] Demo status transition recorded by the seeder.','2026-09-10 10:13:00'),
(1689,467,137,NULL,'Draft','[DEMO-SEED C040 SH-1] Demo status transition recorded by the seeder.','2026-08-28 10:13:00'),
(1690,468,134,NULL,'Draft','[DEMO-SEED C041 SH-1] Demo status transition recorded by the seeder.','2026-08-15 10:13:00'),
(1691,469,140,NULL,'Draft','[DEMO-SEED C042 SH-1] Demo status transition recorded by the seeder.','2026-08-02 10:13:00'),
(1692,470,139,NULL,'Draft','[DEMO-SEED C043 SH-1] Demo status transition recorded by the seeder.','2026-07-20 10:13:00'),
(1693,471,133,NULL,'Draft','[DEMO-SEED C044 SH-1] Demo status transition recorded by the seeder.','2026-07-07 10:13:00'),
(1694,472,138,NULL,'Draft','[DEMO-SEED C045 SH-1] Demo status transition recorded by the seeder.','2026-12-06 10:13:00'),
(1695,472,138,'Draft','PendingReview','[DEMO-SEED C045 SH-2] Demo status transition recorded by the seeder.','2026-12-09 11:26:00'),
(1696,473,142,NULL,'Draft','[DEMO-SEED C046 SH-1] Demo status transition recorded by the seeder.','2026-12-05 10:13:00'),
(1697,473,142,'Draft','PendingReview','[DEMO-SEED C046 SH-2] Demo status transition recorded by the seeder.','2026-12-08 11:26:00'),
(1698,474,138,NULL,'Draft','[DEMO-SEED C047 SH-1] Demo status transition recorded by the seeder.','2026-12-04 10:13:00'),
(1699,474,138,'Draft','PendingReview','[DEMO-SEED C047 SH-2] Demo status transition recorded by the seeder.','2026-12-07 11:26:00'),
(1700,475,139,NULL,'Draft','[DEMO-SEED C048 SH-1] Demo status transition recorded by the seeder.','2026-11-30 10:13:00'),
(1701,475,139,'Draft','PendingReview','[DEMO-SEED C048 SH-2] Demo status transition recorded by the seeder.','2026-12-03 11:26:00'),
(1702,475,139,'PendingReview','PendingApproval','[DEMO-SEED C048 SH-3] Demo status transition recorded by the seeder.','2026-12-06 12:39:00'),
(1703,476,134,NULL,'Draft','[DEMO-SEED C049 SH-1] Demo status transition recorded by the seeder.','2026-11-29 10:13:00'),
(1704,476,134,'Draft','PendingReview','[DEMO-SEED C049 SH-2] Demo status transition recorded by the seeder.','2026-12-02 11:26:00'),
(1705,476,134,'PendingReview','PendingApproval','[DEMO-SEED C049 SH-3] Demo status transition recorded by the seeder.','2026-12-05 12:39:00'),
(1706,477,135,NULL,'Draft','[DEMO-SEED C050 SH-1] Demo status transition recorded by the seeder.','2026-11-28 10:13:00'),
(1707,477,135,'Draft','PendingReview','[DEMO-SEED C050 SH-2] Demo status transition recorded by the seeder.','2026-12-01 11:26:00'),
(1708,477,135,'PendingReview','PendingApproval','[DEMO-SEED C050 SH-3] Demo status transition recorded by the seeder.','2026-12-04 12:39:00'),
(1709,478,142,NULL,'Draft','[DEMO-SEED C051 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(1710,478,142,'Draft','PendingReview','[DEMO-SEED C051 SH-2] Demo status transition recorded by the seeder.','2026-11-30 11:26:00'),
(1711,478,142,'PendingReview','PendingApproval','[DEMO-SEED C051 SH-3] Demo status transition recorded by the seeder.','2026-12-03 12:39:00'),
(1712,479,137,NULL,'Draft','[DEMO-SEED C052 SH-1] Demo status transition recorded by the seeder.','2026-11-26 10:13:00'),
(1713,479,137,'Draft','PendingReview','[DEMO-SEED C052 SH-2] Demo status transition recorded by the seeder.','2026-11-29 11:26:00'),
(1714,479,137,'PendingReview','PendingApproval','[DEMO-SEED C052 SH-3] Demo status transition recorded by the seeder.','2026-12-02 12:39:00'),
(1715,480,138,NULL,'Draft','[DEMO-SEED C053 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(1716,480,138,'Draft','PendingReview','[DEMO-SEED C053 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(1717,480,138,'PendingReview','PendingApproval','[DEMO-SEED C053 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(1718,481,135,NULL,'Draft','[DEMO-SEED C054 SH-1] Demo status transition recorded by the seeder.','2026-11-24 10:13:00'),
(1719,481,135,'Draft','PendingReview','[DEMO-SEED C054 SH-2] Demo status transition recorded by the seeder.','2026-11-27 11:26:00'),
(1720,481,135,'PendingReview','PendingApproval','[DEMO-SEED C054 SH-3] Demo status transition recorded by the seeder.','2026-11-30 12:39:00'),
(1721,482,136,NULL,'Draft','[DEMO-SEED C055 SH-1] Demo status transition recorded by the seeder.','2026-11-23 10:13:00'),
(1722,482,136,'Draft','PendingReview','[DEMO-SEED C055 SH-2] Demo status transition recorded by the seeder.','2026-11-26 11:26:00'),
(1723,482,136,'PendingReview','PendingApproval','[DEMO-SEED C055 SH-3] Demo status transition recorded by the seeder.','2026-11-29 12:39:00'),
(1724,483,142,NULL,'Draft','[DEMO-SEED C056 SH-1] Demo status transition recorded by the seeder.','2026-11-22 10:13:00'),
(1725,483,142,'Draft','PendingReview','[DEMO-SEED C056 SH-2] Demo status transition recorded by the seeder.','2026-11-25 11:26:00'),
(1726,483,142,'PendingReview','PendingApproval','[DEMO-SEED C056 SH-3] Demo status transition recorded by the seeder.','2026-11-28 12:39:00'),
(1727,484,138,NULL,'Draft','[DEMO-SEED C057 SH-1] Demo status transition recorded by the seeder.','2026-11-21 10:13:00'),
(1728,484,138,'Draft','PendingReview','[DEMO-SEED C057 SH-2] Demo status transition recorded by the seeder.','2026-11-24 11:26:00'),
(1729,484,138,'PendingReview','PendingApproval','[DEMO-SEED C057 SH-3] Demo status transition recorded by the seeder.','2026-11-27 12:39:00'),
(1730,484,138,'PendingApproval','RevisionRequested','[DEMO-SEED C057 SH-4] Demo status transition recorded by the seeder.','2026-11-30 13:52:00'),
(1731,485,137,NULL,'Draft','[DEMO-SEED C058 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(1732,485,137,'Draft','PendingReview','[DEMO-SEED C058 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(1733,485,137,'PendingReview','PendingApproval','[DEMO-SEED C058 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(1734,485,137,'PendingApproval','RevisionRequested','[DEMO-SEED C058 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(1735,486,136,NULL,'Draft','[DEMO-SEED C059 SH-1] Demo status transition recorded by the seeder.','2026-11-19 10:13:00'),
(1736,486,136,'Draft','PendingReview','[DEMO-SEED C059 SH-2] Demo status transition recorded by the seeder.','2026-11-22 11:26:00'),
(1737,486,136,'PendingReview','PendingApproval','[DEMO-SEED C059 SH-3] Demo status transition recorded by the seeder.','2026-11-25 12:39:00'),
(1738,486,136,'PendingApproval','RevisionRequested','[DEMO-SEED C059 SH-4] Demo status transition recorded by the seeder.','2026-11-28 13:52:00'),
(1739,487,133,NULL,'Draft','[DEMO-SEED C060 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(1740,487,133,'Draft','PendingReview','[DEMO-SEED C060 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(1741,487,133,'PendingReview','PendingApproval','[DEMO-SEED C060 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(1742,487,133,'PendingApproval','RevisionRequested','[DEMO-SEED C060 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(1743,488,142,NULL,'Draft','[DEMO-SEED C061 SH-1] Demo status transition recorded by the seeder.','2026-11-17 10:13:00'),
(1744,488,142,'Draft','PendingReview','[DEMO-SEED C061 SH-2] Demo status transition recorded by the seeder.','2026-11-20 11:26:00'),
(1745,488,142,'PendingReview','PendingApproval','[DEMO-SEED C061 SH-3] Demo status transition recorded by the seeder.','2026-11-23 12:39:00'),
(1746,488,142,'PendingApproval','RevisionRequested','[DEMO-SEED C061 SH-4] Demo status transition recorded by the seeder.','2026-11-26 13:52:00'),
(1747,489,141,NULL,'Draft','[DEMO-SEED C062 SH-1] Demo status transition recorded by the seeder.','2026-11-16 10:13:00'),
(1748,489,141,'Draft','PendingReview','[DEMO-SEED C062 SH-2] Demo status transition recorded by the seeder.','2026-11-19 11:26:00'),
(1749,489,141,'PendingReview','PendingApproval','[DEMO-SEED C062 SH-3] Demo status transition recorded by the seeder.','2026-11-22 12:39:00'),
(1750,489,141,'PendingApproval','RevisionRequested','[DEMO-SEED C062 SH-4] Demo status transition recorded by the seeder.','2026-11-25 13:52:00'),
(1751,490,138,NULL,'Draft','[DEMO-SEED C063 SH-1] Demo status transition recorded by the seeder.','2025-11-02 10:13:00'),
(1752,490,138,'Draft','PendingReview','[DEMO-SEED C063 SH-2] Demo status transition recorded by the seeder.','2025-11-05 11:26:00'),
(1753,490,138,'PendingReview','PendingApproval','[DEMO-SEED C063 SH-3] Demo status transition recorded by the seeder.','2025-11-08 12:39:00'),
(1754,490,129,'PendingApproval','Approved','[DEMO-SEED C063 SH-4] Demo status transition recorded by the seeder.','2025-11-11 13:52:00'),
(1755,491,137,NULL,'Draft','[DEMO-SEED C064 SH-1] Demo status transition recorded by the seeder.','2025-10-20 10:13:00'),
(1756,491,137,'Draft','PendingReview','[DEMO-SEED C064 SH-2] Demo status transition recorded by the seeder.','2025-10-23 11:26:00'),
(1757,491,137,'PendingReview','PendingApproval','[DEMO-SEED C064 SH-3] Demo status transition recorded by the seeder.','2025-10-26 12:39:00'),
(1758,491,129,'PendingApproval','Approved','[DEMO-SEED C064 SH-4] Demo status transition recorded by the seeder.','2025-10-29 13:52:00'),
(1759,492,134,NULL,'Draft','[DEMO-SEED C065 SH-1] Demo status transition recorded by the seeder.','2026-12-01 10:13:00'),
(1760,492,134,'Draft','PendingReview','[DEMO-SEED C065 SH-2] Demo status transition recorded by the seeder.','2026-12-04 11:26:00'),
(1761,492,134,'PendingReview','PendingApproval','[DEMO-SEED C065 SH-3] Demo status transition recorded by the seeder.','2026-12-07 12:39:00'),
(1762,492,129,'PendingApproval','Approved','[DEMO-SEED C065 SH-4] Demo status transition recorded by the seeder.','2026-12-10 13:52:00'),
(1763,493,140,NULL,'Draft','[DEMO-SEED C066 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(1764,493,140,'Draft','PendingReview','[DEMO-SEED C066 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(1765,493,140,'PendingReview','PendingApproval','[DEMO-SEED C066 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(1766,493,129,'PendingApproval','Approved','[DEMO-SEED C066 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(1767,494,141,NULL,'Draft','[DEMO-SEED C067 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(1768,494,141,'Draft','PendingReview','[DEMO-SEED C067 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(1769,494,141,'PendingReview','PendingApproval','[DEMO-SEED C067 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(1770,494,129,'PendingApproval','Approved','[DEMO-SEED C067 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(1771,494,129,'Approved','Active','[DEMO-SEED C067 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(1772,495,133,NULL,'Draft','[DEMO-SEED C068 SH-1] Demo status transition recorded by the seeder.','2026-10-23 10:13:00'),
(1773,495,133,'Draft','PendingReview','[DEMO-SEED C068 SH-2] Demo status transition recorded by the seeder.','2026-10-26 11:26:00'),
(1774,495,133,'PendingReview','PendingApproval','[DEMO-SEED C068 SH-3] Demo status transition recorded by the seeder.','2026-10-29 12:39:00'),
(1775,495,129,'PendingApproval','Approved','[DEMO-SEED C068 SH-4] Demo status transition recorded by the seeder.','2026-11-01 13:52:00'),
(1776,495,129,'Approved','Active','[DEMO-SEED C068 SH-5] Demo status transition recorded by the seeder.','2026-11-04 14:05:00'),
(1777,496,138,NULL,'Draft','[DEMO-SEED C069 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(1778,496,138,'Draft','PendingReview','[DEMO-SEED C069 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(1779,496,138,'PendingReview','PendingApproval','[DEMO-SEED C069 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(1780,496,129,'PendingApproval','Approved','[DEMO-SEED C069 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(1781,496,129,'Approved','Active','[DEMO-SEED C069 SH-5] Demo status transition recorded by the seeder.','2026-10-22 14:05:00'),
(1782,497,135,NULL,'Draft','[DEMO-SEED C070 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1783,497,135,'Draft','PendingReview','[DEMO-SEED C070 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1784,497,135,'PendingReview','PendingApproval','[DEMO-SEED C070 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1785,497,129,'PendingApproval','Approved','[DEMO-SEED C070 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1786,497,129,'Approved','Active','[DEMO-SEED C070 SH-5] Demo status transition recorded by the seeder.','2026-10-09 14:05:00'),
(1787,498,140,NULL,'Draft','[DEMO-SEED C071 SH-1] Demo status transition recorded by the seeder.','2026-09-14 10:13:00'),
(1788,498,140,'Draft','PendingReview','[DEMO-SEED C071 SH-2] Demo status transition recorded by the seeder.','2026-09-17 11:26:00'),
(1789,498,140,'PendingReview','PendingApproval','[DEMO-SEED C071 SH-3] Demo status transition recorded by the seeder.','2026-09-20 12:39:00'),
(1790,498,129,'PendingApproval','Approved','[DEMO-SEED C071 SH-4] Demo status transition recorded by the seeder.','2026-09-23 13:52:00'),
(1791,498,129,'Approved','Active','[DEMO-SEED C071 SH-5] Demo status transition recorded by the seeder.','2026-09-26 14:05:00'),
(1792,499,141,NULL,'Draft','[DEMO-SEED C072 SH-1] Demo status transition recorded by the seeder.','2026-09-01 10:13:00'),
(1793,499,141,'Draft','PendingReview','[DEMO-SEED C072 SH-2] Demo status transition recorded by the seeder.','2026-09-04 11:26:00'),
(1794,499,141,'PendingReview','PendingApproval','[DEMO-SEED C072 SH-3] Demo status transition recorded by the seeder.','2026-09-07 12:39:00'),
(1795,499,129,'PendingApproval','Approved','[DEMO-SEED C072 SH-4] Demo status transition recorded by the seeder.','2026-09-10 13:52:00'),
(1796,499,129,'Approved','Active','[DEMO-SEED C072 SH-5] Demo status transition recorded by the seeder.','2026-09-13 14:05:00'),
(1797,500,134,NULL,'Draft','[DEMO-SEED C073 SH-1] Demo status transition recorded by the seeder.','2026-08-19 10:13:00'),
(1798,500,134,'Draft','PendingReview','[DEMO-SEED C073 SH-2] Demo status transition recorded by the seeder.','2026-08-22 11:26:00'),
(1799,500,134,'PendingReview','PendingApproval','[DEMO-SEED C073 SH-3] Demo status transition recorded by the seeder.','2026-08-25 12:39:00'),
(1800,500,129,'PendingApproval','Approved','[DEMO-SEED C073 SH-4] Demo status transition recorded by the seeder.','2026-08-28 13:52:00'),
(1801,500,129,'Approved','Active','[DEMO-SEED C073 SH-5] Demo status transition recorded by the seeder.','2026-08-31 14:05:00'),
(1802,501,137,NULL,'Draft','[DEMO-SEED C074 SH-1] Demo status transition recorded by the seeder.','2026-08-06 10:13:00'),
(1803,501,137,'Draft','PendingReview','[DEMO-SEED C074 SH-2] Demo status transition recorded by the seeder.','2026-08-09 11:26:00'),
(1804,501,137,'PendingReview','PendingApproval','[DEMO-SEED C074 SH-3] Demo status transition recorded by the seeder.','2026-08-12 12:39:00'),
(1805,501,129,'PendingApproval','Approved','[DEMO-SEED C074 SH-4] Demo status transition recorded by the seeder.','2026-08-15 13:52:00'),
(1806,501,129,'Approved','Active','[DEMO-SEED C074 SH-5] Demo status transition recorded by the seeder.','2026-08-18 14:05:00'),
(1807,502,136,NULL,'Draft','[DEMO-SEED C075 SH-1] Demo status transition recorded by the seeder.','2026-07-24 10:13:00'),
(1808,502,136,'Draft','PendingReview','[DEMO-SEED C075 SH-2] Demo status transition recorded by the seeder.','2026-07-27 11:26:00'),
(1809,502,136,'PendingReview','PendingApproval','[DEMO-SEED C075 SH-3] Demo status transition recorded by the seeder.','2026-07-30 12:39:00'),
(1810,502,129,'PendingApproval','Approved','[DEMO-SEED C075 SH-4] Demo status transition recorded by the seeder.','2026-08-02 13:52:00'),
(1811,502,129,'Approved','Active','[DEMO-SEED C075 SH-5] Demo status transition recorded by the seeder.','2026-08-05 14:05:00'),
(1812,503,140,NULL,'Draft','[DEMO-SEED C076 SH-1] Demo status transition recorded by the seeder.','2026-07-11 10:13:00'),
(1813,503,140,'Draft','PendingReview','[DEMO-SEED C076 SH-2] Demo status transition recorded by the seeder.','2026-07-14 11:26:00'),
(1814,503,140,'PendingReview','PendingApproval','[DEMO-SEED C076 SH-3] Demo status transition recorded by the seeder.','2026-07-17 12:39:00'),
(1815,503,129,'PendingApproval','Approved','[DEMO-SEED C076 SH-4] Demo status transition recorded by the seeder.','2026-07-20 13:52:00'),
(1816,503,129,'Approved','Active','[DEMO-SEED C076 SH-5] Demo status transition recorded by the seeder.','2026-07-23 14:05:00'),
(1817,504,139,NULL,'Draft','[DEMO-SEED C077 SH-1] Demo status transition recorded by the seeder.','2025-04-28 10:13:00'),
(1818,504,139,'Draft','PendingReview','[DEMO-SEED C077 SH-2] Demo status transition recorded by the seeder.','2025-05-01 11:26:00'),
(1819,504,139,'PendingReview','PendingApproval','[DEMO-SEED C077 SH-3] Demo status transition recorded by the seeder.','2025-05-04 12:39:00'),
(1820,504,129,'PendingApproval','Approved','[DEMO-SEED C077 SH-4] Demo status transition recorded by the seeder.','2025-05-07 13:52:00'),
(1821,504,129,'Approved','Active','[DEMO-SEED C077 SH-5] Demo status transition recorded by the seeder.','2025-05-10 14:05:00'),
(1822,504,129,'Active','Closed','[DEMO-SEED C077 SH-6] Demo status transition recorded by the seeder.','2025-05-13 15:18:00'),
(1823,505,135,NULL,'Draft','[DEMO-SEED C078 SH-1] Demo status transition recorded by the seeder.','2025-04-27 10:13:00'),
(1824,505,135,'Draft','PendingReview','[DEMO-SEED C078 SH-2] Demo status transition recorded by the seeder.','2025-04-30 11:26:00'),
(1825,505,135,'PendingReview','PendingApproval','[DEMO-SEED C078 SH-3] Demo status transition recorded by the seeder.','2025-05-03 12:39:00'),
(1826,505,129,'PendingApproval','Approved','[DEMO-SEED C078 SH-4] Demo status transition recorded by the seeder.','2025-05-06 13:52:00'),
(1827,505,129,'Approved','Active','[DEMO-SEED C078 SH-5] Demo status transition recorded by the seeder.','2025-05-09 14:05:00'),
(1828,505,129,'Active','Closed','[DEMO-SEED C078 SH-6] Demo status transition recorded by the seeder.','2025-05-12 15:18:00'),
(1829,439,129,'Active','Signed','[DEMO-SEED C012 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-11-03 14:30:00'),
(1830,440,129,'Active','Signed','[DEMO-SEED C013 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-10-07 14:30:00'),
(1831,441,129,'Active','Signed','[DEMO-SEED C014 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-09-10 14:30:00'),
(1832,442,129,'Active','Signed','[DEMO-SEED C015 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-08-14 14:30:00'),
(1833,443,129,'Active','Signed','[DEMO-SEED C016 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-27 14:30:00'),
(1834,444,129,'Active','Signed','[DEMO-SEED C017 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-09 14:30:00'),
(1835,445,129,'Active','Signed','[DEMO-SEED C018 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-30 14:30:00'),
(1836,446,129,'Active','Signed','[DEMO-SEED C019 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-21 14:30:00');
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

-- Dump completed on 2026-12-11 21:41:13

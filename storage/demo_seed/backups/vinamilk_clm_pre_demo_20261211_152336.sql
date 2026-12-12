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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(19,1,'dm.adm01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(20,1,'dm.mgr01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-23 09:00:00'),
(21,2,'dm.leg01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-04-01 09:00:00'),
(22,2,'dm.leg02@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-16 09:00:00'),
(23,2,'dm.prc01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-08 09:00:00'),
(24,2,'dm.prc02@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-28 09:00:00'),
(25,2,'dm.con01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-25 09:00:00'),
(26,2,'dm.con02@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-21 09:00:00'),
(27,2,'dm.log01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-02 09:00:00'),
(28,2,'dm.log02@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-24 09:00:00'),
(29,2,'dm.fin01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(30,2,'dm.mkt01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-25 09:00:00'),
(31,2,'dm.qa01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-04-22 09:00:00'),
(32,2,'dm.it01@demo.vinamilk.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(33,3,'partner01@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-14 09:00:00'),
(34,3,'partner02@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-19 09:00:00'),
(35,3,'partner03@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-02-24 09:00:00'),
(36,3,'partner04@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-01 09:00:00'),
(37,3,'partner05@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-06 09:00:00'),
(38,3,'partner06@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-11 09:00:00'),
(39,3,'partner07@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-16 09:00:00'),
(40,3,'partner08@demo.partner.example','$2y$12$kpeDq8W4WefaYuYU8yRx0.GZ6dq5LE3wPQ5yDOvk3wI1o35roqmBa','Active','en','2026-12-10 08:45:00','2026-03-21 09:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(16,85,13,20,1,NULL,'Approved','[DEMO-SEED C048 AP-1] Budget owner approved the demonstration request.','2026-05-21 09:00:00','2026-05-22 10:00:00',NULL,NULL),
(17,85,13,19,2,NULL,'Approved','[DEMO-SEED C048 AP-2] Department director approved the demonstration request.','2026-05-23 09:00:00','2026-05-24 10:00:00',NULL,NULL),
(18,85,13,19,3,NULL,'Pending','[DEMO-SEED C048 AP-3] Awaiting final manager approval.','2026-05-25 09:00:00',NULL,NULL,NULL),
(19,86,14,20,1,NULL,'Approved','[DEMO-SEED C049 AP-1] Budget owner approved the demonstration request.','2026-05-08 09:00:00','2026-05-09 10:00:00',NULL,NULL),
(20,86,14,19,2,NULL,'Approved','[DEMO-SEED C049 AP-2] Department director approved the demonstration request.','2026-05-10 09:00:00','2026-05-11 10:00:00',NULL,NULL),
(21,86,14,19,3,NULL,'Pending','[DEMO-SEED C049 AP-3] Awaiting final manager approval.','2026-05-12 09:00:00',NULL,NULL,NULL),
(22,87,15,20,1,NULL,'Approved','[DEMO-SEED C050 AP-1] Budget owner approved the demonstration request.','2026-04-25 09:00:00','2026-04-26 10:00:00',NULL,NULL),
(23,87,15,19,2,NULL,'Approved','[DEMO-SEED C050 AP-2] Department director approved the demonstration request.','2026-04-27 09:00:00','2026-04-28 10:00:00',NULL,NULL),
(24,87,15,19,3,NULL,'Pending','[DEMO-SEED C050 AP-3] Awaiting final manager approval.','2026-04-29 09:00:00',NULL,NULL,NULL),
(25,88,16,20,1,NULL,'Approved','[DEMO-SEED C051 AP-1] Budget owner approved the demonstration request.','2026-04-12 09:00:00','2026-04-13 10:00:00',NULL,NULL),
(26,88,16,19,2,NULL,'Approved','[DEMO-SEED C051 AP-2] Department director approved the demonstration request.','2026-04-14 09:00:00','2026-04-15 10:00:00',NULL,NULL),
(27,88,16,19,3,NULL,'Pending','[DEMO-SEED C051 AP-3] Awaiting final manager approval.','2026-04-16 09:00:00',NULL,NULL,NULL),
(28,89,17,20,1,NULL,'Approved','[DEMO-SEED C052 AP-1] Budget owner approved the demonstration request.','2026-03-30 09:00:00','2026-03-31 10:00:00',NULL,NULL),
(29,89,17,19,2,NULL,'Approved','[DEMO-SEED C052 AP-2] Department director approved the demonstration request.','2026-04-01 09:00:00','2026-04-02 10:00:00',NULL,NULL),
(30,89,17,19,3,NULL,'Pending','[DEMO-SEED C052 AP-3] Awaiting final manager approval.','2026-04-03 09:00:00',NULL,NULL,NULL),
(31,90,18,20,1,NULL,'Approved','[DEMO-SEED C053 AP-1] Budget owner approved the demonstration request.','2026-03-17 09:00:00','2026-03-18 10:00:00',NULL,NULL),
(32,90,18,19,2,NULL,'Approved','[DEMO-SEED C053 AP-2] Department director approved the demonstration request.','2026-03-19 09:00:00','2026-03-20 10:00:00',NULL,NULL),
(33,90,18,19,3,NULL,'Pending','[DEMO-SEED C053 AP-3] Awaiting final manager approval.','2026-03-21 09:00:00',NULL,NULL,NULL),
(34,91,19,20,1,NULL,'Approved','[DEMO-SEED C054 AP-1] Budget owner approved the demonstration request.','2026-03-04 09:00:00','2026-03-05 10:00:00',NULL,NULL),
(35,91,19,19,2,NULL,'Approved','[DEMO-SEED C054 AP-2] Department director approved the demonstration request.','2026-03-06 09:00:00','2026-03-07 10:00:00',NULL,NULL),
(36,91,19,19,3,NULL,'Pending','[DEMO-SEED C054 AP-3] Awaiting final manager approval.','2026-03-08 09:00:00',NULL,NULL,NULL),
(37,92,20,20,1,NULL,'Approved','[DEMO-SEED C055 AP-1] Budget owner approved the demonstration request.','2026-02-19 09:00:00','2026-02-20 10:00:00',NULL,NULL),
(38,92,20,19,2,NULL,'Approved','[DEMO-SEED C055 AP-2] Department director approved the demonstration request.','2026-02-21 09:00:00','2026-02-22 10:00:00',NULL,NULL),
(39,92,20,19,3,NULL,'Pending','[DEMO-SEED C055 AP-3] Awaiting final manager approval.','2026-02-23 09:00:00',NULL,NULL,NULL),
(40,93,21,20,1,NULL,'Approved','[DEMO-SEED C056 AP-1] Budget owner approved the demonstration request.','2026-02-06 09:00:00','2026-02-07 10:00:00',NULL,NULL),
(41,93,21,19,2,NULL,'Approved','[DEMO-SEED C056 AP-2] Department director approved the demonstration request.','2026-02-08 09:00:00','2026-02-09 10:00:00',NULL,NULL),
(42,93,21,19,3,NULL,'Pending','[DEMO-SEED C056 AP-3] Awaiting final manager approval.','2026-02-10 09:00:00',NULL,NULL,NULL),
(43,94,22,20,1,NULL,'Approved','[DEMO-SEED C057 AP-1] Preliminary manager approval recorded.','2026-01-24 09:00:00','2026-01-25 10:00:00',NULL,NULL),
(44,94,22,19,2,NULL,'Rejected','[DEMO-SEED C057 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-26 09:00:00','2026-01-27 10:00:00',NULL,NULL),
(45,95,23,20,1,NULL,'Approved','[DEMO-SEED C058 AP-1] Preliminary manager approval recorded.','2026-01-11 09:00:00','2026-01-12 10:00:00',NULL,NULL),
(46,95,23,19,2,NULL,'Rejected','[DEMO-SEED C058 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-13 09:00:00','2026-01-14 10:00:00',NULL,NULL),
(47,96,24,20,1,NULL,'Approved','[DEMO-SEED C059 AP-1] Preliminary manager approval recorded.','2025-12-29 09:00:00','2025-12-30 10:00:00',NULL,NULL),
(48,96,24,19,2,NULL,'Rejected','[DEMO-SEED C059 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-31 09:00:00','2026-01-01 10:00:00',NULL,NULL),
(49,97,25,20,1,NULL,'Approved','[DEMO-SEED C060 AP-1] Preliminary manager approval recorded.','2025-12-16 09:00:00','2025-12-17 10:00:00',NULL,NULL),
(50,97,25,19,2,NULL,'Rejected','[DEMO-SEED C060 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-18 09:00:00','2025-12-19 10:00:00',NULL,NULL),
(51,98,26,20,1,NULL,'Approved','[DEMO-SEED C061 AP-1] Preliminary manager approval recorded.','2025-12-03 09:00:00','2025-12-04 10:00:00',NULL,NULL),
(52,98,26,19,2,NULL,'Rejected','[DEMO-SEED C061 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-05 09:00:00','2025-12-06 10:00:00',NULL,NULL),
(53,99,27,20,1,NULL,'Approved','[DEMO-SEED C062 AP-1] Preliminary manager approval recorded.','2025-11-20 09:00:00','2025-11-21 10:00:00',NULL,NULL),
(54,99,27,19,2,NULL,'Rejected','[DEMO-SEED C062 AP-2] Final approval withheld pending the revision requested by Legal.','2025-11-22 09:00:00','2025-11-23 10:00:00',NULL,NULL),
(55,44,28,19,1,NULL,'Approved','[DEMO-SEED C007 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-21 11:00:00','2026-10-22 15:00:00',NULL,NULL),
(56,44,28,20,2,NULL,'Approved','[DEMO-SEED C007 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-23 11:00:00','2026-10-24 15:00:00',NULL,NULL),
(57,44,28,19,3,NULL,'Approved','[DEMO-SEED C007 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-25 11:00:00','2026-10-26 15:00:00',NULL,NULL),
(58,44,28,20,4,NULL,'Approved','[DEMO-SEED C007 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-27 11:00:00','2026-10-28 15:00:00',NULL,NULL),
(59,45,29,19,1,NULL,'Approved','[DEMO-SEED C008 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-16 11:00:00','2026-10-17 15:00:00',NULL,NULL),
(60,45,29,20,2,NULL,'Approved','[DEMO-SEED C008 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-18 11:00:00','2026-10-19 15:00:00',NULL,NULL),
(61,45,29,19,3,NULL,'Approved','[DEMO-SEED C008 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-20 11:00:00','2026-10-21 15:00:00',NULL,NULL),
(62,45,29,20,4,NULL,'Approved','[DEMO-SEED C008 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-22 11:00:00','2026-10-23 15:00:00',NULL,NULL),
(63,46,30,19,1,NULL,'Approved','[DEMO-SEED C009 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-11 11:00:00','2026-10-12 15:00:00',NULL,NULL),
(64,46,30,20,2,NULL,'Approved','[DEMO-SEED C009 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-13 11:00:00','2026-10-14 15:00:00',NULL,NULL),
(65,46,30,19,3,NULL,'Approved','[DEMO-SEED C009 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-15 11:00:00','2026-10-16 15:00:00',NULL,NULL),
(66,46,30,20,4,NULL,'Approved','[DEMO-SEED C009 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-17 11:00:00','2026-10-18 15:00:00',NULL,NULL),
(67,47,31,19,1,NULL,'Approved','[DEMO-SEED C010 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-06 11:00:00','2026-10-07 15:00:00',NULL,NULL),
(68,47,31,20,2,NULL,'Approved','[DEMO-SEED C010 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-08 11:00:00','2026-10-09 15:00:00',NULL,NULL),
(69,47,31,19,3,NULL,'Approved','[DEMO-SEED C010 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-10 11:00:00','2026-10-11 15:00:00',NULL,NULL),
(70,47,31,20,4,NULL,'Approved','[DEMO-SEED C010 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-12 11:00:00','2026-10-13 15:00:00',NULL,NULL),
(71,48,32,19,1,NULL,'Approved','[DEMO-SEED C011 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-09-26 11:00:00','2026-09-27 15:00:00',NULL,NULL),
(72,48,32,20,2,NULL,'Approved','[DEMO-SEED C011 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-09-28 11:00:00','2026-09-29 15:00:00',NULL,NULL),
(73,48,32,19,3,NULL,'Approved','[DEMO-SEED C011 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-09-30 11:00:00','2026-10-01 15:00:00',NULL,NULL),
(74,48,32,20,4,NULL,'Approved','[DEMO-SEED C011 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-02 11:00:00','2026-10-03 15:00:00',NULL,NULL),
(75,57,33,19,1,NULL,'Approved','[DEMO-SEED C020 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(76,57,33,20,2,NULL,'Approved','[DEMO-SEED C020 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(77,57,33,19,3,NULL,'Approved','[DEMO-SEED C020 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(78,57,33,20,4,NULL,'Approved','[DEMO-SEED C020 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-09 11:00:00','2026-10-10 15:00:00',NULL,NULL),
(79,58,34,19,1,NULL,'Approved','[DEMO-SEED C021 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-01 11:00:00','2026-10-02 15:00:00',NULL,NULL),
(80,58,34,20,2,NULL,'Approved','[DEMO-SEED C021 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(81,58,34,19,3,NULL,'Approved','[DEMO-SEED C021 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(82,58,34,20,4,NULL,'Approved','[DEMO-SEED C021 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(83,38,35,19,1,NULL,'Approved','[DEMO-SEED C001 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-12-01 11:00:00','2026-12-02 15:00:00',NULL,NULL),
(84,38,35,20,2,NULL,'Approved','[DEMO-SEED C001 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-12-03 11:00:00','2026-12-04 15:00:00',NULL,NULL),
(85,38,35,19,3,NULL,'Approved','[DEMO-SEED C001 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-12-05 11:00:00','2026-12-06 15:00:00',NULL,NULL),
(86,38,35,20,4,NULL,'Approved','[DEMO-SEED C001 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-07 11:00:00','2026-12-08 15:00:00',NULL,NULL),
(87,39,36,19,1,NULL,'Approved','[DEMO-SEED C002 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-26 11:00:00','2026-11-27 15:00:00',NULL,NULL),
(88,39,36,20,2,NULL,'Approved','[DEMO-SEED C002 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-28 11:00:00','2026-11-29 15:00:00',NULL,NULL),
(89,39,36,19,3,NULL,'Approved','[DEMO-SEED C002 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-30 11:00:00','2026-12-01 15:00:00',NULL,NULL),
(90,39,36,20,4,NULL,'Approved','[DEMO-SEED C002 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-02 11:00:00','2026-12-03 15:00:00',NULL,NULL),
(91,40,37,19,1,NULL,'Approved','[DEMO-SEED C003 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-21 11:00:00','2026-11-22 15:00:00',NULL,NULL),
(92,40,37,20,2,NULL,'Approved','[DEMO-SEED C003 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-23 11:00:00','2026-11-24 15:00:00',NULL,NULL),
(93,40,37,19,3,NULL,'Approved','[DEMO-SEED C003 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-25 11:00:00','2026-11-26 15:00:00',NULL,NULL),
(94,40,37,20,4,NULL,'Approved','[DEMO-SEED C003 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-27 11:00:00','2026-11-28 15:00:00',NULL,NULL),
(95,41,38,19,1,NULL,'Approved','[DEMO-SEED C004 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-16 11:00:00','2026-11-17 15:00:00',NULL,NULL),
(96,41,38,20,2,NULL,'Approved','[DEMO-SEED C004 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-18 11:00:00','2026-11-19 15:00:00',NULL,NULL),
(97,41,38,19,3,NULL,'Approved','[DEMO-SEED C004 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-20 11:00:00','2026-11-21 15:00:00',NULL,NULL),
(98,41,38,20,4,NULL,'Approved','[DEMO-SEED C004 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-22 11:00:00','2026-11-23 15:00:00',NULL,NULL),
(99,42,39,19,1,NULL,'Approved','[DEMO-SEED C005 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-11 11:00:00','2026-11-12 15:00:00',NULL,NULL),
(100,42,39,20,2,NULL,'Approved','[DEMO-SEED C005 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-13 11:00:00','2026-11-14 15:00:00',NULL,NULL),
(101,42,39,19,3,NULL,'Approved','[DEMO-SEED C005 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-15 11:00:00','2026-11-16 15:00:00',NULL,NULL),
(102,42,39,20,4,NULL,'Approved','[DEMO-SEED C005 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-17 11:00:00','2026-11-18 15:00:00',NULL,NULL),
(103,43,40,19,1,NULL,'Approved','[DEMO-SEED C006 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-01 11:00:00','2026-11-02 15:00:00',NULL,NULL),
(104,43,40,20,2,NULL,'Approved','[DEMO-SEED C006 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-03 11:00:00','2026-11-04 15:00:00',NULL,NULL),
(105,43,40,19,3,NULL,'Approved','[DEMO-SEED C006 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-05 11:00:00','2026-11-06 15:00:00',NULL,NULL),
(106,43,40,20,4,NULL,'Approved','[DEMO-SEED C006 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-07 11:00:00','2026-11-08 15:00:00',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=391 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(258,34,'PROPOSAL_DECISION','ContractProposal',11,'{\"seed_key\":\"AUD-P-9\",\"proposalCode\":\"CP-2026-011\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-09-15 13:20:00'),
(259,19,'PROPOSAL_DECISION','ContractProposal',10,'{\"seed_key\":\"AUD-P-8\",\"proposalCode\":\"CP-2026-010\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-09-21 12:20:00'),
(260,24,'SUBMIT_REVIEW','Contract',47,'{\"seed_key\":\"AUD-C-9\",\"contractCode\":\"VM-2026-026\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-09-27 11:15:00'),
(261,23,'CREATE','Contract',46,'{\"seed_key\":\"AUD-C-8\",\"contractCode\":\"VM-2026-025\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-01 10:15:00'),
(262,40,'PROPOSAL_DECISION','ContractProposal',9,'{\"seed_key\":\"AUD-P-7\",\"proposalCode\":\"CP-2026-009\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-01 11:20:00'),
(263,19,'PROPOSAL_DECISION','ContractProposal',8,'{\"seed_key\":\"AUD-P-6\",\"proposalCode\":\"CP-2026-008\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-07 10:20:00'),
(264,28,'SUBMIT_REVIEW','Contract',45,'{\"seed_key\":\"AUD-C-7\",\"contractCode\":\"VM-2026-024\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-09 09:15:00'),
(265,27,'CREATE','Contract',44,'{\"seed_key\":\"AUD-C-6\",\"contractCode\":\"VM-2026-023\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-13 15:15:00'),
(266,38,'PROPOSAL_DECISION','ContractProposal',7,'{\"seed_key\":\"AUD-P-5\",\"proposalCode\":\"CP-2026-007\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-13 15:20:00'),
(267,20,'APPROVAL_APPROVED','Contract',45,'{\"seed_key\":\"AUD-W-7\",\"contractCode\":\"VM-2026-024\",\"demo\":true}','127.0.0.1','2026-10-16 12:25:00'),
(268,19,'PROPOSAL_DECISION','ContractProposal',6,'{\"seed_key\":\"AUD-P-4\",\"proposalCode\":\"CP-2026-006\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-19 14:20:00'),
(269,21,'REVIEW_APPROVED','Contract',44,'{\"seed_key\":\"AUD-W-6\",\"contractCode\":\"VM-2026-023\",\"demo\":true}','127.0.0.1','2026-10-20 11:25:00'),
(270,24,'SUBMIT_REVIEW','Contract',43,'{\"seed_key\":\"AUD-C-5\",\"contractCode\":\"VM-2026-022\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-10-23 14:15:00'),
(271,36,'PROPOSAL_DECISION','ContractProposal',5,'{\"seed_key\":\"AUD-P-3\",\"proposalCode\":\"CP-2026-005\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-29 13:20:00'),
(272,20,'APPROVAL_APPROVED','Contract',43,'{\"seed_key\":\"AUD-W-5\",\"contractCode\":\"VM-2026-022\",\"demo\":true}','127.0.0.1','2026-10-30 16:25:00'),
(273,19,'APPROVE_COUNTERPARTY','Counterparty',14,'{\"seed_key\":\"AUD-CP-0\",\"code\":\"VNM-DM-001\",\"name\":\"Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-01 10:30:00'),
(274,23,'CREATE','Contract',42,'{\"seed_key\":\"AUD-C-4\",\"contractCode\":\"VM-2026-021\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-01 13:15:00'),
(275,19,'PROPOSAL_DECISION','ContractProposal',4,'{\"seed_key\":\"AUD-P-2\",\"proposalCode\":\"CP-2026-004\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-04 12:20:00'),
(276,19,'APPROVE_COUNTERPARTY','Counterparty',15,'{\"seed_key\":\"AUD-CP-1\",\"code\":\"VNM-DM-002\",\"name\":\"Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-05 10:30:00'),
(277,19,'APPROVE_COUNTERPARTY','Counterparty',16,'{\"seed_key\":\"AUD-CP-2\",\"code\":\"VNM-DM-003\",\"name\":\"Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)\",\"demo\":true}','127.0.0.1','2026-11-09 10:30:00'),
(278,26,'SUBMIT_REVIEW','Contract',41,'{\"seed_key\":\"AUD-C-3\",\"contractCode\":\"VM-2026-020\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-09 12:15:00'),
(279,34,'PROPOSAL_DECISION','ContractProposal',3,'{\"seed_key\":\"AUD-P-1\",\"proposalCode\":\"CP-2026-003\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-10 11:20:00'),
(280,23,'UPLOAD_VERSION','Document',35,'{\"seed_key\":\"AUD-D-0\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-11 14:10:00'),
(281,19,'APPROVE_COUNTERPARTY','Counterparty',17,'{\"seed_key\":\"AUD-CP-3\",\"code\":\"VNM-DM-004\",\"name\":\"Bao bì Sinh học Xanh Việt (Demo)\",\"demo\":true}','127.0.0.1','2026-11-13 10:30:00'),
(282,25,'CREATE','Contract',40,'{\"seed_key\":\"AUD-C-2\",\"contractCode\":\"VM-2026-019\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-13 11:15:00'),
(283,23,'UPLOAD_VERSION','Document',36,'{\"seed_key\":\"AUD-D-1\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-13 14:10:00'),
(284,21,'REVIEW_APPROVED','Contract',42,'{\"seed_key\":\"AUD-W-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-13 15:25:00'),
(285,23,'UPLOAD_VERSION','Document',37,'{\"seed_key\":\"AUD-D-2\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-15 14:10:00'),
(286,19,'PROPOSAL_DECISION','ContractProposal',2,'{\"seed_key\":\"AUD-P-0\",\"proposalCode\":\"CP-2026-002\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-16 10:20:00'),
(287,24,'SUBMIT_REVIEW','Contract',39,'{\"seed_key\":\"AUD-C-1\",\"contractCode\":\"VM-2026-018\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-17 10:15:00'),
(288,19,'APPROVE_COUNTERPARTY','Counterparty',18,'{\"seed_key\":\"AUD-CP-4\",\"code\":\"VNM-DM-005\",\"name\":\"Công ty TNHH Bao bì Giấy Tân Tiến (Demo)\",\"demo\":true}','127.0.0.1','2026-11-17 10:30:00'),
(289,24,'UPLOAD_VERSION','Document',38,'{\"seed_key\":\"AUD-D-3\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-17 14:10:00'),
(290,20,'APPROVAL_APPROVED','Contract',41,'{\"seed_key\":\"AUD-W-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-17 14:25:00'),
(291,24,'UPLOAD_VERSION','Document',39,'{\"seed_key\":\"AUD-D-4\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-19 14:10:00'),
(292,19,'SET_ACTIVE','Contract',42,'{\"seed_key\":\"AUD-A-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-20 09:45:00'),
(293,23,'CREATE','Contract',38,'{\"seed_key\":\"AUD-C-0\",\"contractCode\":\"VM-2026-017\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-21 09:15:00'),
(294,19,'APPROVE_COUNTERPARTY','Counterparty',19,'{\"seed_key\":\"AUD-CP-5\",\"code\":\"VNM-DM-006\",\"name\":\"Nhựa Kỹ thuật Sài Gòn Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 10:30:00'),
(295,21,'REVIEW_APPROVED','Contract',40,'{\"seed_key\":\"AUD-W-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-21 13:25:00'),
(296,24,'UPLOAD_VERSION','Document',40,'{\"seed_key\":\"AUD-D-5\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Appendix A – Commercial Terms\",\"demo\":true}','127.0.0.1','2026-11-21 14:10:00'),
(297,25,'UPLOAD_VERSION','Document',41,'{\"seed_key\":\"AUD-D-6\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-23 14:10:00'),
(298,19,'SET_ACTIVE','Contract',41,'{\"seed_key\":\"AUD-A-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-25 09:45:00'),
(299,20,'APPROVAL_APPROVED','Contract',39,'{\"seed_key\":\"AUD-W-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-11-25 12:25:00'),
(300,25,'UPLOAD_VERSION','Document',42,'{\"seed_key\":\"AUD-D-7\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Appendix A – Commercial Terms\",\"demo\":true}','127.0.0.1','2026-11-25 14:10:00'),
(301,21,'REVIEW_APPROVED','Contract',38,'{\"seed_key\":\"AUD-W-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-11-29 11:25:00'),
(302,19,'SET_ACTIVE','Contract',40,'{\"seed_key\":\"AUD-A-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-30 09:45:00'),
(303,19,'EXPIRY_ALERT','Contract',112,'{\"seed_key\":\"AUD-X-4\",\"contractCode\":\"VM-2026-091\",\"endDate\":\"2026-12-26\",\"demo\":true}','127.0.0.1','2026-12-05 08:05:00'),
(304,19,'SET_ACTIVE','Contract',39,'{\"seed_key\":\"AUD-A-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-12-05 09:45:00'),
(305,19,'EXPIRY_ALERT','Contract',109,'{\"seed_key\":\"AUD-X-3\",\"contractCode\":\"VM-2026-088\",\"endDate\":\"2026-12-23\",\"demo\":true}','127.0.0.1','2026-12-06 08:05:00'),
(306,19,'EXPIRY_ALERT','Contract',106,'{\"seed_key\":\"AUD-X-2\",\"contractCode\":\"VM-2026-085\",\"endDate\":\"2026-12-20\",\"demo\":true}','127.0.0.1','2026-12-07 08:05:00'),
(307,19,'EXPIRY_ALERT','Contract',54,'{\"seed_key\":\"AUD-X-1\",\"contractCode\":\"VM-2026-033\",\"endDate\":\"2026-12-25\",\"demo\":true}','127.0.0.1','2026-12-08 08:05:00'),
(308,19,'EXPIRY_ALERT','Contract',51,'{\"seed_key\":\"AUD-X-0\",\"contractCode\":\"VM-2026-030\",\"endDate\":\"2026-12-22\",\"demo\":true}','127.0.0.1','2026-12-09 08:05:00'),
(309,19,'SET_ACTIVE','Contract',38,'{\"seed_key\":\"AUD-A-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-12-10 09:45:00'),
(310,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',1,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-17 09:15:00'),
(311,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',1,'{\"requestCode\":\"DSR-2026-00001\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-18 10:20:00'),
(312,33,'SIGNING_SIMULATED','DigitalSigningRequest',1,'{\"requestCode\":\"DSR-2026-00001\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Phạm Đức Long\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"recordId\":1,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 14:30:00'),
(313,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',2,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-08 09:15:00'),
(314,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',2,'{\"requestCode\":\"DSR-2026-00002\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-11-09 10:20:00'),
(315,19,'SIGNING_SIMULATED','DigitalSigningRequest',2,'{\"requestCode\":\"DSR-2026-00002\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"recordId\":2,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-12 14:30:00'),
(316,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',3,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-30 09:15:00'),
(317,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',3,'{\"requestCode\":\"DSR-2026-00003\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-31 10:20:00'),
(318,20,'SIGNING_SIMULATED','DigitalSigningRequest',3,'{\"requestCode\":\"DSR-2026-00003\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91\",\"recordId\":3,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-03 14:30:00'),
(319,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',4,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-21 09:15:00'),
(320,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',4,'{\"requestCode\":\"DSR-2026-00004\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"demo\":true}','127.0.0.1','2026-10-22 10:20:00'),
(321,34,'SIGNING_SIMULATED','DigitalSigningRequest',4,'{\"requestCode\":\"DSR-2026-00004\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"recordId\":4,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-25 14:30:00'),
(322,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',5,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-12 09:15:00'),
(323,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',5,'{\"requestCode\":\"DSR-2026-00005\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-10-13 10:20:00'),
(324,19,'SIGNING_SIMULATED','DigitalSigningRequest',5,'{\"requestCode\":\"DSR-2026-00005\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"recordId\":5,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-16 14:30:00'),
(325,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',6,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-03 09:15:00'),
(326,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',6,'{\"requestCode\":\"DSR-2026-00006\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-04 10:20:00'),
(327,20,'SIGNING_SIMULATED','DigitalSigningRequest',6,'{\"requestCode\":\"DSR-2026-00006\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548\",\"recordId\":6,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-07 14:30:00'),
(328,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',7,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-24 09:15:00'),
(329,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',7,'{\"requestCode\":\"DSR-2026-00007\",\"signer\":\"Trần Văn Sơn\",\"demo\":true}','127.0.0.1','2026-09-25 10:20:00'),
(330,35,'SIGNING_SIMULATED','DigitalSigningRequest',7,'{\"requestCode\":\"DSR-2026-00007\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Văn Sơn\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"recordId\":7,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-28 14:30:00'),
(331,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',8,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-15 09:15:00'),
(332,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',8,'{\"requestCode\":\"DSR-2026-00008\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-09-16 10:20:00'),
(333,19,'SIGNING_SIMULATED','DigitalSigningRequest',8,'{\"requestCode\":\"DSR-2026-00008\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"recordId\":8,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-19 14:30:00'),
(334,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',9,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-06 09:15:00'),
(335,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',9,'{\"requestCode\":\"DSR-2026-00009\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-09-07 10:20:00'),
(336,20,'SIGNING_SIMULATED','DigitalSigningRequest',9,'{\"requestCode\":\"DSR-2026-00009\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e\",\"recordId\":9,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-10 14:30:00'),
(337,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',10,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-28 09:15:00'),
(338,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',10,'{\"requestCode\":\"DSR-2026-00010\",\"signer\":\"Lê Thị Mai Anh\",\"demo\":true}','127.0.0.1','2026-08-29 10:20:00'),
(339,36,'SIGNING_SIMULATED','DigitalSigningRequest',10,'{\"requestCode\":\"DSR-2026-00010\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Lê Thị Mai Anh\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"recordId\":10,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-01 14:30:00'),
(340,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',11,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-19 09:15:00'),
(341,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',11,'{\"requestCode\":\"DSR-2026-00011\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-08-20 10:20:00'),
(342,19,'SIGNING_SIMULATED','DigitalSigningRequest',11,'{\"requestCode\":\"DSR-2026-00011\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"recordId\":11,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-23 14:30:00'),
(343,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',12,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-10 09:15:00'),
(344,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',12,'{\"requestCode\":\"DSR-2026-00012\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-08-11 10:20:00'),
(345,20,'SIGNING_SIMULATED','DigitalSigningRequest',12,'{\"requestCode\":\"DSR-2026-00012\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8\",\"recordId\":12,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-14 14:30:00'),
(346,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',13,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-01 09:15:00'),
(347,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',13,'{\"requestCode\":\"DSR-2026-00013\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-08-02 10:20:00'),
(348,37,'SIGNING_SIMULATED','DigitalSigningRequest',13,'{\"requestCode\":\"DSR-2026-00013\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Hoàng Minh Quân\",\"documentHash\":\"c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a\",\"recordId\":13,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-05 14:30:00'),
(349,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',14,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-23 09:15:00'),
(350,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',14,'{\"requestCode\":\"DSR-2026-00014\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-24 10:20:00'),
(351,19,'SIGNING_SIMULATED','DigitalSigningRequest',14,'{\"requestCode\":\"DSR-2026-00014\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a\",\"recordId\":14,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-27 14:30:00'),
(352,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',15,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-14 09:15:00'),
(353,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',15,'{\"requestCode\":\"DSR-2026-00015\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-07-15 10:20:00'),
(354,38,'SIGNING_SIMULATED','DigitalSigningRequest',15,'{\"requestCode\":\"DSR-2026-00015\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Vũ Thị Thanh Nga\",\"documentHash\":\"32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf\",\"recordId\":15,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-18 14:30:00'),
(355,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',16,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-05 09:15:00'),
(356,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',16,'{\"requestCode\":\"DSR-2026-00016\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-06 10:20:00'),
(357,19,'SIGNING_SIMULATED','DigitalSigningRequest',16,'{\"requestCode\":\"DSR-2026-00016\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf\",\"recordId\":16,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-09 14:30:00'),
(358,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',17,'{\"contractCode\":\"VM-2026-034\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"fff68d29495bd1e0ec4b6fddd338a90b979fb4966d38e37708676a5c044e8161\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-26 09:15:00'),
(359,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',17,'{\"requestCode\":\"DSR-2026-00017\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-06-27 10:20:00'),
(360,39,'SIGNING_SIMULATED','DigitalSigningRequest',17,'{\"requestCode\":\"DSR-2026-00017\",\"contractCode\":\"VM-2026-034\",\"signer\":\"Đinh Công Thành\",\"documentHash\":\"fff68d29495bd1e0ec4b6fddd338a90b979fb4966d38e37708676a5c044e8161\",\"recordId\":17,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-30 14:30:00'),
(361,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',18,'{\"contractCode\":\"VM-2026-035\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"d6b7e84a7382794a5b7c6b202bccc092b33535882202491614feca00f1377e93\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-17 09:15:00'),
(362,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',18,'{\"requestCode\":\"DSR-2026-00018\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-06-18 10:20:00'),
(363,40,'SIGNING_SIMULATED','DigitalSigningRequest',18,'{\"requestCode\":\"DSR-2026-00018\",\"contractCode\":\"VM-2026-035\",\"signer\":\"Ngô Thị Bích Ngọc\",\"documentHash\":\"d6b7e84a7382794a5b7c6b202bccc092b33535882202491614feca00f1377e93\",\"recordId\":18,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-21 14:30:00'),
(364,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',19,'{\"contractCode\":\"VM-2026-036\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"a4e11f1b083cc24d6d4b8dde588747daa76b56086c417bfab1f595c39b51a459\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(365,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',20,'{\"contractCode\":\"VM-2026-037\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"eefd00803d19824f92deb575db9726138ea958b495d33f05b419fd0a50ef217e\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(366,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',21,'{\"contractCode\":\"VM-2026-038\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"d132506c8d906b6907eabc1ffdb3daee18ab49136f8bbd038aa91278b233acf9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-09 09:15:00'),
(367,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',22,'{\"contractCode\":\"VM-2026-039\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"f65be9297c30551e214c53f96f6258ec0894931255d93ba2e2fa32a0e0af8007\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-08 09:15:00'),
(368,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',23,'{\"contractCode\":\"VM-2026-040\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"05964ee6dc520d336d3473a4333a0a7da92204b796602b89b90197f0b5f22daf\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(369,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',23,'{\"requestCode\":\"DSR-2026-00023\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(370,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',24,'{\"contractCode\":\"VM-2026-041\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"5862e6655f9f5ba09824fdd58015eab90d9acc63cfb9d7191e90a9e1c1175303\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-05 09:15:00'),
(371,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',24,'{\"requestCode\":\"DSR-2026-00024\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-12-06 10:20:00'),
(372,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',25,'{\"contractCode\":\"VM-2026-042\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"7d89fdc6e7e345d047c02670c177e2c388b5be890821d0e74d07915313e68cd1\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(373,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',25,'{\"requestCode\":\"DSR-2026-00025\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-12-08 10:20:00'),
(374,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',26,'{\"contractCode\":\"VM-2026-043\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"72142d9b13f5bb11f87a549c346e0d0fed73ef7ec2e8421001ff472ab9198e3d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(375,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',26,'{\"requestCode\":\"DSR-2026-00026\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(376,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',27,'{\"contractCode\":\"VM-2026-044\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"954c03f0a481c0e9e270acffd2ecb4fa0f0b85ffeac1c5b57d22b8f9c62a3a4d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-14 09:15:00'),
(377,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',27,'{\"requestCode\":\"DSR-2026-00027\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-15 10:20:00'),
(378,33,'SIGNING_REJECTED','DigitalSigningRequest',27,'{\"requestCode\":\"DSR-2026-00027\",\"note\":\"Demo: the counterparty declined the simulated signing request.\",\"demo\":true}','127.0.0.1','2026-11-19 11:00:00'),
(379,19,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',28,'{\"contractCode\":\"VM-2026-045\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0009\",\"documentHash\":\"da56519291162f9089ff0e680263c9f2301da03f3e502f517746161c585815cc\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-31 09:15:00'),
(380,19,'SIGNING_REQUEST_SENT','DigitalSigningRequest',28,'{\"requestCode\":\"DSR-2026-00028\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-11-01 10:20:00'),
(381,37,'SIGNING_FAILED','DigitalSigningRequest',28,'{\"requestCode\":\"DSR-2026-00028\",\"error\":\"This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.\",\"demo\":true}','127.0.0.1','2026-11-06 12:00:00'),
(382,19,'SIGNING_COMPLETED','Contract',49,'{\"seed_key\":\"AUD-SIGN-C012\",\"demo\":true,\"contractCode\":\"VM-2026-028\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-11-03 14:30:00'),
(383,19,'SIGNING_COMPLETED','Contract',50,'{\"seed_key\":\"AUD-SIGN-C013\",\"demo\":true,\"contractCode\":\"VM-2026-029\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-10-07 14:30:00'),
(384,19,'SIGNING_COMPLETED','Contract',51,'{\"seed_key\":\"AUD-SIGN-C014\",\"demo\":true,\"contractCode\":\"VM-2026-030\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-09-10 14:30:00'),
(385,19,'SIGNING_COMPLETED','Contract',52,'{\"seed_key\":\"AUD-SIGN-C015\",\"demo\":true,\"contractCode\":\"VM-2026-031\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-08-14 14:30:00'),
(386,19,'SIGNING_COMPLETED','Contract',53,'{\"seed_key\":\"AUD-SIGN-C016\",\"demo\":true,\"contractCode\":\"VM-2026-032\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-27 14:30:00'),
(387,19,'SIGNING_COMPLETED','Contract',54,'{\"seed_key\":\"AUD-SIGN-C017\",\"demo\":true,\"contractCode\":\"VM-2026-033\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-09 14:30:00'),
(388,19,'SIGNING_COMPLETED','Contract',55,'{\"seed_key\":\"AUD-SIGN-C018\",\"demo\":true,\"contractCode\":\"VM-2026-034\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-30 14:30:00'),
(389,19,'SIGNING_COMPLETED','Contract',56,'{\"seed_key\":\"AUD-SIGN-C019\",\"demo\":true,\"contractCode\":\"VM-2026-035\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-21 14:30:00'),
(390,19,'DEMO_SEED_COMPLETED','DemoSeed',NULL,'{\"demo\":true,\"seed_version\":1,\"anchor\":\"2026-12-11\",\"core\":{\"documents\":161,\"versions\":164,\"reviews\":30,\"approvals\":91,\"history\":292,\"notifications\":77,\"audit\":52,\"backfilled_files\":16},\"signing\":{\"requests\":28,\"signed\":18,\"records\":18,\"rejected\":1,\"failed\":1,\"pending\":4,\"awaiting\":4,\"skipped\":0,\"errors\":[],\"finalised_contracts\":8},\"note\":\"All seeded records are fictional demonstration data.\"}','127.0.0.1','2026-12-11 21:21:08');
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
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(14,33,14,'Phạm Đức Long','Giám đốc Điều hành','0901000001',1),
(15,34,15,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','0901000002',1),
(16,35,16,'Trần Văn Sơn','Giám đốc Tài chính','0901000003',1),
(17,36,17,'Lê Thị Mai Anh','Quản lý Hợp đồng','0901000004',1),
(18,37,18,'Hoàng Minh Quân','Giám đốc Vận hành','0901000005',1),
(19,38,19,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','0901000006',1),
(20,39,20,'Đinh Công Thành','Giám đốc Kỹ thuật','0901000007',1),
(21,40,21,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','0901000008',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(38,'VM-2026-017','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED C001] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-12-10','2028-12-09','2028-11-09',1,'Active','2026-11-20 00:00:00','2026-12-07 14:05:00'),
(39,'VM-2026-018','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED C002] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-12-05','2029-12-04','2029-11-04',1,'Active','2026-11-15 00:00:00','2026-12-02 14:05:00'),
(40,'VM-2026-019','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED C003] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-11-30','2028-11-29','2028-10-30',1,'Active','2026-11-10 00:00:00','2026-11-27 14:05:00'),
(41,'VM-2026-020','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED C004] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-11-25','2029-11-24','2029-10-25',1,'Active','2026-11-05 00:00:00','2026-11-22 14:05:00'),
(42,'VM-2026-021','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED C005] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',23500000000.00,'VND','2026-11-20','2028-11-19','2028-10-20',1,'Active','2026-10-31 00:00:00','2026-11-17 14:05:00'),
(43,'VM-2026-022','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED C006] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',48000000000.00,'VND','2026-11-10','2029-11-09','2029-10-10',1,'Active','2026-10-21 00:00:00','2026-11-07 14:05:00'),
(44,'VM-2026-023','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED C007] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',92000000000.00,'VND','2026-10-30','2028-10-29','2028-09-29',0,'Approved','2026-10-10 00:00:00','2026-10-24 13:52:00'),
(45,'VM-2026-024','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED C008] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-10-25','2029-10-24','2029-09-24',0,'Approved','2026-10-05 00:00:00','2026-10-19 13:52:00'),
(46,'VM-2026-025','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED C009] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-10-20','2028-10-19','2028-09-19',0,'Approved','2026-09-30 00:00:00','2026-10-14 13:52:00'),
(47,'VM-2026-026','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED C010] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-10-15','2029-10-14','2029-09-14',0,'Approved','2026-09-25 00:00:00','2026-10-09 13:52:00'),
(48,'VM-2026-027','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED C011] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-10-05','2028-10-04','2028-09-04',0,'Approved','2026-09-15 00:00:00','2026-09-29 13:52:00'),
(49,'VM-2026-028','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,14,'DM-PRC-02','[DEMO-SEED C012] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-07-10','2027-05-20','2027-04-20',1,'Signed','2026-06-15 09:05:00','2026-11-03 14:30:00'),
(50,'VM-2026-029','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,15,'DM-CON-01','[DEMO-SEED C013] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-07-01','2027-06-29','2027-05-30',1,'Signed','2026-06-06 09:05:00','2026-10-07 14:30:00'),
(51,'VM-2026-030','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,16,'DM-CON-02','[DEMO-SEED C014] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',68000000000.00,'VND','2026-06-22','2026-12-22','2026-11-22',1,'Signed','2026-05-28 09:05:00','2026-09-10 14:30:00'),
(52,'VM-2026-031','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,17,'DM-PRC-01','[DEMO-SEED C015] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',95000000000.00,'VND','2026-06-13','2027-09-17','2027-08-18',1,'Signed','2026-05-19 09:05:00','2026-08-14 14:30:00'),
(53,'VM-2026-032','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,18,'DM-PRC-02','[DEMO-SEED C016] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',138000000000.00,'VND','2026-06-04','2027-10-27','2027-09-27',1,'Signed','2026-05-10 09:05:00','2026-07-27 14:30:00'),
(54,'VM-2026-033','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,19,'DM-CON-01','[DEMO-SEED C017] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',18000000000.00,'VND','2026-05-26','2026-12-25','2026-11-25',1,'Signed','2026-05-01 09:05:00','2026-07-09 14:30:00'),
(55,'VM-2026-034','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,20,'DM-LOG-02','[DEMO-SEED C018] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-05-17','2028-01-15','2027-12-16',1,'Signed','2026-04-22 09:05:00','2026-06-30 14:30:00'),
(56,'VM-2026-035','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,21,'DM-LOG-01','[DEMO-SEED C019] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-05-08','2028-02-24','2028-01-25',1,'Signed','2026-04-13 09:05:00','2026-06-21 14:30:00'),
(57,'VM-2026-036','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED C020] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-10-07','2027-09-27','2027-08-28',0,'Approved','2026-09-22 10:20:00','2026-10-06 13:52:00'),
(58,'VM-2026-037','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED C021] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-10-05','2027-10-04','2027-09-04',0,'Approved','2026-09-20 10:20:00','2026-10-04 13:52:00'),
(59,'VM-2026-038','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED C022] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-10-03','2027-10-11','2027-09-11',0,'Approved','2026-09-18 10:20:00','2026-10-02 13:52:00'),
(60,'VM-2026-039','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED C023] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-10-01','2027-10-18','2027-09-18',0,'Approved','2026-09-16 10:20:00','2026-09-30 13:52:00'),
(61,'VM-2026-040','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED C024] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-29','2027-10-25','2027-09-25',1,'Active','2026-09-14 10:20:00','2026-10-01 14:05:00'),
(62,'VM-2026-041','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED C025] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-27','2027-11-01','2027-10-02',1,'Active','2026-09-12 10:20:00','2026-09-29 14:05:00'),
(63,'VM-2026-042','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED C026] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-09-25','2027-11-08','2027-10-09',1,'Active','2026-09-10 10:20:00','2026-09-27 14:05:00'),
(64,'VM-2026-043','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED C027] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-09-23','2027-11-15','2027-10-16',1,'Active','2026-09-08 10:20:00','2026-09-25 14:05:00'),
(65,'VM-2026-044','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED C028] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-21','2027-11-22','2027-10-23',0,'Approved','2026-09-06 10:20:00','2026-09-20 13:52:00'),
(66,'VM-2026-045','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,18,'DM-PRC-02','[DEMO-SEED C029] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-19','2027-11-29','2027-10-30',1,'Active','2026-09-04 10:20:00','2026-09-21 14:05:00'),
(67,'VM-2026-046','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED C030] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-10','2028-01-10','2027-12-11',0,'Draft','2025-11-06 11:30:00','2025-11-11 10:13:00'),
(68,'VM-2026-047','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,27,'DM-CON-02','[DEMO-SEED C031] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-11','2028-01-11','2027-12-12',0,'Draft','2025-10-24 12:37:00','2025-10-29 10:13:00'),
(69,'VM-2026-048','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,5,34,'DM-MKT-01','[DEMO-SEED C032] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-12','2028-01-12','2027-12-13',0,'Draft','2025-10-11 13:44:00','2025-10-16 10:13:00'),
(70,'VM-2026-049','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,6,41,'DM-QA-01','[DEMO-SEED C033] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-13','2028-01-13','2027-12-14',0,'Draft','2026-11-22 14:51:00','2026-11-27 10:13:00'),
(71,'VM-2026-050','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,14,'DM-CON-01','[DEMO-SEED C034] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',950000.00,'USD','2027-01-14','2028-01-14','2027-12-15',0,'Draft','2026-11-09 15:58:00','2026-11-14 10:13:00'),
(72,'VM-2026-051','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED C035] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-15','2028-01-15','2027-12-16',0,'Draft','2026-10-27 16:05:00','2026-11-01 10:13:00'),
(73,'VM-2026-052','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,28,'DM-PRC-01','[DEMO-SEED C036] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2027-01-16','2028-01-16','2027-12-17',0,'Draft','2026-10-14 08:12:00','2026-10-19 10:13:00'),
(74,'VM-2026-053','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,5,35,'DM-MKT-01','[DEMO-SEED C037] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2027-01-17','2028-01-17','2027-12-18',0,'Draft','2026-10-01 09:19:00','2026-10-06 10:13:00'),
(75,'VM-2026-054','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,6,42,'DM-QA-01','[DEMO-SEED C038] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-31','2027-12-31','2027-12-01',0,'PendingReview','2026-09-18 10:26:00','2026-09-26 11:26:00'),
(76,'VM-2026-055','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,15,'DM-CON-02','[DEMO-SEED C039] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-01','2028-12-31','2028-12-01',0,'PendingReview','2026-09-05 11:33:00','2026-09-13 11:26:00'),
(77,'VM-2026-056','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,22,'DM-LOG-01','[DEMO-SEED C040] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-02','2028-01-02','2027-12-03',0,'PendingReview','2026-08-23 12:40:00','2026-08-31 11:26:00'),
(78,'VM-2026-057','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,29,'DM-PRC-02','[DEMO-SEED C041] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-03','2029-01-02','2028-12-03',0,'PendingReview','2026-08-10 13:47:00','2026-08-18 11:26:00'),
(79,'VM-2026-058','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,5,36,'DM-MKT-01','[DEMO-SEED C042] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-04','2028-01-04','2027-12-05',0,'PendingReview','2026-07-28 14:54:00','2026-08-05 11:26:00'),
(80,'VM-2026-059','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,4,43,'DM-FIN-01','[DEMO-SEED C043] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2027-01-05','2029-01-04','2028-12-05',0,'PendingReview','2026-07-15 15:01:00','2026-07-23 11:26:00'),
(81,'VM-2026-060','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,16,'DM-PRC-01','[DEMO-SEED C044] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-06','2028-01-06','2027-12-07',0,'PendingReview','2026-07-02 16:08:00','2026-07-10 11:26:00'),
(82,'VM-2026-061','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,23,'DM-LOG-02','[DEMO-SEED C045] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-23','2028-12-22','2028-11-22',0,'PendingReview','2026-06-19 08:15:00','2026-06-27 11:26:00'),
(83,'VM-2026-062','Factory Automation Integration Agreement (Hợp đồng Tích hợp Tự động hóa Nhà máy)',3,7,30,'DM-IT-01','[DEMO-SEED C046] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-24','2027-12-24','2027-11-24',0,'PendingReview','2026-06-06 09:22:00','2026-06-14 11:26:00'),
(84,'VM-2026-063','Dry Goods Storage Agreement (Hợp đồng Lưu kho Hàng khô)',3,3,37,'DM-LOG-02','[DEMO-SEED C047] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingReview','2026-05-24 10:29:00','2026-06-01 11:26:00'),
(85,'VM-2026-064','Corporate Administrative Services Agreement (Hợp đồng Dịch vụ Hành chính Doanh nghiệp)',3,4,44,'DM-FIN-01','[DEMO-SEED C048] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-24','2028-12-23','2028-11-23',0,'PendingApproval','2026-05-11 11:36:00','2026-05-22 12:39:00'),
(86,'VM-2026-065','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,17,'DM-PRC-02','[DEMO-SEED C049] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingApproval','2026-04-28 12:43:00','2026-05-09 12:39:00'),
(87,'VM-2026-066','Filling Line Upgrade Agreement (Hợp đồng Nâng cấp Dây chuyền Chiết rót)',1,2,24,'DM-CON-01','[DEMO-SEED C050] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2026-12-16','2028-12-15','2028-11-15',0,'PendingApproval','2026-04-15 13:50:00','2026-04-26 12:39:00'),
(88,'VM-2026-067','Cybersecurity Monitoring Agreement (Hợp đồng Giám sát An ninh mạng)',3,7,31,'DM-IT-01','[DEMO-SEED C051] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1250000.00,'USD','2026-12-17','2028-12-16','2028-11-16',0,'PendingApproval','2026-04-02 14:57:00','2026-04-13 12:39:00'),
(89,'VM-2026-068','Regional Distribution Centre Agreement (Hợp đồng Thuê Trung tâm Phân phối)',3,3,38,'DM-LOG-01','[DEMO-SEED C052] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'PendingApproval','2026-03-20 15:04:00','2026-03-31 12:39:00'),
(90,'VM-2026-069','General Trade Distribution Agreement (Hợp đồng Phân phối Kênh Truyền thống)',2,3,45,'DM-LOG-02','[DEMO-SEED C053] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'PendingApproval','2026-03-07 16:11:00','2026-03-18 12:39:00'),
(91,'VM-2026-070','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,18,'DM-CON-01','[DEMO-SEED C054] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'PendingApproval','2026-02-22 08:18:00','2026-03-05 12:39:00'),
(92,'VM-2026-071','Industrial Refrigeration System Supply Agreement (Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp)',1,2,25,'DM-CON-02','[DEMO-SEED C055] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-21','2028-12-20','2028-11-20',0,'PendingApproval','2026-02-09 09:25:00','2026-02-20 12:39:00'),
(93,'VM-2026-072','ERP Application Support Agreement (Hợp đồng Hỗ trợ Ứng dụng ERP)',3,7,32,'DM-IT-01','[DEMO-SEED C056] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-22','2028-12-21','2028-11-21',0,'PendingApproval','2026-01-27 10:32:00','2026-02-07 12:39:00'),
(94,'VM-2026-073','Cold Storage Capacity Agreement (Hợp đồng Thuê Kho lạnh)',3,3,39,'DM-LOG-02','[DEMO-SEED C057] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-31','2028-07-03','2028-06-03',0,'RevisionRequested','2026-01-14 11:39:00','2026-01-28 13:52:00'),
(95,'VM-2026-074','Modern Trade Distribution Agreement (Hợp đồng Phân phối Kênh Hiện đại)',2,3,46,'DM-LOG-01','[DEMO-SEED C058] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-01','2028-07-04','2028-06-04',0,'RevisionRequested','2026-01-01 12:46:00','2026-01-15 13:52:00'),
(96,'VM-2026-075','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,19,'DM-CON-02','[DEMO-SEED C059] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-02','2028-07-05','2028-06-05',0,'RevisionRequested','2025-12-19 13:53:00','2026-01-02 13:52:00'),
(97,'VM-2026-076','UHT Processing Equipment Purchase Agreement (Hợp đồng Mua sắm Thiết bị Chế biến UHT)',1,2,26,'DM-PRC-01','[DEMO-SEED C060] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-12-19','2028-06-21','2028-05-22',0,'RevisionRequested','2025-12-06 14:00:00','2025-12-20 13:52:00'),
(98,'VM-2026-077','Cloud Data Platform Service Agreement (Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây)',3,7,33,'DM-IT-01','[DEMO-SEED C061] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-20','2028-06-22','2028-05-23',0,'RevisionRequested','2025-11-23 15:07:00','2025-12-07 13:52:00'),
(99,'VM-2026-078','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,6,40,'DM-QA-01','[DEMO-SEED C062] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-21','2028-06-23','2028-05-24',0,'RevisionRequested','2025-11-10 16:14:00','2025-11-24 13:52:00'),
(100,'VM-2026-079','Regional Distributor Agreement (Hợp đồng Phân phối Khu vực)',2,3,47,'DM-LOG-02','[DEMO-SEED C063] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-17','2028-12-16','2028-11-16',0,'Approved','2025-10-28 08:21:00','2025-11-11 13:52:00'),
(101,'VM-2026-080','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,20,'DM-LOG-01','[DEMO-SEED C064] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'Approved','2025-10-15 09:28:00','2025-10-29 13:52:00'),
(102,'VM-2026-081','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,27,'DM-PRC-02','[DEMO-SEED C065] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'Approved','2026-11-26 10:35:00','2026-12-10 13:52:00'),
(103,'VM-2026-082','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,5,34,'DM-MKT-01','[DEMO-SEED C066] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'Approved','2026-11-13 11:42:00','2026-11-27 13:52:00'),
(104,'VM-2026-083','Chemical & Physical Analysis Agreement (Hợp đồng Phân tích Hóa lý)',3,6,41,'DM-QA-01','[DEMO-SEED C067] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-11-15','2028-04-21','2028-03-22',1,'Active','2026-10-31 12:49:00','2026-11-17 14:05:00'),
(105,'VM-2026-084','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED C068] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',420000.00,'USD','2026-11-03','2028-04-27','2028-03-28',1,'Active','2026-10-18 13:56:00','2026-11-04 14:05:00'),
(106,'VM-2026-085','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,21,'DM-LOG-02','[DEMO-SEED C069] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-10-22','2026-12-20','2026-11-20',1,'Active','2026-10-05 14:03:00','2026-10-22 14:05:00'),
(107,'VM-2026-086','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,28,'DM-CON-01','[DEMO-SEED C070] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-10-10','2028-05-09','2028-04-09',1,'Active','2026-09-22 15:10:00','2026-10-09 14:05:00'),
(108,'VM-2026-087','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,5,35,'DM-MKT-01','[DEMO-SEED C071] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-09-28','2028-05-15','2028-04-15',1,'Active','2026-09-09 16:17:00','2026-09-26 14:05:00'),
(109,'VM-2026-088','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,6,42,'DM-QA-01','[DEMO-SEED C072] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-09-16','2026-12-23','2026-11-23',1,'Active','2026-08-27 08:24:00','2026-09-13 14:05:00'),
(110,'VM-2026-089','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED C073] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-09-04','2028-05-27','2028-04-27',1,'Active','2026-08-14 09:31:00','2026-08-31 14:05:00'),
(111,'VM-2026-090','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,22,'DM-LOG-01','[DEMO-SEED C074] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-08-23','2028-06-02','2028-05-03',1,'Active','2026-08-01 10:38:00','2026-08-18 14:05:00'),
(112,'VM-2026-091','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,29,'DM-CON-02','[DEMO-SEED C075] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-08-11','2026-12-26','2026-11-26',1,'Active','2026-07-19 11:45:00','2026-08-05 14:05:00'),
(113,'VM-2026-092','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,5,36,'DM-MKT-01','[DEMO-SEED C076] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-07-30','2026-12-27','2026-11-27',1,'Active','2026-07-06 12:52:00','2026-07-23 14:05:00'),
(114,'VM-2026-093','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,4,43,'DM-FIN-01','[DEMO-SEED C077] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2025-05-08','2026-08-06',NULL,0,'Closed','2025-04-23 13:59:00','2025-05-13 15:18:00'),
(115,'VM-2026-094','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED C078] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2025-05-07','2026-08-05',NULL,0,'Closed','2025-04-22 14:06:00','2025-05-12 15:18:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposal`
--

LOCK TABLES `contractproposal` WRITE;
/*!40000 ALTER TABLE `contractproposal` DISABLE KEYS */;
INSERT INTO `contractproposal` VALUES
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL),
(2,'CP-2026-002','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P01] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-12-06','2028-12-05','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',33,'2026-11-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-11-13 10:15:00',38,'2026-11-11 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-20 10:30:00','Demo conversion: both reviewers approved the request.'),
(3,'CP-2026-003','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P02] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-29','2029-11-28','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',34,'2026-11-10 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-11-07 10:15:00',39,'2026-11-04 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(4,'CP-2026-004','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED P03] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-22','2028-11-21','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',35,'2026-11-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-11-01 10:15:00',40,'2026-10-28 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(5,'CP-2026-005','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED P04] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-15','2029-11-14','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',36,'2026-10-29 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-10-26 10:15:00',41,'2026-10-21 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(6,'CP-2026-006','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED P05] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-08','2028-11-07','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',37,'2026-10-23 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-10-16 10:15:00',42,'2026-10-14 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-31 10:30:00','Demo conversion: both reviewers approved the request.'),
(7,'CP-2026-007','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED P06] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-11-01','2029-10-31','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',38,'2026-10-12 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-10-10 10:15:00',43,'2026-10-07 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-21 10:30:00','Demo conversion: both reviewers approved the request.'),
(8,'CP-2026-008','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED P07] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-25','2028-10-24','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',39,'2026-10-06 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-10-04 10:15:00',44,'2026-09-30 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(9,'CP-2026-009','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED P08] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-18','2029-10-17','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',40,'2026-09-30 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-09-28 10:15:00',45,'2026-09-23 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(10,'CP-2026-010','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P09] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-11','2028-10-10','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',33,'2026-09-24 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-09-18 10:15:00',46,'2026-09-16 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-30 10:30:00','Demo conversion: both reviewers approved the request.'),
(11,'CP-2026-011','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P10] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-10-04','2029-10-03','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',34,'2026-09-18 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-09-12 10:15:00',47,'2026-09-09 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-25 10:30:00','Demo conversion: both reviewers approved the request.'),
(12,'CP-2026-012','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED P11] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-27','2028-09-26','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',35,'2026-09-07 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-09-06 10:15:00',48,'2026-09-02 09:10:00','2026-12-11 21:20:58','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(13,'CP-2026-013','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED P12] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-20','2029-09-19','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',36,'2026-09-01 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-08-31 10:15:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(14,'CP-2026-014','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED P13] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-13','2028-09-12','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',37,'2026-08-26 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-08-21 10:15:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(15,'CP-2026-015','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED P14] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-09-06','2029-09-05','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',38,'2026-08-20 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-08-15 10:15:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(16,'CP-2026-016','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED P15] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-30','2028-08-29','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',39,'2026-08-14 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-08-09 10:15:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(17,'CP-2026-017','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED P16] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-23','2029-08-22','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',40,'2026-08-03 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-08-03 10:15:00',NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(18,'CP-2026-018','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P17] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-16','2028-08-15','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',33,'2026-07-28 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-07-24 10:15:00',NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(19,'CP-2026-019','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P18] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-09','2029-08-08','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',34,'2026-07-22 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-07-18 10:15:00',NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(20,'CP-2026-020','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED P19] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-08-02','2028-08-01','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',35,'2026-07-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',19,'2026-07-12 10:15:00',NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(21,'CP-2026-021','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED P20] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-07-26','2029-07-25','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(22,'CP-2026-022','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED P21] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-12-06','2028-12-05','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(23,'CP-2026-023','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED P22] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-11-29','2029-11-28','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',19,'2026-11-07 11:00:00',NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(24,'CP-2026-024','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED P23] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-22','2028-11-21','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-28 09:10:00','2026-11-09 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(25,'CP-2026-025','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED P24] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-15','2029-11-14','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-21 09:10:00','2026-11-02 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(26,'CP-2026-026','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P25] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-08','2028-11-07','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',19,'2026-10-16 11:00:00',NULL,'2026-10-14 09:10:00','2026-10-26 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(27,'CP-2026-027','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P26] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-01','2029-10-31','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-07 09:10:00','2026-10-19 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(28,'CP-2026-028','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED P27] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-10-25','2028-10-24','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-30 09:10:00','2026-10-12 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(29,'CP-2026-029','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED P28] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-18','2029-10-17','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',19,'2026-09-28 11:00:00',NULL,'2026-09-23 09:10:00','2026-10-05 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(30,'CP-2026-030','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED P29] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-11','2028-10-10','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-16 09:10:00','2026-12-11 21:20:58','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-27 09:20:00',23,NULL,NULL),
(31,'CP-2026-031','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED P30] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-04','2029-10-03','RevisionRequired',NULL,38,'2026-09-18 10:40:00','Demo comment: the estimated value requires an additional budget approval.',19,'2026-09-12 15:10:00',NULL,'2026-09-09 09:10:00','2026-09-21 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(32,'CP-2026-032','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED P31] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-09-27','2028-09-26','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-02 09:10:00','2026-12-11 21:20:58','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-10 09:20:00',27,NULL,NULL),
(33,'CP-2026-033','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED P32] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-20','2029-09-19','RevisionRequired',NULL,40,'2026-09-01 10:40:00','Demo comment: the estimated value requires an additional budget approval.',19,'2026-08-31 15:10:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(34,'CP-2026-034','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P33] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-13','2028-09-12','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-19 09:10:00','2026-12-11 21:20:58','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-29 09:20:00',23,NULL,NULL),
(35,'CP-2026-035','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P34] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-06','2029-09-05','RevisionRequired',NULL,34,'2026-08-20 10:40:00','Demo comment: the estimated value requires an additional budget approval.',19,'2026-08-15 15:10:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(36,'CP-2026-036','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,16,'DM-CON-01','[DEMO-SEED P35] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-08-30','2028-08-29','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-05 09:10:00','2026-12-11 21:20:58','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-17 09:20:00',25,NULL,NULL),
(37,'CP-2026-037','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,17,'DM-CON-02','[DEMO-SEED P36] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-23','2029-08-22','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(38,'CP-2026-038','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,18,'DM-PRC-01','[DEMO-SEED P37] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-16','2028-08-15','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(39,'CP-2026-039','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,19,'DM-PRC-02','[DEMO-SEED P38] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-09','2029-08-08','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(40,'CP-2026-040','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,20,'DM-LOG-01','[DEMO-SEED P39] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-02','2028-08-01','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(41,'CP-2026-041','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,21,'DM-LOG-02','[DEMO-SEED P40] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-07-26','2029-07-25','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(42,'CP-2026-042','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,14,'DM-PRC-01','[DEMO-SEED P41] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-12-06','2028-12-05','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(43,'CP-2026-043','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,15,'DM-PRC-02','[DEMO-SEED P42] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-11-29','2029-11-28','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
(7,2,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-11 10:00:00'),
(8,2,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-13 11:11:00'),
(9,2,1,'PartnerApproved','Partner',33,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-16 12:22:00'),
(10,2,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-20 13:33:00'),
(11,3,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-04 10:00:00'),
(12,3,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-07 11:11:00'),
(13,3,1,'PartnerApproved','Partner',34,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-10 12:22:00'),
(14,3,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-15 13:33:00'),
(15,4,1,'Submitted',NULL,25,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P03\"}','2026-10-28 10:00:00'),
(16,4,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-01 11:11:00'),
(17,4,1,'PartnerApproved','Partner',35,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-04 12:22:00'),
(18,4,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-10 13:33:00'),
(19,5,1,'Submitted',NULL,26,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-21 10:00:00'),
(20,5,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-26 11:11:00'),
(21,5,1,'PartnerApproved','Partner',36,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-29 12:22:00'),
(22,5,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P04\"}','2026-11-05 13:33:00'),
(23,6,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-14 10:00:00'),
(24,6,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-16 11:11:00'),
(25,6,1,'PartnerApproved','Partner',37,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-23 12:22:00'),
(26,6,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-31 13:33:00'),
(27,7,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-07 10:00:00'),
(28,7,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-10 11:11:00'),
(29,7,1,'PartnerApproved','Partner',38,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-12 12:22:00'),
(30,7,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-21 13:33:00'),
(31,8,1,'Submitted',NULL,27,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P07\"}','2026-09-30 10:00:00'),
(32,8,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-04 11:11:00'),
(33,8,1,'PartnerApproved','Partner',39,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-06 12:22:00'),
(34,8,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-10 13:33:00'),
(35,9,1,'Submitted',NULL,28,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-23 10:00:00'),
(36,9,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-28 11:11:00'),
(37,9,1,'PartnerApproved','Partner',40,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-30 12:22:00'),
(38,9,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P08\"}','2026-10-05 13:33:00'),
(39,10,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-16 10:00:00'),
(40,10,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-18 11:11:00'),
(41,10,1,'PartnerApproved','Partner',33,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-24 12:22:00'),
(42,10,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-30 13:33:00'),
(43,11,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-09 10:00:00'),
(44,11,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-12 11:11:00'),
(45,11,1,'PartnerApproved','Partner',34,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-18 12:22:00'),
(46,11,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-25 13:33:00'),
(47,12,1,'Submitted',NULL,25,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-02 10:00:00'),
(48,12,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-06 11:11:00'),
(49,12,1,'PartnerApproved','Partner',35,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-07 12:22:00'),
(50,12,1,'ContractCreated',NULL,19,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-15 13:33:00'),
(51,13,1,'Submitted',NULL,26,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-26 10:00:00'),
(52,13,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-31 11:11:00'),
(53,13,1,'PartnerApproved','Partner',36,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P12\"}','2026-09-01 12:22:00'),
(54,14,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-19 10:00:00'),
(55,14,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-21 11:11:00'),
(56,14,1,'PartnerApproved','Partner',37,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-26 12:22:00'),
(57,15,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-12 10:00:00'),
(58,15,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-15 11:11:00'),
(59,15,1,'PartnerApproved','Partner',38,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-20 12:22:00'),
(60,16,1,'Submitted',NULL,27,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-05 10:00:00'),
(61,16,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-09 11:11:00'),
(62,16,1,'PartnerApproved','Partner',39,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-14 12:22:00'),
(63,17,1,'Submitted',NULL,28,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P16\"}','2026-07-29 10:00:00'),
(64,17,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 11:11:00'),
(65,17,1,'PartnerApproved','Partner',40,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 12:22:00'),
(66,18,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-22 10:00:00'),
(67,18,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-24 11:11:00'),
(68,18,1,'PartnerApproved','Partner',33,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-28 12:22:00'),
(69,19,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-15 10:00:00'),
(70,19,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-18 11:11:00'),
(71,19,1,'PartnerApproved','Partner',34,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-22 12:22:00'),
(72,20,1,'Submitted',NULL,25,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-08 10:00:00'),
(73,20,1,'AdminApproved','Admin',19,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-12 11:11:00'),
(74,20,1,'PartnerApproved','Partner',35,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-16 12:22:00'),
(75,21,1,'Submitted',NULL,26,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P20\"}','2026-07-01 10:00:00'),
(76,22,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P21\"}','2026-11-11 10:00:00'),
(77,23,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-04 10:00:00'),
(78,23,1,'AdminApproved','Admin',19,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-07 11:11:00'),
(79,24,1,'Submitted',NULL,27,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P23\"}','2026-10-28 10:00:00'),
(80,25,1,'Submitted',NULL,28,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P24\"}','2026-10-21 10:00:00'),
(81,26,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-14 10:00:00'),
(82,26,1,'AdminApproved','Admin',19,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-16 11:11:00'),
(83,27,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P26\"}','2026-10-07 10:00:00'),
(84,28,1,'Submitted',NULL,25,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P27\"}','2026-09-30 10:00:00'),
(85,29,1,'Submitted',NULL,26,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-23 10:00:00'),
(86,29,1,'AdminApproved','Admin',19,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-28 11:11:00'),
(87,30,2,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-16 10:00:00'),
(88,30,2,'PartnerRevisionRequested','Partner',37,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 11:11:00'),
(89,30,2,'Resubmitted',NULL,23,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 12:22:00'),
(90,31,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-09 10:00:00'),
(91,31,1,'AdminRevisionRequested','Admin',19,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-12 11:11:00'),
(92,31,1,'PartnerApproved','Partner',38,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-18 12:22:00'),
(93,32,2,'Submitted',NULL,27,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-02 10:00:00'),
(94,32,2,'PartnerRevisionRequested','Partner',39,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 11:11:00'),
(95,32,2,'Resubmitted',NULL,27,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 12:22:00'),
(96,33,1,'Submitted',NULL,28,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-26 10:00:00'),
(97,33,1,'AdminRevisionRequested','Admin',19,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-31 11:11:00'),
(98,33,1,'PartnerApproved','Partner',40,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P32\"}','2026-09-01 12:22:00'),
(99,34,2,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-19 10:00:00'),
(100,34,2,'PartnerRevisionRequested','Partner',33,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 11:11:00'),
(101,34,2,'Resubmitted',NULL,23,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 12:22:00'),
(102,35,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-12 10:00:00'),
(103,35,1,'AdminRevisionRequested','Admin',19,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-15 11:11:00'),
(104,35,1,'PartnerApproved','Partner',34,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-20 12:22:00'),
(105,36,2,'Submitted',NULL,25,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-05 10:00:00'),
(106,36,2,'PartnerRevisionRequested','Partner',35,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 11:11:00'),
(107,36,2,'Resubmitted',NULL,25,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 12:22:00'),
(108,37,1,'Submitted',NULL,26,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P36\"}','2026-07-29 10:00:00'),
(109,37,1,'Withdrawn',NULL,26,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P36\"}','2026-08-12 11:11:00'),
(110,38,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P37\"}','2026-07-22 10:00:00'),
(111,38,1,'Withdrawn',NULL,23,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P37\"}','2026-08-05 11:11:00'),
(112,39,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-15 10:00:00'),
(113,39,1,'Withdrawn',NULL,24,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-29 11:11:00'),
(114,40,1,'Submitted',NULL,27,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-08 10:00:00'),
(115,40,1,'Withdrawn',NULL,27,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-22 11:11:00'),
(116,41,1,'Submitted',NULL,28,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-01 10:00:00'),
(117,41,1,'Withdrawn',NULL,28,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-15 11:11:00'),
(118,42,1,'Submitted',NULL,23,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-11 10:00:00'),
(119,42,1,'Withdrawn',NULL,23,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-25 11:11:00'),
(120,43,1,'Submitted',NULL,24,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-04 10:00:00'),
(121,43,1,'Withdrawn',NULL,24,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-18 11:11:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(13,85,29,'InternalApproval','Internal','InProgress','[DEMO-SEED C048 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-16 09:30:00',NULL,NULL,NULL),
(14,86,24,'InternalApproval','Internal','InProgress','[DEMO-SEED C049 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-03 09:30:00',NULL,NULL,NULL),
(15,87,25,'InternalApproval','Internal','InProgress','[DEMO-SEED C050 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-20 09:30:00',NULL,NULL,NULL),
(16,88,32,'InternalApproval','Internal','InProgress','[DEMO-SEED C051 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-07 09:30:00',NULL,NULL,NULL),
(17,89,27,'InternalApproval','Internal','InProgress','[DEMO-SEED C052 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-25 09:30:00',NULL,NULL,NULL),
(18,90,28,'InternalApproval','Internal','InProgress','[DEMO-SEED C053 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-12 09:30:00',NULL,NULL,NULL),
(19,91,25,'InternalApproval','Internal','InProgress','[DEMO-SEED C054 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-27 09:30:00',NULL,NULL,NULL),
(20,92,26,'InternalApproval','Internal','InProgress','[DEMO-SEED C055 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-14 09:30:00',NULL,NULL,NULL),
(21,93,32,'InternalApproval','Internal','InProgress','[DEMO-SEED C056 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-01 09:30:00',NULL,NULL,NULL),
(22,94,28,'InternalApproval','Internal','InProgress','[DEMO-SEED C057 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-19 09:30:00',NULL,NULL,NULL),
(23,95,27,'InternalApproval','Internal','InProgress','[DEMO-SEED C058 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-06 09:30:00',NULL,NULL,NULL),
(24,96,26,'InternalApproval','Internal','InProgress','[DEMO-SEED C059 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-24 09:30:00',NULL,NULL,NULL),
(25,97,23,'InternalApproval','Internal','InProgress','[DEMO-SEED C060 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-11 09:30:00',NULL,NULL,NULL),
(26,98,32,'InternalApproval','Internal','InProgress','[DEMO-SEED C061 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-28 09:30:00',NULL,NULL,NULL),
(27,99,31,'InternalApproval','Internal','InProgress','[DEMO-SEED C062 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-15 09:30:00',NULL,NULL,NULL),
(28,44,27,'InternalApproval','Internal','Completed','[DEMO-SEED C007 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-11-01 16:00:00'),
(29,45,28,'InternalApproval','Internal','Completed','[DEMO-SEED C008 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-27 16:00:00'),
(30,46,23,'InternalApproval','Internal','Completed','[DEMO-SEED C009 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-22 16:00:00'),
(31,47,24,'InternalApproval','Internal','Completed','[DEMO-SEED C010 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-30 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-17 16:00:00'),
(32,48,25,'InternalApproval','Internal','Completed','[DEMO-SEED C011 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-07 16:00:00'),
(33,57,23,'InternalApproval','Internal','Completed','[DEMO-SEED C020 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-27 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-14 16:00:00'),
(34,58,24,'InternalApproval','Internal','Completed','[DEMO-SEED C021 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-10-12 16:00:00'),
(35,38,23,'InternalApproval','Internal','Completed','[DEMO-SEED C001 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-12-12 16:00:00'),
(36,39,24,'InternalApproval','Internal','Completed','[DEMO-SEED C002 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-12-07 16:00:00'),
(37,40,25,'InternalApproval','Internal','Completed','[DEMO-SEED C003 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-12-02 16:00:00'),
(38,41,26,'InternalApproval','Internal','Completed','[DEMO-SEED C004 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-11-27 16:00:00'),
(39,42,23,'InternalApproval','Internal','Completed','[DEMO-SEED C005 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-11-22 16:00:00'),
(40,43,24,'InternalApproval','Internal','Completed','[DEMO-SEED C006 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-26 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',19,'2026-11-12 16:00:00'),
(41,38,23,'Supplement','Counterparty','Pending','[DEMO-SEED C001 CR-1] [DEMO] Supplement change request created for the demonstration.','2026-12-30 10:00:00',NULL,NULL,NULL),
(42,39,24,'Revision','Internal','InProgress','[DEMO-SEED C002 CR-2] [DEMO] Revision change request created for the demonstration.','2026-12-29 10:00:00',NULL,NULL,NULL),
(43,40,25,'ExternalReview','Counterparty','Completed','[DEMO-SEED C003 CR-3] [DEMO] ExternalReview change request created for the demonstration.','2026-12-28 10:00:00','Demo completion: supporting documents received.',19,'2027-01-03 15:00:00'),
(44,41,26,'Supplement','Internal','Cancelled','[DEMO-SEED C004 CR-4] [DEMO] Supplement change request created for the demonstration.','2026-12-27 10:00:00',NULL,NULL,NULL),
(45,42,23,'Revision','Counterparty','Pending','[DEMO-SEED C005 CR-5] [DEMO] Revision change request created for the demonstration.','2026-12-26 10:00:00',NULL,NULL,NULL),
(46,43,24,'ExternalReview','Internal','InProgress','[DEMO-SEED C006 CR-6] [DEMO] ExternalReview change request created for the demonstration.','2026-12-20 10:00:00',NULL,NULL,NULL),
(47,49,24,'Supplement','Counterparty','Completed','[DEMO-SEED C012 CR-7] [DEMO] Supplement change request created for the demonstration.','2026-08-23 10:00:00','Demo completion: supporting documents received.',19,'2026-08-29 15:00:00'),
(48,50,25,'Revision','Internal','Cancelled','[DEMO-SEED C013 CR-8] [DEMO] Revision change request created for the demonstration.','2026-08-18 10:00:00',NULL,NULL,NULL),
(49,51,26,'ExternalReview','Counterparty','Pending','[DEMO-SEED C014 CR-9] [DEMO] ExternalReview change request created for the demonstration.','2026-08-13 10:00:00',NULL,NULL,NULL),
(50,52,23,'Supplement','Internal','InProgress','[DEMO-SEED C015 CR-10] [DEMO] Supplement change request created for the demonstration.','2026-08-08 10:00:00',NULL,NULL,NULL),
(51,53,24,'Revision','Counterparty','Completed','[DEMO-SEED C016 CR-11] [DEMO] Revision change request created for the demonstration.','2026-08-03 10:00:00','Demo completion: supporting documents received.',19,'2026-08-09 15:00:00'),
(52,54,25,'ExternalReview','Internal','Cancelled','[DEMO-SEED C017 CR-12] [DEMO] ExternalReview change request created for the demonstration.','2026-07-29 10:00:00',NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(40,35,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_MainContract_v1_DEMO.pdf',1054896,'4cd4323e9a2639461c0ba50a78052b74103e4ba4bf7a9cebbebe52839d5358bb',23,'Demo initial version.',1,'2026-11-26 12:00:00'),
(41,36,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_BankGuarantee_v1_DEMO.pdf',1054931,'4f2c6caecfe8da57f88cc1fed69d1c5831633dd3bcab757579bca7b5613ba099',23,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(42,37,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_Other_v1_DEMO.pdf',1054892,'e739654216a3aa98ef5aeef4fb07f3a90531af5f80c92afeee69837fb3e86e9b',23,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(43,38,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_MainContract_v1_DEMO.pdf',1054980,'70bfae8c3421b9d9216d1ac7d5626e04fac0e200fe9109653eab62b9015f5407',24,'Demo initial version.',1,'2026-11-21 12:00:00'),
(44,39,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_Other_v1_DEMO.pdf',1054967,'1827da2bc3b810f84f80c97e208f30527d417114c67068153423ec119c9028ae',24,'Demo supporting document.',1,'2026-11-29 15:30:00'),
(45,40,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_Appendix_v1_DEMO.pdf',1054971,'c2bc3439d63eaead03d6ec2099fb9f16272a43c7d25df9b385f31770f89c5e98',24,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(46,41,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_MainContract_v1_DEMO.pdf',1054985,'c656616954c28b8e0ef14995ded28ed4bb290403e758020b61b78a55ff3ef969',25,'Demo initial version.',1,'2026-11-16 12:00:00'),
(47,42,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_Appendix_v1_DEMO.pdf',1055031,'4da44f5ba787682c75bca127ad26d86353983f47b4eca7b0af27a6edcdce231c',25,'Demo supporting document.',1,'2026-11-24 15:30:00'),
(48,43,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_CargoInsurance_v1_DEMO.pdf',1055049,'790a50fac3d6d20a6cf1b1666816f040a3269006311b8e3dfc4aa41284a62386',25,'Demo supporting document.',1,'2026-11-30 15:30:00'),
(49,44,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_MainContract_v1_DEMO.pdf',1054837,'2dbb9be0031851e4dcbde65c556d861b931629427ea9dbad6147705a47b34f9e',26,'Demo initial version.',1,'2026-11-11 12:00:00'),
(50,45,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_CargoInsurance_v1_DEMO.pdf',1054876,'e596b4718535cc4365ef0fee0ecfcc9a84f50d7aa124dc73a720c2888fe42d48',26,'Demo supporting document.',1,'2026-11-19 15:30:00'),
(51,46,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_FoodSafetyCert_v1_DEMO.pdf',1054856,'7c6c9dd238bb434f8977037d46bf9a56c45e548f3d2bf37917c11a3e755a8735',26,'Demo supporting document.',1,'2026-11-25 15:30:00'),
(52,47,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_MainContract_v1_DEMO.pdf',1054858,'8d7d384fc921dd640b04ebcb4088faa7ec153964eeae566bf1a8ed709ff5b7ad',23,'Demo initial version.',1,'2026-11-06 12:00:00'),
(53,48,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_FoodSafetyCert_v1_DEMO.pdf',1054913,'04d7dea8372d9a37302f37a31f10fd682a52300d7d04cf128d3607b8812e724d',23,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(54,49,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_BankGuarantee_v1_DEMO.pdf',1054858,'8085501a2231b0795fd789856e871b0d5737d4b27eb8aaf6ce6607c761281f4b',23,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(55,50,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_MainContract_v1_DEMO.pdf',1054854,'16420d17dc63019538c7af91479b7760bc360aaa50332ff710c6323d1e498144',24,'Demo initial version.',1,'2026-10-27 12:00:00'),
(56,51,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_BankGuarantee_v1_DEMO.pdf',1054877,'b546f1aa8d2b9ba621b95d0c80e882c0922ebed9289bd782b8d7743f5b33babd',24,'Demo supporting document.',1,'2026-11-04 15:30:00'),
(57,52,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_Other_v1_DEMO.pdf',1054815,'cf9049c73c0096959fa1543393f942cc5d62dc5a48dc665bddd9ee6a02224322',24,'Demo supporting document.',1,'2026-11-10 15:30:00'),
(58,53,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_MainContract_v1_DEMO.pdf',1054852,'9db8df99748902954befb579fad2a9a1e4f2c30817de20dcedbab730839e68e4',27,'Demo initial version.',1,'2026-10-16 12:00:00'),
(59,54,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_Other_v1_DEMO.pdf',1054823,'63b0c9489b46aba1974bcbd4de45a9fa07cad93879761e08b2b4bca87b8a7e30',27,'Demo supporting document.',1,'2026-10-24 15:30:00'),
(60,55,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_MainContract_v1_DEMO.pdf',1054958,'82149ebec627f55559c04a6a4731ba8c872c6ded615845c6ccebac3f852b16a9',28,'Demo initial version.',1,'2026-10-11 12:00:00'),
(61,56,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_Appendix_v1_DEMO.pdf',1054934,'0b686fe2c7fb55b1cbd157162957c1df13bcda347121d057876825579811b635',28,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(62,57,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_MainContract_v1_DEMO.pdf',1054904,'1f07c057de9548403d7d593e455feb8ecebd8a2ec65184d70f85e943bd7ae1d9',23,'Demo initial version.',1,'2026-10-06 12:00:00'),
(63,58,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_CargoInsurance_v1_DEMO.pdf',1054991,'24e085b905ef3eeeb6e30d6a61709f38d10bb3051f5c03491e5245c796f5bde0',23,'Demo supporting document.',1,'2026-10-14 15:30:00'),
(64,59,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_MainContract_v1_DEMO.pdf',1054965,'903368f5aa19aee0f89507c0c8aaa8aa8ca23a94a3e8d4bd5461b56651de8066',24,'Demo initial version.',1,'2026-10-01 12:00:00'),
(65,60,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_FoodSafetyCert_v1_DEMO.pdf',1055000,'2f7bced85ffbef9eec484fe84dff6fc767eaf02c7e53425e689ab3246e4f30dd',24,'Demo supporting document.',1,'2026-10-09 15:30:00'),
(66,61,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_MainContract_v1_DEMO.pdf',1055016,'bc773086c0917fdf1907e7e655c17da144c1bb6ff64bf2448d13a5471df50e65',25,'Demo initial version.',1,'2026-09-21 12:00:00'),
(67,62,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_BankGuarantee_v1_DEMO.pdf',1055028,'92e0771c22ca3e020f3b006b15906b58714c0caa438b0bee096fc8e498bc2d1d',25,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(68,63,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf',1054928,'9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91',24,'Demo initial version.',1,'2026-06-21 12:00:00'),
(69,64,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_Other_v1_DEMO.pdf',1054915,'a0343d77d74105aa16a80d854e0f8d9799af55f5a50dbe7459872fd7f5b0b03f',24,'Demo supporting document.',1,'2026-06-29 15:30:00'),
(70,65,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_Appendix_v1_DEMO.pdf',1054942,'924ec7fdd7cff089a6d6b54e543d17ce5d724fb5e081327a17cf9d354185d9fd',24,'Demo supporting document.',1,'2026-07-05 15:30:00'),
(71,66,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_MainContract_v1_DEMO.pdf',1054948,'87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548',25,'Demo initial version.',1,'2026-06-12 12:00:00'),
(72,67,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_Appendix_v1_DEMO.pdf',1054948,'e99b97e6fb562e7f5c9a945ff7966045722a0acfcdb8016d4e0e1ceed88bd90c',25,'Demo supporting document.',1,'2026-06-20 15:30:00'),
(73,68,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_CargoInsurance_v1_DEMO.pdf',1055012,'3889ebb49110e59e8b974817523e3bc4245081de6ab63a20cc2be126f0cca2b9',25,'Demo supporting document.',1,'2026-06-26 15:30:00'),
(74,69,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_MainContract_v1_DEMO.pdf',1054962,'bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e',26,'Demo initial version.',1,'2026-06-03 12:00:00'),
(75,70,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_CargoInsurance_v1_DEMO.pdf',1055026,'9d1bdc4398840c40df64ee3a7f7ef40849bc0193fbefa2278b804998ce944683',26,'Demo supporting document.',1,'2026-06-11 15:30:00'),
(76,71,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_FoodSafetyCert_v1_DEMO.pdf',1055029,'b8b0ccd456d29134002f11874510f94e240e1f0bb5fae0dbe8f9ce7f6b6b703d',26,'Demo supporting document.',1,'2026-06-17 15:30:00'),
(77,72,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_MainContract_v1_DEMO.pdf',1054824,'3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8',23,'Demo initial version.',1,'2026-05-25 12:00:00'),
(78,73,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_FoodSafetyCert_v1_DEMO.pdf',1054833,'862076e681c787b3f64bf71ccbcd2477ca5d206419650627169fa41c6eb08044',23,'Demo supporting document.',1,'2026-06-02 15:30:00'),
(79,74,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_BankGuarantee_v1_DEMO.pdf',1054824,'be37a9a1ab3f7657df4fb91db50a1f22d74b0dbc45e3a41086d4fea1fed5d492',23,'Demo supporting document.',1,'2026-06-08 15:30:00'),
(80,75,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_MainContract_v1_DEMO.pdf',1054881,'c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a',24,'Demo initial version.',1,'2026-05-16 12:00:00'),
(81,76,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_BankGuarantee_v1_DEMO.pdf',1054904,'d59edbba0bb6038858a0a494dc37b32a52138a7e5a2e665545843b2a0795b16a',24,'Demo supporting document.',1,'2026-05-24 15:30:00'),
(82,77,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_Other_v1_DEMO.pdf',1054865,'a231f81a6136fe234749a528c024cd7351d0432bf483a6ec84f8dc7e90054362',24,'Demo supporting document.',1,'2026-05-30 15:30:00'),
(83,78,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_MainContract_v1_DEMO.pdf',1054872,'32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf',25,'Demo initial version.',1,'2026-05-07 12:00:00'),
(84,79,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_Other_v1_DEMO.pdf',1054838,'2a1125c82662db25faf05f3bd2e3aaa20d7ceb81d26768baafd4df24cf9f9911',25,'Demo supporting document.',1,'2026-05-15 15:30:00'),
(85,80,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_Appendix_v1_DEMO.pdf',1054842,'a6bd54e18343a48d05a0fe6d4545b235d79509b0398c92da321d6601b81f97c2',25,'Demo supporting document.',1,'2026-05-21 15:30:00'),
(86,81,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_MainContract_v1_DEMO.pdf',1054889,'fff68d29495bd1e0ec4b6fddd338a90b979fb4966d38e37708676a5c044e8161',28,'Demo initial version.',1,'2026-04-28 12:00:00'),
(87,82,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_Appendix_v1_DEMO.pdf',1054842,'cc40d4f8963b1dfbf66368db7a0cf76c5c82c711991a9d12e50a98c5a1c54e6f',28,'Demo supporting document.',1,'2026-05-06 15:30:00'),
(88,83,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_CargoInsurance_v1_DEMO.pdf',1054906,'399da2adc5e79ee71c840edcbff7f7320970d5b9e1ba3ad2a9a55f0685658510',28,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(89,84,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_MainContract_v1_DEMO.pdf',1054989,'d6b7e84a7382794a5b7c6b202bccc092b33535882202491614feca00f1377e93',27,'Demo initial version.',1,'2026-04-19 12:00:00'),
(90,85,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_CargoInsurance_v1_DEMO.pdf',1055013,'f36b0e3f8057215c2a3300fa6677ad06e6edad262739154ec25f00f5540b01ac',27,'Demo supporting document.',1,'2026-04-27 15:30:00'),
(91,86,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_FoodSafetyCert_v1_DEMO.pdf',1054947,'78727d9970a1f99661b69efae8669e7e1ced321f42945ada4eeceb5671e21201',27,'Demo supporting document.',1,'2026-05-03 15:30:00'),
(92,87,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_MainContract_v1_DEMO.pdf',1054927,'a4e11f1b083cc24d6d4b8dde588747daa76b56086c417bfab1f595c39b51a459',23,'Demo initial version.',1,'2026-09-28 12:00:00'),
(93,88,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_FoodSafetyCert_v1_DEMO.pdf',1054925,'1934958f88d8df4b1e4955cec33c9b592a08e5b924bd38bf54f2324ac59b7e9f',23,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(94,89,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_MainContract_v1_DEMO.pdf',1055011,'eefd00803d19824f92deb575db9726138ea958b495d33f05b419fd0a50ef217e',24,'Demo initial version.',1,'2026-09-26 12:00:00'),
(95,90,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_BankGuarantee_v1_DEMO.pdf',1054991,'82d67df8a5f3c98faf6293839a7b0204e13817ccc21ffd8f45dc74a628bdceb2',24,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(96,91,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_MainContract_v1_DEMO.pdf',1055039,'d132506c8d906b6907eabc1ffdb3daee18ab49136f8bbd038aa91278b233acf9',25,'Demo initial version.',1,'2026-09-24 12:00:00'),
(97,92,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_Other_v1_DEMO.pdf',1054989,'8a8b177df69e721d07be83b92c94620a60ecb0b2f38cf23698e39fe61fa99540',25,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(98,93,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_MainContract_v1_DEMO.pdf',1054868,'f65be9297c30551e214c53f96f6258ec0894931255d93ba2e2fa32a0e0af8007',26,'Demo initial version.',1,'2026-09-22 12:00:00'),
(99,94,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_Appendix_v1_DEMO.pdf',1054820,'a144c048dfaef065e326ee43453a6429739f5c5c395243bbb8be02f00f3f4823',26,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(100,95,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_MainContract_v1_DEMO.pdf',1054904,'05964ee6dc520d336d3473a4333a0a7da92204b796602b89b90197f0b5f22daf',23,'Demo initial version.',1,'2026-09-20 12:00:00'),
(101,96,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_CargoInsurance_v1_DEMO.pdf',1054979,'7bee1347b22011c794127f54b6cfbcae607928214ae7015f777e60288ea4c626',23,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(102,97,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_FoodSafetyCert_v1_DEMO.pdf',1054913,'5367a025158d5b62b79c118566257f8157679d939b56ae79c638c79187ae11b4',23,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(103,98,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_MainContract_v1_DEMO.pdf',1054900,'5862e6655f9f5ba09824fdd58015eab90d9acc63cfb9d7191e90a9e1c1175303',24,'Demo initial version.',1,'2026-09-18 12:00:00'),
(104,99,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_FoodSafetyCert_v1_DEMO.pdf',1054909,'394803674f18e41af1b60693c72c6447f3186f48c99144af35cba1e65d66f8f3',24,'Demo supporting document.',1,'2026-09-26 15:30:00'),
(105,100,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_BankGuarantee_v1_DEMO.pdf',1054877,'018247b0c7f4e851d3f888f14bd6b5a161fcabb034f95577912eabc3a1a7a6fd',24,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(106,101,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_MainContract_v1_DEMO.pdf',1054890,'7d89fdc6e7e345d047c02670c177e2c388b5be890821d0e74d07915313e68cd1',27,'Demo initial version.',1,'2026-09-16 12:00:00'),
(107,102,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_BankGuarantee_v1_DEMO.pdf',1054877,'69d8474af686d5141abb5b915f3f013cb7398bceba2fd10e2fb4867098486cd1',27,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(108,103,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_Other_v1_DEMO.pdf',1054838,'4c85bb269c9d1f7c8dc8ecb9b63e07bdb8db4fe13d18e9a84b0a0109a38c69f5',27,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(109,104,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_MainContract_v1_DEMO.pdf',1054973,'72142d9b13f5bb11f87a549c346e0d0fed73ef7ec2e8421001ff472ab9198e3d',28,'Demo initial version.',1,'2026-09-14 12:00:00'),
(110,105,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_Other_v1_DEMO.pdf',1054922,'ef8651ad55fb9432457b52246f917e34db37c0be88a4675ed36c6b5bb82d9ba7',28,'Demo supporting document.',1,'2026-09-22 15:30:00'),
(111,106,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_Appendix_v1_DEMO.pdf',1054949,'39dce0370c3bd06366f14bb1f4b812688c9b7b6407b88437e81c858d4a0bec2f',28,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(112,107,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_MainContract_v1_DEMO.pdf',1054927,'954c03f0a481c0e9e270acffd2ecb4fa0f0b85ffeac1c5b57d22b8f9c62a3a4d',23,'Demo initial version.',1,'2026-09-12 12:00:00'),
(113,108,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_Appendix_v1_DEMO.pdf',1054927,'f1ada9d2ac1a016cc1b3d937b4dc8e690cbe270ea8770e69b3a5d0a6ee6f6f80',23,'Demo supporting document.',1,'2026-09-20 15:30:00'),
(114,109,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_MainContract_v1_DEMO.pdf',1054927,'da56519291162f9089ff0e680263c9f2301da03f3e502f517746161c585815cc',24,'Demo initial version.',1,'2026-09-10 12:00:00'),
(115,110,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_CargoInsurance_v1_DEMO.pdf',1055002,'36e3be8eabba01b6c020bd5cce8eeacae934b4a635390aff8d143d89d78f2798',24,'Demo supporting document.',1,'2026-09-18 15:30:00'),
(116,111,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_FoodSafetyCert_v1_DEMO.pdf',1054959,'a7953688b5f039226a97ea479c68b11177165a72f978a2c63cdf1530044f03df',24,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(117,112,1,'/storage/demo_seed/contracts/VM-2026-046/VM-2026-046_MainContract_v1_DEMO.pdf',1054886,'23846f4a55382dfb03834e9fc1b3379165df6583c86ae3ed6b436ee9ca42f8b5',27,'Demo initial version.',1,'2025-11-12 12:00:00'),
(118,113,1,'/storage/demo_seed/contracts/VM-2026-047/VM-2026-047_MainContract_v1_DEMO.pdf',1054990,'aee44bea290c740697f8edbfe39962fdc33fe3adb1dd7f21af9d23784e7f5a89',26,'Demo initial version.',1,'2025-10-30 12:00:00'),
(119,114,1,'/storage/demo_seed/contracts/VM-2026-048/VM-2026-048_MainContract_v1_DEMO.pdf',1055008,'1adb2fa41071121406ba7844c1a3267265bbc11f77a2fad5b6a63e9f265b1e44',30,'Demo initial version.',1,'2025-10-17 12:00:00'),
(120,115,1,'/storage/demo_seed/contracts/VM-2026-049/VM-2026-049_MainContract_v1_DEMO.pdf',1054919,'269a0a78a8e3598a9d283acba5b64aefbfef5f41f8396d9f4439162b1ac36070',31,'Demo initial version.',1,'2026-11-28 12:00:00'),
(121,116,1,'/storage/demo_seed/contracts/VM-2026-050/VM-2026-050_MainContract_v1_DEMO.pdf',1054892,'03e6da0fe7382d68952fb4b8a6d3ba99904a4e702de66d351713da5e321bc706',25,'Demo initial version.',1,'2026-11-15 12:00:00'),
(122,117,1,'/storage/demo_seed/contracts/VM-2026-051/VM-2026-051_MainContract_v1_DEMO.pdf',1054946,'8331979104ae3d984d9e01225a3d96747d269bcf089a26fd37852415d1ffda16',28,'Demo initial version.',1,'2026-11-02 12:00:00'),
(123,118,1,'/storage/demo_seed/contracts/VM-2026-052/VM-2026-052_MainContract_v1_DEMO.pdf',1054947,'b0f6f2a373763c2e9ae4accbd7589b77212393259c4c692d1890a6d8086a2f2d',23,'Demo initial version.',1,'2026-10-20 12:00:00'),
(124,119,1,'/storage/demo_seed/contracts/VM-2026-053/VM-2026-053_MainContract_v1_DEMO.pdf',1054886,'629dc7e03dc706bfba1729928786c4c919ce822ef3b6715ab06ae78723cca8a7',30,'Demo initial version.',1,'2026-10-07 12:00:00'),
(125,120,1,'/storage/demo_seed/contracts/VM-2026-054/VM-2026-054_MainContract_v1_DEMO.pdf',1055055,'1d9803aef6be0fa2de558b8a57fe5481cbb54b252fc3044a354c3b2c206fcf79',31,'Demo initial version.',1,'2026-09-24 12:00:00'),
(126,121,1,'/storage/demo_seed/contracts/VM-2026-055/VM-2026-055_MainContract_v1_DEMO.pdf',1054999,'d409c809e857141a5c33164323bacfee839d49f4aaeac4364fe9a4f10171bb85',26,'Demo initial version.',1,'2026-09-11 12:00:00'),
(127,122,1,'/storage/demo_seed/contracts/VM-2026-056/VM-2026-056_MainContract_v1_DEMO.pdf',1054968,'84460502022ac6415fec5b5e52d3dd8c4ab29c2665431aaa97a5eedef099c5c8',27,'Demo initial version.',1,'2026-08-29 12:00:00'),
(128,123,1,'/storage/demo_seed/contracts/VM-2026-057/VM-2026-057_MainContract_v1_DEMO.pdf',1055054,'04488e54185871fbf9513946e1853cec28ab7f020e722bc845e84d812b01f78d',24,'Demo initial version.',1,'2026-08-16 12:00:00'),
(129,124,1,'/storage/demo_seed/contracts/VM-2026-058/VM-2026-058_MainContract_v1_DEMO.pdf',1054954,'4f1ddf08db6cc96b450962e5643fcfe44c889370657a36151eebe9bce87d38c8',30,'Demo initial version.',1,'2026-08-03 12:00:00'),
(130,125,1,'/storage/demo_seed/contracts/VM-2026-059/VM-2026-059_MainContract_v1_DEMO.pdf',1054957,'59abdbcd881a84d665a4a1f40ee816d95f5f3494912e063973d5e5865fab4a3e',29,'Demo initial version.',1,'2026-07-21 12:00:00'),
(131,126,1,'/storage/demo_seed/contracts/VM-2026-060/VM-2026-060_MainContract_v1_DEMO.pdf',1055036,'295e571484144d94f893c99e07759bef4bad7f6f26e0d1969069adbf3275dff4',23,'Demo initial version.',1,'2026-07-08 12:00:00'),
(132,127,1,'/storage/demo_seed/contracts/VM-2026-061/VM-2026-061_MainContract_v1_DEMO.pdf',1054937,'0e365fd69f12e24796d1a2a6ef5d0297f13e6a75a5781c54494c73910205b12f',28,'Demo initial version.',1,'2026-06-25 12:00:00'),
(133,128,1,'/storage/demo_seed/contracts/VM-2026-062/VM-2026-062_MainContract_v1_DEMO.pdf',1054836,'a2d22cbf4f264ef400af17de40f6be91c9c001cfc8b3e12b1cab6b30eea24beb',32,'Demo initial version.',1,'2026-06-12 12:00:00'),
(134,129,1,'/storage/demo_seed/contracts/VM-2026-063/VM-2026-063_MainContract_v1_DEMO.pdf',1054761,'9800cc1c6181000d4aa25652ec3beff9ee52fcb4191e1975931303bd47255017',28,'Demo initial version.',1,'2026-05-30 12:00:00'),
(135,130,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_MainContract_v1_DEMO.pdf',1054979,'758d55d54c1ed3159b800e8b67cfcae534a5d81cd10cf1571f47151a59c1fde6',29,'Demo initial version.',1,'2026-05-17 12:00:00'),
(136,131,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_Appendix_v1_DEMO.pdf',1054931,'15b10f51a18ae858e604f32e525ef93d245a97618328620000c53c9f363a1b90',29,'Demo supporting document.',1,'2026-05-25 15:30:00'),
(137,132,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_MainContract_v1_DEMO.pdf',1054883,'75e2088da3b8251e2cfe0731880c1a53be0516197037bf039929ab7ec851974b',24,'Demo initial version.',1,'2026-05-04 12:00:00'),
(138,133,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_CargoInsurance_v1_DEMO.pdf',1054912,'1a87529091d931d9c2761cfb2a7c900cf2e06c3e6722293c4a4b16b0aab3f90d',24,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(139,134,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_MainContract_v1_DEMO.pdf',1054868,'c9ed2b21040a35157271b4dbe329509ea7f9fe1caf05cb51811f3085f0aae1ab',25,'Demo initial version.',1,'2026-04-21 12:00:00'),
(140,135,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_FoodSafetyCert_v1_DEMO.pdf',1054939,'4ad7d0af840e9739cce690f950efe3f2df77b4195ef3172c35b5309d2b725813',25,'Demo supporting document.',1,'2026-04-29 15:30:00'),
(141,136,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_MainContract_v1_DEMO.pdf',1054953,'35a056ab9e63f086a2217db2d2a82cefa9f39cb15373ee41143d586f37f9056d',32,'Demo initial version.',1,'2026-04-08 12:00:00'),
(142,137,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_BankGuarantee_v1_DEMO.pdf',1054953,'4a0acc071b28519bacd6c9c777b642b37915df2de11400d7a0649d396559db6f',32,'Demo supporting document.',1,'2026-04-16 15:30:00'),
(143,138,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_MainContract_v1_DEMO.pdf',1054894,'57ec9c3fa9d0a0ee1efb3f06ed36919b354862c4f773c336d4ba84c8a787a882',27,'Demo initial version.',1,'2026-03-26 12:00:00'),
(144,139,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_Other_v1_DEMO.pdf',1054885,'38957abe3c476e020746face8b0a64479ff3e6dbc604a03d1516c08ef8b81022',27,'Demo supporting document.',1,'2026-04-03 15:30:00'),
(145,140,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_MainContract_v1_DEMO.pdf',1054934,'9b9d366ea990bb9c95001b9ce9f32aee443d4ca1abd761c56f76ca38a0a84641',28,'Demo initial version.',1,'2026-03-13 12:00:00'),
(146,141,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_Appendix_v1_DEMO.pdf',1054937,'c4da5cfb065dfea17c5bfe63fab505c425b93f38a2282a71b99a95477d09ed8e',28,'Demo supporting document.',1,'2026-03-21 15:30:00'),
(147,142,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_MainContract_v1_DEMO.pdf',1054912,'38b4f389639cb21f1b663c9f3d193ffc3fdf72872fb239d57d95bd6207f0588f',25,'Demo initial version.',1,'2026-02-28 12:00:00'),
(148,143,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_CargoInsurance_v1_DEMO.pdf',1054992,'e355fae1558b9f8eddbf2a7005c629acbc081158a5699f3359d664192bce0f3a',25,'Demo supporting document.',1,'2026-03-08 15:30:00'),
(149,144,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_MainContract_v1_DEMO.pdf',1055004,'b983f687cd07e0813a537005b98cb70747c0f1526f2572872f984fe9d83079bb',26,'Demo initial version.',1,'2026-02-15 12:00:00'),
(150,145,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_FoodSafetyCert_v1_DEMO.pdf',1054957,'1a54f8477b16e118aef9baa6a6a151bcf7e012f1e1577d8cc3ce1fe06fdc5390',26,'Demo supporting document.',1,'2026-02-23 15:30:00'),
(151,146,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_MainContract_v1_DEMO.pdf',1054895,'12acb60b0048ff3bf199cf8805321b68e7b529d5ee87a05572ac1d020b2f8af7',32,'Demo initial version.',1,'2026-02-02 12:00:00'),
(152,147,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_BankGuarantee_v1_DEMO.pdf',1054922,'135a3a08064990c16f11fd88df05900445408e2de576bee9b1678a6c567c67bd',32,'Demo supporting document.',1,'2026-02-10 15:30:00'),
(153,148,1,'/storage/demo_seed/contracts/VM-2026-073/VM-2026-073_MainContract_v1_DEMO.pdf',1054878,'bf6107b0ab4c1dd89ababa46497a6c1808164ab93bd0838fbc0d72f8c8058c32',28,'Demo initial version.',1,'2026-01-20 12:00:00'),
(154,149,1,'/storage/demo_seed/contracts/VM-2026-074/VM-2026-074_MainContract_v1_DEMO.pdf',1054998,'2afefca2d98608c0dddb3d3ee0e3b0a6fedde3b218f518ecbed72c549404532a',27,'Demo initial version.',1,'2026-01-07 12:00:00'),
(155,150,1,'/storage/demo_seed/contracts/VM-2026-075/VM-2026-075_MainContract_v1_DEMO.pdf',1054980,'aaca420c00303e31559100adcbea6096ca8f402ebfcb97eeb8dcfe8c2cd8acb6',26,'Demo initial version.',1,'2025-12-25 12:00:00'),
(156,151,1,'/storage/demo_seed/contracts/VM-2026-076/VM-2026-076_MainContract_v1_DEMO.pdf',1055014,'9aaba13e15034807b156a306a666cce2dc8dee508b22088a64a048277dc67e30',23,'Demo initial version.',1,'2025-12-12 12:00:00'),
(157,152,1,'/storage/demo_seed/contracts/VM-2026-077/VM-2026-077_MainContract_v1_DEMO.pdf',1054930,'891676b58f640505425a26fd0640ca36bb418a4bc98325cd203f4367921327a8',32,'Demo initial version.',1,'2025-11-29 12:00:00'),
(158,153,1,'/storage/demo_seed/contracts/VM-2026-078/VM-2026-078_MainContract_v1_DEMO.pdf',1055009,'3777c2b03a10143fb0d0aa230737d39b20ef0812e754eda344e883b0dc2a6fd6',31,'Demo initial version.',1,'2025-11-16 12:00:00'),
(159,154,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_MainContract_v1_DEMO.pdf',1054932,'d98751ff550e81136338711f9f728f41a19810db6e030b3000574df7153691e0',28,'Demo initial version.',1,'2025-11-03 12:00:00'),
(160,155,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_Appendix_v1_DEMO.pdf',1054959,'695332185ff9cdb37b8d7f9bdc26dd69c215c886a655ca0268d8727ffcd57cf0',28,'Demo supporting document.',1,'2025-11-11 15:30:00'),
(161,156,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_MainContract_v1_DEMO.pdf',1054890,'3427fda98cf4c501b0eec025eb45e67191346a6fbec44d0fd17110dde26d1aaf',27,'Demo initial version.',1,'2025-10-21 12:00:00'),
(162,157,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_CargoInsurance_v1_DEMO.pdf',1054937,'e771753693d6bced8d2437993db887ab9af96600fe22282efe2e2a2962c46684',27,'Demo supporting document.',1,'2025-10-29 15:30:00'),
(163,158,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_MainContract_v1_DEMO.pdf',1054936,'967a09c7c7e87b95b41d6edd723b646a8d5480beaa5c0bbc43f020d64bbafd3a',24,'Demo initial version.',1,'2026-12-02 12:00:00'),
(164,159,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_FoodSafetyCert_v1_DEMO.pdf',1054952,'c1ea4e49627b4dbdb110690951db09d220cd42f5b376019b00099090666857f2',24,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(165,160,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v1_DEMO.pdf',1055017,'3b2f00c81a85cba3a22eed2337044ed20110d13e6271517ca8785336aaf54c28',30,'Demo initial version.',0,'2026-11-19 12:00:00'),
(166,160,2,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v2_DEMO.pdf',1055046,'e6ebe85df445f74bbd00e3e82c38e3b32f388ca048f317979e8cd0ac814f35f4',30,'Demo revised version.',1,'2026-11-28 12:00:00'),
(167,161,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_BankGuarantee_v1_DEMO.pdf',1054997,'00608399f9467795dccad180b004d50ffe7971fe8467378ce81765c9485d7182',30,'Demo supporting document.',1,'2026-11-27 15:30:00'),
(168,162,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_MainContract_v1_DEMO.pdf',1054897,'261b2eed25e93ec9bb256b5838998001a228fe5521fb4d35d14797691b3318fb',31,'Demo initial version.',1,'2026-11-06 12:00:00'),
(169,163,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_Other_v1_DEMO.pdf',1054888,'3c6f3c52ef2291b99ebfd2c2294d9b485be55ca420cae8d7eeea38d9da4df462',31,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(170,164,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_Appendix_v1_DEMO.pdf',1054892,'9b80b8adcf44797bdaacb581eae5a52e61f5c9925c0811ec5b5f5c2519add022',31,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(171,165,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_MainContract_v1_DEMO.pdf',1054919,'120c1aabe19275f8fa54fd25f27e19a53d133e2cd06e734cbaac6c9dbdf888f3',23,'Demo initial version.',1,'2026-10-24 12:00:00'),
(172,166,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_Appendix_v1_DEMO.pdf',1054919,'5a922edcd72e88445389744654ce513d52dec6676cd1df71d5d571c83357a333',23,'Demo supporting document.',1,'2026-11-01 15:30:00'),
(173,167,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_CargoInsurance_v1_DEMO.pdf',1055006,'ff655dfd957dcb750591c19cba5cf20c5c1335b5ec3bd4b0b70e4315b47116c2',23,'Demo supporting document.',1,'2026-11-07 15:30:00'),
(174,168,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_MainContract_v1_DEMO.pdf',1054966,'c3f6fc057424f9ea6e61e381ce47857e4c750ab6820178f87f4bc986cbe7fc80',28,'Demo initial version.',1,'2026-10-11 12:00:00'),
(175,169,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_CargoInsurance_v1_DEMO.pdf',1055013,'42e2da942cc68f8c1b19a09e9f1060a7673b7a4c6f39418d6aeafb635feba2fc',28,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(176,170,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_FoodSafetyCert_v1_DEMO.pdf',1054970,'ec417b40cd7b261c7af0e9b0b3c3411bd4d1549d1649854c3775af8dc78cd201',28,'Demo supporting document.',1,'2026-10-25 15:30:00'),
(177,171,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v1_DEMO.pdf',1054986,'5ab2c3bd3c4470dfbafd4b57f49169d83e91f359c7ac198013d4098ba4de22bd',25,'Demo initial version.',0,'2026-09-28 12:00:00'),
(178,171,2,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v2_DEMO.pdf',1055038,'7aa80faea37148d1f0570068923bd2edee9a92e93090e6afb3191cfdb477df62',25,'Demo revised version.',1,'2026-10-07 12:00:00'),
(179,172,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_FoodSafetyCert_v1_DEMO.pdf',1054959,'ab8a28d7712355aaa84496e8cae41a55ac3d42f80f7eb67cec3ae063549898f4',25,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(180,173,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_BankGuarantee_v1_DEMO.pdf',1054927,'8ad902aa3190bd192e438a77192e4f47ab06ad70bb05ababe7eb71f307a227bc',25,'Demo supporting document.',1,'2026-10-12 15:30:00'),
(181,174,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_MainContract_v1_DEMO.pdf',1054924,'25075e92c6e06051b1fd1e24900fe8da433d6335d23dd61c727b7b88aced018e',30,'Demo initial version.',1,'2026-09-15 12:00:00'),
(182,175,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_BankGuarantee_v1_DEMO.pdf',1054924,'eb185194c7a39c78075bfb6afb33a80179a224a15841fbfad59d77e2626e212d',30,'Demo supporting document.',1,'2026-09-23 15:30:00'),
(183,176,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_Other_v1_DEMO.pdf',1054885,'5fa2923c7f74199dcc6fd367431d489f417d24f52b67fc4e9d8cdc6322eb546a',30,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(184,177,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_MainContract_v1_DEMO.pdf',1054980,'7ffa70f4ed450c0c534a18aa7e3ab88ee1e99d8aaaa2696c478051cd215fb17a',31,'Demo initial version.',1,'2026-09-02 12:00:00'),
(185,178,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_Other_v1_DEMO.pdf',1054968,'1ecf27ac2d644d4c994b523e85aa192a66ce2c32523b4f21e00c68822c652015',31,'Demo supporting document.',1,'2026-09-10 15:30:00'),
(186,179,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_Appendix_v1_DEMO.pdf',1054972,'3fa06f2782c7d27da9e7f119a10d210e65d50757726516bca50e52c305e6fe71',31,'Demo supporting document.',1,'2026-09-16 15:30:00'),
(187,180,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_MainContract_v1_DEMO.pdf',1055003,'36920456c96a5d5bf4840194843c60afd1ed5cf2c5ffc468e8440778f66fcea9',24,'Demo initial version.',1,'2026-08-20 12:00:00'),
(188,181,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_Appendix_v1_DEMO.pdf',1054971,'3a2c51de92475718158913a8985d5f0ca5c844343df2095d03aeb820e442483a',24,'Demo supporting document.',1,'2026-08-28 15:30:00'),
(189,182,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_CargoInsurance_v1_DEMO.pdf',1055035,'9147628015759df10ef04a3090f44c304c85eaea3d5b85f8a494c6349cb1823d',24,'Demo supporting document.',1,'2026-09-03 15:30:00'),
(190,183,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v1_DEMO.pdf',1054948,'402c37ea3569ae6813e314df84ed8aadabd1f94a8e9e33603e35656deca9892a',27,'Demo initial version.',0,'2026-08-07 12:00:00'),
(191,183,2,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v2_DEMO.pdf',1054977,'e4300f7c220f685775e387623f7b92519c7becb6d0f6461e55f9b1e1f3a003d6',27,'Demo revised version.',1,'2026-08-16 12:00:00'),
(192,184,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_CargoInsurance_v1_DEMO.pdf',1054964,'9f5686b36aa816df72f8c7bf61c42c06e20f6672d0d117d2fa80ba7966175e05',27,'Demo supporting document.',1,'2026-08-15 15:30:00'),
(193,185,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_FoodSafetyCert_v1_DEMO.pdf',1054921,'f55a5b7db22d1c5ef517e3fc8e4f22814e78d59ed1fe030905f285a2f1751193',27,'Demo supporting document.',1,'2026-08-21 15:30:00'),
(194,186,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_MainContract_v1_DEMO.pdf',1055034,'729afad7557f1a7bc76cbd003266d25dcc7922be2f59890f605c84e1deaf6815',26,'Demo initial version.',1,'2026-07-25 12:00:00'),
(195,187,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_FoodSafetyCert_v1_DEMO.pdf',1055019,'6e9c853925efbd0bd0151907fea9758aee34ce136a448565b3028cf8c6547edb',26,'Demo supporting document.',1,'2026-08-02 15:30:00'),
(196,188,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_BankGuarantee_v1_DEMO.pdf',1054987,'3e8f9ff603f63e3a2dc5e1644e6ee97ac006520cf96f9759a176f311e9f26b7b',26,'Demo supporting document.',1,'2026-08-08 15:30:00'),
(197,189,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_MainContract_v1_DEMO.pdf',1054895,'8155dcf59cf17f4a38ede198adfa9ba7e830df0b70e91506b19ac2d19a999de7',30,'Demo initial version.',1,'2026-07-12 12:00:00'),
(198,190,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_BankGuarantee_v1_DEMO.pdf',1054906,'7c1e10af936d48b4971758fd0eba975e0034ec3e56b2f55c6282e02d4d278b37',30,'Demo supporting document.',1,'2026-07-20 15:30:00'),
(199,191,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_Other_v1_DEMO.pdf',1054867,'493a4e6037488f2fdfac708b51a58265825eebc372e89cccb2465b5d7966ce5a',30,'Demo supporting document.',1,'2026-07-26 15:30:00'),
(200,192,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_MainContract_v1_DEMO.pdf',1054929,'d61e7999c4241d7839fc3bd4e7d1700a12b25e3e2827cb9b4672cf3c38a99f9a',29,'Demo initial version.',1,'2025-04-29 12:00:00'),
(201,193,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_Other_v1_DEMO.pdf',1054901,'1e67cb282c351bbd77eb6e9d40d30e0cc44b950de34aeb995295baa8eb69429c',29,'Demo supporting document.',1,'2025-05-07 15:30:00'),
(202,194,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_MainContract_v1_DEMO.pdf',1055054,'d3b121d08faffff44bf9acf455087c565bd3370d868899c43fa5070f5e921ddc',25,'Demo initial version.',1,'2025-04-28 12:00:00'),
(203,195,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_Appendix_v1_DEMO.pdf',1055054,'122163344ff06293f0ee78bd087dbcf678f78b01b1c4282e91b501b56220d45d',25,'Demo supporting document.',1,'2025-05-06 15:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(14,'VNM-DM-001','Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)','Supplier','DMTAX00000001','Số 11 Đường Đồng Khởi (địa chỉ hư cấu), Lâm Đồng','cp01@demo.partner.example','02838000001','Đại diện Hư cấu 1','DEMO-FICTIONAL-BL-0001','Active',NULL,'DM-PRC-01','2026-05-08 09:15:00','DM-ADM-01','2026-05-11 11:30:00'),
(15,'VNM-DM-002','Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)','Supplier','DMTAX00000002','Số 12 Đường Đồng Khởi (địa chỉ hư cấu), Sóc Trăng','cp02@demo.partner.example','02838000002','Đại diện Hư cấu 2','DEMO-FICTIONAL-BL-0002','Active',NULL,'DM-PRC-01','2026-05-11 09:15:00','DM-ADM-01','2026-05-14 11:30:00'),
(16,'VNM-DM-003','Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)','Supplier','DMTAX00000003','Số 13 Đường Đồng Khởi (địa chỉ hư cấu), Gia Lai','cp03@demo.partner.example','02838000003','Đại diện Hư cấu 3','DEMO-FICTIONAL-BL-0003','Active',NULL,'DM-PRC-01','2026-05-14 09:15:00','DM-ADM-01','2026-05-17 11:30:00'),
(17,'VNM-DM-004','Bao bì Sinh học Xanh Việt (Demo)','Supplier','DMTAX00000004','Số 14 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp04@demo.partner.example','02838000004','Đại diện Hư cấu 4','DEMO-FICTIONAL-BL-0004','Active',NULL,'DM-PRC-01','2026-05-17 09:15:00','DM-ADM-01','2026-05-20 11:30:00'),
(18,'VNM-DM-005','Công ty TNHH Bao bì Giấy Tân Tiến (Demo)','Supplier','DMTAX00000005','Số 15 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp05@demo.partner.example','02838000005','Đại diện Hư cấu 5','DEMO-FICTIONAL-BL-0005','Active',NULL,'DM-PRC-01','2026-05-20 09:15:00','DM-ADM-01','2026-05-23 11:30:00'),
(19,'VNM-DM-006','Nhựa Kỹ thuật Sài Gòn Xanh (Demo)','Supplier','DMTAX00000006','Số 16 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp06@demo.partner.example','02838000006','Đại diện Hư cấu 6','DEMO-FICTIONAL-BL-0006','Active',NULL,'DM-PRC-01','2026-05-23 09:15:00','DM-ADM-01','2026-05-26 11:30:00'),
(20,'VNM-DM-007','Vận tải Lạnh Miền Nam Xanh (Demo)','ServiceProvider','DMTAX00000007','Số 17 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp07@demo.partner.example','02838000007','Đại diện Hư cấu 7','DEMO-FICTIONAL-BL-0007','Active',NULL,'DM-PRC-01','2026-05-26 09:15:00','DM-ADM-01','2026-05-29 11:30:00'),
(21,'VNM-DM-008','Logistics Đường biển Hải Phòng Xanh (Demo)','ServiceProvider','DMTAX00000008','Số 18 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp08@demo.partner.example','02838000008','Đại diện Hư cấu 8','DEMO-FICTIONAL-BL-0008','Active',NULL,'DM-PRC-01','2026-05-29 09:15:00','DM-ADM-01','2026-06-01 11:30:00'),
(22,'VNM-DM-009','Kho vận Thông minh Bình Dương (Demo)','ServiceProvider','DMTAX00000009','Số 19 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp09@demo.partner.example','02838000009','Đại diện Hư cấu 9','DEMO-FICTIONAL-BL-0009','Active',NULL,'DM-PRC-01','2026-06-01 09:15:00','DM-ADM-01','2026-06-04 11:30:00'),
(23,'VNM-DM-010','Giao nhận Hàng không Tân Sơn Xanh (Demo)','ServiceProvider','DMTAX00000010','Số 20 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp10@demo.partner.example','02838000010','Đại diện Hư cấu 10','DEMO-FICTIONAL-BL-0010','Active',NULL,'DM-PRC-01','2026-06-04 09:15:00','DM-ADM-01','2026-06-07 11:30:00'),
(24,'VNM-DM-011','Thiết bị Chế biến Sữa Toàn Cầu (Demo)','Supplier','DMTAX00000011','Số 21 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp11@demo.partner.example','02838000011','Đại diện Hư cấu 11','DEMO-FICTIONAL-BL-0011','Active',NULL,'DM-PRC-01','2026-06-07 09:15:00','DM-ADM-01','2026-06-10 11:30:00'),
(25,'VNM-DM-012','Cơ khí Chính xác Đà Nẵng Xanh (Demo)','Supplier','DMTAX00000012','Số 22 Đường Đồng Khởi (địa chỉ hư cấu), Đà Nẵng','cp12@demo.partner.example','02838000012','Đại diện Hư cấu 12','DEMO-FICTIONAL-BL-0012','Active',NULL,'DM-PRC-01','2026-06-10 09:15:00','DM-ADM-01','2026-06-13 11:30:00'),
(26,'VNM-DM-013','Thiết bị Làm lạnh Công nghiệp Việt (Demo)','Supplier','DMTAX00000013','Số 23 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp13@demo.partner.example','02838000013','Đại diện Hư cấu 13','DEMO-FICTIONAL-BL-0013','Active',NULL,'DM-PRC-01','2026-06-13 09:15:00','DM-ADM-01','2026-06-16 11:30:00'),
(27,'VNM-DM-014','Bảo trì Công nghiệp Thăng Long Xanh (Demo)','ServiceProvider','DMTAX00000014','Số 24 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp14@demo.partner.example','02838000014','Đại diện Hư cấu 14','DEMO-FICTIONAL-BL-0014','Active',NULL,'DM-PRC-01','2026-06-16 09:15:00','DM-ADM-01','2026-06-19 11:30:00'),
(28,'VNM-DM-015','Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)','ServiceProvider','DMTAX00000015','Số 25 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp15@demo.partner.example','02838000015','Đại diện Hư cấu 15','DEMO-FICTIONAL-BL-0015','Active',NULL,'DM-PRC-01','2026-06-19 09:15:00','DM-ADM-01','2026-06-22 11:30:00'),
(29,'VNM-DM-016','Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)','ServiceProvider','DMTAX00000016','Số 26 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp16@demo.partner.example','02838000016','Đại diện Hư cấu 16','DEMO-FICTIONAL-BL-0016','Active',NULL,'DM-PRC-01','2026-06-22 09:15:00','DM-ADM-01','2026-06-25 11:30:00'),
(30,'VNM-DM-017','Công nghệ Phần mềm Sao Mai (Demo)','ServiceProvider','DMTAX00000017','Số 27 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp17@demo.partner.example','02838000017','Đại diện Hư cấu 17','DEMO-FICTIONAL-BL-0017','Active',NULL,'DM-PRC-01','2026-06-25 09:15:00','DM-ADM-01','2026-06-28 11:30:00'),
(31,'VNM-DM-018','Giải pháp Dữ liệu Đám mây Việt (Demo)','ServiceProvider','DMTAX00000018','Số 28 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp18@demo.partner.example','02838000018','Đại diện Hư cấu 18','DEMO-FICTIONAL-BL-0018','Active',NULL,'DM-PRC-01','2026-06-28 09:15:00','DM-ADM-01','2026-07-01 11:30:00'),
(32,'VNM-DM-019','Tự động hóa Nhà máy Số (Demo)','ServiceProvider','DMTAX00000019','Số 29 Đường Đồng Khởi (địa chỉ hư cấu), Bắc Ninh','cp19@demo.partner.example','02838000019','Đại diện Hư cấu 19','DEMO-FICTIONAL-BL-0019','Active',NULL,'DM-PRC-01','2026-07-01 09:15:00','DM-ADM-01','2026-07-04 11:30:00'),
(33,'VNM-DM-020','An ninh mạng Toàn Cầu Xanh (Demo)','ServiceProvider','DMTAX00000020','Số 30 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp20@demo.partner.example','02838000020','Đại diện Hư cấu 20','DEMO-FICTIONAL-BL-0020','Active',NULL,'DM-PRC-01','2026-07-04 09:15:00','DM-ADM-01','2026-07-07 11:30:00'),
(34,'VNM-DM-021','Truyền thông Thương hiệu Á Châu Xanh (Demo)','ServiceProvider','DMTAX00000021','Số 31 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp21@demo.partner.example','02838000021','Đại diện Hư cấu 21','DEMO-FICTIONAL-BL-0021','Active',NULL,'DM-PRC-01','2026-07-07 09:15:00','DM-ADM-01','2026-07-10 11:30:00'),
(35,'VNM-DM-022','Quảng cáo Số Sáng Tạo Việt (Demo)','ServiceProvider','DMTAX00000022','Số 32 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp22@demo.partner.example','02838000022','Đại diện Hư cấu 22','DEMO-FICTIONAL-BL-0022','Active',NULL,'DM-PRC-01','2026-07-10 09:15:00','DM-ADM-01','2026-07-13 11:30:00'),
(36,'VNM-DM-023','Nghiên cứu Thị trường Nam Á (Demo)','ServiceProvider','DMTAX00000023','Số 33 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp23@demo.partner.example','02838000023','Đại diện Hư cấu 23','DEMO-FICTIONAL-BL-0023','Active',NULL,'DM-PRC-01','2026-07-13 09:15:00','DM-ADM-01','2026-07-16 11:30:00'),
(37,'VNM-DM-024','Kho lạnh Thông minh Long An (Demo)','ServiceProvider','DMTAX00000024','Số 34 Đường Đồng Khởi (địa chỉ hư cấu), Long An','cp24@demo.partner.example','02838000024','Đại diện Hư cấu 24','DEMO-FICTIONAL-BL-0024','Active',NULL,'DM-PRC-01','2026-07-16 09:15:00','DM-ADM-01','2026-07-19 11:30:00'),
(38,'VNM-DM-025','Trung tâm Phân phối Miền Đông (Demo)','ServiceProvider','DMTAX00000025','Số 35 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp25@demo.partner.example','02838000025','Đại diện Hư cấu 25','DEMO-FICTIONAL-BL-0025','Active',NULL,'DM-PRC-01','2026-07-19 09:15:00','DM-ADM-01','2026-07-22 11:30:00'),
(39,'VNM-DM-026','Lưu kho Hàng khô Cần Thơ (Demo)','ServiceProvider','DMTAX00000026','Số 36 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp26@demo.partner.example','02838000026','Đại diện Hư cấu 26','DEMO-FICTIONAL-BL-0026','Active',NULL,'DM-PRC-01','2026-07-22 09:15:00','DM-ADM-01','2026-07-25 11:30:00'),
(40,'VNM-DM-027','Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)','ServiceProvider','DMTAX00000027','Số 37 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp27@demo.partner.example','02838000027','Đại diện Hư cấu 27','DEMO-FICTIONAL-BL-0027','Active',NULL,'DM-PRC-01','2026-07-25 09:15:00','DM-ADM-01','2026-07-28 11:30:00'),
(41,'VNM-DM-028','Phân tích Hóa lý Nguyên liệu Việt (Demo)','ServiceProvider','DMTAX00000028','Số 38 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp28@demo.partner.example','02838000028','Đại diện Hư cấu 28','DEMO-FICTIONAL-BL-0028','Active',NULL,'DM-PRC-01','2026-07-28 09:15:00','DM-ADM-01','2026-07-31 11:30:00'),
(42,'VNM-DM-029','Chứng nhận Chất lượng Quốc tế Xanh (Demo)','ServiceProvider','DMTAX00000029','Số 39 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp29@demo.partner.example','02838000029','Đại diện Hư cấu 29','DEMO-FICTIONAL-BL-0029','Active',NULL,'DM-PRC-01','2026-07-31 09:15:00','DM-ADM-01','2026-08-03 11:30:00'),
(43,'VNM-DM-030','Dịch vụ Hành chính Doanh nghiệp Việt (Demo)','ServiceProvider','DMTAX00000030','Số 40 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp30@demo.partner.example','02838000030','Đại diện Hư cấu 30','DEMO-FICTIONAL-BL-0030','Pending',NULL,'DM-PRC-01','2026-08-03 09:15:00',NULL,NULL),
(44,'VNM-DM-031','Tư vấn Nhân sự & Tiền lương (Demo)','ServiceProvider','DMTAX00000031','Số 41 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp31@demo.partner.example','02838000031','Đại diện Hư cấu 31','DEMO-FICTIONAL-BL-0031','Pending',NULL,'DM-PRC-01','2026-08-06 09:15:00',NULL,NULL),
(45,'VNM-DM-032','Phân phối Khu vực Đông Nam Bộ (Demo)','Customer','DMTAX00000032','Số 42 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp32@demo.partner.example','02838000032','Đại diện Hư cấu 32','DEMO-FICTIONAL-BL-0032','Active',NULL,'DM-PRC-01','2026-08-09 09:15:00','DM-ADM-01','2026-08-12 11:30:00'),
(46,'VNM-DM-033','Phân phối Kênh Hiện đại Miền Tây (Demo)','Customer','DMTAX00000033','Số 43 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp33@demo.partner.example','02838000033','Đại diện Hư cấu 33','DEMO-FICTIONAL-BL-0033','Active',NULL,'DM-PRC-01','2026-08-12 09:15:00','DM-ADM-01','2026-08-15 11:30:00'),
(47,'VNM-DM-034','Phân phối Kênh Truyền thống Miền Bắc (Demo)','Customer','DMTAX00000034','Số 44 Đường Đồng Khởi (địa chỉ hư cấu), Hải Dương','cp34@demo.partner.example','02838000034','Đại diện Hư cấu 34','DEMO-FICTIONAL-BL-0034','Rejected','Demo record: business license documentation incomplete.','DM-PRC-01','2026-08-15 09:15:00','DM-ADM-01','2026-08-18 11:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(4,'Finance & Accounting','Demonstration department created by the demo seeder.'),
(5,'Marketing & Communications','Demonstration department created by the demo seeder.'),
(6,'Quality Assurance','Demonstration department created by the demo seeder.'),
(7,'IT & Digital','Demonstration department created by the demo seeder.');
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(7,1,'VNPT SmartCA – Demo Partner 01','DEMO-SEED-0001','CN=VNPT SmartCA – Demo Partner 01, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,33,'2026-04-15 08:00:00','2029-03-10 18:00:00','Active',NULL,NULL,19,'2026-04-15 08:05:00','2026-04-15 08:05:00'),
(8,2,'Viettel MySign – Demo Partner 02','DEMO-SEED-0002','CN=Viettel MySign – Demo Partner 02, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,34,'2026-05-15 08:00:00','2029-01-09 18:00:00','Active',NULL,NULL,19,'2026-05-15 08:05:00','2026-05-15 08:05:00'),
(9,1,'VNPT SmartCA – Demo Partner 03','DEMO-SEED-0003','CN=VNPT SmartCA – Demo Partner 03, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,35,'2026-06-14 08:00:00','2028-11-10 18:00:00','Active',NULL,NULL,19,'2026-06-14 08:05:00','2026-06-14 08:05:00'),
(10,2,'Viettel MySign – Demo Partner 04','DEMO-SEED-0004','CN=Viettel MySign – Demo Partner 04, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,36,'2026-07-04 08:00:00','2028-10-21 18:00:00','Active',NULL,NULL,19,'2026-07-04 08:05:00','2026-07-04 08:05:00'),
(11,1,'VNPT SmartCA – Demo Admin','DEMO-SEED-0005','CN=VNPT SmartCA – Demo Admin, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,19,'2026-02-14 08:00:00','2029-05-29 18:00:00','Active',NULL,NULL,19,'2026-02-14 08:05:00','2026-02-14 08:05:00'),
(12,2,'Viettel MySign – Demo Manager','DEMO-SEED-0006','CN=Viettel MySign – Demo Manager, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,20,'2026-02-24 08:00:00','2029-05-09 18:00:00','Active',NULL,NULL,19,'2026-02-24 08:05:00','2026-02-24 08:05:00'),
(13,1,'VNPT SmartCA – Demo Shared Signer','DEMO-SEED-0007','CN=VNPT SmartCA – Demo Shared Signer, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-07-14 08:00:00','2028-08-02 18:00:00','Active',NULL,NULL,19,'2026-07-14 08:05:00','2026-07-14 08:05:00'),
(14,1,'VNPT SmartCA – Demo Expired Certificate','DEMO-SEED-0008','CN=VNPT SmartCA – Demo Expired Certificate, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2024-06-24 08:00:00','2026-06-14 18:00:00','Active',NULL,NULL,19,'2024-06-24 08:05:00','2024-06-24 08:05:00'),
(15,1,'VNPT SmartCA – Demo Certificate to Revoke','DEMO-SEED-0009','CN=VNPT SmartCA – Demo Certificate to Revoke, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-08-13 08:00:00','2028-04-24 18:00:00','Revoked','2026-11-05 09:00:00','Demo scenario: certificate revoked before confirmation.',19,'2026-08-13 08:05:00','2026-12-11 21:21:08');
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrecord`
--

LOCK TABLES `digitalsigningrecord` WRITE;
/*!40000 ALTER TABLE `digitalsigningrecord` DISABLE KEYS */;
INSERT INTO `digitalsigningrecord` VALUES
(1,1,7,33,'Phạm Đức Long','Giám đốc Điều hành','external','2026-11-21 14:30:00','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','DEMO-592BE6864BB3C9A748F19B508DE354C4896082B74A96279C441E99AFCF7ABDD7','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00001_demo_20261211_152105_c6e4ce.pdf','b12cc080b05df7a6dcf08407638a1039c3cdafc59de0112325b4f272b65fe11e','Integrity Verified (Demo)','2026-11-21 14:30:00','2026-12-11 21:21:05'),
(2,2,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-11-12 14:30:00','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','DEMO-3DB7BF9CEE191D7D93FD4310532A46EF3A9D46B4F49015C241F0D743085CED22','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00002_demo_20261211_152105_f7ec08.pdf','4923d0e01bd59869ef1c2da95bd82afdc508b21d734dd71cfcbd8a78ad0271c1','Integrity Verified (Demo)','2026-11-12 14:30:00','2026-12-11 21:21:05'),
(3,3,12,20,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-11-03 14:30:00','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','DEMO-E94CF39DDE53F5A9DB2DBA31271354541BC975FF4DBF04ED4095505368C5F5CB','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00003_demo_20261211_152105_2d5622.pdf','e21d97e9829ed356e513f56d267bd21feb7360d79c1e4dd45362ca890db98629','Integrity Verified (Demo)','2026-11-03 14:30:00','2026-12-11 21:21:05'),
(4,4,8,34,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','external','2026-10-25 14:30:00','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','DEMO-85E6788EDC9000AFF15FD61179C7F3BB139D4378CFDA732C4264B845C400FB07','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00004_demo_20261211_152106_c1aa90.pdf','91e3af04d98f8041f94c4031081e2fc64b3f7e5f2803ba7affe666bb41f5c955','Integrity Verified (Demo)','2026-10-25 14:30:00','2026-12-11 21:21:06'),
(5,5,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-10-16 14:30:00','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','DEMO-81E53E5C892C7C988283E83F98B2103696690F6089D73F31BD8281A7B4A227EC','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00005_demo_20261211_152106_c55e9a.pdf','0a3910a9f6be6ba1ea55fb5eac3a362c8fc7c14c55ce05bcbe6732d9f213b83f','Integrity Verified (Demo)','2026-10-16 14:30:00','2026-12-11 21:21:06'),
(6,6,12,20,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-10-07 14:30:00','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','DEMO-5152D1A141A9DED532447473811961CD50AA08DB25FD6956A1B43F5A86F42BF8','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00006_demo_20261211_152106_8086e1.pdf','74a45c1d158dc0826bd8dc119e9bb60aaa8f981bfeefce0fdc6ce09525110366','Integrity Verified (Demo)','2026-10-07 14:30:00','2026-12-11 21:21:06'),
(7,7,9,35,'Trần Văn Sơn','Giám đốc Tài chính','external','2026-09-28 14:30:00','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','DEMO-38A6C9AD86D5225180C5BD0BCD4F738E8DC0E52425FF22C29C313EBD27DD5944','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00007_demo_20261211_152106_c15e4c.pdf','392cf85d6ac877ad4c0bdd12c8d11de0b3977bf5c4c13e21db869c25fb3532b4','Integrity Verified (Demo)','2026-09-28 14:30:00','2026-12-11 21:21:06'),
(8,8,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-09-19 14:30:00','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','DEMO-B5DDBDA2DB9B12A3CC24F627F3F36A2BFD4BAC2AFFAFA92E07BC15B77BF3F74D','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00008_demo_20261211_152106_597e94.pdf','401b0c8bdea886cf767a210eee2973423d87667f869ab29a4fb42b6f669d86c2','Integrity Verified (Demo)','2026-09-19 14:30:00','2026-12-11 21:21:06'),
(9,9,12,20,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-09-10 14:30:00','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','DEMO-44771E3B383EB975BBF9E6CC7921309FAC87A6F75EF347E9DB790DF974F47703','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00009_demo_20261211_152106_28394a.pdf','dc3b26674a8d2949be219f93b35c17e17fa2fc7b16d5536b49880f14e9dafc3a','Integrity Verified (Demo)','2026-09-10 14:30:00','2026-12-11 21:21:06'),
(10,10,10,36,'Lê Thị Mai Anh','Quản lý Hợp đồng','external','2026-09-01 14:30:00','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','DEMO-0846A5DC43DDA1FB09143A3420324FCF12F03EE53A01078A69FC5C6527326400','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00010_demo_20261211_152106_af4078.pdf','34eb4a0894c9ca388790f3bf1cae1ae65ce4d726028eed60a06af49c45b2a44e','Integrity Verified (Demo)','2026-09-01 14:30:00','2026-12-11 21:21:06'),
(11,11,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-08-23 14:30:00','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','DEMO-9AE3AA42EA92CF664B27ECAD0CE568B8CB3199364A3C6C48E0FCAFAFAAB610E4','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00011_demo_20261211_152106_7625f0.pdf','bcc4a0e8102992cf9e7a745367430b1dc49d1b3734959ce79904ab8490763590','Integrity Verified (Demo)','2026-08-23 14:30:00','2026-12-11 21:21:06'),
(12,12,12,20,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-08-14 14:30:00','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','DEMO-67A16035D61B188E3A06975BAED408947D251A767B397481EA18D2452F248020','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00012_demo_20261211_152107_901d40.pdf','e272417b5113cdc57a75d6480ad7cfd45ddf0c02dcedddbcd49bb16cd1fd0bed','Integrity Verified (Demo)','2026-08-14 14:30:00','2026-12-11 21:21:07'),
(13,13,13,37,'Hoàng Minh Quân','Giám đốc Vận hành','external','2026-08-05 14:30:00','c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a','DEMO-8751F544EE2DC130BC37F524CCE3E638F3BDCC9FAECC0231B4A949A750B90037','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00013_demo_20261211_152107_fb4a33.pdf','a360bc580493290cd29e07ee57a678b2f7e27028885372b8c407ed937f5b9e04','Integrity Verified (Demo)','2026-08-05 14:30:00','2026-12-11 21:21:07'),
(14,14,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-27 14:30:00','c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a','DEMO-D53B5A7411C6BD4F4D24B0E09CAFE08C82B0772C5E24677084CCD861B6BE4587','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00014_demo_20261211_152107_fbae05.pdf','30d9e61c53cc7dfbb4a87cfb2bf34607115a46ea764f2aa76a81e74bde6456fe','Integrity Verified (Demo)','2026-07-27 14:30:00','2026-12-11 21:21:07'),
(15,15,13,38,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','external','2026-07-18 14:30:00','32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf','DEMO-2311FDA8A63F863A839EA728B275BE149E500DDC4A5BB2F5D511144775B99F4B','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00015_demo_20261211_152107_139617.pdf','9ae9e9ddb1a4b8de46d7da1a5b9043dc8b7d5cd0f79b160d6ec85ce34b19b7db','Integrity Verified (Demo)','2026-07-18 14:30:00','2026-12-11 21:21:07'),
(16,16,11,19,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-09 14:30:00','32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf','DEMO-E39F77C6F6B66F5F1AF782E2BCA9D6C0FDF24F288C41864BE025C28412D754BD','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00016_demo_20261211_152107_721bf3.pdf','e006d84b131224fe28be3baa7053bc9083f72b94b60b3441d2bd538d91ee639e','Integrity Verified (Demo)','2026-07-09 14:30:00','2026-12-11 21:21:07'),
(17,17,13,39,'Đinh Công Thành','Giám đốc Kỹ thuật','external','2026-06-30 14:30:00','fff68d29495bd1e0ec4b6fddd338a90b979fb4966d38e37708676a5c044e8161','DEMO-F563956AB11CFF2760467A87E2161F731E8374BBFE2BFE5E8C2E9FC76FAAE91E','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00017_demo_20261211_152107_c7dbff.pdf','6bcb0a7563163e1b03598cd161a9f2129ec5ff0d251700b74937124ed55c6670','Integrity Verified (Demo)','2026-06-30 14:30:00','2026-12-11 21:21:07'),
(18,18,13,40,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','external','2026-06-21 14:30:00','d6b7e84a7382794a5b7c6b202bccc092b33535882202491614feca00f1377e93','DEMO-8F00FBB714B63DC67AA8C020A49F327B8B0D191DADE4C22436B9BEB19429E081','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00018_demo_20261211_152107_910c77.pdf','d7dfee6699eb813f300f4d0d4db9bce0a7b3bafc10ac66dd55c9e06895725f68','Integrity Verified (Demo)','2026-06-21 14:30:00','2026-12-11 21:21:07');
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
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrequest`
--

LOCK TABLES `digitalsigningrequest` WRITE;
/*!40000 ALTER TABLE `digitalsigningrequest` DISABLE KEYS */;
INSERT INTO `digitalsigningrequest` VALUES
(1,'DSR-2026-00001',49,68,63,33,'external',7,'Signed','SHA-256','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','file','49:68:33',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-11-21 10:30:00','2026-11-21 14:30:00','2026-11-17 09:15:00','2026-11-21 14:30:00'),
(2,'DSR-2026-00002',49,68,63,19,'internal',11,'Signed','SHA-256','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','file','49:68:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-11-12 10:30:00','2026-11-12 14:30:00','2026-11-08 09:15:00','2026-11-12 14:30:00'),
(3,'DSR-2026-00003',49,68,63,20,'internal',12,'Signed','SHA-256','9d4f3717e96ca77aeae3a3780476fe1a558c8d7db338a3b67961b071b492cc91','file','49:68:20',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-11-03 10:30:00','2026-11-03 14:30:00','2026-10-30 09:15:00','2026-11-03 14:30:00'),
(4,'DSR-2026-00004',50,71,66,34,'external',8,'Signed','SHA-256','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','file','50:71:34',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-10-25 10:30:00','2026-10-25 14:30:00','2026-10-21 09:15:00','2026-10-25 14:30:00'),
(5,'DSR-2026-00005',50,71,66,19,'internal',11,'Signed','SHA-256','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','file','50:71:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-10-16 10:30:00','2026-10-16 14:30:00','2026-10-12 09:15:00','2026-10-16 14:30:00'),
(6,'DSR-2026-00006',50,71,66,20,'internal',12,'Signed','SHA-256','87f87ca6c9ee9df8837bd6685a4d07f9c22e8e003e8a7c9fe1c348f704085548','file','50:71:20',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-10-07 10:30:00','2026-10-07 14:30:00','2026-10-03 09:15:00','2026-10-07 14:30:00'),
(7,'DSR-2026-00007',51,74,69,35,'external',9,'Signed','SHA-256','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','file','51:74:35',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-09-28 10:30:00','2026-09-28 14:30:00','2026-09-24 09:15:00','2026-09-28 14:30:00'),
(8,'DSR-2026-00008',51,74,69,19,'internal',11,'Signed','SHA-256','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','file','51:74:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-09-19 10:30:00','2026-09-19 14:30:00','2026-09-15 09:15:00','2026-09-19 14:30:00'),
(9,'DSR-2026-00009',51,74,69,20,'internal',12,'Signed','SHA-256','bbb13120f1cdf199249aa3301c10f14f4fe3e29a7437960332ffeff23c3b393e','file','51:74:20',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-09-10 10:30:00','2026-09-10 14:30:00','2026-09-06 09:15:00','2026-09-10 14:30:00'),
(10,'DSR-2026-00010',52,77,72,36,'external',10,'Signed','SHA-256','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','file','52:77:36',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-09-01 10:30:00','2026-09-01 14:30:00','2026-08-28 09:15:00','2026-09-01 14:30:00'),
(11,'DSR-2026-00011',52,77,72,19,'internal',11,'Signed','SHA-256','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','file','52:77:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-08-23 10:30:00','2026-08-23 14:30:00','2026-08-19 09:15:00','2026-08-23 14:30:00'),
(12,'DSR-2026-00012',52,77,72,20,'internal',12,'Signed','SHA-256','3e8fb1b4ac2a3cfa2b81e1d53a10a3b76e08893c9cf02b69d7bf9e149afdd1b8','file','52:77:20',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-08-14 10:30:00','2026-08-14 14:30:00','2026-08-10 09:15:00','2026-08-14 14:30:00'),
(13,'DSR-2026-00013',53,80,75,37,'external',13,'Signed','SHA-256','c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a','file','53:80:37',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-08-05 10:30:00','2026-08-05 14:30:00','2026-08-01 09:15:00','2026-08-05 14:30:00'),
(14,'DSR-2026-00014',53,80,75,19,'internal',11,'Signed','SHA-256','c47db351f8ff8d554820472ed18beaf55fa748f69e8c02af55114bbadb0c661a','file','53:80:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-07-27 10:30:00','2026-07-27 14:30:00','2026-07-23 09:15:00','2026-07-27 14:30:00'),
(15,'DSR-2026-00015',54,83,78,38,'external',13,'Signed','SHA-256','32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf','file','54:83:38',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-07-18 10:30:00','2026-07-18 14:30:00','2026-07-14 09:15:00','2026-07-18 14:30:00'),
(16,'DSR-2026-00016',54,83,78,19,'internal',11,'Signed','SHA-256','32e2c3ffa7904aa8811469a6614e58b29db3e2008ddec9d97b8fcda07764f7bf','file','54:83:19',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-07-09 10:30:00','2026-07-09 14:30:00','2026-07-05 09:15:00','2026-07-09 14:30:00'),
(17,'DSR-2026-00017',55,86,81,39,'external',13,'Signed','SHA-256','fff68d29495bd1e0ec4b6fddd338a90b979fb4966d38e37708676a5c044e8161','file','55:86:39',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-06-30 10:30:00','2026-06-30 14:30:00','2026-06-26 09:15:00','2026-06-30 14:30:00'),
(18,'DSR-2026-00018',56,89,84,40,'external',13,'Signed','SHA-256','d6b7e84a7382794a5b7c6b202bccc092b33535882202491614feca00f1377e93','file','56:89:40',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',19,'2026-06-21 10:30:00','2026-06-21 14:30:00','2026-06-17 09:15:00','2026-06-21 14:30:00'),
(19,'DSR-2026-00019',57,92,87,33,'external',7,'Pending','SHA-256','a4e11f1b083cc24d6d4b8dde588747daa76b56086c417bfab1f595c39b51a459','file','57:92:33',NULL,NULL,19,NULL,NULL,'2026-12-07 09:15:00','2026-12-07 09:15:00'),
(20,'DSR-2026-00020',58,94,89,34,'external',8,'Pending','SHA-256','eefd00803d19824f92deb575db9726138ea958b495d33f05b419fd0a50ef217e','file','58:94:34',NULL,NULL,19,NULL,NULL,'2026-12-06 09:15:00','2026-12-06 09:15:00'),
(21,'DSR-2026-00021',59,96,91,35,'external',9,'Pending','SHA-256','d132506c8d906b6907eabc1ffdb3daee18ab49136f8bbd038aa91278b233acf9','file','59:96:35',NULL,NULL,19,NULL,NULL,'2026-12-09 09:15:00','2026-12-09 09:15:00'),
(22,'DSR-2026-00022',60,98,93,36,'external',10,'Pending','SHA-256','f65be9297c30551e214c53f96f6258ec0894931255d93ba2e2fa32a0e0af8007','file','60:98:36',NULL,NULL,19,NULL,NULL,'2026-12-08 09:15:00','2026-12-08 09:15:00'),
(23,'DSR-2026-00023',61,100,95,37,'external',13,'AwaitingConfirmation','SHA-256','05964ee6dc520d336d3473a4333a0a7da92204b796602b89b90197f0b5f22daf','file','61:100:37',NULL,NULL,19,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(24,'DSR-2026-00024',62,103,98,38,'external',13,'AwaitingConfirmation','SHA-256','5862e6655f9f5ba09824fdd58015eab90d9acc63cfb9d7191e90a9e1c1175303','file','62:103:38',NULL,NULL,19,NULL,NULL,'2026-12-05 09:15:00','2026-12-06 10:20:00'),
(25,'DSR-2026-00025',63,106,101,39,'external',13,'AwaitingConfirmation','SHA-256','7d89fdc6e7e345d047c02670c177e2c388b5be890821d0e74d07915313e68cd1','file','63:106:39',NULL,NULL,19,NULL,NULL,'2026-12-07 09:15:00','2026-12-08 10:20:00'),
(26,'DSR-2026-00026',64,109,104,40,'external',13,'AwaitingConfirmation','SHA-256','72142d9b13f5bb11f87a549c346e0d0fed73ef7ec2e8421001ff472ab9198e3d','file','64:109:40',NULL,NULL,19,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(27,'DSR-2026-00027',65,112,107,33,'external',7,'Rejected','SHA-256','954c03f0a481c0e9e270acffd2ecb4fa0f0b85ffeac1c5b57d22b8f9c62a3a4d','file',NULL,NULL,'Demo: the counterparty declined the simulated signing request.',19,'2026-11-19 10:30:00','2026-11-19 11:00:00','2026-11-14 09:15:00','2026-11-19 11:00:00'),
(28,'DSR-2026-00028',66,114,109,37,'external',15,'Failed','SHA-256','da56519291162f9089ff0e680263c9f2301da03f3e502f517746161c585815cc','file',NULL,'This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.',NULL,19,'2026-11-06 10:30:00','2026-11-06 12:00:00','2026-10-31 09:15:00','2026-11-06 12:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(35,38,'MainContract','[DEMO] VM-2026-017 – Main Agreement',1,'2026-11-26 11:00:00'),
(36,38,'BankGuarantee','[DEMO] VM-2026-017 – Bank Guarantee Confirmation',1,'2026-12-04 15:00:00'),
(37,38,'Other','[DEMO] VM-2026-017 – Compliance & Reporting Schedule',0,'2026-12-10 15:00:00'),
(38,39,'MainContract','[DEMO] VM-2026-018 – Main Agreement',1,'2026-11-21 11:00:00'),
(39,39,'Other','[DEMO] VM-2026-018 – Compliance & Reporting Schedule',0,'2026-11-29 15:00:00'),
(40,39,'Appendix','[DEMO] VM-2026-018 – Appendix A – Commercial Terms',1,'2026-12-05 15:00:00'),
(41,40,'MainContract','[DEMO] VM-2026-019 – Main Agreement',1,'2026-11-16 11:00:00'),
(42,40,'Appendix','[DEMO] VM-2026-019 – Appendix A – Commercial Terms',1,'2026-11-24 15:00:00'),
(43,40,'CargoInsurance','[DEMO] VM-2026-019 – Cargo & Liability Insurance Certificate',1,'2026-11-30 15:00:00'),
(44,41,'MainContract','[DEMO] VM-2026-020 – Main Agreement',1,'2026-11-11 11:00:00'),
(45,41,'CargoInsurance','[DEMO] VM-2026-020 – Cargo & Liability Insurance Certificate',1,'2026-11-19 15:00:00'),
(46,41,'FoodSafetyCert','[DEMO] VM-2026-020 – Food Safety Management Certificate',1,'2026-11-25 15:00:00'),
(47,42,'MainContract','[DEMO] VM-2026-021 – Main Agreement',1,'2026-11-06 11:00:00'),
(48,42,'FoodSafetyCert','[DEMO] VM-2026-021 – Food Safety Management Certificate',1,'2026-11-14 15:00:00'),
(49,42,'BankGuarantee','[DEMO] VM-2026-021 – Bank Guarantee Confirmation',1,'2026-11-20 15:00:00'),
(50,43,'MainContract','[DEMO] VM-2026-022 – Main Agreement',1,'2026-10-27 11:00:00'),
(51,43,'BankGuarantee','[DEMO] VM-2026-022 – Bank Guarantee Confirmation',1,'2026-11-04 15:00:00'),
(52,43,'Other','[DEMO] VM-2026-022 – Compliance & Reporting Schedule',0,'2026-11-10 15:00:00'),
(53,44,'MainContract','[DEMO] VM-2026-023 – Main Agreement',1,'2026-10-16 11:00:00'),
(54,44,'Other','[DEMO] VM-2026-023 – Compliance & Reporting Schedule',0,'2026-10-24 15:00:00'),
(55,45,'MainContract','[DEMO] VM-2026-024 – Main Agreement',1,'2026-10-11 11:00:00'),
(56,45,'Appendix','[DEMO] VM-2026-024 – Appendix A – Commercial Terms',1,'2026-10-19 15:00:00'),
(57,46,'MainContract','[DEMO] VM-2026-025 – Main Agreement',1,'2026-10-06 11:00:00'),
(58,46,'CargoInsurance','[DEMO] VM-2026-025 – Cargo & Liability Insurance Certificate',1,'2026-10-14 15:00:00'),
(59,47,'MainContract','[DEMO] VM-2026-026 – Main Agreement',1,'2026-10-01 11:00:00'),
(60,47,'FoodSafetyCert','[DEMO] VM-2026-026 – Food Safety Management Certificate',1,'2026-10-09 15:00:00'),
(61,48,'MainContract','[DEMO] VM-2026-027 – Main Agreement',1,'2026-09-21 11:00:00'),
(62,48,'BankGuarantee','[DEMO] VM-2026-027 – Bank Guarantee Confirmation',1,'2026-09-29 15:00:00'),
(63,49,'MainContract','[DEMO] VM-2026-028 – Main Agreement',1,'2026-06-21 11:00:00'),
(64,49,'Other','[DEMO] VM-2026-028 – Compliance & Reporting Schedule',0,'2026-06-29 15:00:00'),
(65,49,'Appendix','[DEMO] VM-2026-028 – Appendix A – Commercial Terms',1,'2026-07-05 15:00:00'),
(66,50,'MainContract','[DEMO] VM-2026-029 – Main Agreement',1,'2026-06-12 11:00:00'),
(67,50,'Appendix','[DEMO] VM-2026-029 – Appendix A – Commercial Terms',1,'2026-06-20 15:00:00'),
(68,50,'CargoInsurance','[DEMO] VM-2026-029 – Cargo & Liability Insurance Certificate',1,'2026-06-26 15:00:00'),
(69,51,'MainContract','[DEMO] VM-2026-030 – Main Agreement',1,'2026-06-03 11:00:00'),
(70,51,'CargoInsurance','[DEMO] VM-2026-030 – Cargo & Liability Insurance Certificate',1,'2026-06-11 15:00:00'),
(71,51,'FoodSafetyCert','[DEMO] VM-2026-030 – Food Safety Management Certificate',1,'2026-06-17 15:00:00'),
(72,52,'MainContract','[DEMO] VM-2026-031 – Main Agreement',1,'2026-05-25 11:00:00'),
(73,52,'FoodSafetyCert','[DEMO] VM-2026-031 – Food Safety Management Certificate',1,'2026-06-02 15:00:00'),
(74,52,'BankGuarantee','[DEMO] VM-2026-031 – Bank Guarantee Confirmation',1,'2026-06-08 15:00:00'),
(75,53,'MainContract','[DEMO] VM-2026-032 – Main Agreement',1,'2026-05-16 11:00:00'),
(76,53,'BankGuarantee','[DEMO] VM-2026-032 – Bank Guarantee Confirmation',1,'2026-05-24 15:00:00'),
(77,53,'Other','[DEMO] VM-2026-032 – Compliance & Reporting Schedule',0,'2026-05-30 15:00:00'),
(78,54,'MainContract','[DEMO] VM-2026-033 – Main Agreement',1,'2026-05-07 11:00:00'),
(79,54,'Other','[DEMO] VM-2026-033 – Compliance & Reporting Schedule',0,'2026-05-15 15:00:00'),
(80,54,'Appendix','[DEMO] VM-2026-033 – Appendix A – Commercial Terms',1,'2026-05-21 15:00:00'),
(81,55,'MainContract','[DEMO] VM-2026-034 – Main Agreement',1,'2026-04-28 11:00:00'),
(82,55,'Appendix','[DEMO] VM-2026-034 – Appendix A – Commercial Terms',1,'2026-05-06 15:00:00'),
(83,55,'CargoInsurance','[DEMO] VM-2026-034 – Cargo & Liability Insurance Certificate',1,'2026-05-12 15:00:00'),
(84,56,'MainContract','[DEMO] VM-2026-035 – Main Agreement',1,'2026-04-19 11:00:00'),
(85,56,'CargoInsurance','[DEMO] VM-2026-035 – Cargo & Liability Insurance Certificate',1,'2026-04-27 15:00:00'),
(86,56,'FoodSafetyCert','[DEMO] VM-2026-035 – Food Safety Management Certificate',1,'2026-05-03 15:00:00'),
(87,57,'MainContract','[DEMO] VM-2026-036 – Main Agreement',1,'2026-09-28 11:00:00'),
(88,57,'FoodSafetyCert','[DEMO] VM-2026-036 – Food Safety Management Certificate',1,'2026-10-06 15:00:00'),
(89,58,'MainContract','[DEMO] VM-2026-037 – Main Agreement',1,'2026-09-26 11:00:00'),
(90,58,'BankGuarantee','[DEMO] VM-2026-037 – Bank Guarantee Confirmation',1,'2026-10-04 15:00:00'),
(91,59,'MainContract','[DEMO] VM-2026-038 – Main Agreement',1,'2026-09-24 11:00:00'),
(92,59,'Other','[DEMO] VM-2026-038 – Compliance & Reporting Schedule',0,'2026-10-02 15:00:00'),
(93,60,'MainContract','[DEMO] VM-2026-039 – Main Agreement',1,'2026-09-22 11:00:00'),
(94,60,'Appendix','[DEMO] VM-2026-039 – Appendix A – Commercial Terms',1,'2026-09-30 15:00:00'),
(95,61,'MainContract','[DEMO] VM-2026-040 – Main Agreement',1,'2026-09-20 11:00:00'),
(96,61,'CargoInsurance','[DEMO] VM-2026-040 – Cargo & Liability Insurance Certificate',1,'2026-09-28 15:00:00'),
(97,61,'FoodSafetyCert','[DEMO] VM-2026-040 – Food Safety Management Certificate',1,'2026-10-04 15:00:00'),
(98,62,'MainContract','[DEMO] VM-2026-041 – Main Agreement',1,'2026-09-18 11:00:00'),
(99,62,'FoodSafetyCert','[DEMO] VM-2026-041 – Food Safety Management Certificate',1,'2026-09-26 15:00:00'),
(100,62,'BankGuarantee','[DEMO] VM-2026-041 – Bank Guarantee Confirmation',1,'2026-10-02 15:00:00'),
(101,63,'MainContract','[DEMO] VM-2026-042 – Main Agreement',1,'2026-09-16 11:00:00'),
(102,63,'BankGuarantee','[DEMO] VM-2026-042 – Bank Guarantee Confirmation',1,'2026-09-24 15:00:00'),
(103,63,'Other','[DEMO] VM-2026-042 – Compliance & Reporting Schedule',0,'2026-09-30 15:00:00'),
(104,64,'MainContract','[DEMO] VM-2026-043 – Main Agreement',1,'2026-09-14 11:00:00'),
(105,64,'Other','[DEMO] VM-2026-043 – Compliance & Reporting Schedule',0,'2026-09-22 15:00:00'),
(106,64,'Appendix','[DEMO] VM-2026-043 – Appendix A – Commercial Terms',1,'2026-09-28 15:00:00'),
(107,65,'MainContract','[DEMO] VM-2026-044 – Main Agreement',1,'2026-09-12 11:00:00'),
(108,65,'Appendix','[DEMO] VM-2026-044 – Appendix A – Commercial Terms',1,'2026-09-20 15:00:00'),
(109,66,'MainContract','[DEMO] VM-2026-045 – Main Agreement',1,'2026-09-10 11:00:00'),
(110,66,'CargoInsurance','[DEMO] VM-2026-045 – Cargo & Liability Insurance Certificate',1,'2026-09-18 15:00:00'),
(111,66,'FoodSafetyCert','[DEMO] VM-2026-045 – Food Safety Management Certificate',1,'2026-09-24 15:00:00'),
(112,67,'MainContract','[DEMO] VM-2026-046 – Main Agreement',0,'2025-11-12 11:00:00'),
(113,68,'MainContract','[DEMO] VM-2026-047 – Main Agreement',0,'2025-10-30 11:00:00'),
(114,69,'MainContract','[DEMO] VM-2026-048 – Main Agreement',0,'2025-10-17 11:00:00'),
(115,70,'MainContract','[DEMO] VM-2026-049 – Main Agreement',0,'2026-11-28 11:00:00'),
(116,71,'MainContract','[DEMO] VM-2026-050 – Main Agreement',0,'2026-11-15 11:00:00'),
(117,72,'MainContract','[DEMO] VM-2026-051 – Main Agreement',0,'2026-11-02 11:00:00'),
(118,73,'MainContract','[DEMO] VM-2026-052 – Main Agreement',0,'2026-10-20 11:00:00'),
(119,74,'MainContract','[DEMO] VM-2026-053 – Main Agreement',0,'2026-10-07 11:00:00'),
(120,75,'MainContract','[DEMO] VM-2026-054 – Main Agreement',0,'2026-09-24 11:00:00'),
(121,76,'MainContract','[DEMO] VM-2026-055 – Main Agreement',0,'2026-09-11 11:00:00'),
(122,77,'MainContract','[DEMO] VM-2026-056 – Main Agreement',0,'2026-08-29 11:00:00'),
(123,78,'MainContract','[DEMO] VM-2026-057 – Main Agreement',0,'2026-08-16 11:00:00'),
(124,79,'MainContract','[DEMO] VM-2026-058 – Main Agreement',0,'2026-08-03 11:00:00'),
(125,80,'MainContract','[DEMO] VM-2026-059 – Main Agreement',0,'2026-07-21 11:00:00'),
(126,81,'MainContract','[DEMO] VM-2026-060 – Main Agreement',0,'2026-07-08 11:00:00'),
(127,82,'MainContract','[DEMO] VM-2026-061 – Main Agreement',0,'2026-06-25 11:00:00'),
(128,83,'MainContract','[DEMO] VM-2026-062 – Main Agreement',0,'2026-06-12 11:00:00'),
(129,84,'MainContract','[DEMO] VM-2026-063 – Main Agreement',0,'2026-05-30 11:00:00'),
(130,85,'MainContract','[DEMO] VM-2026-064 – Main Agreement',0,'2026-05-17 11:00:00'),
(131,85,'Appendix','[DEMO] VM-2026-064 – Appendix A – Commercial Terms',0,'2026-05-25 15:00:00'),
(132,86,'MainContract','[DEMO] VM-2026-065 – Main Agreement',0,'2026-05-04 11:00:00'),
(133,86,'CargoInsurance','[DEMO] VM-2026-065 – Cargo & Liability Insurance Certificate',0,'2026-05-12 15:00:00'),
(134,87,'MainContract','[DEMO] VM-2026-066 – Main Agreement',0,'2026-04-21 11:00:00'),
(135,87,'FoodSafetyCert','[DEMO] VM-2026-066 – Food Safety Management Certificate',0,'2026-04-29 15:00:00'),
(136,88,'MainContract','[DEMO] VM-2026-067 – Main Agreement',0,'2026-04-08 11:00:00'),
(137,88,'BankGuarantee','[DEMO] VM-2026-067 – Bank Guarantee Confirmation',0,'2026-04-16 15:00:00'),
(138,89,'MainContract','[DEMO] VM-2026-068 – Main Agreement',0,'2026-03-26 11:00:00'),
(139,89,'Other','[DEMO] VM-2026-068 – Compliance & Reporting Schedule',0,'2026-04-03 15:00:00'),
(140,90,'MainContract','[DEMO] VM-2026-069 – Main Agreement',0,'2026-03-13 11:00:00'),
(141,90,'Appendix','[DEMO] VM-2026-069 – Appendix A – Commercial Terms',0,'2026-03-21 15:00:00'),
(142,91,'MainContract','[DEMO] VM-2026-070 – Main Agreement',0,'2026-02-28 11:00:00'),
(143,91,'CargoInsurance','[DEMO] VM-2026-070 – Cargo & Liability Insurance Certificate',0,'2026-03-08 15:00:00'),
(144,92,'MainContract','[DEMO] VM-2026-071 – Main Agreement',0,'2026-02-15 11:00:00'),
(145,92,'FoodSafetyCert','[DEMO] VM-2026-071 – Food Safety Management Certificate',0,'2026-02-23 15:00:00'),
(146,93,'MainContract','[DEMO] VM-2026-072 – Main Agreement',0,'2026-02-02 11:00:00'),
(147,93,'BankGuarantee','[DEMO] VM-2026-072 – Bank Guarantee Confirmation',0,'2026-02-10 15:00:00'),
(148,94,'MainContract','[DEMO] VM-2026-073 – Main Agreement',0,'2026-01-20 11:00:00'),
(149,95,'MainContract','[DEMO] VM-2026-074 – Main Agreement',0,'2026-01-07 11:00:00'),
(150,96,'MainContract','[DEMO] VM-2026-075 – Main Agreement',0,'2025-12-25 11:00:00'),
(151,97,'MainContract','[DEMO] VM-2026-076 – Main Agreement',0,'2025-12-12 11:00:00'),
(152,98,'MainContract','[DEMO] VM-2026-077 – Main Agreement',0,'2025-11-29 11:00:00'),
(153,99,'MainContract','[DEMO] VM-2026-078 – Main Agreement',0,'2025-11-16 11:00:00'),
(154,100,'MainContract','[DEMO] VM-2026-079 – Main Agreement',1,'2025-11-03 11:00:00'),
(155,100,'Appendix','[DEMO] VM-2026-079 – Appendix A – Commercial Terms',1,'2025-11-11 15:00:00'),
(156,101,'MainContract','[DEMO] VM-2026-080 – Main Agreement',1,'2025-10-21 11:00:00'),
(157,101,'CargoInsurance','[DEMO] VM-2026-080 – Cargo & Liability Insurance Certificate',1,'2025-10-29 15:00:00'),
(158,102,'MainContract','[DEMO] VM-2026-081 – Main Agreement',1,'2026-12-02 11:00:00'),
(159,102,'FoodSafetyCert','[DEMO] VM-2026-081 – Food Safety Management Certificate',1,'2026-12-10 15:00:00'),
(160,103,'MainContract','[DEMO] VM-2026-082 – Main Agreement',1,'2026-11-19 11:00:00'),
(161,103,'BankGuarantee','[DEMO] VM-2026-082 – Bank Guarantee Confirmation',1,'2026-11-27 15:00:00'),
(162,104,'MainContract','[DEMO] VM-2026-083 – Main Agreement',1,'2026-11-06 11:00:00'),
(163,104,'Other','[DEMO] VM-2026-083 – Compliance & Reporting Schedule',0,'2026-11-14 15:00:00'),
(164,104,'Appendix','[DEMO] VM-2026-083 – Appendix A – Commercial Terms',1,'2026-11-20 15:00:00'),
(165,105,'MainContract','[DEMO] VM-2026-084 – Main Agreement',1,'2026-10-24 11:00:00'),
(166,105,'Appendix','[DEMO] VM-2026-084 – Appendix A – Commercial Terms',1,'2026-11-01 15:00:00'),
(167,105,'CargoInsurance','[DEMO] VM-2026-084 – Cargo & Liability Insurance Certificate',1,'2026-11-07 15:00:00'),
(168,106,'MainContract','[DEMO] VM-2026-085 – Main Agreement',1,'2026-10-11 11:00:00'),
(169,106,'CargoInsurance','[DEMO] VM-2026-085 – Cargo & Liability Insurance Certificate',1,'2026-10-19 15:00:00'),
(170,106,'FoodSafetyCert','[DEMO] VM-2026-085 – Food Safety Management Certificate',1,'2026-10-25 15:00:00'),
(171,107,'MainContract','[DEMO] VM-2026-086 – Main Agreement',1,'2026-09-28 11:00:00'),
(172,107,'FoodSafetyCert','[DEMO] VM-2026-086 – Food Safety Management Certificate',1,'2026-10-06 15:00:00'),
(173,107,'BankGuarantee','[DEMO] VM-2026-086 – Bank Guarantee Confirmation',1,'2026-10-12 15:00:00'),
(174,108,'MainContract','[DEMO] VM-2026-087 – Main Agreement',1,'2026-09-15 11:00:00'),
(175,108,'BankGuarantee','[DEMO] VM-2026-087 – Bank Guarantee Confirmation',1,'2026-09-23 15:00:00'),
(176,108,'Other','[DEMO] VM-2026-087 – Compliance & Reporting Schedule',0,'2026-09-29 15:00:00'),
(177,109,'MainContract','[DEMO] VM-2026-088 – Main Agreement',1,'2026-09-02 11:00:00'),
(178,109,'Other','[DEMO] VM-2026-088 – Compliance & Reporting Schedule',0,'2026-09-10 15:00:00'),
(179,109,'Appendix','[DEMO] VM-2026-088 – Appendix A – Commercial Terms',1,'2026-09-16 15:00:00'),
(180,110,'MainContract','[DEMO] VM-2026-089 – Main Agreement',1,'2026-08-20 11:00:00'),
(181,110,'Appendix','[DEMO] VM-2026-089 – Appendix A – Commercial Terms',1,'2026-08-28 15:00:00'),
(182,110,'CargoInsurance','[DEMO] VM-2026-089 – Cargo & Liability Insurance Certificate',1,'2026-09-03 15:00:00'),
(183,111,'MainContract','[DEMO] VM-2026-090 – Main Agreement',1,'2026-08-07 11:00:00'),
(184,111,'CargoInsurance','[DEMO] VM-2026-090 – Cargo & Liability Insurance Certificate',1,'2026-08-15 15:00:00'),
(185,111,'FoodSafetyCert','[DEMO] VM-2026-090 – Food Safety Management Certificate',1,'2026-08-21 15:00:00'),
(186,112,'MainContract','[DEMO] VM-2026-091 – Main Agreement',1,'2026-07-25 11:00:00'),
(187,112,'FoodSafetyCert','[DEMO] VM-2026-091 – Food Safety Management Certificate',1,'2026-08-02 15:00:00'),
(188,112,'BankGuarantee','[DEMO] VM-2026-091 – Bank Guarantee Confirmation',1,'2026-08-08 15:00:00'),
(189,113,'MainContract','[DEMO] VM-2026-092 – Main Agreement',1,'2026-07-12 11:00:00'),
(190,113,'BankGuarantee','[DEMO] VM-2026-092 – Bank Guarantee Confirmation',1,'2026-07-20 15:00:00'),
(191,113,'Other','[DEMO] VM-2026-092 – Compliance & Reporting Schedule',0,'2026-07-26 15:00:00'),
(192,114,'MainContract','[DEMO] VM-2026-093 – Main Agreement',1,'2025-04-29 11:00:00'),
(193,114,'Other','[DEMO] VM-2026-093 – Compliance & Reporting Schedule',0,'2025-05-07 15:00:00'),
(194,115,'MainContract','[DEMO] VM-2026-094 – Main Agreement',1,'2025-04-28 11:00:00'),
(195,115,'Appendix','[DEMO] VM-2026-094 – Appendix A – Commercial Terms',1,'2025-05-06 15:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=192 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(115,19,85,NULL,44,'[DEMO] Manager approval required: VM-2026-064','The demonstration contract \"Corporate Administrative Services Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-05-25 09:00:00',NULL),
(116,29,85,NULL,44,'[DEMO] Your contract is awaiting manager approval: VM-2026-064','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-05-25 09:00:00','2026-05-26 10:00:00'),
(117,19,86,NULL,17,'[DEMO] Manager approval required: VM-2026-065','The demonstration contract \"Aseptic Carton Packaging Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-05-12 09:00:00','2026-05-13 10:00:00'),
(118,24,86,NULL,17,'[DEMO] Your contract is awaiting manager approval: VM-2026-065','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-05-12 09:00:00',NULL),
(119,19,87,NULL,24,'[DEMO] Manager approval required: VM-2026-066','The demonstration contract \"Filling Line Upgrade Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-29 09:00:00',NULL),
(120,25,87,NULL,24,'[DEMO] Your contract is awaiting manager approval: VM-2026-066','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-29 09:00:00','2026-04-30 10:00:00'),
(121,19,88,NULL,31,'[DEMO] Manager approval required: VM-2026-067','The demonstration contract \"Cybersecurity Monitoring Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-04-16 09:00:00','2026-04-17 10:00:00'),
(122,32,88,NULL,31,'[DEMO] Your contract is awaiting manager approval: VM-2026-067','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-04-16 09:00:00',NULL),
(123,19,89,NULL,38,'[DEMO] Manager approval required: VM-2026-068','The demonstration contract \"Regional Distribution Centre Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-03 09:00:00',NULL),
(124,27,89,NULL,38,'[DEMO] Your contract is awaiting manager approval: VM-2026-068','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-03 09:00:00','2026-04-04 10:00:00'),
(125,19,90,NULL,45,'[DEMO] Manager approval required: VM-2026-069','The demonstration contract \"General Trade Distribution Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-03-21 09:00:00','2026-03-22 10:00:00'),
(126,28,90,NULL,45,'[DEMO] Your contract is awaiting manager approval: VM-2026-069','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-03-21 09:00:00',NULL),
(127,19,91,NULL,18,'[DEMO] Manager approval required: VM-2026-070','The demonstration contract \"PET Bottle Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-03-08 09:00:00',NULL),
(128,25,91,NULL,18,'[DEMO] Your contract is awaiting manager approval: VM-2026-070','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-03-08 09:00:00','2026-03-09 10:00:00'),
(129,19,92,NULL,25,'[DEMO] Manager approval required: VM-2026-071','The demonstration contract \"Industrial Refrigeration System Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-02-23 09:00:00','2026-02-24 10:00:00'),
(130,26,92,NULL,25,'[DEMO] Your contract is awaiting manager approval: VM-2026-071','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-02-23 09:00:00',NULL),
(131,19,93,NULL,32,'[DEMO] Manager approval required: VM-2026-072','The demonstration contract \"ERP Application Support Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-02-10 09:00:00',NULL),
(132,32,93,NULL,32,'[DEMO] Your contract is awaiting manager approval: VM-2026-072','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-02-10 09:00:00','2026-02-11 10:00:00'),
(133,28,94,NULL,39,'[DEMO] Revision requested: VM-2026-073','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-01-23 14:00:00','2026-01-24 10:00:00'),
(134,19,94,NULL,39,'[DEMO] Revision history: VM-2026-073','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-01-23 14:00:00',NULL),
(135,27,95,NULL,46,'[DEMO] Revision requested: VM-2026-074','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-01-10 14:00:00',NULL),
(136,19,95,NULL,46,'[DEMO] Revision history: VM-2026-074','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-01-10 14:00:00','2026-01-11 10:00:00'),
(137,26,96,NULL,19,'[DEMO] Revision requested: VM-2026-075','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-28 14:00:00','2025-12-29 10:00:00'),
(138,19,96,NULL,19,'[DEMO] Revision history: VM-2026-075','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-28 14:00:00',NULL),
(139,23,97,NULL,26,'[DEMO] Revision requested: VM-2026-076','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-12-15 14:00:00',NULL),
(140,19,97,NULL,26,'[DEMO] Revision history: VM-2026-076','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-12-15 14:00:00','2025-12-16 10:00:00'),
(141,32,98,NULL,33,'[DEMO] Revision requested: VM-2026-077','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-02 14:00:00','2025-12-03 10:00:00'),
(142,19,98,NULL,33,'[DEMO] Revision history: VM-2026-077','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-02 14:00:00',NULL),
(143,31,99,NULL,40,'[DEMO] Revision requested: VM-2026-078','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-11-19 14:00:00',NULL),
(144,19,99,NULL,40,'[DEMO] Revision history: VM-2026-078','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-11-19 14:00:00','2025-11-20 10:00:00'),
(145,26,51,NULL,16,'[DEMO] Contract expiring soon: VM-2026-030','Demonstration contract \"Seasonal Milk Volume Commitment\" expires on 2026-12-22.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(146,19,51,NULL,16,'[DEMO] Expiry review required: VM-2026-030','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(147,25,54,NULL,19,'[DEMO] Contract expiring soon: VM-2026-033','Demonstration contract \"PET Bottle Supply Agreement\" expires on 2026-12-25.','Warning',0,'2026-12-08 08:00:00',NULL),
(148,19,54,NULL,19,'[DEMO] Expiry review required: VM-2026-033','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(149,28,106,NULL,21,'[DEMO] Contract expiring soon: VM-2026-085','Demonstration contract \"Regional Distribution Logistics Agreement\" expires on 2026-12-20.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(150,19,106,NULL,21,'[DEMO] Expiry review required: VM-2026-085','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(151,31,109,NULL,42,'[DEMO] Contract expiring soon: VM-2026-088','Demonstration contract \"Microbiological Testing Agreement\" expires on 2026-12-23.','Warning',0,'2026-12-08 08:00:00',NULL),
(152,19,109,NULL,42,'[DEMO] Expiry review required: VM-2026-088','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(153,26,112,NULL,29,'[DEMO] Contract expiring soon: VM-2026-091','Demonstration contract \"Preventive Maintenance Service Agreement\" expires on 2026-12-26.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(154,19,112,NULL,29,'[DEMO] Expiry review required: VM-2026-091','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(155,30,113,NULL,36,'[DEMO] Contract expiring soon: VM-2026-092','Demonstration contract \"Digital Campaign Production Agreement\" expires on 2026-12-27.','Warning',0,'2026-12-08 08:00:00',NULL),
(156,19,113,NULL,36,'[DEMO] Expiry review required: VM-2026-092','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(157,23,NULL,NULL,14,'[DEMO] Proposal update: CP-2026-002','Your demonstration contract request \"Raw Dairy Milk Supply Agreement\" has a new review decision.','Info',1,'2026-11-18 11:00:00','2026-11-19 10:00:00'),
(158,24,NULL,NULL,15,'[DEMO] Proposal update: CP-2026-003','Your demonstration contract request \"Organic Alfalfa & Feed Supply Agreement\" has a new review decision.','Info',0,'2026-11-11 11:00:00',NULL),
(159,25,NULL,NULL,16,'[DEMO] Proposal update: CP-2026-004','Your demonstration contract request \"Fresh Milk Collection Agreement\" has a new review decision.','Info',1,'2026-11-04 11:00:00','2026-11-05 10:00:00'),
(160,26,NULL,NULL,17,'[DEMO] Proposal update: CP-2026-005','Your demonstration contract request \"Sustainable Packaging Development Agreement\" has a new review decision.','Info',0,'2026-10-28 11:00:00',NULL),
(161,23,NULL,NULL,18,'[DEMO] Proposal update: CP-2026-006','Your demonstration contract request \"Primary Packaging Supply Agreement\" has a new review decision.','Info',1,'2026-10-21 11:00:00','2026-10-22 10:00:00'),
(162,24,NULL,NULL,19,'[DEMO] Proposal update: CP-2026-007','Your demonstration contract request \"Aseptic Carton Packaging Agreement\" has a new review decision.','Info',0,'2026-10-14 11:00:00',NULL),
(163,33,NULL,NULL,14,'[DEMO] Partner profile approved: VNM-DM-001','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-11-30 10:00:00',NULL),
(164,34,NULL,NULL,15,'[DEMO] Partner profile approved: VNM-DM-002','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-03 10:00:00','2026-12-04 10:00:00'),
(165,35,NULL,NULL,16,'[DEMO] Partner profile approved: VNM-DM-003','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-06 10:00:00',NULL),
(166,36,NULL,NULL,17,'[DEMO] Partner profile approved: VNM-DM-004','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-09 10:00:00','2026-12-10 10:00:00'),
(167,37,NULL,NULL,18,'[DEMO] Partner profile approved: VNM-DM-005','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-12 10:00:00',NULL),
(168,33,49,NULL,14,'[DEMO] Signing completed (demo): VM-2026-028','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-19 10:00:00','2026-08-20 10:00:00'),
(169,34,50,NULL,15,'[DEMO] Signing completed (demo): VM-2026-029','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-08-10 10:00:00',NULL),
(170,35,51,NULL,16,'[DEMO] Signing completed (demo): VM-2026-030','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-01 10:00:00','2026-08-02 10:00:00'),
(171,36,52,NULL,17,'[DEMO] Signing completed (demo): VM-2026-031','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-23 10:00:00',NULL),
(172,37,53,NULL,18,'[DEMO] Signing completed (demo): VM-2026-032','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-07-14 10:00:00','2026-07-15 10:00:00'),
(173,38,54,NULL,19,'[DEMO] Signing completed (demo): VM-2026-033','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-05 10:00:00',NULL),
(174,39,55,NULL,20,'[DEMO] Signing completed (demo): VM-2026-034','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-06-26 10:00:00','2026-06-27 10:00:00'),
(175,40,56,NULL,21,'[DEMO] Signing completed (demo): VM-2026-035','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-06-17 10:00:00',NULL),
(176,33,57,NULL,14,'[DEMO] Signing request pending: VM-2026-036','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-16 10:00:00',NULL),
(177,23,57,NULL,14,'[DEMO] Demo signing request created: VM-2026-036','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-16 10:00:00','2026-11-17 10:00:00'),
(178,34,58,NULL,15,'[DEMO] Signing request pending: VM-2026-037','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-14 10:00:00',NULL),
(179,24,58,NULL,15,'[DEMO] Demo signing request created: VM-2026-037','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-14 10:00:00','2026-11-15 10:00:00'),
(180,35,59,NULL,16,'[DEMO] Signing request pending: VM-2026-038','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-12 10:00:00',NULL),
(181,25,59,NULL,16,'[DEMO] Demo signing request created: VM-2026-038','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-12 10:00:00','2026-11-13 10:00:00'),
(182,36,60,NULL,17,'[DEMO] Signing request pending: VM-2026-039','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-10 10:00:00',NULL),
(183,26,60,NULL,17,'[DEMO] Demo signing request created: VM-2026-039','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-10 10:00:00','2026-11-11 10:00:00'),
(184,37,61,NULL,18,'[DEMO] Awaiting your confirmation (demo): VM-2026-040','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-08 10:00:00',NULL),
(185,38,62,NULL,19,'[DEMO] Awaiting your confirmation (demo): VM-2026-041','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-06 10:00:00',NULL),
(186,39,63,NULL,20,'[DEMO] Awaiting your confirmation (demo): VM-2026-042','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-04 10:00:00',NULL),
(187,40,64,NULL,21,'[DEMO] Awaiting your confirmation (demo): VM-2026-043','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-02 10:00:00',NULL),
(188,33,65,NULL,14,'[DEMO] Signing request rejected (demo): VM-2026-044','The designated signer rejected the demonstration signing request. No signature was produced.','Warning',1,'2026-10-31 10:00:00','2026-11-01 10:00:00'),
(189,23,65,NULL,14,'[DEMO] Signer rejected the demo request: VM-2026-044','The external signer rejected the simulated signing request.','Info',0,'2026-10-31 10:00:00',NULL),
(190,24,66,NULL,18,'[DEMO] Demo signing failed: VM-2026-045','The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.','Warning',0,'2026-10-29 10:00:00',NULL),
(191,19,66,NULL,18,'[DEMO] Signing failure recorded: VM-2026-045','A failed demonstration signing attempt is recorded for review.','Info',1,'2026-10-29 10:00:00','2026-10-30 10:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(18,85,13,21,'Approved','[DEMO-SEED C048 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-17 10:00:00','2026-05-20 14:00:00'),
(19,86,14,22,'Approved','[DEMO-SEED C049 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-04 10:00:00','2026-05-07 14:00:00'),
(20,87,15,21,'Approved','[DEMO-SEED C050 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-21 10:00:00','2026-04-24 14:00:00'),
(21,88,16,22,'Approved','[DEMO-SEED C051 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-08 10:00:00','2026-04-11 14:00:00'),
(22,89,17,21,'Approved','[DEMO-SEED C052 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-26 10:00:00','2026-03-29 14:00:00'),
(23,90,18,22,'Approved','[DEMO-SEED C053 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-13 10:00:00','2026-03-16 14:00:00'),
(24,91,19,21,'Approved','[DEMO-SEED C054 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-28 10:00:00','2026-03-03 14:00:00'),
(25,92,20,22,'Approved','[DEMO-SEED C055 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-15 10:00:00','2026-02-18 14:00:00'),
(26,93,21,21,'Approved','[DEMO-SEED C056 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-02 10:00:00','2026-02-05 14:00:00'),
(27,94,22,21,'RevisionRequired','[DEMO-SEED C057 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-01-20 10:00:00','2026-01-22 16:00:00'),
(28,94,22,21,'Approved','[DEMO-SEED C057 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-16 09:00:00','2026-01-18 11:00:00'),
(29,95,23,22,'Rejected','[DEMO-SEED C058 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-01-07 10:00:00','2026-01-09 16:00:00'),
(30,95,23,22,'Approved','[DEMO-SEED C058 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-03 09:00:00','2026-01-05 11:00:00'),
(31,96,24,21,'RevisionRequired','[DEMO-SEED C059 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-25 10:00:00','2025-12-27 16:00:00'),
(32,97,25,22,'RevisionRequired','[DEMO-SEED C060 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-12 10:00:00','2025-12-14 16:00:00'),
(33,98,26,21,'Rejected','[DEMO-SEED C061 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2025-11-29 10:00:00','2025-12-01 16:00:00'),
(34,99,27,22,'RevisionRequired','[DEMO-SEED C062 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-11-16 10:00:00','2025-11-18 16:00:00'),
(35,44,28,21,'Approved','[DEMO-SEED C007 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-16 10:00:00','2026-10-19 14:30:00'),
(36,45,29,22,'Approved','[DEMO-SEED C008 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-11 10:00:00','2026-10-14 14:30:00'),
(37,46,30,21,'Approved','[DEMO-SEED C009 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-06 10:00:00','2026-10-09 14:30:00'),
(38,47,31,22,'Approved','[DEMO-SEED C010 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-01 10:00:00','2026-10-04 14:30:00'),
(39,48,32,21,'Approved','[DEMO-SEED C011 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-21 10:00:00','2026-09-24 14:30:00'),
(40,57,33,22,'Approved','[DEMO-SEED C020 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-28 10:00:00','2026-10-01 14:30:00'),
(41,58,34,21,'Approved','[DEMO-SEED C021 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-26 10:00:00','2026-09-29 14:30:00'),
(42,38,35,22,'Approved','[DEMO-SEED C001 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-26 10:00:00','2026-11-29 14:30:00'),
(43,39,36,21,'Approved','[DEMO-SEED C002 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-21 10:00:00','2026-11-24 14:30:00'),
(44,40,37,22,'Approved','[DEMO-SEED C003 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-16 10:00:00','2026-11-19 14:30:00'),
(45,41,38,21,'Approved','[DEMO-SEED C004 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-11 10:00:00','2026-11-14 14:30:00'),
(46,42,39,22,'Approved','[DEMO-SEED C005 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-06 10:00:00','2026-11-09 14:30:00'),
(47,43,40,21,'Approved','[DEMO-SEED C006 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-27 10:00:00','2026-10-30 14:30:00');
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
('DM-ADM-01',19,1,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng'),
('DM-CON-01',25,2,'Bùi Thanh Hà','Chuyên viên Quản trị Hợp đồng'),
('DM-CON-02',26,2,'Nguyễn Đức Thịnh','Điều phối viên Hợp đồng'),
('DM-FIN-01',29,4,'Cao Thị Ngọc','Kế toán Hợp đồng'),
('DM-IT-01',32,7,'Nguyễn Bảo Châu','Chuyên viên Hệ thống'),
('DM-LEG-01',21,1,'Phạm Thùy Dương','Chuyên viên Pháp chế Cấp cao'),
('DM-LEG-02',22,1,'Đỗ Minh Khôi','Chuyên viên Pháp chế'),
('DM-LOG-01',27,3,'Trương Mỹ Linh','Chuyên viên Điều phối Vận tải'),
('DM-LOG-02',28,3,'Hồ Văn Kiên','Chuyên viên Kho vận'),
('DM-MGR-01',20,2,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng'),
('DM-MKT-01',30,5,'Đặng Quỳnh Trang','Chuyên viên Marketing'),
('DM-PRC-01',23,2,'Lê Ngọc Hân','Chuyên viên Thu mua'),
('DM-PRC-02',24,2,'Võ Anh Tuấn','Chuyên viên Thu mua Nguyên liệu'),
('DM-QA-01',31,6,'Phan Văn Lộc','Chuyên viên Đảm bảo Chất lượng'),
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
) ENGINE=InnoDB AUTO_INCREMENT=372 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(72,38,23,NULL,'Draft','[DEMO-SEED C001 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(73,38,23,'Draft','PendingReview','[DEMO-SEED C001 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(74,38,23,'PendingReview','PendingApproval','[DEMO-SEED C001 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(75,38,19,'PendingApproval','Approved','[DEMO-SEED C001 SH-4] Demo status transition recorded by the seeder.','2026-12-04 13:52:00'),
(76,38,19,'Approved','Active','[DEMO-SEED C001 SH-5] Demo status transition recorded by the seeder.','2026-12-07 14:05:00'),
(77,39,24,NULL,'Draft','[DEMO-SEED C002 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(78,39,24,'Draft','PendingReview','[DEMO-SEED C002 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(79,39,24,'PendingReview','PendingApproval','[DEMO-SEED C002 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(80,39,19,'PendingApproval','Approved','[DEMO-SEED C002 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(81,39,19,'Approved','Active','[DEMO-SEED C002 SH-5] Demo status transition recorded by the seeder.','2026-12-02 14:05:00'),
(82,40,25,NULL,'Draft','[DEMO-SEED C003 SH-1] Demo status transition recorded by the seeder.','2026-11-15 10:13:00'),
(83,40,25,'Draft','PendingReview','[DEMO-SEED C003 SH-2] Demo status transition recorded by the seeder.','2026-11-18 11:26:00'),
(84,40,25,'PendingReview','PendingApproval','[DEMO-SEED C003 SH-3] Demo status transition recorded by the seeder.','2026-11-21 12:39:00'),
(85,40,19,'PendingApproval','Approved','[DEMO-SEED C003 SH-4] Demo status transition recorded by the seeder.','2026-11-24 13:52:00'),
(86,40,19,'Approved','Active','[DEMO-SEED C003 SH-5] Demo status transition recorded by the seeder.','2026-11-27 14:05:00'),
(87,41,26,NULL,'Draft','[DEMO-SEED C004 SH-1] Demo status transition recorded by the seeder.','2026-11-10 10:13:00'),
(88,41,26,'Draft','PendingReview','[DEMO-SEED C004 SH-2] Demo status transition recorded by the seeder.','2026-11-13 11:26:00'),
(89,41,26,'PendingReview','PendingApproval','[DEMO-SEED C004 SH-3] Demo status transition recorded by the seeder.','2026-11-16 12:39:00'),
(90,41,19,'PendingApproval','Approved','[DEMO-SEED C004 SH-4] Demo status transition recorded by the seeder.','2026-11-19 13:52:00'),
(91,41,19,'Approved','Active','[DEMO-SEED C004 SH-5] Demo status transition recorded by the seeder.','2026-11-22 14:05:00'),
(92,42,23,NULL,'Draft','[DEMO-SEED C005 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(93,42,23,'Draft','PendingReview','[DEMO-SEED C005 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(94,42,23,'PendingReview','PendingApproval','[DEMO-SEED C005 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(95,42,19,'PendingApproval','Approved','[DEMO-SEED C005 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(96,42,19,'Approved','Active','[DEMO-SEED C005 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(97,43,24,NULL,'Draft','[DEMO-SEED C006 SH-1] Demo status transition recorded by the seeder.','2026-10-26 10:13:00'),
(98,43,24,'Draft','PendingReview','[DEMO-SEED C006 SH-2] Demo status transition recorded by the seeder.','2026-10-29 11:26:00'),
(99,43,24,'PendingReview','PendingApproval','[DEMO-SEED C006 SH-3] Demo status transition recorded by the seeder.','2026-11-01 12:39:00'),
(100,43,19,'PendingApproval','Approved','[DEMO-SEED C006 SH-4] Demo status transition recorded by the seeder.','2026-11-04 13:52:00'),
(101,43,19,'Approved','Active','[DEMO-SEED C006 SH-5] Demo status transition recorded by the seeder.','2026-11-07 14:05:00'),
(102,44,27,NULL,'Draft','[DEMO-SEED C007 SH-1] Demo status transition recorded by the seeder.','2026-10-15 10:13:00'),
(103,44,27,'Draft','PendingReview','[DEMO-SEED C007 SH-2] Demo status transition recorded by the seeder.','2026-10-18 11:26:00'),
(104,44,27,'PendingReview','PendingApproval','[DEMO-SEED C007 SH-3] Demo status transition recorded by the seeder.','2026-10-21 12:39:00'),
(105,44,19,'PendingApproval','Approved','[DEMO-SEED C007 SH-4] Demo status transition recorded by the seeder.','2026-10-24 13:52:00'),
(106,45,28,NULL,'Draft','[DEMO-SEED C008 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(107,45,28,'Draft','PendingReview','[DEMO-SEED C008 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(108,45,28,'PendingReview','PendingApproval','[DEMO-SEED C008 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(109,45,19,'PendingApproval','Approved','[DEMO-SEED C008 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(110,46,23,NULL,'Draft','[DEMO-SEED C009 SH-1] Demo status transition recorded by the seeder.','2026-10-05 10:13:00'),
(111,46,23,'Draft','PendingReview','[DEMO-SEED C009 SH-2] Demo status transition recorded by the seeder.','2026-10-08 11:26:00'),
(112,46,23,'PendingReview','PendingApproval','[DEMO-SEED C009 SH-3] Demo status transition recorded by the seeder.','2026-10-11 12:39:00'),
(113,46,19,'PendingApproval','Approved','[DEMO-SEED C009 SH-4] Demo status transition recorded by the seeder.','2026-10-14 13:52:00'),
(114,47,24,NULL,'Draft','[DEMO-SEED C010 SH-1] Demo status transition recorded by the seeder.','2026-09-30 10:13:00'),
(115,47,24,'Draft','PendingReview','[DEMO-SEED C010 SH-2] Demo status transition recorded by the seeder.','2026-10-03 11:26:00'),
(116,47,24,'PendingReview','PendingApproval','[DEMO-SEED C010 SH-3] Demo status transition recorded by the seeder.','2026-10-06 12:39:00'),
(117,47,19,'PendingApproval','Approved','[DEMO-SEED C010 SH-4] Demo status transition recorded by the seeder.','2026-10-09 13:52:00'),
(118,48,25,NULL,'Draft','[DEMO-SEED C011 SH-1] Demo status transition recorded by the seeder.','2026-09-20 10:13:00'),
(119,48,25,'Draft','PendingReview','[DEMO-SEED C011 SH-2] Demo status transition recorded by the seeder.','2026-09-23 11:26:00'),
(120,48,25,'PendingReview','PendingApproval','[DEMO-SEED C011 SH-3] Demo status transition recorded by the seeder.','2026-09-26 12:39:00'),
(121,48,19,'PendingApproval','Approved','[DEMO-SEED C011 SH-4] Demo status transition recorded by the seeder.','2026-09-29 13:52:00'),
(122,49,24,NULL,'Draft','[DEMO-SEED C012 SH-1] Demo status transition recorded by the seeder.','2026-06-20 10:13:00'),
(123,49,24,'Draft','PendingReview','[DEMO-SEED C012 SH-2] Demo status transition recorded by the seeder.','2026-06-23 11:26:00'),
(124,49,24,'PendingReview','PendingApproval','[DEMO-SEED C012 SH-3] Demo status transition recorded by the seeder.','2026-06-26 12:39:00'),
(125,49,19,'PendingApproval','Approved','[DEMO-SEED C012 SH-4] Demo status transition recorded by the seeder.','2026-06-29 13:52:00'),
(126,49,19,'Approved','Active','[DEMO-SEED C012 SH-5] Demo status transition recorded by the seeder.','2026-07-02 14:05:00'),
(127,50,25,NULL,'Draft','[DEMO-SEED C013 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(128,50,25,'Draft','PendingReview','[DEMO-SEED C013 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(129,50,25,'PendingReview','PendingApproval','[DEMO-SEED C013 SH-3] Demo status transition recorded by the seeder.','2026-06-17 12:39:00'),
(130,50,19,'PendingApproval','Approved','[DEMO-SEED C013 SH-4] Demo status transition recorded by the seeder.','2026-06-20 13:52:00'),
(131,50,19,'Approved','Active','[DEMO-SEED C013 SH-5] Demo status transition recorded by the seeder.','2026-06-23 14:05:00'),
(132,51,26,NULL,'Draft','[DEMO-SEED C014 SH-1] Demo status transition recorded by the seeder.','2026-06-02 10:13:00'),
(133,51,26,'Draft','PendingReview','[DEMO-SEED C014 SH-2] Demo status transition recorded by the seeder.','2026-06-05 11:26:00'),
(134,51,26,'PendingReview','PendingApproval','[DEMO-SEED C014 SH-3] Demo status transition recorded by the seeder.','2026-06-08 12:39:00'),
(135,51,19,'PendingApproval','Approved','[DEMO-SEED C014 SH-4] Demo status transition recorded by the seeder.','2026-06-11 13:52:00'),
(136,51,19,'Approved','Active','[DEMO-SEED C014 SH-5] Demo status transition recorded by the seeder.','2026-06-14 14:05:00'),
(137,52,23,NULL,'Draft','[DEMO-SEED C015 SH-1] Demo status transition recorded by the seeder.','2026-05-24 10:13:00'),
(138,52,23,'Draft','PendingReview','[DEMO-SEED C015 SH-2] Demo status transition recorded by the seeder.','2026-05-27 11:26:00'),
(139,52,23,'PendingReview','PendingApproval','[DEMO-SEED C015 SH-3] Demo status transition recorded by the seeder.','2026-05-30 12:39:00'),
(140,52,19,'PendingApproval','Approved','[DEMO-SEED C015 SH-4] Demo status transition recorded by the seeder.','2026-06-02 13:52:00'),
(141,52,19,'Approved','Active','[DEMO-SEED C015 SH-5] Demo status transition recorded by the seeder.','2026-06-05 14:05:00'),
(142,53,24,NULL,'Draft','[DEMO-SEED C016 SH-1] Demo status transition recorded by the seeder.','2026-05-15 10:13:00'),
(143,53,24,'Draft','PendingReview','[DEMO-SEED C016 SH-2] Demo status transition recorded by the seeder.','2026-05-18 11:26:00'),
(144,53,24,'PendingReview','PendingApproval','[DEMO-SEED C016 SH-3] Demo status transition recorded by the seeder.','2026-05-21 12:39:00'),
(145,53,19,'PendingApproval','Approved','[DEMO-SEED C016 SH-4] Demo status transition recorded by the seeder.','2026-05-24 13:52:00'),
(146,53,19,'Approved','Active','[DEMO-SEED C016 SH-5] Demo status transition recorded by the seeder.','2026-05-27 14:05:00'),
(147,54,25,NULL,'Draft','[DEMO-SEED C017 SH-1] Demo status transition recorded by the seeder.','2026-05-06 10:13:00'),
(148,54,25,'Draft','PendingReview','[DEMO-SEED C017 SH-2] Demo status transition recorded by the seeder.','2026-05-09 11:26:00'),
(149,54,25,'PendingReview','PendingApproval','[DEMO-SEED C017 SH-3] Demo status transition recorded by the seeder.','2026-05-12 12:39:00'),
(150,54,19,'PendingApproval','Approved','[DEMO-SEED C017 SH-4] Demo status transition recorded by the seeder.','2026-05-15 13:52:00'),
(151,54,19,'Approved','Active','[DEMO-SEED C017 SH-5] Demo status transition recorded by the seeder.','2026-05-18 14:05:00'),
(152,55,28,NULL,'Draft','[DEMO-SEED C018 SH-1] Demo status transition recorded by the seeder.','2026-04-27 10:13:00'),
(153,55,28,'Draft','PendingReview','[DEMO-SEED C018 SH-2] Demo status transition recorded by the seeder.','2026-04-30 11:26:00'),
(154,55,28,'PendingReview','PendingApproval','[DEMO-SEED C018 SH-3] Demo status transition recorded by the seeder.','2026-05-03 12:39:00'),
(155,55,19,'PendingApproval','Approved','[DEMO-SEED C018 SH-4] Demo status transition recorded by the seeder.','2026-05-06 13:52:00'),
(156,55,19,'Approved','Active','[DEMO-SEED C018 SH-5] Demo status transition recorded by the seeder.','2026-05-09 14:05:00'),
(157,56,27,NULL,'Draft','[DEMO-SEED C019 SH-1] Demo status transition recorded by the seeder.','2026-04-18 10:13:00'),
(158,56,27,'Draft','PendingReview','[DEMO-SEED C019 SH-2] Demo status transition recorded by the seeder.','2026-04-21 11:26:00'),
(159,56,27,'PendingReview','PendingApproval','[DEMO-SEED C019 SH-3] Demo status transition recorded by the seeder.','2026-04-24 12:39:00'),
(160,56,19,'PendingApproval','Approved','[DEMO-SEED C019 SH-4] Demo status transition recorded by the seeder.','2026-04-27 13:52:00'),
(161,56,19,'Approved','Active','[DEMO-SEED C019 SH-5] Demo status transition recorded by the seeder.','2026-04-30 14:05:00'),
(162,57,23,NULL,'Draft','[DEMO-SEED C020 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(163,57,23,'Draft','PendingReview','[DEMO-SEED C020 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(164,57,23,'PendingReview','PendingApproval','[DEMO-SEED C020 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(165,57,19,'PendingApproval','Approved','[DEMO-SEED C020 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(166,58,24,NULL,'Draft','[DEMO-SEED C021 SH-1] Demo status transition recorded by the seeder.','2026-09-25 10:13:00'),
(167,58,24,'Draft','PendingReview','[DEMO-SEED C021 SH-2] Demo status transition recorded by the seeder.','2026-09-28 11:26:00'),
(168,58,24,'PendingReview','PendingApproval','[DEMO-SEED C021 SH-3] Demo status transition recorded by the seeder.','2026-10-01 12:39:00'),
(169,58,19,'PendingApproval','Approved','[DEMO-SEED C021 SH-4] Demo status transition recorded by the seeder.','2026-10-04 13:52:00'),
(170,59,25,NULL,'Draft','[DEMO-SEED C022 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(171,59,25,'Draft','PendingReview','[DEMO-SEED C022 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(172,59,25,'PendingReview','PendingApproval','[DEMO-SEED C022 SH-3] Demo status transition recorded by the seeder.','2026-09-29 12:39:00'),
(173,59,19,'PendingApproval','Approved','[DEMO-SEED C022 SH-4] Demo status transition recorded by the seeder.','2026-10-02 13:52:00'),
(174,60,26,NULL,'Draft','[DEMO-SEED C023 SH-1] Demo status transition recorded by the seeder.','2026-09-21 10:13:00'),
(175,60,26,'Draft','PendingReview','[DEMO-SEED C023 SH-2] Demo status transition recorded by the seeder.','2026-09-24 11:26:00'),
(176,60,26,'PendingReview','PendingApproval','[DEMO-SEED C023 SH-3] Demo status transition recorded by the seeder.','2026-09-27 12:39:00'),
(177,60,19,'PendingApproval','Approved','[DEMO-SEED C023 SH-4] Demo status transition recorded by the seeder.','2026-09-30 13:52:00'),
(178,61,23,NULL,'Draft','[DEMO-SEED C024 SH-1] Demo status transition recorded by the seeder.','2026-09-19 10:13:00'),
(179,61,23,'Draft','PendingReview','[DEMO-SEED C024 SH-2] Demo status transition recorded by the seeder.','2026-09-22 11:26:00'),
(180,61,23,'PendingReview','PendingApproval','[DEMO-SEED C024 SH-3] Demo status transition recorded by the seeder.','2026-09-25 12:39:00'),
(181,61,19,'PendingApproval','Approved','[DEMO-SEED C024 SH-4] Demo status transition recorded by the seeder.','2026-09-28 13:52:00'),
(182,61,19,'Approved','Active','[DEMO-SEED C024 SH-5] Demo status transition recorded by the seeder.','2026-10-01 14:05:00'),
(183,62,24,NULL,'Draft','[DEMO-SEED C025 SH-1] Demo status transition recorded by the seeder.','2026-09-17 10:13:00'),
(184,62,24,'Draft','PendingReview','[DEMO-SEED C025 SH-2] Demo status transition recorded by the seeder.','2026-09-20 11:26:00'),
(185,62,24,'PendingReview','PendingApproval','[DEMO-SEED C025 SH-3] Demo status transition recorded by the seeder.','2026-09-23 12:39:00'),
(186,62,19,'PendingApproval','Approved','[DEMO-SEED C025 SH-4] Demo status transition recorded by the seeder.','2026-09-26 13:52:00'),
(187,62,19,'Approved','Active','[DEMO-SEED C025 SH-5] Demo status transition recorded by the seeder.','2026-09-29 14:05:00'),
(188,63,27,NULL,'Draft','[DEMO-SEED C026 SH-1] Demo status transition recorded by the seeder.','2026-09-15 10:13:00'),
(189,63,27,'Draft','PendingReview','[DEMO-SEED C026 SH-2] Demo status transition recorded by the seeder.','2026-09-18 11:26:00'),
(190,63,27,'PendingReview','PendingApproval','[DEMO-SEED C026 SH-3] Demo status transition recorded by the seeder.','2026-09-21 12:39:00'),
(191,63,19,'PendingApproval','Approved','[DEMO-SEED C026 SH-4] Demo status transition recorded by the seeder.','2026-09-24 13:52:00'),
(192,63,19,'Approved','Active','[DEMO-SEED C026 SH-5] Demo status transition recorded by the seeder.','2026-09-27 14:05:00'),
(193,64,28,NULL,'Draft','[DEMO-SEED C027 SH-1] Demo status transition recorded by the seeder.','2026-09-13 10:13:00'),
(194,64,28,'Draft','PendingReview','[DEMO-SEED C027 SH-2] Demo status transition recorded by the seeder.','2026-09-16 11:26:00'),
(195,64,28,'PendingReview','PendingApproval','[DEMO-SEED C027 SH-3] Demo status transition recorded by the seeder.','2026-09-19 12:39:00'),
(196,64,19,'PendingApproval','Approved','[DEMO-SEED C027 SH-4] Demo status transition recorded by the seeder.','2026-09-22 13:52:00'),
(197,64,19,'Approved','Active','[DEMO-SEED C027 SH-5] Demo status transition recorded by the seeder.','2026-09-25 14:05:00'),
(198,65,23,NULL,'Draft','[DEMO-SEED C028 SH-1] Demo status transition recorded by the seeder.','2026-09-11 10:13:00'),
(199,65,23,'Draft','PendingReview','[DEMO-SEED C028 SH-2] Demo status transition recorded by the seeder.','2026-09-14 11:26:00'),
(200,65,23,'PendingReview','PendingApproval','[DEMO-SEED C028 SH-3] Demo status transition recorded by the seeder.','2026-09-17 12:39:00'),
(201,65,19,'PendingApproval','Approved','[DEMO-SEED C028 SH-4] Demo status transition recorded by the seeder.','2026-09-20 13:52:00'),
(202,66,24,NULL,'Draft','[DEMO-SEED C029 SH-1] Demo status transition recorded by the seeder.','2026-09-09 10:13:00'),
(203,66,24,'Draft','PendingReview','[DEMO-SEED C029 SH-2] Demo status transition recorded by the seeder.','2026-09-12 11:26:00'),
(204,66,24,'PendingReview','PendingApproval','[DEMO-SEED C029 SH-3] Demo status transition recorded by the seeder.','2026-09-15 12:39:00'),
(205,66,19,'PendingApproval','Approved','[DEMO-SEED C029 SH-4] Demo status transition recorded by the seeder.','2026-09-18 13:52:00'),
(206,66,19,'Approved','Active','[DEMO-SEED C029 SH-5] Demo status transition recorded by the seeder.','2026-09-21 14:05:00'),
(207,67,27,NULL,'Draft','[DEMO-SEED C030 SH-1] Demo status transition recorded by the seeder.','2025-11-11 10:13:00'),
(208,68,26,NULL,'Draft','[DEMO-SEED C031 SH-1] Demo status transition recorded by the seeder.','2025-10-29 10:13:00'),
(209,69,30,NULL,'Draft','[DEMO-SEED C032 SH-1] Demo status transition recorded by the seeder.','2025-10-16 10:13:00'),
(210,70,31,NULL,'Draft','[DEMO-SEED C033 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(211,71,25,NULL,'Draft','[DEMO-SEED C034 SH-1] Demo status transition recorded by the seeder.','2026-11-14 10:13:00'),
(212,72,28,NULL,'Draft','[DEMO-SEED C035 SH-1] Demo status transition recorded by the seeder.','2026-11-01 10:13:00'),
(213,73,23,NULL,'Draft','[DEMO-SEED C036 SH-1] Demo status transition recorded by the seeder.','2026-10-19 10:13:00'),
(214,74,30,NULL,'Draft','[DEMO-SEED C037 SH-1] Demo status transition recorded by the seeder.','2026-10-06 10:13:00'),
(215,75,31,NULL,'Draft','[DEMO-SEED C038 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(216,75,31,'Draft','PendingReview','[DEMO-SEED C038 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(217,76,26,NULL,'Draft','[DEMO-SEED C039 SH-1] Demo status transition recorded by the seeder.','2026-09-10 10:13:00'),
(218,76,26,'Draft','PendingReview','[DEMO-SEED C039 SH-2] Demo status transition recorded by the seeder.','2026-09-13 11:26:00'),
(219,77,27,NULL,'Draft','[DEMO-SEED C040 SH-1] Demo status transition recorded by the seeder.','2026-08-28 10:13:00'),
(220,77,27,'Draft','PendingReview','[DEMO-SEED C040 SH-2] Demo status transition recorded by the seeder.','2026-08-31 11:26:00'),
(221,78,24,NULL,'Draft','[DEMO-SEED C041 SH-1] Demo status transition recorded by the seeder.','2026-08-15 10:13:00'),
(222,78,24,'Draft','PendingReview','[DEMO-SEED C041 SH-2] Demo status transition recorded by the seeder.','2026-08-18 11:26:00'),
(223,79,30,NULL,'Draft','[DEMO-SEED C042 SH-1] Demo status transition recorded by the seeder.','2026-08-02 10:13:00'),
(224,79,30,'Draft','PendingReview','[DEMO-SEED C042 SH-2] Demo status transition recorded by the seeder.','2026-08-05 11:26:00'),
(225,80,29,NULL,'Draft','[DEMO-SEED C043 SH-1] Demo status transition recorded by the seeder.','2026-07-20 10:13:00'),
(226,80,29,'Draft','PendingReview','[DEMO-SEED C043 SH-2] Demo status transition recorded by the seeder.','2026-07-23 11:26:00'),
(227,81,23,NULL,'Draft','[DEMO-SEED C044 SH-1] Demo status transition recorded by the seeder.','2026-07-07 10:13:00'),
(228,81,23,'Draft','PendingReview','[DEMO-SEED C044 SH-2] Demo status transition recorded by the seeder.','2026-07-10 11:26:00'),
(229,82,28,NULL,'Draft','[DEMO-SEED C045 SH-1] Demo status transition recorded by the seeder.','2026-06-24 10:13:00'),
(230,82,28,'Draft','PendingReview','[DEMO-SEED C045 SH-2] Demo status transition recorded by the seeder.','2026-06-27 11:26:00'),
(231,83,32,NULL,'Draft','[DEMO-SEED C046 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(232,83,32,'Draft','PendingReview','[DEMO-SEED C046 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(233,84,28,NULL,'Draft','[DEMO-SEED C047 SH-1] Demo status transition recorded by the seeder.','2026-05-29 10:13:00'),
(234,84,28,'Draft','PendingReview','[DEMO-SEED C047 SH-2] Demo status transition recorded by the seeder.','2026-06-01 11:26:00'),
(235,85,29,NULL,'Draft','[DEMO-SEED C048 SH-1] Demo status transition recorded by the seeder.','2026-05-16 10:13:00'),
(236,85,29,'Draft','PendingReview','[DEMO-SEED C048 SH-2] Demo status transition recorded by the seeder.','2026-05-19 11:26:00'),
(237,85,29,'PendingReview','PendingApproval','[DEMO-SEED C048 SH-3] Demo status transition recorded by the seeder.','2026-05-22 12:39:00'),
(238,86,24,NULL,'Draft','[DEMO-SEED C049 SH-1] Demo status transition recorded by the seeder.','2026-05-03 10:13:00'),
(239,86,24,'Draft','PendingReview','[DEMO-SEED C049 SH-2] Demo status transition recorded by the seeder.','2026-05-06 11:26:00'),
(240,86,24,'PendingReview','PendingApproval','[DEMO-SEED C049 SH-3] Demo status transition recorded by the seeder.','2026-05-09 12:39:00'),
(241,87,25,NULL,'Draft','[DEMO-SEED C050 SH-1] Demo status transition recorded by the seeder.','2026-04-20 10:13:00'),
(242,87,25,'Draft','PendingReview','[DEMO-SEED C050 SH-2] Demo status transition recorded by the seeder.','2026-04-23 11:26:00'),
(243,87,25,'PendingReview','PendingApproval','[DEMO-SEED C050 SH-3] Demo status transition recorded by the seeder.','2026-04-26 12:39:00'),
(244,88,32,NULL,'Draft','[DEMO-SEED C051 SH-1] Demo status transition recorded by the seeder.','2026-04-07 10:13:00'),
(245,88,32,'Draft','PendingReview','[DEMO-SEED C051 SH-2] Demo status transition recorded by the seeder.','2026-04-10 11:26:00'),
(246,88,32,'PendingReview','PendingApproval','[DEMO-SEED C051 SH-3] Demo status transition recorded by the seeder.','2026-04-13 12:39:00'),
(247,89,27,NULL,'Draft','[DEMO-SEED C052 SH-1] Demo status transition recorded by the seeder.','2026-03-25 10:13:00'),
(248,89,27,'Draft','PendingReview','[DEMO-SEED C052 SH-2] Demo status transition recorded by the seeder.','2026-03-28 11:26:00'),
(249,89,27,'PendingReview','PendingApproval','[DEMO-SEED C052 SH-3] Demo status transition recorded by the seeder.','2026-03-31 12:39:00'),
(250,90,28,NULL,'Draft','[DEMO-SEED C053 SH-1] Demo status transition recorded by the seeder.','2026-03-12 10:13:00'),
(251,90,28,'Draft','PendingReview','[DEMO-SEED C053 SH-2] Demo status transition recorded by the seeder.','2026-03-15 11:26:00'),
(252,90,28,'PendingReview','PendingApproval','[DEMO-SEED C053 SH-3] Demo status transition recorded by the seeder.','2026-03-18 12:39:00'),
(253,91,25,NULL,'Draft','[DEMO-SEED C054 SH-1] Demo status transition recorded by the seeder.','2026-02-27 10:13:00'),
(254,91,25,'Draft','PendingReview','[DEMO-SEED C054 SH-2] Demo status transition recorded by the seeder.','2026-03-02 11:26:00'),
(255,91,25,'PendingReview','PendingApproval','[DEMO-SEED C054 SH-3] Demo status transition recorded by the seeder.','2026-03-05 12:39:00'),
(256,92,26,NULL,'Draft','[DEMO-SEED C055 SH-1] Demo status transition recorded by the seeder.','2026-02-14 10:13:00'),
(257,92,26,'Draft','PendingReview','[DEMO-SEED C055 SH-2] Demo status transition recorded by the seeder.','2026-02-17 11:26:00'),
(258,92,26,'PendingReview','PendingApproval','[DEMO-SEED C055 SH-3] Demo status transition recorded by the seeder.','2026-02-20 12:39:00'),
(259,93,32,NULL,'Draft','[DEMO-SEED C056 SH-1] Demo status transition recorded by the seeder.','2026-02-01 10:13:00'),
(260,93,32,'Draft','PendingReview','[DEMO-SEED C056 SH-2] Demo status transition recorded by the seeder.','2026-02-04 11:26:00'),
(261,93,32,'PendingReview','PendingApproval','[DEMO-SEED C056 SH-3] Demo status transition recorded by the seeder.','2026-02-07 12:39:00'),
(262,94,28,NULL,'Draft','[DEMO-SEED C057 SH-1] Demo status transition recorded by the seeder.','2026-01-19 10:13:00'),
(263,94,28,'Draft','PendingReview','[DEMO-SEED C057 SH-2] Demo status transition recorded by the seeder.','2026-01-22 11:26:00'),
(264,94,28,'PendingReview','PendingApproval','[DEMO-SEED C057 SH-3] Demo status transition recorded by the seeder.','2026-01-25 12:39:00'),
(265,94,28,'PendingApproval','RevisionRequested','[DEMO-SEED C057 SH-4] Demo status transition recorded by the seeder.','2026-01-28 13:52:00'),
(266,95,27,NULL,'Draft','[DEMO-SEED C058 SH-1] Demo status transition recorded by the seeder.','2026-01-06 10:13:00'),
(267,95,27,'Draft','PendingReview','[DEMO-SEED C058 SH-2] Demo status transition recorded by the seeder.','2026-01-09 11:26:00'),
(268,95,27,'PendingReview','PendingApproval','[DEMO-SEED C058 SH-3] Demo status transition recorded by the seeder.','2026-01-12 12:39:00'),
(269,95,27,'PendingApproval','RevisionRequested','[DEMO-SEED C058 SH-4] Demo status transition recorded by the seeder.','2026-01-15 13:52:00'),
(270,96,26,NULL,'Draft','[DEMO-SEED C059 SH-1] Demo status transition recorded by the seeder.','2025-12-24 10:13:00'),
(271,96,26,'Draft','PendingReview','[DEMO-SEED C059 SH-2] Demo status transition recorded by the seeder.','2025-12-27 11:26:00'),
(272,96,26,'PendingReview','PendingApproval','[DEMO-SEED C059 SH-3] Demo status transition recorded by the seeder.','2025-12-30 12:39:00'),
(273,96,26,'PendingApproval','RevisionRequested','[DEMO-SEED C059 SH-4] Demo status transition recorded by the seeder.','2026-01-02 13:52:00'),
(274,97,23,NULL,'Draft','[DEMO-SEED C060 SH-1] Demo status transition recorded by the seeder.','2025-12-11 10:13:00'),
(275,97,23,'Draft','PendingReview','[DEMO-SEED C060 SH-2] Demo status transition recorded by the seeder.','2025-12-14 11:26:00'),
(276,97,23,'PendingReview','PendingApproval','[DEMO-SEED C060 SH-3] Demo status transition recorded by the seeder.','2025-12-17 12:39:00'),
(277,97,23,'PendingApproval','RevisionRequested','[DEMO-SEED C060 SH-4] Demo status transition recorded by the seeder.','2025-12-20 13:52:00'),
(278,98,32,NULL,'Draft','[DEMO-SEED C061 SH-1] Demo status transition recorded by the seeder.','2025-11-28 10:13:00'),
(279,98,32,'Draft','PendingReview','[DEMO-SEED C061 SH-2] Demo status transition recorded by the seeder.','2025-12-01 11:26:00'),
(280,98,32,'PendingReview','PendingApproval','[DEMO-SEED C061 SH-3] Demo status transition recorded by the seeder.','2025-12-04 12:39:00'),
(281,98,32,'PendingApproval','RevisionRequested','[DEMO-SEED C061 SH-4] Demo status transition recorded by the seeder.','2025-12-07 13:52:00'),
(282,99,31,NULL,'Draft','[DEMO-SEED C062 SH-1] Demo status transition recorded by the seeder.','2025-11-15 10:13:00'),
(283,99,31,'Draft','PendingReview','[DEMO-SEED C062 SH-2] Demo status transition recorded by the seeder.','2025-11-18 11:26:00'),
(284,99,31,'PendingReview','PendingApproval','[DEMO-SEED C062 SH-3] Demo status transition recorded by the seeder.','2025-11-21 12:39:00'),
(285,99,31,'PendingApproval','RevisionRequested','[DEMO-SEED C062 SH-4] Demo status transition recorded by the seeder.','2025-11-24 13:52:00'),
(286,100,28,NULL,'Draft','[DEMO-SEED C063 SH-1] Demo status transition recorded by the seeder.','2025-11-02 10:13:00'),
(287,100,28,'Draft','PendingReview','[DEMO-SEED C063 SH-2] Demo status transition recorded by the seeder.','2025-11-05 11:26:00'),
(288,100,28,'PendingReview','PendingApproval','[DEMO-SEED C063 SH-3] Demo status transition recorded by the seeder.','2025-11-08 12:39:00'),
(289,100,19,'PendingApproval','Approved','[DEMO-SEED C063 SH-4] Demo status transition recorded by the seeder.','2025-11-11 13:52:00'),
(290,101,27,NULL,'Draft','[DEMO-SEED C064 SH-1] Demo status transition recorded by the seeder.','2025-10-20 10:13:00'),
(291,101,27,'Draft','PendingReview','[DEMO-SEED C064 SH-2] Demo status transition recorded by the seeder.','2025-10-23 11:26:00'),
(292,101,27,'PendingReview','PendingApproval','[DEMO-SEED C064 SH-3] Demo status transition recorded by the seeder.','2025-10-26 12:39:00'),
(293,101,19,'PendingApproval','Approved','[DEMO-SEED C064 SH-4] Demo status transition recorded by the seeder.','2025-10-29 13:52:00'),
(294,102,24,NULL,'Draft','[DEMO-SEED C065 SH-1] Demo status transition recorded by the seeder.','2026-12-01 10:13:00'),
(295,102,24,'Draft','PendingReview','[DEMO-SEED C065 SH-2] Demo status transition recorded by the seeder.','2026-12-04 11:26:00'),
(296,102,24,'PendingReview','PendingApproval','[DEMO-SEED C065 SH-3] Demo status transition recorded by the seeder.','2026-12-07 12:39:00'),
(297,102,19,'PendingApproval','Approved','[DEMO-SEED C065 SH-4] Demo status transition recorded by the seeder.','2026-12-10 13:52:00'),
(298,103,30,NULL,'Draft','[DEMO-SEED C066 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(299,103,30,'Draft','PendingReview','[DEMO-SEED C066 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(300,103,30,'PendingReview','PendingApproval','[DEMO-SEED C066 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(301,103,19,'PendingApproval','Approved','[DEMO-SEED C066 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(302,104,31,NULL,'Draft','[DEMO-SEED C067 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(303,104,31,'Draft','PendingReview','[DEMO-SEED C067 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(304,104,31,'PendingReview','PendingApproval','[DEMO-SEED C067 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(305,104,19,'PendingApproval','Approved','[DEMO-SEED C067 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(306,104,19,'Approved','Active','[DEMO-SEED C067 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(307,105,23,NULL,'Draft','[DEMO-SEED C068 SH-1] Demo status transition recorded by the seeder.','2026-10-23 10:13:00'),
(308,105,23,'Draft','PendingReview','[DEMO-SEED C068 SH-2] Demo status transition recorded by the seeder.','2026-10-26 11:26:00'),
(309,105,23,'PendingReview','PendingApproval','[DEMO-SEED C068 SH-3] Demo status transition recorded by the seeder.','2026-10-29 12:39:00'),
(310,105,19,'PendingApproval','Approved','[DEMO-SEED C068 SH-4] Demo status transition recorded by the seeder.','2026-11-01 13:52:00'),
(311,105,19,'Approved','Active','[DEMO-SEED C068 SH-5] Demo status transition recorded by the seeder.','2026-11-04 14:05:00'),
(312,106,28,NULL,'Draft','[DEMO-SEED C069 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(313,106,28,'Draft','PendingReview','[DEMO-SEED C069 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(314,106,28,'PendingReview','PendingApproval','[DEMO-SEED C069 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(315,106,19,'PendingApproval','Approved','[DEMO-SEED C069 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(316,106,19,'Approved','Active','[DEMO-SEED C069 SH-5] Demo status transition recorded by the seeder.','2026-10-22 14:05:00'),
(317,107,25,NULL,'Draft','[DEMO-SEED C070 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(318,107,25,'Draft','PendingReview','[DEMO-SEED C070 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(319,107,25,'PendingReview','PendingApproval','[DEMO-SEED C070 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(320,107,19,'PendingApproval','Approved','[DEMO-SEED C070 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(321,107,19,'Approved','Active','[DEMO-SEED C070 SH-5] Demo status transition recorded by the seeder.','2026-10-09 14:05:00'),
(322,108,30,NULL,'Draft','[DEMO-SEED C071 SH-1] Demo status transition recorded by the seeder.','2026-09-14 10:13:00'),
(323,108,30,'Draft','PendingReview','[DEMO-SEED C071 SH-2] Demo status transition recorded by the seeder.','2026-09-17 11:26:00'),
(324,108,30,'PendingReview','PendingApproval','[DEMO-SEED C071 SH-3] Demo status transition recorded by the seeder.','2026-09-20 12:39:00'),
(325,108,19,'PendingApproval','Approved','[DEMO-SEED C071 SH-4] Demo status transition recorded by the seeder.','2026-09-23 13:52:00'),
(326,108,19,'Approved','Active','[DEMO-SEED C071 SH-5] Demo status transition recorded by the seeder.','2026-09-26 14:05:00'),
(327,109,31,NULL,'Draft','[DEMO-SEED C072 SH-1] Demo status transition recorded by the seeder.','2026-09-01 10:13:00'),
(328,109,31,'Draft','PendingReview','[DEMO-SEED C072 SH-2] Demo status transition recorded by the seeder.','2026-09-04 11:26:00'),
(329,109,31,'PendingReview','PendingApproval','[DEMO-SEED C072 SH-3] Demo status transition recorded by the seeder.','2026-09-07 12:39:00'),
(330,109,19,'PendingApproval','Approved','[DEMO-SEED C072 SH-4] Demo status transition recorded by the seeder.','2026-09-10 13:52:00'),
(331,109,19,'Approved','Active','[DEMO-SEED C072 SH-5] Demo status transition recorded by the seeder.','2026-09-13 14:05:00'),
(332,110,24,NULL,'Draft','[DEMO-SEED C073 SH-1] Demo status transition recorded by the seeder.','2026-08-19 10:13:00'),
(333,110,24,'Draft','PendingReview','[DEMO-SEED C073 SH-2] Demo status transition recorded by the seeder.','2026-08-22 11:26:00'),
(334,110,24,'PendingReview','PendingApproval','[DEMO-SEED C073 SH-3] Demo status transition recorded by the seeder.','2026-08-25 12:39:00'),
(335,110,19,'PendingApproval','Approved','[DEMO-SEED C073 SH-4] Demo status transition recorded by the seeder.','2026-08-28 13:52:00'),
(336,110,19,'Approved','Active','[DEMO-SEED C073 SH-5] Demo status transition recorded by the seeder.','2026-08-31 14:05:00'),
(337,111,27,NULL,'Draft','[DEMO-SEED C074 SH-1] Demo status transition recorded by the seeder.','2026-08-06 10:13:00'),
(338,111,27,'Draft','PendingReview','[DEMO-SEED C074 SH-2] Demo status transition recorded by the seeder.','2026-08-09 11:26:00'),
(339,111,27,'PendingReview','PendingApproval','[DEMO-SEED C074 SH-3] Demo status transition recorded by the seeder.','2026-08-12 12:39:00'),
(340,111,19,'PendingApproval','Approved','[DEMO-SEED C074 SH-4] Demo status transition recorded by the seeder.','2026-08-15 13:52:00'),
(341,111,19,'Approved','Active','[DEMO-SEED C074 SH-5] Demo status transition recorded by the seeder.','2026-08-18 14:05:00'),
(342,112,26,NULL,'Draft','[DEMO-SEED C075 SH-1] Demo status transition recorded by the seeder.','2026-07-24 10:13:00'),
(343,112,26,'Draft','PendingReview','[DEMO-SEED C075 SH-2] Demo status transition recorded by the seeder.','2026-07-27 11:26:00'),
(344,112,26,'PendingReview','PendingApproval','[DEMO-SEED C075 SH-3] Demo status transition recorded by the seeder.','2026-07-30 12:39:00'),
(345,112,19,'PendingApproval','Approved','[DEMO-SEED C075 SH-4] Demo status transition recorded by the seeder.','2026-08-02 13:52:00'),
(346,112,19,'Approved','Active','[DEMO-SEED C075 SH-5] Demo status transition recorded by the seeder.','2026-08-05 14:05:00'),
(347,113,30,NULL,'Draft','[DEMO-SEED C076 SH-1] Demo status transition recorded by the seeder.','2026-07-11 10:13:00'),
(348,113,30,'Draft','PendingReview','[DEMO-SEED C076 SH-2] Demo status transition recorded by the seeder.','2026-07-14 11:26:00'),
(349,113,30,'PendingReview','PendingApproval','[DEMO-SEED C076 SH-3] Demo status transition recorded by the seeder.','2026-07-17 12:39:00'),
(350,113,19,'PendingApproval','Approved','[DEMO-SEED C076 SH-4] Demo status transition recorded by the seeder.','2026-07-20 13:52:00'),
(351,113,19,'Approved','Active','[DEMO-SEED C076 SH-5] Demo status transition recorded by the seeder.','2026-07-23 14:05:00'),
(352,114,29,NULL,'Draft','[DEMO-SEED C077 SH-1] Demo status transition recorded by the seeder.','2025-04-28 10:13:00'),
(353,114,29,'Draft','PendingReview','[DEMO-SEED C077 SH-2] Demo status transition recorded by the seeder.','2025-05-01 11:26:00'),
(354,114,29,'PendingReview','PendingApproval','[DEMO-SEED C077 SH-3] Demo status transition recorded by the seeder.','2025-05-04 12:39:00'),
(355,114,19,'PendingApproval','Approved','[DEMO-SEED C077 SH-4] Demo status transition recorded by the seeder.','2025-05-07 13:52:00'),
(356,114,19,'Approved','Active','[DEMO-SEED C077 SH-5] Demo status transition recorded by the seeder.','2025-05-10 14:05:00'),
(357,114,19,'Active','Closed','[DEMO-SEED C077 SH-6] Demo status transition recorded by the seeder.','2025-05-13 15:18:00'),
(358,115,25,NULL,'Draft','[DEMO-SEED C078 SH-1] Demo status transition recorded by the seeder.','2025-04-27 10:13:00'),
(359,115,25,'Draft','PendingReview','[DEMO-SEED C078 SH-2] Demo status transition recorded by the seeder.','2025-04-30 11:26:00'),
(360,115,25,'PendingReview','PendingApproval','[DEMO-SEED C078 SH-3] Demo status transition recorded by the seeder.','2025-05-03 12:39:00'),
(361,115,19,'PendingApproval','Approved','[DEMO-SEED C078 SH-4] Demo status transition recorded by the seeder.','2025-05-06 13:52:00'),
(362,115,19,'Approved','Active','[DEMO-SEED C078 SH-5] Demo status transition recorded by the seeder.','2025-05-09 14:05:00'),
(363,115,19,'Active','Closed','[DEMO-SEED C078 SH-6] Demo status transition recorded by the seeder.','2025-05-12 15:18:00'),
(364,49,19,'Active','Signed','[DEMO-SEED C012 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-11-03 14:30:00'),
(365,50,19,'Active','Signed','[DEMO-SEED C013 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-10-07 14:30:00'),
(366,51,19,'Active','Signed','[DEMO-SEED C014 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-09-10 14:30:00'),
(367,52,19,'Active','Signed','[DEMO-SEED C015 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-08-14 14:30:00'),
(368,53,19,'Active','Signed','[DEMO-SEED C016 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-27 14:30:00'),
(369,54,19,'Active','Signed','[DEMO-SEED C017 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-09 14:30:00'),
(370,55,19,'Active','Signed','[DEMO-SEED C018 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-30 14:30:00'),
(371,56,19,'Active','Signed','[DEMO-SEED C019 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-21 14:30:00');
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

-- Dump completed on 2026-12-11 21:23:37

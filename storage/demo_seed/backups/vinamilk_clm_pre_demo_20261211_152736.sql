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
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(41,1,'dm.adm01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(42,1,'dm.mgr01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-23 09:00:00'),
(43,2,'dm.leg01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-04-01 09:00:00'),
(44,2,'dm.leg02@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-16 09:00:00'),
(45,2,'dm.prc01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-08 09:00:00'),
(46,2,'dm.prc02@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-28 09:00:00'),
(47,2,'dm.con01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-25 09:00:00'),
(48,2,'dm.con02@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-21 09:00:00'),
(49,2,'dm.log01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-02 09:00:00'),
(50,2,'dm.log02@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-24 09:00:00'),
(51,2,'dm.fin01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(52,2,'dm.mkt01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-25 09:00:00'),
(53,2,'dm.qa01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-04-22 09:00:00'),
(54,2,'dm.it01@demo.vinamilk.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(55,3,'partner01@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-14 09:00:00'),
(56,3,'partner02@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-19 09:00:00'),
(57,3,'partner03@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-02-24 09:00:00'),
(58,3,'partner04@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-01 09:00:00'),
(59,3,'partner05@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-06 09:00:00'),
(60,3,'partner06@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-11 09:00:00'),
(61,3,'partner07@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-16 09:00:00'),
(62,3,'partner08@demo.partner.example','$2y$12$tX9BX.VbXOY7mBKatTlQ2OIIXZOi1FJ.iCEMXT5Zd9vOGPoeuMd8C','Active','en','2026-12-10 08:45:00','2026-03-21 09:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(107,160,53,42,1,NULL,'Pending','[DEMO-SEED C045 AP-1] Awaiting manager approval (opened together with the legal review).','2026-06-24 09:30:00',NULL,NULL,NULL),
(108,161,54,42,1,NULL,'Pending','[DEMO-SEED C046 AP-1] Awaiting manager approval (opened together with the legal review).','2026-06-11 09:30:00',NULL,NULL,NULL),
(109,162,55,42,1,NULL,'Pending','[DEMO-SEED C047 AP-1] Awaiting manager approval (opened together with the legal review).','2026-05-29 09:30:00',NULL,NULL,NULL),
(110,163,56,42,1,NULL,'Approved','[DEMO-SEED C048 AP-1] Budget owner approved the demonstration request.','2026-05-21 09:00:00','2026-05-22 10:00:00',NULL,NULL),
(111,163,56,41,2,NULL,'Approved','[DEMO-SEED C048 AP-2] Department director approved the demonstration request.','2026-05-23 09:00:00','2026-05-24 10:00:00',NULL,NULL),
(112,163,56,41,3,NULL,'Pending','[DEMO-SEED C048 AP-3] Awaiting final manager approval.','2026-05-25 09:00:00',NULL,NULL,NULL),
(113,164,57,42,1,NULL,'Approved','[DEMO-SEED C049 AP-1] Budget owner approved the demonstration request.','2026-05-08 09:00:00','2026-05-09 10:00:00',NULL,NULL),
(114,164,57,41,2,NULL,'Approved','[DEMO-SEED C049 AP-2] Department director approved the demonstration request.','2026-05-10 09:00:00','2026-05-11 10:00:00',NULL,NULL),
(115,164,57,41,3,NULL,'Pending','[DEMO-SEED C049 AP-3] Awaiting final manager approval.','2026-05-12 09:00:00',NULL,NULL,NULL),
(116,165,58,42,1,NULL,'Approved','[DEMO-SEED C050 AP-1] Budget owner approved the demonstration request.','2026-04-25 09:00:00','2026-04-26 10:00:00',NULL,NULL),
(117,165,58,41,2,NULL,'Approved','[DEMO-SEED C050 AP-2] Department director approved the demonstration request.','2026-04-27 09:00:00','2026-04-28 10:00:00',NULL,NULL),
(118,165,58,41,3,NULL,'Pending','[DEMO-SEED C050 AP-3] Awaiting final manager approval.','2026-04-29 09:00:00',NULL,NULL,NULL),
(119,166,59,42,1,NULL,'Approved','[DEMO-SEED C051 AP-1] Budget owner approved the demonstration request.','2026-04-12 09:00:00','2026-04-13 10:00:00',NULL,NULL),
(120,166,59,41,2,NULL,'Approved','[DEMO-SEED C051 AP-2] Department director approved the demonstration request.','2026-04-14 09:00:00','2026-04-15 10:00:00',NULL,NULL),
(121,166,59,41,3,NULL,'Pending','[DEMO-SEED C051 AP-3] Awaiting final manager approval.','2026-04-16 09:00:00',NULL,NULL,NULL),
(122,167,60,42,1,NULL,'Approved','[DEMO-SEED C052 AP-1] Budget owner approved the demonstration request.','2026-03-30 09:00:00','2026-03-31 10:00:00',NULL,NULL),
(123,167,60,41,2,NULL,'Approved','[DEMO-SEED C052 AP-2] Department director approved the demonstration request.','2026-04-01 09:00:00','2026-04-02 10:00:00',NULL,NULL),
(124,167,60,41,3,NULL,'Pending','[DEMO-SEED C052 AP-3] Awaiting final manager approval.','2026-04-03 09:00:00',NULL,NULL,NULL),
(125,168,61,42,1,NULL,'Approved','[DEMO-SEED C053 AP-1] Budget owner approved the demonstration request.','2026-03-17 09:00:00','2026-03-18 10:00:00',NULL,NULL),
(126,168,61,41,2,NULL,'Approved','[DEMO-SEED C053 AP-2] Department director approved the demonstration request.','2026-03-19 09:00:00','2026-03-20 10:00:00',NULL,NULL),
(127,168,61,41,3,NULL,'Pending','[DEMO-SEED C053 AP-3] Awaiting final manager approval.','2026-03-21 09:00:00',NULL,NULL,NULL),
(128,169,62,42,1,NULL,'Approved','[DEMO-SEED C054 AP-1] Budget owner approved the demonstration request.','2026-03-04 09:00:00','2026-03-05 10:00:00',NULL,NULL),
(129,169,62,41,2,NULL,'Approved','[DEMO-SEED C054 AP-2] Department director approved the demonstration request.','2026-03-06 09:00:00','2026-03-07 10:00:00',NULL,NULL),
(130,169,62,41,3,NULL,'Pending','[DEMO-SEED C054 AP-3] Awaiting final manager approval.','2026-03-08 09:00:00',NULL,NULL,NULL),
(131,170,63,42,1,NULL,'Approved','[DEMO-SEED C055 AP-1] Budget owner approved the demonstration request.','2026-02-19 09:00:00','2026-02-20 10:00:00',NULL,NULL),
(132,170,63,41,2,NULL,'Approved','[DEMO-SEED C055 AP-2] Department director approved the demonstration request.','2026-02-21 09:00:00','2026-02-22 10:00:00',NULL,NULL),
(133,170,63,41,3,NULL,'Pending','[DEMO-SEED C055 AP-3] Awaiting final manager approval.','2026-02-23 09:00:00',NULL,NULL,NULL),
(134,171,64,42,1,NULL,'Approved','[DEMO-SEED C056 AP-1] Budget owner approved the demonstration request.','2026-02-06 09:00:00','2026-02-07 10:00:00',NULL,NULL),
(135,171,64,41,2,NULL,'Approved','[DEMO-SEED C056 AP-2] Department director approved the demonstration request.','2026-02-08 09:00:00','2026-02-09 10:00:00',NULL,NULL),
(136,171,64,41,3,NULL,'Pending','[DEMO-SEED C056 AP-3] Awaiting final manager approval.','2026-02-10 09:00:00',NULL,NULL,NULL),
(137,172,65,42,1,NULL,'Approved','[DEMO-SEED C057 AP-1] Preliminary manager approval recorded.','2026-01-24 09:00:00','2026-01-25 10:00:00',NULL,NULL),
(138,172,65,41,2,NULL,'Rejected','[DEMO-SEED C057 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-26 09:00:00','2026-01-27 10:00:00',NULL,NULL),
(139,173,66,42,1,NULL,'Approved','[DEMO-SEED C058 AP-1] Preliminary manager approval recorded.','2026-01-11 09:00:00','2026-01-12 10:00:00',NULL,NULL),
(140,173,66,41,2,NULL,'Rejected','[DEMO-SEED C058 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-13 09:00:00','2026-01-14 10:00:00',NULL,NULL),
(141,174,67,42,1,NULL,'Approved','[DEMO-SEED C059 AP-1] Preliminary manager approval recorded.','2025-12-29 09:00:00','2025-12-30 10:00:00',NULL,NULL),
(142,174,67,41,2,NULL,'Rejected','[DEMO-SEED C059 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-31 09:00:00','2026-01-01 10:00:00',NULL,NULL),
(143,175,68,42,1,NULL,'Approved','[DEMO-SEED C060 AP-1] Preliminary manager approval recorded.','2025-12-16 09:00:00','2025-12-17 10:00:00',NULL,NULL),
(144,175,68,41,2,NULL,'Rejected','[DEMO-SEED C060 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-18 09:00:00','2025-12-19 10:00:00',NULL,NULL),
(145,176,69,42,1,NULL,'Approved','[DEMO-SEED C061 AP-1] Preliminary manager approval recorded.','2025-12-03 09:00:00','2025-12-04 10:00:00',NULL,NULL),
(146,176,69,41,2,NULL,'Rejected','[DEMO-SEED C061 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-05 09:00:00','2025-12-06 10:00:00',NULL,NULL),
(147,177,70,42,1,NULL,'Approved','[DEMO-SEED C062 AP-1] Preliminary manager approval recorded.','2025-11-20 09:00:00','2025-11-21 10:00:00',NULL,NULL),
(148,177,70,41,2,NULL,'Rejected','[DEMO-SEED C062 AP-2] Final approval withheld pending the revision requested by Legal.','2025-11-22 09:00:00','2025-11-23 10:00:00',NULL,NULL),
(149,122,71,41,1,NULL,'Approved','[DEMO-SEED C007 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-21 11:00:00','2026-10-22 15:00:00',NULL,NULL),
(150,122,71,42,2,NULL,'Approved','[DEMO-SEED C007 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-23 11:00:00','2026-10-24 15:00:00',NULL,NULL),
(151,122,71,41,3,NULL,'Approved','[DEMO-SEED C007 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-25 11:00:00','2026-10-26 15:00:00',NULL,NULL),
(152,122,71,42,4,NULL,'Approved','[DEMO-SEED C007 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-27 11:00:00','2026-10-28 15:00:00',NULL,NULL),
(153,123,72,41,1,NULL,'Approved','[DEMO-SEED C008 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-16 11:00:00','2026-10-17 15:00:00',NULL,NULL),
(154,123,72,42,2,NULL,'Approved','[DEMO-SEED C008 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-18 11:00:00','2026-10-19 15:00:00',NULL,NULL),
(155,123,72,41,3,NULL,'Approved','[DEMO-SEED C008 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-20 11:00:00','2026-10-21 15:00:00',NULL,NULL),
(156,123,72,42,4,NULL,'Approved','[DEMO-SEED C008 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-22 11:00:00','2026-10-23 15:00:00',NULL,NULL),
(157,124,73,41,1,NULL,'Approved','[DEMO-SEED C009 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-11 11:00:00','2026-10-12 15:00:00',NULL,NULL),
(158,124,73,42,2,NULL,'Approved','[DEMO-SEED C009 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-13 11:00:00','2026-10-14 15:00:00',NULL,NULL),
(159,124,73,41,3,NULL,'Approved','[DEMO-SEED C009 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-15 11:00:00','2026-10-16 15:00:00',NULL,NULL),
(160,124,73,42,4,NULL,'Approved','[DEMO-SEED C009 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-17 11:00:00','2026-10-18 15:00:00',NULL,NULL),
(161,125,74,41,1,NULL,'Approved','[DEMO-SEED C010 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-06 11:00:00','2026-10-07 15:00:00',NULL,NULL),
(162,125,74,42,2,NULL,'Approved','[DEMO-SEED C010 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-08 11:00:00','2026-10-09 15:00:00',NULL,NULL),
(163,125,74,41,3,NULL,'Approved','[DEMO-SEED C010 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-10 11:00:00','2026-10-11 15:00:00',NULL,NULL),
(164,125,74,42,4,NULL,'Approved','[DEMO-SEED C010 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-12 11:00:00','2026-10-13 15:00:00',NULL,NULL),
(165,126,75,41,1,NULL,'Approved','[DEMO-SEED C011 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-09-26 11:00:00','2026-09-27 15:00:00',NULL,NULL),
(166,126,75,42,2,NULL,'Approved','[DEMO-SEED C011 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-09-28 11:00:00','2026-09-29 15:00:00',NULL,NULL),
(167,126,75,41,3,NULL,'Approved','[DEMO-SEED C011 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-09-30 11:00:00','2026-10-01 15:00:00',NULL,NULL),
(168,126,75,42,4,NULL,'Approved','[DEMO-SEED C011 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-02 11:00:00','2026-10-03 15:00:00',NULL,NULL),
(169,135,76,41,1,NULL,'Approved','[DEMO-SEED C020 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(170,135,76,42,2,NULL,'Approved','[DEMO-SEED C020 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(171,135,76,41,3,NULL,'Approved','[DEMO-SEED C020 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(172,135,76,42,4,NULL,'Approved','[DEMO-SEED C020 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-09 11:00:00','2026-10-10 15:00:00',NULL,NULL),
(173,136,77,41,1,NULL,'Approved','[DEMO-SEED C021 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-01 11:00:00','2026-10-02 15:00:00',NULL,NULL),
(174,136,77,42,2,NULL,'Approved','[DEMO-SEED C021 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(175,136,77,41,3,NULL,'Approved','[DEMO-SEED C021 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(176,136,77,42,4,NULL,'Approved','[DEMO-SEED C021 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(177,116,78,41,1,NULL,'Approved','[DEMO-SEED C001 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-12-01 11:00:00','2026-12-02 15:00:00',NULL,NULL),
(178,116,78,42,2,NULL,'Approved','[DEMO-SEED C001 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-12-03 11:00:00','2026-12-04 15:00:00',NULL,NULL),
(179,116,78,41,3,NULL,'Approved','[DEMO-SEED C001 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-12-05 11:00:00','2026-12-06 15:00:00',NULL,NULL),
(180,116,78,42,4,NULL,'Approved','[DEMO-SEED C001 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-07 11:00:00','2026-12-08 15:00:00',NULL,NULL),
(181,117,79,41,1,NULL,'Approved','[DEMO-SEED C002 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-26 11:00:00','2026-11-27 15:00:00',NULL,NULL),
(182,117,79,42,2,NULL,'Approved','[DEMO-SEED C002 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-28 11:00:00','2026-11-29 15:00:00',NULL,NULL),
(183,117,79,41,3,NULL,'Approved','[DEMO-SEED C002 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-30 11:00:00','2026-12-01 15:00:00',NULL,NULL),
(184,117,79,42,4,NULL,'Approved','[DEMO-SEED C002 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-02 11:00:00','2026-12-03 15:00:00',NULL,NULL),
(185,118,80,41,1,NULL,'Approved','[DEMO-SEED C003 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-21 11:00:00','2026-11-22 15:00:00',NULL,NULL),
(186,118,80,42,2,NULL,'Approved','[DEMO-SEED C003 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-23 11:00:00','2026-11-24 15:00:00',NULL,NULL),
(187,118,80,41,3,NULL,'Approved','[DEMO-SEED C003 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-25 11:00:00','2026-11-26 15:00:00',NULL,NULL),
(188,118,80,42,4,NULL,'Approved','[DEMO-SEED C003 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-27 11:00:00','2026-11-28 15:00:00',NULL,NULL),
(189,119,81,41,1,NULL,'Approved','[DEMO-SEED C004 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-16 11:00:00','2026-11-17 15:00:00',NULL,NULL),
(190,119,81,42,2,NULL,'Approved','[DEMO-SEED C004 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-18 11:00:00','2026-11-19 15:00:00',NULL,NULL),
(191,119,81,41,3,NULL,'Approved','[DEMO-SEED C004 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-20 11:00:00','2026-11-21 15:00:00',NULL,NULL),
(192,119,81,42,4,NULL,'Approved','[DEMO-SEED C004 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-22 11:00:00','2026-11-23 15:00:00',NULL,NULL),
(193,120,82,41,1,NULL,'Approved','[DEMO-SEED C005 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-11 11:00:00','2026-11-12 15:00:00',NULL,NULL),
(194,120,82,42,2,NULL,'Approved','[DEMO-SEED C005 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-13 11:00:00','2026-11-14 15:00:00',NULL,NULL),
(195,120,82,41,3,NULL,'Approved','[DEMO-SEED C005 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-15 11:00:00','2026-11-16 15:00:00',NULL,NULL),
(196,120,82,42,4,NULL,'Approved','[DEMO-SEED C005 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-17 11:00:00','2026-11-18 15:00:00',NULL,NULL),
(197,121,83,41,1,NULL,'Approved','[DEMO-SEED C006 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-01 11:00:00','2026-11-02 15:00:00',NULL,NULL),
(198,121,83,42,2,NULL,'Approved','[DEMO-SEED C006 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-03 11:00:00','2026-11-04 15:00:00',NULL,NULL),
(199,121,83,41,3,NULL,'Approved','[DEMO-SEED C006 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-05 11:00:00','2026-11-06 15:00:00',NULL,NULL),
(200,121,83,42,4,NULL,'Approved','[DEMO-SEED C006 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-07 11:00:00','2026-11-08 15:00:00',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=524 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(391,56,'PROPOSAL_DECISION','ContractProposal',53,'{\"seed_key\":\"AUD-P-9\",\"proposalCode\":\"CP-2026-011\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-09-15 13:20:00'),
(392,41,'PROPOSAL_DECISION','ContractProposal',52,'{\"seed_key\":\"AUD-P-8\",\"proposalCode\":\"CP-2026-010\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-09-21 12:20:00'),
(393,46,'SUBMIT_REVIEW','Contract',125,'{\"seed_key\":\"AUD-C-9\",\"contractCode\":\"VM-2026-026\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-09-27 11:15:00'),
(394,45,'CREATE','Contract',124,'{\"seed_key\":\"AUD-C-8\",\"contractCode\":\"VM-2026-025\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-01 10:15:00'),
(395,62,'PROPOSAL_DECISION','ContractProposal',51,'{\"seed_key\":\"AUD-P-7\",\"proposalCode\":\"CP-2026-009\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-01 11:20:00'),
(396,41,'PROPOSAL_DECISION','ContractProposal',50,'{\"seed_key\":\"AUD-P-6\",\"proposalCode\":\"CP-2026-008\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-07 10:20:00'),
(397,50,'SUBMIT_REVIEW','Contract',123,'{\"seed_key\":\"AUD-C-7\",\"contractCode\":\"VM-2026-024\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-09 09:15:00'),
(398,49,'CREATE','Contract',122,'{\"seed_key\":\"AUD-C-6\",\"contractCode\":\"VM-2026-023\",\"status\":\"Approved\",\"demo\":true}','127.0.0.1','2026-10-13 15:15:00'),
(399,60,'PROPOSAL_DECISION','ContractProposal',49,'{\"seed_key\":\"AUD-P-5\",\"proposalCode\":\"CP-2026-007\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-13 15:20:00'),
(400,42,'APPROVAL_APPROVED','Contract',123,'{\"seed_key\":\"AUD-W-7\",\"contractCode\":\"VM-2026-024\",\"demo\":true}','127.0.0.1','2026-10-16 12:25:00'),
(401,41,'PROPOSAL_DECISION','ContractProposal',48,'{\"seed_key\":\"AUD-P-4\",\"proposalCode\":\"CP-2026-006\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-19 14:20:00'),
(402,43,'REVIEW_APPROVED','Contract',122,'{\"seed_key\":\"AUD-W-6\",\"contractCode\":\"VM-2026-023\",\"demo\":true}','127.0.0.1','2026-10-20 11:25:00'),
(403,46,'SUBMIT_REVIEW','Contract',121,'{\"seed_key\":\"AUD-C-5\",\"contractCode\":\"VM-2026-022\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-10-23 14:15:00'),
(404,58,'PROPOSAL_DECISION','ContractProposal',47,'{\"seed_key\":\"AUD-P-3\",\"proposalCode\":\"CP-2026-005\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-29 13:20:00'),
(405,42,'APPROVAL_APPROVED','Contract',121,'{\"seed_key\":\"AUD-W-5\",\"contractCode\":\"VM-2026-022\",\"demo\":true}','127.0.0.1','2026-10-30 16:25:00'),
(406,41,'APPROVE_COUNTERPARTY','Counterparty',48,'{\"seed_key\":\"AUD-CP-0\",\"code\":\"VNM-DM-001\",\"name\":\"Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-01 10:30:00'),
(407,45,'CREATE','Contract',120,'{\"seed_key\":\"AUD-C-4\",\"contractCode\":\"VM-2026-021\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-01 13:15:00'),
(408,41,'PROPOSAL_DECISION','ContractProposal',46,'{\"seed_key\":\"AUD-P-2\",\"proposalCode\":\"CP-2026-004\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-04 12:20:00'),
(409,41,'APPROVE_COUNTERPARTY','Counterparty',49,'{\"seed_key\":\"AUD-CP-1\",\"code\":\"VNM-DM-002\",\"name\":\"Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-05 10:30:00'),
(410,41,'APPROVE_COUNTERPARTY','Counterparty',50,'{\"seed_key\":\"AUD-CP-2\",\"code\":\"VNM-DM-003\",\"name\":\"Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)\",\"demo\":true}','127.0.0.1','2026-11-09 10:30:00'),
(411,48,'SUBMIT_REVIEW','Contract',119,'{\"seed_key\":\"AUD-C-3\",\"contractCode\":\"VM-2026-020\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-09 12:15:00'),
(412,56,'PROPOSAL_DECISION','ContractProposal',45,'{\"seed_key\":\"AUD-P-1\",\"proposalCode\":\"CP-2026-003\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-10 11:20:00'),
(413,45,'UPLOAD_VERSION','Document',196,'{\"seed_key\":\"AUD-D-0\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-11 14:10:00'),
(414,41,'APPROVE_COUNTERPARTY','Counterparty',51,'{\"seed_key\":\"AUD-CP-3\",\"code\":\"VNM-DM-004\",\"name\":\"Bao bì Sinh học Xanh Việt (Demo)\",\"demo\":true}','127.0.0.1','2026-11-13 10:30:00'),
(415,47,'CREATE','Contract',118,'{\"seed_key\":\"AUD-C-2\",\"contractCode\":\"VM-2026-019\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-13 11:15:00'),
(416,45,'UPLOAD_VERSION','Document',197,'{\"seed_key\":\"AUD-D-1\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Cargo & Liability Insurance Certificate\",\"demo\":true}','127.0.0.1','2026-11-13 14:10:00'),
(417,43,'REVIEW_APPROVED','Contract',120,'{\"seed_key\":\"AUD-W-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-13 15:25:00'),
(418,45,'UPLOAD_VERSION','Document',198,'{\"seed_key\":\"AUD-D-2\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Food Safety Management Certificate\",\"demo\":true}','127.0.0.1','2026-11-15 14:10:00'),
(419,41,'PROPOSAL_DECISION','ContractProposal',44,'{\"seed_key\":\"AUD-P-0\",\"proposalCode\":\"CP-2026-002\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-16 10:20:00'),
(420,46,'SUBMIT_REVIEW','Contract',117,'{\"seed_key\":\"AUD-C-1\",\"contractCode\":\"VM-2026-018\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-17 10:15:00'),
(421,41,'APPROVE_COUNTERPARTY','Counterparty',52,'{\"seed_key\":\"AUD-CP-4\",\"code\":\"VNM-DM-005\",\"name\":\"Công ty TNHH Bao bì Giấy Tân Tiến (Demo)\",\"demo\":true}','127.0.0.1','2026-11-17 10:30:00'),
(422,46,'UPLOAD_VERSION','Document',199,'{\"seed_key\":\"AUD-D-3\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-17 14:10:00'),
(423,42,'APPROVAL_APPROVED','Contract',119,'{\"seed_key\":\"AUD-W-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-17 14:25:00'),
(424,46,'UPLOAD_VERSION','Document',200,'{\"seed_key\":\"AUD-D-4\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Food Safety Management Certificate\",\"demo\":true}','127.0.0.1','2026-11-19 14:10:00'),
(425,41,'SET_ACTIVE','Contract',120,'{\"seed_key\":\"AUD-A-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-20 09:45:00'),
(426,45,'CREATE','Contract',116,'{\"seed_key\":\"AUD-C-0\",\"contractCode\":\"VM-2026-017\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-21 09:15:00'),
(427,41,'APPROVE_COUNTERPARTY','Counterparty',53,'{\"seed_key\":\"AUD-CP-5\",\"code\":\"VNM-DM-006\",\"name\":\"Nhựa Kỹ thuật Sài Gòn Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 10:30:00'),
(428,43,'REVIEW_APPROVED','Contract',118,'{\"seed_key\":\"AUD-W-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-21 13:25:00'),
(429,46,'UPLOAD_VERSION','Document',201,'{\"seed_key\":\"AUD-D-5\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-21 14:10:00'),
(430,47,'UPLOAD_VERSION','Document',202,'{\"seed_key\":\"AUD-D-6\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-23 14:10:00'),
(431,41,'SET_ACTIVE','Contract',119,'{\"seed_key\":\"AUD-A-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-25 09:45:00'),
(432,42,'APPROVAL_APPROVED','Contract',117,'{\"seed_key\":\"AUD-W-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-11-25 12:25:00'),
(433,47,'UPLOAD_VERSION','Document',203,'{\"seed_key\":\"AUD-D-7\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-25 14:10:00'),
(434,43,'REVIEW_APPROVED','Contract',116,'{\"seed_key\":\"AUD-W-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-11-29 11:25:00'),
(435,41,'SET_ACTIVE','Contract',118,'{\"seed_key\":\"AUD-A-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-30 09:45:00'),
(436,41,'EXPIRY_ALERT','Contract',190,'{\"seed_key\":\"AUD-X-4\",\"contractCode\":\"VM-2026-091\",\"endDate\":\"2026-12-26\",\"demo\":true}','127.0.0.1','2026-12-05 08:05:00'),
(437,41,'SET_ACTIVE','Contract',117,'{\"seed_key\":\"AUD-A-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-12-05 09:45:00'),
(438,41,'EXPIRY_ALERT','Contract',187,'{\"seed_key\":\"AUD-X-3\",\"contractCode\":\"VM-2026-088\",\"endDate\":\"2026-12-23\",\"demo\":true}','127.0.0.1','2026-12-06 08:05:00'),
(439,41,'EXPIRY_ALERT','Contract',184,'{\"seed_key\":\"AUD-X-2\",\"contractCode\":\"VM-2026-085\",\"endDate\":\"2026-12-20\",\"demo\":true}','127.0.0.1','2026-12-07 08:05:00'),
(440,41,'EXPIRY_ALERT','Contract',132,'{\"seed_key\":\"AUD-X-1\",\"contractCode\":\"VM-2026-033\",\"endDate\":\"2026-12-25\",\"demo\":true}','127.0.0.1','2026-12-08 08:05:00'),
(441,41,'EXPIRY_ALERT','Contract',129,'{\"seed_key\":\"AUD-X-0\",\"contractCode\":\"VM-2026-030\",\"endDate\":\"2026-12-22\",\"demo\":true}','127.0.0.1','2026-12-09 08:05:00'),
(442,41,'SET_ACTIVE','Contract',116,'{\"seed_key\":\"AUD-A-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-12-10 09:45:00'),
(443,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',29,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-17 09:15:00'),
(444,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',29,'{\"requestCode\":\"DSR-2026-00001\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-18 10:20:00'),
(445,55,'SIGNING_SIMULATED','DigitalSigningRequest',29,'{\"requestCode\":\"DSR-2026-00001\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Phạm Đức Long\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"recordId\":19,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 14:30:00'),
(446,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',30,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-08 09:15:00'),
(447,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',30,'{\"requestCode\":\"DSR-2026-00002\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-11-09 10:20:00'),
(448,41,'SIGNING_SIMULATED','DigitalSigningRequest',30,'{\"requestCode\":\"DSR-2026-00002\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"recordId\":20,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-12 14:30:00'),
(449,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',31,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-30 09:15:00'),
(450,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',31,'{\"requestCode\":\"DSR-2026-00003\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-31 10:20:00'),
(451,42,'SIGNING_SIMULATED','DigitalSigningRequest',31,'{\"requestCode\":\"DSR-2026-00003\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911\",\"recordId\":21,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-03 14:30:00'),
(452,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',32,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-21 09:15:00'),
(453,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',32,'{\"requestCode\":\"DSR-2026-00004\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"demo\":true}','127.0.0.1','2026-10-22 10:20:00'),
(454,56,'SIGNING_SIMULATED','DigitalSigningRequest',32,'{\"requestCode\":\"DSR-2026-00004\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"recordId\":22,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-25 14:30:00'),
(455,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',33,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-12 09:15:00'),
(456,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',33,'{\"requestCode\":\"DSR-2026-00005\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-10-13 10:20:00'),
(457,41,'SIGNING_SIMULATED','DigitalSigningRequest',33,'{\"requestCode\":\"DSR-2026-00005\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"recordId\":23,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-16 14:30:00'),
(458,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',34,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-03 09:15:00'),
(459,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',34,'{\"requestCode\":\"DSR-2026-00006\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-04 10:20:00'),
(460,42,'SIGNING_SIMULATED','DigitalSigningRequest',34,'{\"requestCode\":\"DSR-2026-00006\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8\",\"recordId\":24,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-07 14:30:00'),
(461,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',35,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-24 09:15:00'),
(462,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',35,'{\"requestCode\":\"DSR-2026-00007\",\"signer\":\"Trần Văn Sơn\",\"demo\":true}','127.0.0.1','2026-09-25 10:20:00'),
(463,57,'SIGNING_SIMULATED','DigitalSigningRequest',35,'{\"requestCode\":\"DSR-2026-00007\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Văn Sơn\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"recordId\":25,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-28 14:30:00'),
(464,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',36,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-15 09:15:00'),
(465,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',36,'{\"requestCode\":\"DSR-2026-00008\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-09-16 10:20:00'),
(466,41,'SIGNING_SIMULATED','DigitalSigningRequest',36,'{\"requestCode\":\"DSR-2026-00008\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"recordId\":26,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-19 14:30:00'),
(467,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',37,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-06 09:15:00'),
(468,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',37,'{\"requestCode\":\"DSR-2026-00009\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-09-07 10:20:00'),
(469,42,'SIGNING_SIMULATED','DigitalSigningRequest',37,'{\"requestCode\":\"DSR-2026-00009\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c\",\"recordId\":27,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-10 14:30:00'),
(470,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',38,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-28 09:15:00'),
(471,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',38,'{\"requestCode\":\"DSR-2026-00010\",\"signer\":\"Lê Thị Mai Anh\",\"demo\":true}','127.0.0.1','2026-08-29 10:20:00'),
(472,58,'SIGNING_SIMULATED','DigitalSigningRequest',38,'{\"requestCode\":\"DSR-2026-00010\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Lê Thị Mai Anh\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"recordId\":28,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-01 14:30:00'),
(473,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',39,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-19 09:15:00'),
(474,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',39,'{\"requestCode\":\"DSR-2026-00011\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-08-20 10:20:00'),
(475,41,'SIGNING_SIMULATED','DigitalSigningRequest',39,'{\"requestCode\":\"DSR-2026-00011\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"recordId\":29,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-23 14:30:00'),
(476,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',40,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-10 09:15:00'),
(477,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',40,'{\"requestCode\":\"DSR-2026-00012\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-08-11 10:20:00'),
(478,42,'SIGNING_SIMULATED','DigitalSigningRequest',40,'{\"requestCode\":\"DSR-2026-00012\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9\",\"recordId\":30,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-14 14:30:00'),
(479,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',41,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-01 09:15:00'),
(480,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',41,'{\"requestCode\":\"DSR-2026-00013\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-08-02 10:20:00'),
(481,59,'SIGNING_SIMULATED','DigitalSigningRequest',41,'{\"requestCode\":\"DSR-2026-00013\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Hoàng Minh Quân\",\"documentHash\":\"5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb\",\"recordId\":31,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-05 14:30:00'),
(482,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',42,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-23 09:15:00'),
(483,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',42,'{\"requestCode\":\"DSR-2026-00014\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-24 10:20:00'),
(484,41,'SIGNING_SIMULATED','DigitalSigningRequest',42,'{\"requestCode\":\"DSR-2026-00014\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb\",\"recordId\":32,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-27 14:30:00'),
(485,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',43,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-14 09:15:00'),
(486,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',43,'{\"requestCode\":\"DSR-2026-00015\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-07-15 10:20:00'),
(487,60,'SIGNING_SIMULATED','DigitalSigningRequest',43,'{\"requestCode\":\"DSR-2026-00015\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Vũ Thị Thanh Nga\",\"documentHash\":\"7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41\",\"recordId\":33,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-18 14:30:00'),
(488,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',44,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-05 09:15:00'),
(489,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',44,'{\"requestCode\":\"DSR-2026-00016\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-06 10:20:00'),
(490,41,'SIGNING_SIMULATED','DigitalSigningRequest',44,'{\"requestCode\":\"DSR-2026-00016\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41\",\"recordId\":34,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-09 14:30:00'),
(491,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',45,'{\"contractCode\":\"VM-2026-034\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"6c90e2330dc0f5229be03d90d56f25ec4cbd2885c3f66d22cf30cc51ae63f303\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-26 09:15:00'),
(492,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',45,'{\"requestCode\":\"DSR-2026-00017\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-06-27 10:20:00'),
(493,61,'SIGNING_SIMULATED','DigitalSigningRequest',45,'{\"requestCode\":\"DSR-2026-00017\",\"contractCode\":\"VM-2026-034\",\"signer\":\"Đinh Công Thành\",\"documentHash\":\"6c90e2330dc0f5229be03d90d56f25ec4cbd2885c3f66d22cf30cc51ae63f303\",\"recordId\":35,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-30 14:30:00'),
(494,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',46,'{\"contractCode\":\"VM-2026-035\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"526cf33b1c2fd75ad377a28742b83710b194e55b03f37193510b4dbff9475dfa\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-17 09:15:00'),
(495,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',46,'{\"requestCode\":\"DSR-2026-00018\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-06-18 10:20:00'),
(496,62,'SIGNING_SIMULATED','DigitalSigningRequest',46,'{\"requestCode\":\"DSR-2026-00018\",\"contractCode\":\"VM-2026-035\",\"signer\":\"Ngô Thị Bích Ngọc\",\"documentHash\":\"526cf33b1c2fd75ad377a28742b83710b194e55b03f37193510b4dbff9475dfa\",\"recordId\":36,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-21 14:30:00'),
(497,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',47,'{\"contractCode\":\"VM-2026-036\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"17e547632b7d335bbd0f93c0f506e79c57a65692041359e6e65b1141ab68f565\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(498,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',48,'{\"contractCode\":\"VM-2026-037\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"5de008ed4d6c5f46a863f9880dccf90a267d972aebda6e48a22135f8400806ec\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(499,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',49,'{\"contractCode\":\"VM-2026-038\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"9c88bb08ddf960d0ec2c37682b79135a4559b8c07bc670d38db1eb37e5d75646\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-09 09:15:00'),
(500,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',50,'{\"contractCode\":\"VM-2026-039\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"f0e19cd92e0cf84947b83286f33fa665fdb38b52ead0b551d82e7bda324abba7\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-08 09:15:00'),
(501,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',51,'{\"contractCode\":\"VM-2026-040\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"6775fb42e8fbdd90da1d9d06d285629dfa691ea252e9ad2ff5c81ac0a21e272d\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(502,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',51,'{\"requestCode\":\"DSR-2026-00023\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(503,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',52,'{\"contractCode\":\"VM-2026-041\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"242375cfca62e4323d061c3c42e37b57fd42caea60be88510703bea36152156f\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-05 09:15:00'),
(504,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',52,'{\"requestCode\":\"DSR-2026-00024\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-12-06 10:20:00'),
(505,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',53,'{\"contractCode\":\"VM-2026-042\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"a3aa0f6832e22c65abc38fc0683d2ea53a2be1e3565fa845d2c56db8aeaa46e1\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(506,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',53,'{\"requestCode\":\"DSR-2026-00025\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-12-08 10:20:00'),
(507,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',54,'{\"contractCode\":\"VM-2026-043\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"995afb6fb725351fdd1fb43b6b58394dcb2c0231271786ae1c7a3f87017b3a65\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(508,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',54,'{\"requestCode\":\"DSR-2026-00026\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(509,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',55,'{\"contractCode\":\"VM-2026-044\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"6d231bf3534e26a8e01747d5c91b4c2206d5348e7e02443c084d868cb2878857\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-14 09:15:00'),
(510,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',55,'{\"requestCode\":\"DSR-2026-00027\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-15 10:20:00'),
(511,55,'SIGNING_REJECTED','DigitalSigningRequest',55,'{\"requestCode\":\"DSR-2026-00027\",\"note\":\"Demo: the counterparty declined the simulated signing request.\",\"demo\":true}','127.0.0.1','2026-11-19 11:00:00'),
(512,41,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',56,'{\"contractCode\":\"VM-2026-045\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0009\",\"documentHash\":\"4de6cf0b8274e6fb4758a50a158c790448500c77dbd9d5fca7cc9b7e0fa08a82\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-31 09:15:00'),
(513,41,'SIGNING_REQUEST_SENT','DigitalSigningRequest',56,'{\"requestCode\":\"DSR-2026-00028\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-11-01 10:20:00'),
(514,59,'SIGNING_FAILED','DigitalSigningRequest',56,'{\"requestCode\":\"DSR-2026-00028\",\"error\":\"This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.\",\"demo\":true}','127.0.0.1','2026-11-06 12:00:00'),
(515,41,'SIGNING_COMPLETED','Contract',127,'{\"seed_key\":\"AUD-SIGN-C012\",\"demo\":true,\"contractCode\":\"VM-2026-028\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-11-03 14:30:00'),
(516,41,'SIGNING_COMPLETED','Contract',128,'{\"seed_key\":\"AUD-SIGN-C013\",\"demo\":true,\"contractCode\":\"VM-2026-029\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-10-07 14:30:00'),
(517,41,'SIGNING_COMPLETED','Contract',129,'{\"seed_key\":\"AUD-SIGN-C014\",\"demo\":true,\"contractCode\":\"VM-2026-030\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-09-10 14:30:00'),
(518,41,'SIGNING_COMPLETED','Contract',130,'{\"seed_key\":\"AUD-SIGN-C015\",\"demo\":true,\"contractCode\":\"VM-2026-031\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-08-14 14:30:00'),
(519,41,'SIGNING_COMPLETED','Contract',131,'{\"seed_key\":\"AUD-SIGN-C016\",\"demo\":true,\"contractCode\":\"VM-2026-032\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-27 14:30:00'),
(520,41,'SIGNING_COMPLETED','Contract',132,'{\"seed_key\":\"AUD-SIGN-C017\",\"demo\":true,\"contractCode\":\"VM-2026-033\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-09 14:30:00'),
(521,41,'SIGNING_COMPLETED','Contract',133,'{\"seed_key\":\"AUD-SIGN-C018\",\"demo\":true,\"contractCode\":\"VM-2026-034\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-30 14:30:00'),
(522,41,'SIGNING_COMPLETED','Contract',134,'{\"seed_key\":\"AUD-SIGN-C019\",\"demo\":true,\"contractCode\":\"VM-2026-035\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-21 14:30:00'),
(523,41,'DEMO_SEED_COMPLETED','DemoSeed',NULL,'{\"demo\":true,\"seed_version\":1,\"anchor\":\"2026-12-11\",\"core\":{\"documents\":161,\"versions\":164,\"reviews\":33,\"approvals\":94,\"history\":285,\"notifications\":77,\"audit\":52,\"backfilled_files\":16},\"signing\":{\"requests\":28,\"signed\":18,\"records\":18,\"rejected\":1,\"failed\":1,\"pending\":4,\"awaiting\":4,\"skipped\":0,\"errors\":[],\"finalised_contracts\":8},\"note\":\"All seeded records are fictional demonstration data.\"}','127.0.0.1','2026-12-11 21:24:35');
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
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(22,55,48,'Phạm Đức Long','Giám đốc Điều hành','0901000001',1),
(23,56,49,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','0901000002',1),
(24,57,50,'Trần Văn Sơn','Giám đốc Tài chính','0901000003',1),
(25,58,51,'Lê Thị Mai Anh','Quản lý Hợp đồng','0901000004',1),
(26,59,52,'Hoàng Minh Quân','Giám đốc Vận hành','0901000005',1),
(27,60,53,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','0901000006',1),
(28,61,54,'Đinh Công Thành','Giám đốc Kỹ thuật','0901000007',1),
(29,62,55,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','0901000008',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(116,'VM-2026-017','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED C001] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-12-10','2028-12-09','2028-11-09',1,'Active','2026-11-20 00:00:00','2026-12-07 14:05:00'),
(117,'VM-2026-018','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED C002] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-12-05','2029-12-04','2029-11-04',1,'Active','2026-11-15 00:00:00','2026-12-02 14:05:00'),
(118,'VM-2026-019','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED C003] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-11-30','2028-11-29','2028-10-30',1,'Active','2026-11-10 00:00:00','2026-11-27 14:05:00'),
(119,'VM-2026-020','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED C004] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-11-25','2029-11-24','2029-10-25',1,'Active','2026-11-05 00:00:00','2026-11-22 14:05:00'),
(120,'VM-2026-021','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED C005] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',23500000000.00,'VND','2026-11-20','2028-11-19','2028-10-20',1,'Active','2026-10-31 00:00:00','2026-11-17 14:05:00'),
(121,'VM-2026-022','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED C006] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',48000000000.00,'VND','2026-11-10','2029-11-09','2029-10-10',1,'Active','2026-10-21 00:00:00','2026-11-07 14:05:00'),
(122,'VM-2026-023','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED C007] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',92000000000.00,'VND','2026-10-30','2028-10-29','2028-09-29',0,'Approved','2026-10-10 00:00:00','2026-10-24 13:52:00'),
(123,'VM-2026-024','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED C008] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-10-25','2029-10-24','2029-09-24',0,'Approved','2026-10-05 00:00:00','2026-10-19 13:52:00'),
(124,'VM-2026-025','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED C009] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-10-20','2028-10-19','2028-09-19',0,'Approved','2026-09-30 00:00:00','2026-10-14 13:52:00'),
(125,'VM-2026-026','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED C010] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-10-15','2029-10-14','2029-09-14',0,'Approved','2026-09-25 00:00:00','2026-10-09 13:52:00'),
(126,'VM-2026-027','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED C011] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-10-05','2028-10-04','2028-09-04',0,'Approved','2026-09-15 00:00:00','2026-09-29 13:52:00'),
(127,'VM-2026-028','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,48,'DM-PRC-02','[DEMO-SEED C012] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-07-10','2027-05-20','2027-04-20',1,'Signed','2026-06-15 09:05:00','2026-11-03 14:30:00'),
(128,'VM-2026-029','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,49,'DM-CON-01','[DEMO-SEED C013] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-07-01','2027-06-29','2027-05-30',1,'Signed','2026-06-06 09:05:00','2026-10-07 14:30:00'),
(129,'VM-2026-030','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,50,'DM-CON-02','[DEMO-SEED C014] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',68000000000.00,'VND','2026-06-22','2026-12-22','2026-11-22',1,'Signed','2026-05-28 09:05:00','2026-09-10 14:30:00'),
(130,'VM-2026-031','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,51,'DM-PRC-01','[DEMO-SEED C015] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',95000000000.00,'VND','2026-06-13','2027-09-17','2027-08-18',1,'Signed','2026-05-19 09:05:00','2026-08-14 14:30:00'),
(131,'VM-2026-032','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,52,'DM-PRC-02','[DEMO-SEED C016] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',138000000000.00,'VND','2026-06-04','2027-10-27','2027-09-27',1,'Signed','2026-05-10 09:05:00','2026-07-27 14:30:00'),
(132,'VM-2026-033','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,53,'DM-CON-01','[DEMO-SEED C017] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',18000000000.00,'VND','2026-05-26','2026-12-25','2026-11-25',1,'Signed','2026-05-01 09:05:00','2026-07-09 14:30:00'),
(133,'VM-2026-034','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,54,'DM-LOG-02','[DEMO-SEED C018] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-05-17','2028-01-15','2027-12-16',1,'Signed','2026-04-22 09:05:00','2026-06-30 14:30:00'),
(134,'VM-2026-035','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,55,'DM-LOG-01','[DEMO-SEED C019] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-05-08','2028-02-24','2028-01-25',1,'Signed','2026-04-13 09:05:00','2026-06-21 14:30:00'),
(135,'VM-2026-036','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED C020] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-10-07','2027-09-27','2027-08-28',0,'Approved','2026-09-22 10:20:00','2026-10-06 13:52:00'),
(136,'VM-2026-037','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED C021] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-10-05','2027-10-04','2027-09-04',0,'Approved','2026-09-20 10:20:00','2026-10-04 13:52:00'),
(137,'VM-2026-038','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED C022] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-10-03','2027-10-11','2027-09-11',0,'Approved','2026-09-18 10:20:00','2026-10-02 13:52:00'),
(138,'VM-2026-039','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED C023] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-10-01','2027-10-18','2027-09-18',0,'Approved','2026-09-16 10:20:00','2026-09-30 13:52:00'),
(139,'VM-2026-040','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED C024] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-29','2027-10-25','2027-09-25',1,'Active','2026-09-14 10:20:00','2026-10-01 14:05:00'),
(140,'VM-2026-041','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED C025] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-27','2027-11-01','2027-10-02',1,'Active','2026-09-12 10:20:00','2026-09-29 14:05:00'),
(141,'VM-2026-042','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED C026] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-09-25','2027-11-08','2027-10-09',1,'Active','2026-09-10 10:20:00','2026-09-27 14:05:00'),
(142,'VM-2026-043','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED C027] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-09-23','2027-11-15','2027-10-16',1,'Active','2026-09-08 10:20:00','2026-09-25 14:05:00'),
(143,'VM-2026-044','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED C028] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-21','2027-11-22','2027-10-23',0,'Approved','2026-09-06 10:20:00','2026-09-20 13:52:00'),
(144,'VM-2026-045','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,52,'DM-PRC-02','[DEMO-SEED C029] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-19','2027-11-29','2027-10-30',1,'Active','2026-09-04 10:20:00','2026-09-21 14:05:00'),
(145,'VM-2026-046','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED C030] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-10','2028-01-10','2027-12-11',0,'Draft','2025-11-06 11:30:00','2025-11-11 10:13:00'),
(146,'VM-2026-047','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,61,'DM-CON-02','[DEMO-SEED C031] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-11','2028-01-11','2027-12-12',0,'Draft','2025-10-24 12:37:00','2025-10-29 10:13:00'),
(147,'VM-2026-048','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,9,68,'DM-MKT-01','[DEMO-SEED C032] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-12','2028-01-12','2027-12-13',0,'Draft','2025-10-11 13:44:00','2025-10-16 10:13:00'),
(148,'VM-2026-049','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,10,75,'DM-QA-01','[DEMO-SEED C033] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-13','2028-01-13','2027-12-14',0,'Draft','2026-11-22 14:51:00','2026-11-27 10:13:00'),
(149,'VM-2026-050','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,48,'DM-CON-01','[DEMO-SEED C034] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',950000.00,'USD','2027-01-14','2028-01-14','2027-12-15',0,'Draft','2026-11-09 15:58:00','2026-11-14 10:13:00'),
(150,'VM-2026-051','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED C035] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-15','2028-01-15','2027-12-16',0,'Draft','2026-10-27 16:05:00','2026-11-01 10:13:00'),
(151,'VM-2026-052','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,62,'DM-PRC-01','[DEMO-SEED C036] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2027-01-16','2028-01-16','2027-12-17',0,'Draft','2026-10-14 08:12:00','2026-10-19 10:13:00'),
(152,'VM-2026-053','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,9,69,'DM-MKT-01','[DEMO-SEED C037] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2027-01-17','2028-01-17','2027-12-18',0,'Draft','2026-10-01 09:19:00','2026-10-06 10:13:00'),
(153,'VM-2026-054','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,10,76,'DM-QA-01','[DEMO-SEED C038] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2027-01-18','2028-01-18','2027-12-19',0,'Draft','2026-09-18 10:26:00','2026-09-23 10:13:00'),
(154,'VM-2026-055','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,49,'DM-CON-02','[DEMO-SEED C039] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-19','2028-01-19','2027-12-20',0,'Draft','2026-09-05 11:33:00','2026-09-10 10:13:00'),
(155,'VM-2026-056','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,56,'DM-LOG-01','[DEMO-SEED C040] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-31','2027-12-31','2027-12-01',0,'Draft','2026-08-23 12:40:00','2026-08-28 10:13:00'),
(156,'VM-2026-057','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,63,'DM-PRC-02','[DEMO-SEED C041] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-01','2028-01-01','2027-12-02',0,'Draft','2026-08-10 13:47:00','2026-08-15 10:13:00'),
(157,'VM-2026-058','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,9,70,'DM-MKT-01','[DEMO-SEED C042] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-02','2028-01-02','2027-12-03',0,'Draft','2026-07-28 14:54:00','2026-08-02 10:13:00'),
(158,'VM-2026-059','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,8,77,'DM-FIN-01','[DEMO-SEED C043] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2027-01-03','2028-01-03','2027-12-04',0,'Draft','2026-07-15 15:01:00','2026-07-20 10:13:00'),
(159,'VM-2026-060','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,50,'DM-PRC-01','[DEMO-SEED C044] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-04','2028-01-04','2027-12-05',0,'Draft','2026-07-02 16:08:00','2026-07-07 10:13:00'),
(160,'VM-2026-061','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,57,'DM-LOG-02','[DEMO-SEED C045] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-23','2028-12-22','2028-11-22',0,'PendingReview','2026-06-19 08:15:00','2026-06-27 11:26:00'),
(161,'VM-2026-062','Factory Automation Integration Agreement (Hợp đồng Tích hợp Tự động hóa Nhà máy)',3,11,64,'DM-IT-01','[DEMO-SEED C046] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-24','2027-12-24','2027-11-24',0,'PendingReview','2026-06-06 09:22:00','2026-06-14 11:26:00'),
(162,'VM-2026-063','Dry Goods Storage Agreement (Hợp đồng Lưu kho Hàng khô)',3,3,71,'DM-LOG-02','[DEMO-SEED C047] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingReview','2026-05-24 10:29:00','2026-06-01 11:26:00'),
(163,'VM-2026-064','Corporate Administrative Services Agreement (Hợp đồng Dịch vụ Hành chính Doanh nghiệp)',3,8,78,'DM-FIN-01','[DEMO-SEED C048] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-24','2028-12-23','2028-11-23',0,'PendingApproval','2026-05-11 11:36:00','2026-05-22 12:39:00'),
(164,'VM-2026-065','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,51,'DM-PRC-02','[DEMO-SEED C049] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingApproval','2026-04-28 12:43:00','2026-05-09 12:39:00'),
(165,'VM-2026-066','Filling Line Upgrade Agreement (Hợp đồng Nâng cấp Dây chuyền Chiết rót)',1,2,58,'DM-CON-01','[DEMO-SEED C050] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2026-12-16','2028-12-15','2028-11-15',0,'PendingApproval','2026-04-15 13:50:00','2026-04-26 12:39:00'),
(166,'VM-2026-067','Cybersecurity Monitoring Agreement (Hợp đồng Giám sát An ninh mạng)',3,11,65,'DM-IT-01','[DEMO-SEED C051] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1250000.00,'USD','2026-12-17','2028-12-16','2028-11-16',0,'PendingApproval','2026-04-02 14:57:00','2026-04-13 12:39:00'),
(167,'VM-2026-068','Regional Distribution Centre Agreement (Hợp đồng Thuê Trung tâm Phân phối)',3,3,72,'DM-LOG-01','[DEMO-SEED C052] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'PendingApproval','2026-03-20 15:04:00','2026-03-31 12:39:00'),
(168,'VM-2026-069','General Trade Distribution Agreement (Hợp đồng Phân phối Kênh Truyền thống)',2,3,79,'DM-LOG-02','[DEMO-SEED C053] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'PendingApproval','2026-03-07 16:11:00','2026-03-18 12:39:00'),
(169,'VM-2026-070','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,52,'DM-CON-01','[DEMO-SEED C054] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'PendingApproval','2026-02-22 08:18:00','2026-03-05 12:39:00'),
(170,'VM-2026-071','Industrial Refrigeration System Supply Agreement (Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp)',1,2,59,'DM-CON-02','[DEMO-SEED C055] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-21','2028-12-20','2028-11-20',0,'PendingApproval','2026-02-09 09:25:00','2026-02-20 12:39:00'),
(171,'VM-2026-072','ERP Application Support Agreement (Hợp đồng Hỗ trợ Ứng dụng ERP)',3,11,66,'DM-IT-01','[DEMO-SEED C056] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-22','2028-12-21','2028-11-21',0,'PendingApproval','2026-01-27 10:32:00','2026-02-07 12:39:00'),
(172,'VM-2026-073','Cold Storage Capacity Agreement (Hợp đồng Thuê Kho lạnh)',3,3,73,'DM-LOG-02','[DEMO-SEED C057] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-31','2028-07-03','2028-06-03',0,'RevisionRequested','2026-01-14 11:39:00','2026-01-28 13:52:00'),
(173,'VM-2026-074','Modern Trade Distribution Agreement (Hợp đồng Phân phối Kênh Hiện đại)',2,3,80,'DM-LOG-01','[DEMO-SEED C058] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-01','2028-07-04','2028-06-04',0,'RevisionRequested','2026-01-01 12:46:00','2026-01-15 13:52:00'),
(174,'VM-2026-075','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,53,'DM-CON-02','[DEMO-SEED C059] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-02','2028-07-05','2028-06-05',0,'RevisionRequested','2025-12-19 13:53:00','2026-01-02 13:52:00'),
(175,'VM-2026-076','UHT Processing Equipment Purchase Agreement (Hợp đồng Mua sắm Thiết bị Chế biến UHT)',1,2,60,'DM-PRC-01','[DEMO-SEED C060] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-12-19','2028-06-21','2028-05-22',0,'RevisionRequested','2025-12-06 14:00:00','2025-12-20 13:52:00'),
(176,'VM-2026-077','Cloud Data Platform Service Agreement (Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây)',3,11,67,'DM-IT-01','[DEMO-SEED C061] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-20','2028-06-22','2028-05-23',0,'RevisionRequested','2025-11-23 15:07:00','2025-12-07 13:52:00'),
(177,'VM-2026-078','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,10,74,'DM-QA-01','[DEMO-SEED C062] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-21','2028-06-23','2028-05-24',0,'RevisionRequested','2025-11-10 16:14:00','2025-11-24 13:52:00'),
(178,'VM-2026-079','Regional Distributor Agreement (Hợp đồng Phân phối Khu vực)',2,3,81,'DM-LOG-02','[DEMO-SEED C063] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-17','2028-12-16','2028-11-16',0,'Approved','2025-10-28 08:21:00','2025-11-11 13:52:00'),
(179,'VM-2026-080','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,54,'DM-LOG-01','[DEMO-SEED C064] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'Approved','2025-10-15 09:28:00','2025-10-29 13:52:00'),
(180,'VM-2026-081','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,61,'DM-PRC-02','[DEMO-SEED C065] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'Approved','2026-11-26 10:35:00','2026-12-10 13:52:00'),
(181,'VM-2026-082','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,9,68,'DM-MKT-01','[DEMO-SEED C066] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'Approved','2026-11-13 11:42:00','2026-11-27 13:52:00'),
(182,'VM-2026-083','Chemical & Physical Analysis Agreement (Hợp đồng Phân tích Hóa lý)',3,10,75,'DM-QA-01','[DEMO-SEED C067] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-11-15','2028-04-21','2028-03-22',1,'Active','2026-10-31 12:49:00','2026-11-17 14:05:00'),
(183,'VM-2026-084','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED C068] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',420000.00,'USD','2026-11-03','2028-04-27','2028-03-28',1,'Active','2026-10-18 13:56:00','2026-11-04 14:05:00'),
(184,'VM-2026-085','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,55,'DM-LOG-02','[DEMO-SEED C069] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-10-22','2026-12-20','2026-11-20',1,'Active','2026-10-05 14:03:00','2026-10-22 14:05:00'),
(185,'VM-2026-086','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,62,'DM-CON-01','[DEMO-SEED C070] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-10-10','2028-05-09','2028-04-09',1,'Active','2026-09-22 15:10:00','2026-10-09 14:05:00'),
(186,'VM-2026-087','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,9,69,'DM-MKT-01','[DEMO-SEED C071] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-09-28','2028-05-15','2028-04-15',1,'Active','2026-09-09 16:17:00','2026-09-26 14:05:00'),
(187,'VM-2026-088','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,10,76,'DM-QA-01','[DEMO-SEED C072] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-09-16','2026-12-23','2026-11-23',1,'Active','2026-08-27 08:24:00','2026-09-13 14:05:00'),
(188,'VM-2026-089','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED C073] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-09-04','2028-05-27','2028-04-27',1,'Active','2026-08-14 09:31:00','2026-08-31 14:05:00'),
(189,'VM-2026-090','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,56,'DM-LOG-01','[DEMO-SEED C074] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-08-23','2028-06-02','2028-05-03',1,'Active','2026-08-01 10:38:00','2026-08-18 14:05:00'),
(190,'VM-2026-091','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,63,'DM-CON-02','[DEMO-SEED C075] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-08-11','2026-12-26','2026-11-26',1,'Active','2026-07-19 11:45:00','2026-08-05 14:05:00'),
(191,'VM-2026-092','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,9,70,'DM-MKT-01','[DEMO-SEED C076] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-07-30','2026-12-27','2026-11-27',1,'Active','2026-07-06 12:52:00','2026-07-23 14:05:00'),
(192,'VM-2026-093','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,8,77,'DM-FIN-01','[DEMO-SEED C077] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2025-05-08','2026-08-06',NULL,0,'Closed','2025-04-23 13:59:00','2025-05-13 15:18:00'),
(193,'VM-2026-094','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED C078] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2025-05-07','2026-08-05',NULL,0,'Closed','2025-04-22 14:06:00','2025-05-12 15:18:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposal`
--

LOCK TABLES `contractproposal` WRITE;
/*!40000 ALTER TABLE `contractproposal` DISABLE KEYS */;
INSERT INTO `contractproposal` VALUES
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL),
(44,'CP-2026-002','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P01] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-12-06','2028-12-05','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',55,'2026-11-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-11-13 10:15:00',116,'2026-11-11 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-20 10:30:00','Demo conversion: both reviewers approved the request.'),
(45,'CP-2026-003','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P02] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-29','2029-11-28','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',56,'2026-11-10 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-11-07 10:15:00',117,'2026-11-04 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(46,'CP-2026-004','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED P03] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-22','2028-11-21','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',57,'2026-11-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-11-01 10:15:00',118,'2026-10-28 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(47,'CP-2026-005','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED P04] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-15','2029-11-14','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',58,'2026-10-29 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-10-26 10:15:00',119,'2026-10-21 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(48,'CP-2026-006','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED P05] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-08','2028-11-07','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',59,'2026-10-23 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-10-16 10:15:00',120,'2026-10-14 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-31 10:30:00','Demo conversion: both reviewers approved the request.'),
(49,'CP-2026-007','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED P06] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-11-01','2029-10-31','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',60,'2026-10-12 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-10-10 10:15:00',121,'2026-10-07 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-21 10:30:00','Demo conversion: both reviewers approved the request.'),
(50,'CP-2026-008','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED P07] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-25','2028-10-24','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',61,'2026-10-06 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-10-04 10:15:00',122,'2026-09-30 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(51,'CP-2026-009','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED P08] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-18','2029-10-17','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',62,'2026-09-30 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-09-28 10:15:00',123,'2026-09-23 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(52,'CP-2026-010','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P09] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-11','2028-10-10','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',55,'2026-09-24 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-09-18 10:15:00',124,'2026-09-16 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-30 10:30:00','Demo conversion: both reviewers approved the request.'),
(53,'CP-2026-011','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P10] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-10-04','2029-10-03','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',56,'2026-09-18 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-09-12 10:15:00',125,'2026-09-09 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-25 10:30:00','Demo conversion: both reviewers approved the request.'),
(54,'CP-2026-012','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED P11] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-27','2028-09-26','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',57,'2026-09-07 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-09-06 10:15:00',126,'2026-09-02 09:10:00','2026-12-11 21:24:21','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(55,'CP-2026-013','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED P12] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-20','2029-09-19','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',58,'2026-09-01 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-08-31 10:15:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(56,'CP-2026-014','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED P13] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-13','2028-09-12','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',59,'2026-08-26 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-08-21 10:15:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(57,'CP-2026-015','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED P14] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-09-06','2029-09-05','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',60,'2026-08-20 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-08-15 10:15:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(58,'CP-2026-016','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED P15] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-30','2028-08-29','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',61,'2026-08-14 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-08-09 10:15:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(59,'CP-2026-017','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED P16] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-23','2029-08-22','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',62,'2026-08-03 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-08-03 10:15:00',NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(60,'CP-2026-018','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P17] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-16','2028-08-15','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',55,'2026-07-28 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-07-24 10:15:00',NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(61,'CP-2026-019','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P18] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-09','2029-08-08','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',56,'2026-07-22 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-07-18 10:15:00',NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(62,'CP-2026-020','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED P19] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-08-02','2028-08-01','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',57,'2026-07-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',41,'2026-07-12 10:15:00',NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(63,'CP-2026-021','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED P20] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-07-26','2029-07-25','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(64,'CP-2026-022','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED P21] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-12-06','2028-12-05','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(65,'CP-2026-023','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED P22] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-11-29','2029-11-28','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',41,'2026-11-07 11:00:00',NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(66,'CP-2026-024','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED P23] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-22','2028-11-21','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-28 09:10:00','2026-11-09 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(67,'CP-2026-025','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED P24] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-15','2029-11-14','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-21 09:10:00','2026-11-02 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(68,'CP-2026-026','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P25] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-08','2028-11-07','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',41,'2026-10-16 11:00:00',NULL,'2026-10-14 09:10:00','2026-10-26 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(69,'CP-2026-027','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P26] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-01','2029-10-31','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-07 09:10:00','2026-10-19 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(70,'CP-2026-028','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED P27] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-10-25','2028-10-24','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-30 09:10:00','2026-10-12 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(71,'CP-2026-029','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED P28] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-18','2029-10-17','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',41,'2026-09-28 11:00:00',NULL,'2026-09-23 09:10:00','2026-10-05 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(72,'CP-2026-030','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED P29] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-11','2028-10-10','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-16 09:10:00','2026-12-11 21:24:21','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-27 09:20:00',45,NULL,NULL),
(73,'CP-2026-031','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED P30] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-04','2029-10-03','RevisionRequired',NULL,60,'2026-09-18 10:40:00','Demo comment: the estimated value requires an additional budget approval.',41,'2026-09-12 15:10:00',NULL,'2026-09-09 09:10:00','2026-09-21 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(74,'CP-2026-032','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED P31] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-09-27','2028-09-26','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-02 09:10:00','2026-12-11 21:24:21','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-10 09:20:00',49,NULL,NULL),
(75,'CP-2026-033','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED P32] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-20','2029-09-19','RevisionRequired',NULL,62,'2026-09-01 10:40:00','Demo comment: the estimated value requires an additional budget approval.',41,'2026-08-31 15:10:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(76,'CP-2026-034','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P33] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-13','2028-09-12','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-19 09:10:00','2026-12-11 21:24:21','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-29 09:20:00',45,NULL,NULL),
(77,'CP-2026-035','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P34] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-06','2029-09-05','RevisionRequired',NULL,56,'2026-08-20 10:40:00','Demo comment: the estimated value requires an additional budget approval.',41,'2026-08-15 15:10:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(78,'CP-2026-036','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,50,'DM-CON-01','[DEMO-SEED P35] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-08-30','2028-08-29','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-05 09:10:00','2026-12-11 21:24:21','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-17 09:20:00',47,NULL,NULL),
(79,'CP-2026-037','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,51,'DM-CON-02','[DEMO-SEED P36] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-23','2029-08-22','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(80,'CP-2026-038','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,52,'DM-PRC-01','[DEMO-SEED P37] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-16','2028-08-15','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(81,'CP-2026-039','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,53,'DM-PRC-02','[DEMO-SEED P38] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-09','2029-08-08','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(82,'CP-2026-040','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,54,'DM-LOG-01','[DEMO-SEED P39] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-02','2028-08-01','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(83,'CP-2026-041','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,55,'DM-LOG-02','[DEMO-SEED P40] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-07-26','2029-07-25','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(84,'CP-2026-042','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,48,'DM-PRC-01','[DEMO-SEED P41] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-12-06','2028-12-05','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(85,'CP-2026-043','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,49,'DM-PRC-02','[DEMO-SEED P42] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-11-29','2029-11-28','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=237 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
(122,44,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-11 10:00:00'),
(123,44,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-13 11:11:00'),
(124,44,1,'PartnerApproved','Partner',55,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-16 12:22:00'),
(125,44,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-20 13:33:00'),
(126,45,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-04 10:00:00'),
(127,45,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-07 11:11:00'),
(128,45,1,'PartnerApproved','Partner',56,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-10 12:22:00'),
(129,45,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-15 13:33:00'),
(130,46,1,'Submitted',NULL,47,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P03\"}','2026-10-28 10:00:00'),
(131,46,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-01 11:11:00'),
(132,46,1,'PartnerApproved','Partner',57,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-04 12:22:00'),
(133,46,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-10 13:33:00'),
(134,47,1,'Submitted',NULL,48,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-21 10:00:00'),
(135,47,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-26 11:11:00'),
(136,47,1,'PartnerApproved','Partner',58,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-29 12:22:00'),
(137,47,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P04\"}','2026-11-05 13:33:00'),
(138,48,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-14 10:00:00'),
(139,48,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-16 11:11:00'),
(140,48,1,'PartnerApproved','Partner',59,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-23 12:22:00'),
(141,48,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-31 13:33:00'),
(142,49,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-07 10:00:00'),
(143,49,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-10 11:11:00'),
(144,49,1,'PartnerApproved','Partner',60,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-12 12:22:00'),
(145,49,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-21 13:33:00'),
(146,50,1,'Submitted',NULL,49,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P07\"}','2026-09-30 10:00:00'),
(147,50,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-04 11:11:00'),
(148,50,1,'PartnerApproved','Partner',61,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-06 12:22:00'),
(149,50,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-10 13:33:00'),
(150,51,1,'Submitted',NULL,50,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-23 10:00:00'),
(151,51,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-28 11:11:00'),
(152,51,1,'PartnerApproved','Partner',62,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-30 12:22:00'),
(153,51,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P08\"}','2026-10-05 13:33:00'),
(154,52,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-16 10:00:00'),
(155,52,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-18 11:11:00'),
(156,52,1,'PartnerApproved','Partner',55,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-24 12:22:00'),
(157,52,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-30 13:33:00'),
(158,53,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-09 10:00:00'),
(159,53,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-12 11:11:00'),
(160,53,1,'PartnerApproved','Partner',56,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-18 12:22:00'),
(161,53,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-25 13:33:00'),
(162,54,1,'Submitted',NULL,47,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-02 10:00:00'),
(163,54,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-06 11:11:00'),
(164,54,1,'PartnerApproved','Partner',57,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-07 12:22:00'),
(165,54,1,'ContractCreated',NULL,41,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-15 13:33:00'),
(166,55,1,'Submitted',NULL,48,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-26 10:00:00'),
(167,55,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-31 11:11:00'),
(168,55,1,'PartnerApproved','Partner',58,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P12\"}','2026-09-01 12:22:00'),
(169,56,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-19 10:00:00'),
(170,56,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-21 11:11:00'),
(171,56,1,'PartnerApproved','Partner',59,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-26 12:22:00'),
(172,57,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-12 10:00:00'),
(173,57,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-15 11:11:00'),
(174,57,1,'PartnerApproved','Partner',60,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-20 12:22:00'),
(175,58,1,'Submitted',NULL,49,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-05 10:00:00'),
(176,58,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-09 11:11:00'),
(177,58,1,'PartnerApproved','Partner',61,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-14 12:22:00'),
(178,59,1,'Submitted',NULL,50,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P16\"}','2026-07-29 10:00:00'),
(179,59,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 11:11:00'),
(180,59,1,'PartnerApproved','Partner',62,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 12:22:00'),
(181,60,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-22 10:00:00'),
(182,60,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-24 11:11:00'),
(183,60,1,'PartnerApproved','Partner',55,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-28 12:22:00'),
(184,61,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-15 10:00:00'),
(185,61,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-18 11:11:00'),
(186,61,1,'PartnerApproved','Partner',56,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-22 12:22:00'),
(187,62,1,'Submitted',NULL,47,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-08 10:00:00'),
(188,62,1,'AdminApproved','Admin',41,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-12 11:11:00'),
(189,62,1,'PartnerApproved','Partner',57,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-16 12:22:00'),
(190,63,1,'Submitted',NULL,48,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P20\"}','2026-07-01 10:00:00'),
(191,64,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P21\"}','2026-11-11 10:00:00'),
(192,65,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-04 10:00:00'),
(193,65,1,'AdminApproved','Admin',41,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-07 11:11:00'),
(194,66,1,'Submitted',NULL,49,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P23\"}','2026-10-28 10:00:00'),
(195,67,1,'Submitted',NULL,50,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P24\"}','2026-10-21 10:00:00'),
(196,68,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-14 10:00:00'),
(197,68,1,'AdminApproved','Admin',41,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-16 11:11:00'),
(198,69,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P26\"}','2026-10-07 10:00:00'),
(199,70,1,'Submitted',NULL,47,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P27\"}','2026-09-30 10:00:00'),
(200,71,1,'Submitted',NULL,48,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-23 10:00:00'),
(201,71,1,'AdminApproved','Admin',41,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-28 11:11:00'),
(202,72,2,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-16 10:00:00'),
(203,72,2,'PartnerRevisionRequested','Partner',59,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 11:11:00'),
(204,72,2,'Resubmitted',NULL,45,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 12:22:00'),
(205,73,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-09 10:00:00'),
(206,73,1,'AdminRevisionRequested','Admin',41,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-12 11:11:00'),
(207,73,1,'PartnerApproved','Partner',60,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-18 12:22:00'),
(208,74,2,'Submitted',NULL,49,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-02 10:00:00'),
(209,74,2,'PartnerRevisionRequested','Partner',61,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 11:11:00'),
(210,74,2,'Resubmitted',NULL,49,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 12:22:00'),
(211,75,1,'Submitted',NULL,50,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-26 10:00:00'),
(212,75,1,'AdminRevisionRequested','Admin',41,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-31 11:11:00'),
(213,75,1,'PartnerApproved','Partner',62,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P32\"}','2026-09-01 12:22:00'),
(214,76,2,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-19 10:00:00'),
(215,76,2,'PartnerRevisionRequested','Partner',55,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 11:11:00'),
(216,76,2,'Resubmitted',NULL,45,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 12:22:00'),
(217,77,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-12 10:00:00'),
(218,77,1,'AdminRevisionRequested','Admin',41,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-15 11:11:00'),
(219,77,1,'PartnerApproved','Partner',56,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-20 12:22:00'),
(220,78,2,'Submitted',NULL,47,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-05 10:00:00'),
(221,78,2,'PartnerRevisionRequested','Partner',57,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 11:11:00'),
(222,78,2,'Resubmitted',NULL,47,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 12:22:00'),
(223,79,1,'Submitted',NULL,48,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P36\"}','2026-07-29 10:00:00'),
(224,79,1,'Withdrawn',NULL,48,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P36\"}','2026-08-12 11:11:00'),
(225,80,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P37\"}','2026-07-22 10:00:00'),
(226,80,1,'Withdrawn',NULL,45,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P37\"}','2026-08-05 11:11:00'),
(227,81,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-15 10:00:00'),
(228,81,1,'Withdrawn',NULL,46,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-29 11:11:00'),
(229,82,1,'Submitted',NULL,49,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-08 10:00:00'),
(230,82,1,'Withdrawn',NULL,49,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-22 11:11:00'),
(231,83,1,'Submitted',NULL,50,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-01 10:00:00'),
(232,83,1,'Withdrawn',NULL,50,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-15 11:11:00'),
(233,84,1,'Submitted',NULL,45,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-11 10:00:00'),
(234,84,1,'Withdrawn',NULL,45,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-25 11:11:00'),
(235,85,1,'Submitted',NULL,46,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-04 10:00:00'),
(236,85,1,'Withdrawn',NULL,46,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-18 11:11:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(53,160,50,'InternalApproval','Internal','InProgress','[DEMO-SEED C045 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-06-24 09:30:00',NULL,NULL,NULL),
(54,161,54,'InternalApproval','Internal','InProgress','[DEMO-SEED C046 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-06-11 09:30:00',NULL,NULL,NULL),
(55,162,50,'InternalApproval','Internal','InProgress','[DEMO-SEED C047 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-29 09:30:00',NULL,NULL,NULL),
(56,163,51,'InternalApproval','Internal','InProgress','[DEMO-SEED C048 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-16 09:30:00',NULL,NULL,NULL),
(57,164,46,'InternalApproval','Internal','InProgress','[DEMO-SEED C049 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-03 09:30:00',NULL,NULL,NULL),
(58,165,47,'InternalApproval','Internal','InProgress','[DEMO-SEED C050 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-20 09:30:00',NULL,NULL,NULL),
(59,166,54,'InternalApproval','Internal','InProgress','[DEMO-SEED C051 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-07 09:30:00',NULL,NULL,NULL),
(60,167,49,'InternalApproval','Internal','InProgress','[DEMO-SEED C052 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-25 09:30:00',NULL,NULL,NULL),
(61,168,50,'InternalApproval','Internal','InProgress','[DEMO-SEED C053 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-12 09:30:00',NULL,NULL,NULL),
(62,169,47,'InternalApproval','Internal','InProgress','[DEMO-SEED C054 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-27 09:30:00',NULL,NULL,NULL),
(63,170,48,'InternalApproval','Internal','InProgress','[DEMO-SEED C055 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-14 09:30:00',NULL,NULL,NULL),
(64,171,54,'InternalApproval','Internal','InProgress','[DEMO-SEED C056 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-01 09:30:00',NULL,NULL,NULL),
(65,172,50,'InternalApproval','Internal','InProgress','[DEMO-SEED C057 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-19 09:30:00',NULL,NULL,NULL),
(66,173,49,'InternalApproval','Internal','InProgress','[DEMO-SEED C058 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-06 09:30:00',NULL,NULL,NULL),
(67,174,48,'InternalApproval','Internal','InProgress','[DEMO-SEED C059 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-24 09:30:00',NULL,NULL,NULL),
(68,175,45,'InternalApproval','Internal','InProgress','[DEMO-SEED C060 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-11 09:30:00',NULL,NULL,NULL),
(69,176,54,'InternalApproval','Internal','InProgress','[DEMO-SEED C061 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-28 09:30:00',NULL,NULL,NULL),
(70,177,53,'InternalApproval','Internal','InProgress','[DEMO-SEED C062 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-15 09:30:00',NULL,NULL,NULL),
(71,122,49,'InternalApproval','Internal','Completed','[DEMO-SEED C007 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-11-01 16:00:00'),
(72,123,50,'InternalApproval','Internal','Completed','[DEMO-SEED C008 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-27 16:00:00'),
(73,124,45,'InternalApproval','Internal','Completed','[DEMO-SEED C009 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-22 16:00:00'),
(74,125,46,'InternalApproval','Internal','Completed','[DEMO-SEED C010 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-30 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-17 16:00:00'),
(75,126,47,'InternalApproval','Internal','Completed','[DEMO-SEED C011 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-07 16:00:00'),
(76,135,45,'InternalApproval','Internal','Completed','[DEMO-SEED C020 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-27 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-14 16:00:00'),
(77,136,46,'InternalApproval','Internal','Completed','[DEMO-SEED C021 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-10-12 16:00:00'),
(78,116,45,'InternalApproval','Internal','Completed','[DEMO-SEED C001 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-12-12 16:00:00'),
(79,117,46,'InternalApproval','Internal','Completed','[DEMO-SEED C002 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-12-07 16:00:00'),
(80,118,47,'InternalApproval','Internal','Completed','[DEMO-SEED C003 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-12-02 16:00:00'),
(81,119,48,'InternalApproval','Internal','Completed','[DEMO-SEED C004 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-11-27 16:00:00'),
(82,120,45,'InternalApproval','Internal','Completed','[DEMO-SEED C005 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-11-22 16:00:00'),
(83,121,46,'InternalApproval','Internal','Completed','[DEMO-SEED C006 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-26 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',41,'2026-11-12 16:00:00'),
(84,116,45,'Supplement','Counterparty','Pending','[DEMO-SEED C001 CR-1] [DEMO] Supplement change request created for the demonstration.','2026-12-30 10:00:00',NULL,NULL,NULL),
(85,117,46,'Revision','Internal','InProgress','[DEMO-SEED C002 CR-2] [DEMO] Revision change request created for the demonstration.','2026-12-29 10:00:00',NULL,NULL,NULL),
(86,118,47,'ExternalReview','Counterparty','Completed','[DEMO-SEED C003 CR-3] [DEMO] ExternalReview change request created for the demonstration.','2026-12-28 10:00:00','Demo completion: supporting documents received.',41,'2027-01-03 15:00:00'),
(87,119,48,'Supplement','Internal','Cancelled','[DEMO-SEED C004 CR-4] [DEMO] Supplement change request created for the demonstration.','2026-12-27 10:00:00',NULL,NULL,NULL),
(88,120,45,'Revision','Counterparty','Pending','[DEMO-SEED C005 CR-5] [DEMO] Revision change request created for the demonstration.','2026-12-26 10:00:00',NULL,NULL,NULL),
(89,121,46,'ExternalReview','Internal','InProgress','[DEMO-SEED C006 CR-6] [DEMO] ExternalReview change request created for the demonstration.','2026-12-20 10:00:00',NULL,NULL,NULL),
(90,127,46,'Supplement','Counterparty','Completed','[DEMO-SEED C012 CR-7] [DEMO] Supplement change request created for the demonstration.','2026-08-23 10:00:00','Demo completion: supporting documents received.',41,'2026-08-29 15:00:00'),
(91,128,47,'Revision','Internal','Cancelled','[DEMO-SEED C013 CR-8] [DEMO] Revision change request created for the demonstration.','2026-08-18 10:00:00',NULL,NULL,NULL),
(92,129,48,'ExternalReview','Counterparty','Pending','[DEMO-SEED C014 CR-9] [DEMO] ExternalReview change request created for the demonstration.','2026-08-13 10:00:00',NULL,NULL,NULL),
(93,130,45,'Supplement','Internal','InProgress','[DEMO-SEED C015 CR-10] [DEMO] Supplement change request created for the demonstration.','2026-08-08 10:00:00',NULL,NULL,NULL),
(94,131,46,'Revision','Counterparty','Completed','[DEMO-SEED C016 CR-11] [DEMO] Revision change request created for the demonstration.','2026-08-03 10:00:00','Demo completion: supporting documents received.',41,'2026-08-09 15:00:00'),
(95,132,47,'ExternalReview','Internal','Cancelled','[DEMO-SEED C017 CR-12] [DEMO] ExternalReview change request created for the demonstration.','2026-07-29 10:00:00',NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=368 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(204,196,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_MainContract_v1_DEMO.pdf',1054896,'9702bfc84a6693915b206e24776ed7574bef8361c6be1886e1d4f68c456df2f8',45,'Demo initial version.',1,'2026-11-26 12:00:00'),
(205,197,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_CargoInsurance_v1_DEMO.pdf',1054983,'63d4947cc1cb512f9f86f06127c5ecbccf0aa59ced3c76927409c9661399ba2c',45,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(206,198,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_FoodSafetyCert_v1_DEMO.pdf',1054940,'bfe1621841e4260a83a9b0ddc6bdc7a36ba14356d40b44804527ca7c1241f148',45,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(207,199,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_MainContract_v1_DEMO.pdf',1054980,'b54d4dfe492357f3b3299f5d2436d308010567102e8f45c119142b8686aff9f2',46,'Demo initial version.',1,'2026-11-21 12:00:00'),
(208,200,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_FoodSafetyCert_v1_DEMO.pdf',1055015,'11ed00aa59a35987b3e374dc4f032cde8ffa7661a4850ad38cf9e40307e7e082',46,'Demo supporting document.',1,'2026-11-29 15:30:00'),
(209,201,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_BankGuarantee_v1_DEMO.pdf',1054983,'ff68528325fc36d405e980764eb13747e9f6959f885c7d7acb977e379a1a0493',46,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(210,202,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_MainContract_v1_DEMO.pdf',1054985,'9955fb57cb09d6a92d61a74fd7b84bf07acd9d181b4a71e0e7e7049b01d59389',47,'Demo initial version.',1,'2026-11-16 12:00:00'),
(211,203,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_BankGuarantee_v1_DEMO.pdf',1055020,'1e3a32b2c94f7a47fdc42563110c83281e0dc15e7d2beeab93acaf087182b160',47,'Demo supporting document.',1,'2026-11-24 15:30:00'),
(212,204,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_Other_v1_DEMO.pdf',1054981,'7d76a8e40ea630ab4420088f4eddf0af73418028c90b80a8e884359c945a0957',47,'Demo supporting document.',1,'2026-11-30 15:30:00'),
(213,205,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_MainContract_v1_DEMO.pdf',1054837,'45dab42a0afb5c090f10b44d61911f613451d9a2e22b754bc4e2883bbd0af5b2',48,'Demo initial version.',1,'2026-11-11 12:00:00'),
(214,206,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_Other_v1_DEMO.pdf',1054808,'9e580e707a177de9a58e781dfb26ae8898c0d17d385d37a741d8722a97b03f85',48,'Demo supporting document.',1,'2026-11-19 15:30:00'),
(215,207,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_Appendix_v1_DEMO.pdf',1054812,'8519493086e8ffed06c83d9e6cd4398bf9990b92411aefc971a82bc0cfc66b44',48,'Demo supporting document.',1,'2026-11-25 15:30:00'),
(216,208,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_MainContract_v1_DEMO.pdf',1054858,'812705208adffd19c3a4cb8ea6c4df4666f8fe187d8d9e9bccbfa24f45c31f30',45,'Demo initial version.',1,'2026-11-06 12:00:00'),
(217,209,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_Appendix_v1_DEMO.pdf',1054892,'6379122f4c04d16b48f99c30f8fd8a8807ea0c1d69d53af99093a082f4a24d42',45,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(218,210,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_CargoInsurance_v1_DEMO.pdf',1054910,'e85a87b00ee5b4dbd84f91dcda6879706e8012be8837435ef4bd00b363ec86a0',45,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(219,211,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_MainContract_v1_DEMO.pdf',1054854,'b77b807bb6374839ae4750a24e8f693cda20f283898ce24e1a23ba56d4c9b43e',46,'Demo initial version.',1,'2026-10-27 12:00:00'),
(220,212,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_CargoInsurance_v1_DEMO.pdf',1054906,'fe113a1fc5fd1a774fb6d4182e814bb945f6169c1becb8d4c4d20130dfa0a55b',46,'Demo supporting document.',1,'2026-11-04 15:30:00'),
(221,213,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_FoodSafetyCert_v1_DEMO.pdf',1054863,'da40632438f6e3be7da09cce07953ba89ac6c04e1a1ddc47968b1052d2ebbdcf',46,'Demo supporting document.',1,'2026-11-10 15:30:00'),
(222,214,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_MainContract_v1_DEMO.pdf',1054852,'0ac5d639a2761803eddf5e9dfc4752d2fc596cb544b240d53dbbf50de9f4817c',49,'Demo initial version.',1,'2026-10-16 12:00:00'),
(223,215,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_FoodSafetyCert_v1_DEMO.pdf',1054871,'8d0b87845cb9e7e35127f900db66c48be7b73676c0d83124a8f88bc62a150b23',49,'Demo supporting document.',1,'2026-10-24 15:30:00'),
(224,216,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_MainContract_v1_DEMO.pdf',1054958,'c5bacbc4b9d4fe3d0e9dea5b16c712f757e01e18ed3ca4670913812b3a7b15f7',50,'Demo initial version.',1,'2026-10-11 12:00:00'),
(225,217,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_BankGuarantee_v1_DEMO.pdf',1054969,'f61fb5997575adcbc28f4157dfbdd2737773d62ce5ab8dfb0e67af13ae5aebfc',50,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(226,218,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_MainContract_v1_DEMO.pdf',1054904,'37f2f5f154e51381e5265ccbb8df3307b1283c003c6d6c42216b1cb29b9350b4',45,'Demo initial version.',1,'2026-10-06 12:00:00'),
(227,219,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_Other_v1_DEMO.pdf',1054923,'bf88bc18e88f2e34987414db976b04241caf15661da1152f1cdb0340623b7d7b',45,'Demo supporting document.',1,'2026-10-14 15:30:00'),
(228,220,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_MainContract_v1_DEMO.pdf',1054965,'0cec203f43675e3e68e2169dc7621b4e429f4ff6445e529a6fe726c941233289',46,'Demo initial version.',1,'2026-10-01 12:00:00'),
(229,221,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_Appendix_v1_DEMO.pdf',1054956,'da16cea72ac2420b272985876e455186f0e95c52f3e279d694307564607b09bb',46,'Demo supporting document.',1,'2026-10-09 15:30:00'),
(230,222,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_MainContract_v1_DEMO.pdf',1055016,'b2a2c9b44be223a1a3fb57ce684e645b60b8773a0d26267375f2251f418552b8',47,'Demo initial version.',1,'2026-09-21 12:00:00'),
(231,223,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_CargoInsurance_v1_DEMO.pdf',1055080,'351cd486f2bf0b95064bf753f19846e89618064f78000695126ebb5d975a0b91',47,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(232,224,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf',1054928,'22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911',46,'Demo initial version.',1,'2026-06-21 12:00:00'),
(233,225,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_FoodSafetyCert_v1_DEMO.pdf',1054963,'0fb5c25565615127ff51dd9c3c361a530c6e78284b9a0e337446af9fff49a0b1',46,'Demo supporting document.',1,'2026-06-29 15:30:00'),
(234,226,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_BankGuarantee_v1_DEMO.pdf',1054954,'f6b5562109e4cf2f8bcb0a7cbc82b1f11f4f091f1438ea86a1417d99213c80c3',46,'Demo supporting document.',1,'2026-07-05 15:30:00'),
(235,227,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_MainContract_v1_DEMO.pdf',1054948,'11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8',47,'Demo initial version.',1,'2026-06-12 12:00:00'),
(236,228,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_BankGuarantee_v1_DEMO.pdf',1054960,'b937b8c1b1ceb3b4b0df1351d7f8b978683ff59b4c0064af7dede879366855d6',47,'Demo supporting document.',1,'2026-06-20 15:30:00'),
(237,229,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_Other_v1_DEMO.pdf',1054944,'76ca25ef9e613a084919a8cfa8ae9a6e207d8a6745fa9b574dd02d40d159afb7',47,'Demo supporting document.',1,'2026-06-26 15:30:00'),
(238,230,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_MainContract_v1_DEMO.pdf',1054962,'6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c',48,'Demo initial version.',1,'2026-06-03 12:00:00'),
(239,231,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_Other_v1_DEMO.pdf',1054958,'dec5afb5bf498c40d7bb0dad2137526560971e63aa13a4939488499942344cdf',48,'Demo supporting document.',1,'2026-06-11 15:30:00'),
(240,232,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_Appendix_v1_DEMO.pdf',1055008,'a4ac74f85fd3324ca417bcde649245444788e7af8d6df5ead5e054d543feb971',48,'Demo supporting document.',1,'2026-06-17 15:30:00'),
(241,233,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_MainContract_v1_DEMO.pdf',1054824,'8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9',45,'Demo initial version.',1,'2026-05-25 12:00:00'),
(242,234,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_Appendix_v1_DEMO.pdf',1054789,'48ca101a416e787f090ddcc984f42ec6c263aab93bc07425d291404120704a71',45,'Demo supporting document.',1,'2026-06-02 15:30:00'),
(243,235,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_CargoInsurance_v1_DEMO.pdf',1054876,'6922c882351e7b8006c5030efa8272c4816389cd68b737ab2e7dfcea02338bb9',45,'Demo supporting document.',1,'2026-06-08 15:30:00'),
(244,236,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_MainContract_v1_DEMO.pdf',1054881,'5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb',46,'Demo initial version.',1,'2026-05-16 12:00:00'),
(245,237,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_CargoInsurance_v1_DEMO.pdf',1054956,'ec50a84249934ddff99572e85e340b8974845863b0df40418e87371755e371f9',46,'Demo supporting document.',1,'2026-05-24 15:30:00'),
(246,238,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_FoodSafetyCert_v1_DEMO.pdf',1054913,'b3088da9582f2f11f31cc40e396a5dbdf765a426a4dc93bfe2daebcbb71f4bca',46,'Demo supporting document.',1,'2026-05-30 15:30:00'),
(247,239,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_MainContract_v1_DEMO.pdf',1054872,'7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41',47,'Demo initial version.',1,'2026-05-07 12:00:00'),
(248,240,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_FoodSafetyCert_v1_DEMO.pdf',1054886,'e6248712de0b89c3a5fb26701a33d80eb09259854fc85e3775faaa4aac55333b',47,'Demo supporting document.',1,'2026-05-15 15:30:00'),
(249,241,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_BankGuarantee_v1_DEMO.pdf',1054877,'69ba505c0c5b643a70b8262eca8af8dd2916906a21b36cb0ce17777b4a030d4e',47,'Demo supporting document.',1,'2026-05-21 15:30:00'),
(250,242,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_MainContract_v1_DEMO.pdf',1054889,'6c90e2330dc0f5229be03d90d56f25ec4cbd2885c3f66d22cf30cc51ae63f303',50,'Demo initial version.',1,'2026-04-28 12:00:00'),
(251,243,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_BankGuarantee_v1_DEMO.pdf',1054877,'45bfd833ae58eddcba1ca5a430f4d875f4284a76c9b18a547c2033d8ee199805',50,'Demo supporting document.',1,'2026-05-06 15:30:00'),
(252,244,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_Other_v1_DEMO.pdf',1054838,'74ec639a665ea6d92188ca86bcb1b78d73ce159ce306c933d10313cf84df5064',50,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(253,245,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_MainContract_v1_DEMO.pdf',1054989,'526cf33b1c2fd75ad377a28742b83710b194e55b03f37193510b4dbff9475dfa',49,'Demo initial version.',1,'2026-04-19 12:00:00'),
(254,246,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_Other_v1_DEMO.pdf',1054945,'62dc2aa42aee5ff7e4f276c13485abbc1aa26b5873aeb056020411cd5064d174',49,'Demo supporting document.',1,'2026-04-27 15:30:00'),
(255,247,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_Appendix_v1_DEMO.pdf',1054903,'1e495ad3dfc4cae523fed1133e584e8071b55ba11254cb01f4e7db30a0088fee',49,'Demo supporting document.',1,'2026-05-03 15:30:00'),
(256,248,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_MainContract_v1_DEMO.pdf',1054927,'17e547632b7d335bbd0f93c0f506e79c57a65692041359e6e65b1141ab68f565',45,'Demo initial version.',1,'2026-09-28 12:00:00'),
(257,249,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_Appendix_v1_DEMO.pdf',1054881,'95eddd4223322077c2d718161504784d0f629c68220b8dcf903452dd1e4631cc',45,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(258,250,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_MainContract_v1_DEMO.pdf',1055011,'5de008ed4d6c5f46a863f9880dccf90a267d972aebda6e48a22135f8400806ec',46,'Demo initial version.',1,'2026-09-26 12:00:00'),
(259,251,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_CargoInsurance_v1_DEMO.pdf',1055043,'590e4626ca47a414225ee3a1431b3d97c9769828b31990feb85bc6799b571b7a',46,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(260,252,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_MainContract_v1_DEMO.pdf',1055039,'9c88bb08ddf960d0ec2c37682b79135a4559b8c07bc670d38db1eb37e5d75646',47,'Demo initial version.',1,'2026-09-24 12:00:00'),
(261,253,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_FoodSafetyCert_v1_DEMO.pdf',1055037,'5ad911e39e7dd9028032d8e7d2ae8d73093cb5481445a4ff382e7b042b11b926',47,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(262,254,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_MainContract_v1_DEMO.pdf',1054868,'f0e19cd92e0cf84947b83286f33fa665fdb38b52ead0b551d82e7bda324abba7',48,'Demo initial version.',1,'2026-09-22 12:00:00'),
(263,255,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_BankGuarantee_v1_DEMO.pdf',1054832,'46c68574afcd866d722518a9313ce91bf953ebfa2de882266c03e17502fda982',48,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(264,256,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_MainContract_v1_DEMO.pdf',1054904,'6775fb42e8fbdd90da1d9d06d285629dfa691ea252e9ad2ff5c81ac0a21e272d',45,'Demo initial version.',1,'2026-09-20 12:00:00'),
(265,257,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_Other_v1_DEMO.pdf',1054911,'3c3aeab905207b47d671156457b9891d996e2720ac6329322091f31f7ce26e14',45,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(266,258,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_Appendix_v1_DEMO.pdf',1054892,'d231313f25e9c22306e1222ecfb2a3a7ea12b0f80d993405afd97c4acb3388f6',45,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(267,259,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_MainContract_v1_DEMO.pdf',1054900,'242375cfca62e4323d061c3c42e37b57fd42caea60be88510703bea36152156f',46,'Demo initial version.',1,'2026-09-18 12:00:00'),
(268,260,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_Appendix_v1_DEMO.pdf',1054865,'4d8f54c5cafe24593c0920daea82a33b0a562ccec9d5592042885611b2e318e6',46,'Demo supporting document.',1,'2026-09-26 15:30:00'),
(269,261,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_CargoInsurance_v1_DEMO.pdf',1054906,'076d0c9a78a41a26b3b7ce402883d6f12184ba8bb78c1838dd63f49b1ed24648',46,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(270,262,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_MainContract_v1_DEMO.pdf',1054890,'a3aa0f6832e22c65abc38fc0683d2ea53a2be1e3565fa845d2c56db8aeaa46e1',49,'Demo initial version.',1,'2026-09-16 12:00:00'),
(271,263,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_CargoInsurance_v1_DEMO.pdf',1054906,'b3b786471bc15bf08a9028160ab02d681e28f28b8bb90a694de9a4218a899cc5',49,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(272,264,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_FoodSafetyCert_v1_DEMO.pdf',1054886,'5b56d137280b96389e80a73e458485bae82e795d23997040c5a80cd67c57090d',49,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(273,265,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_MainContract_v1_DEMO.pdf',1054973,'995afb6fb725351fdd1fb43b6b58394dcb2c0231271786ae1c7a3f87017b3a65',50,'Demo initial version.',1,'2026-09-14 12:00:00'),
(274,266,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_FoodSafetyCert_v1_DEMO.pdf',1054970,'d2bdb0808483ca4e0409832d863e300ebdfbcd7dedff8443db8fc8332c952737',50,'Demo supporting document.',1,'2026-09-22 15:30:00'),
(275,267,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_BankGuarantee_v1_DEMO.pdf',1054984,'dfa7641bc42b7bc578be6303312f0006bc87d3c36aedcff4dc70aa2ec52546e7',50,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(276,268,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_MainContract_v1_DEMO.pdf',1054927,'6d231bf3534e26a8e01747d5c91b4c2206d5348e7e02443c084d868cb2878857',45,'Demo initial version.',1,'2026-09-12 12:00:00'),
(277,269,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_BankGuarantee_v1_DEMO.pdf',1054939,'007a1ee0f0396a5b5852a4e02a283c1e9ee443151ebd78e6fbfba896b557c309',45,'Demo supporting document.',1,'2026-09-20 15:30:00'),
(278,270,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_MainContract_v1_DEMO.pdf',1054927,'4de6cf0b8274e6fb4758a50a158c790448500c77dbd9d5fca7cc9b7e0fa08a82',46,'Demo initial version.',1,'2026-09-10 12:00:00'),
(279,271,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_Other_v1_DEMO.pdf',1054934,'4de3f07c25e39c619ddc3a6e2b7e1cf160ec4e39298b790970737ca58d6505ee',46,'Demo supporting document.',1,'2026-09-18 15:30:00'),
(280,272,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_Appendix_v1_DEMO.pdf',1054938,'5b82f939cea2057fe09ae3a8b36ffd24644e8299f9c00c113c3b66f2085305a3',46,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(281,273,1,'/storage/demo_seed/contracts/VM-2026-046/VM-2026-046_MainContract_v1_DEMO.pdf',1054886,'bb82e7f5e271bee18566b36e3a6268542040310c86fbb97614a49304301cb920',49,'Demo initial version.',1,'2025-11-12 12:00:00'),
(282,274,1,'/storage/demo_seed/contracts/VM-2026-047/VM-2026-047_MainContract_v1_DEMO.pdf',1054990,'3d1252fb673288b90631ae8329225ab5a75607b10ec0ccbf20e53c390a340a36',48,'Demo initial version.',1,'2025-10-30 12:00:00'),
(283,275,1,'/storage/demo_seed/contracts/VM-2026-048/VM-2026-048_MainContract_v1_DEMO.pdf',1055008,'661dc3d1c6a7931de883be255ed1895b6f67a5aa66d921105bb423d769299594',52,'Demo initial version.',1,'2025-10-17 12:00:00'),
(284,276,1,'/storage/demo_seed/contracts/VM-2026-049/VM-2026-049_MainContract_v1_DEMO.pdf',1054919,'554888cdbbc21e7d2e7ff321834c15cad156010d14504521f3d8c3eb59f4c54c',53,'Demo initial version.',1,'2026-11-28 12:00:00'),
(285,277,1,'/storage/demo_seed/contracts/VM-2026-050/VM-2026-050_MainContract_v1_DEMO.pdf',1054892,'8c1fedada98336eba998d7b087df4ed7d830f531eb7f80dee8e7276367282be6',47,'Demo initial version.',1,'2026-11-15 12:00:00'),
(286,278,1,'/storage/demo_seed/contracts/VM-2026-051/VM-2026-051_MainContract_v1_DEMO.pdf',1054946,'65b7cf3712328d075a632d9e96879987e306248c2966650580262c890fc17d8b',50,'Demo initial version.',1,'2026-11-02 12:00:00'),
(287,279,1,'/storage/demo_seed/contracts/VM-2026-052/VM-2026-052_MainContract_v1_DEMO.pdf',1054947,'61e456f19e222ce99cebce09671405df076a2a2520cf5c0f7b57a380475beef8',45,'Demo initial version.',1,'2026-10-20 12:00:00'),
(288,280,1,'/storage/demo_seed/contracts/VM-2026-053/VM-2026-053_MainContract_v1_DEMO.pdf',1054886,'40d97cb2ac4afd1ea49980bf2a0b9918d3c637005cfe31840e6b84f5493efcf5',52,'Demo initial version.',1,'2026-10-07 12:00:00'),
(289,281,1,'/storage/demo_seed/contracts/VM-2026-054/VM-2026-054_MainContract_v1_DEMO.pdf',1055023,'18b2236f98c7059cc2dd12552001f3b5f7ceef8e45492d65167ff82826f9cadb',53,'Demo initial version.',1,'2026-09-24 12:00:00'),
(290,282,1,'/storage/demo_seed/contracts/VM-2026-055/VM-2026-055_MainContract_v1_DEMO.pdf',1054967,'1e5f59b06d902902ba2ff36bb07976a91eede6d0581033e50bccbb36a6802db6',48,'Demo initial version.',1,'2026-09-11 12:00:00'),
(291,283,1,'/storage/demo_seed/contracts/VM-2026-056/VM-2026-056_MainContract_v1_DEMO.pdf',1054936,'33ad494e065591665ed5febedab58bcc9cb43c4ebe9dccdd33dd6ed0c4b9a3f3',49,'Demo initial version.',1,'2026-08-29 12:00:00'),
(292,284,1,'/storage/demo_seed/contracts/VM-2026-057/VM-2026-057_MainContract_v1_DEMO.pdf',1055022,'453509f6ebde3265d90cf73fe104ae4f58acb47a582fd996c9be17d74b8824e4',46,'Demo initial version.',1,'2026-08-16 12:00:00'),
(293,285,1,'/storage/demo_seed/contracts/VM-2026-058/VM-2026-058_MainContract_v1_DEMO.pdf',1054922,'1378996768673fbc79925e3240eb6e3c17f4f41a722d0cb46e280d602c2a2b8f',52,'Demo initial version.',1,'2026-08-03 12:00:00'),
(294,286,1,'/storage/demo_seed/contracts/VM-2026-059/VM-2026-059_MainContract_v1_DEMO.pdf',1054925,'16f41738e935399cf70f739b5725e25ac75f09860f546a1d1c5ba3bd1794e443',51,'Demo initial version.',1,'2026-07-21 12:00:00'),
(295,287,1,'/storage/demo_seed/contracts/VM-2026-060/VM-2026-060_MainContract_v1_DEMO.pdf',1055004,'17667ab22ba50237de5af9bb09f843d8baa2d7e1909c1207a55a4737bb6d700b',45,'Demo initial version.',1,'2026-07-08 12:00:00'),
(296,288,1,'/storage/demo_seed/contracts/VM-2026-061/VM-2026-061_MainContract_v1_DEMO.pdf',1054937,'c7163f1882135cd60deacad3782763b20615ffcfb67b262ddc8cb17b81876330',50,'Demo initial version.',1,'2026-06-25 12:00:00'),
(297,289,1,'/storage/demo_seed/contracts/VM-2026-062/VM-2026-062_MainContract_v1_DEMO.pdf',1054836,'f544d0ad4502b498605cd35275ce4915a5817283712f6d78a5ca4cdb5fdf6822',54,'Demo initial version.',1,'2026-06-12 12:00:00'),
(298,290,1,'/storage/demo_seed/contracts/VM-2026-063/VM-2026-063_MainContract_v1_DEMO.pdf',1054761,'8e00177576762a538c33c31ee0b4ff981c213baf3f8b0aa6a50af50b8d61bd1b',50,'Demo initial version.',1,'2026-05-30 12:00:00'),
(299,291,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_MainContract_v1_DEMO.pdf',1054979,'d6209dd3a8c517180b1f915483e79ea607109fa148c9bdf644f56294ca53fb93',51,'Demo initial version.',1,'2026-05-17 12:00:00'),
(300,292,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_BankGuarantee_v1_DEMO.pdf',1054943,'04bebb6ff344588fc4781cd5a6db6f29eeef1bbfb87d4854a33b6708d3274145',51,'Demo supporting document.',1,'2026-05-25 15:30:00'),
(301,293,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_MainContract_v1_DEMO.pdf',1054883,'1840fddf8f4f6881d6e21a1228da30c9a2007fe5cba62f259ee9cdd1580ee6e3',46,'Demo initial version.',1,'2026-05-04 12:00:00'),
(302,294,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_Other_v1_DEMO.pdf',1054844,'60ef07e63c99b37956e6c566fad4015f3858cf6ad44b4cafcd42f05a71de9502',46,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(303,295,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_MainContract_v1_DEMO.pdf',1054868,'507f4f27dd369eeecf98e20a372ad21fc0af5bbf9a640021ce785022cfd393f9',47,'Demo initial version.',1,'2026-04-21 12:00:00'),
(304,296,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_Appendix_v1_DEMO.pdf',1054918,'4aa062ad7074994d8a584ca07b67456a95ffb5400a6278d1aa38fd42ec4b852d',47,'Demo supporting document.',1,'2026-04-29 15:30:00'),
(305,297,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_MainContract_v1_DEMO.pdf',1054953,'19a23e633f9b6664f89a2cb7ea808abe05027cbccb70e0168fd02be91eca7d49',54,'Demo initial version.',1,'2026-04-08 12:00:00'),
(306,298,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_CargoInsurance_v1_DEMO.pdf',1054982,'c33f537e29d0243c96fd2712903f57804ec8a6255a25e23ba95301af8bcc0b23',54,'Demo supporting document.',1,'2026-04-16 15:30:00'),
(307,299,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_MainContract_v1_DEMO.pdf',1054894,'80c1c620b7c33bea69e12446f316ec4ff31aedbcf633790b872567547b5d3233',49,'Demo initial version.',1,'2026-03-26 12:00:00'),
(308,300,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_FoodSafetyCert_v1_DEMO.pdf',1054933,'d42b08e9da2acb717af8086f8b1ca03e7702826321e41a66aa0f76464061d289',49,'Demo supporting document.',1,'2026-04-03 15:30:00'),
(309,301,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_MainContract_v1_DEMO.pdf',1054934,'5c713701bbf8bf21d203f85310bc5e89177bb8c5a35a51292b40167513d431dc',50,'Demo initial version.',1,'2026-03-13 12:00:00'),
(310,302,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_BankGuarantee_v1_DEMO.pdf',1054926,'366e88bb85ce04dd7df8a0179f56fd9e2d664e301868d8fbf516272cf6db079d',50,'Demo supporting document.',1,'2026-03-21 15:30:00'),
(311,303,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_MainContract_v1_DEMO.pdf',1054912,'d64a1cc34dfa6a29f9710d1411f15995278975a81ea4df153f075d68aa69e652',47,'Demo initial version.',1,'2026-02-28 12:00:00'),
(312,304,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_Other_v1_DEMO.pdf',1054924,'45274b4634783e6eaa07ef4bdd78ea08d179af261ab41ba8f7bf50f24da99f8b',47,'Demo supporting document.',1,'2026-03-08 15:30:00'),
(313,305,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_MainContract_v1_DEMO.pdf',1055004,'68cebf2d41053b2e963db6531bad1d14124567cc05546f7109303bc0ed042210',48,'Demo initial version.',1,'2026-02-15 12:00:00'),
(314,306,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_Appendix_v1_DEMO.pdf',1054913,'a3323e73f7e740b6be05c3bae4381220041d8f1e2cfff9d3ad706a1e74f159ba',48,'Demo supporting document.',1,'2026-02-23 15:30:00'),
(315,307,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_MainContract_v1_DEMO.pdf',1054895,'f57171b0a5ea10fb98d40f5e1c6de4473bc03c66b065f55c838d0a00c05b8239',54,'Demo initial version.',1,'2026-02-02 12:00:00'),
(316,308,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_CargoInsurance_v1_DEMO.pdf',1054951,'cbb1b8640b27c0fcdad04d9ae6aab00b61b0a9bad4685f7451970e6a66a357e4',54,'Demo supporting document.',1,'2026-02-10 15:30:00'),
(317,309,1,'/storage/demo_seed/contracts/VM-2026-073/VM-2026-073_MainContract_v1_DEMO.pdf',1054878,'c5886742a0eeeef37c44ddfc4c056f9e8ecab89a743f1416c9a5cb6cd95e4192',50,'Demo initial version.',1,'2026-01-20 12:00:00'),
(318,310,1,'/storage/demo_seed/contracts/VM-2026-074/VM-2026-074_MainContract_v1_DEMO.pdf',1054998,'4f957cc11efc25d3963d5ab3e305ffa4639105e65573f9115a4f54fb8f798986',49,'Demo initial version.',1,'2026-01-07 12:00:00'),
(319,311,1,'/storage/demo_seed/contracts/VM-2026-075/VM-2026-075_MainContract_v1_DEMO.pdf',1054980,'a1013a752c051f903bb224e08b15bf8e80d94e37b5ae40fd6cb9e1cf15ace1e5',48,'Demo initial version.',1,'2025-12-25 12:00:00'),
(320,312,1,'/storage/demo_seed/contracts/VM-2026-076/VM-2026-076_MainContract_v1_DEMO.pdf',1055014,'a51d9d6e849813df813d6a0b09f05ecb829ccc06362fd46009bef14e60ef6e58',45,'Demo initial version.',1,'2025-12-12 12:00:00'),
(321,313,1,'/storage/demo_seed/contracts/VM-2026-077/VM-2026-077_MainContract_v1_DEMO.pdf',1054930,'9d9b25907c6e76efbf9d8c191582094f03033d12767095fa40d413859d73219f',54,'Demo initial version.',1,'2025-11-29 12:00:00'),
(322,314,1,'/storage/demo_seed/contracts/VM-2026-078/VM-2026-078_MainContract_v1_DEMO.pdf',1055009,'8a018acaa1a4d62948001df39efbb30b8e6facde00a84d285e2d9d28281c33de',53,'Demo initial version.',1,'2025-11-16 12:00:00'),
(323,315,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_MainContract_v1_DEMO.pdf',1054932,'042468a4b9ea99df0639b805b0bb153de0099bbbd1203736636f0e85a3303b4a',50,'Demo initial version.',1,'2025-11-03 12:00:00'),
(324,316,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_BankGuarantee_v1_DEMO.pdf',1054948,'07fd0c213d29b99648b1e680cb8cf12300d91c139c82e91167bff751d92dd8a3',50,'Demo supporting document.',1,'2025-11-11 15:30:00'),
(325,317,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_MainContract_v1_DEMO.pdf',1054890,'e81d1105f2abeb4c4f598222cdb9f2bb3bdd296466b4a88ea5a0ec3f937a5d98',49,'Demo initial version.',1,'2025-10-21 12:00:00'),
(326,318,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_Other_v1_DEMO.pdf',1054869,'5ddcece0477d390d50a23ec689f9cba8d8b7b9285c90d21ad76d016558b0df49',49,'Demo supporting document.',1,'2025-10-29 15:30:00'),
(327,319,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_MainContract_v1_DEMO.pdf',1054936,'365e4d6fd5225a639488cef66e8eb40d2d2a897a0f4fd93ac33596953168aa36',46,'Demo initial version.',1,'2026-12-02 12:00:00'),
(328,320,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_Appendix_v1_DEMO.pdf',1054908,'b5f0ceadf28d18a6031fa8bdd6c6f08fdd054ccc695e61d095ee2903c9de234f',46,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(329,321,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v1_DEMO.pdf',1055017,'5ce1d39f54b0eba7ab6a64f587eb284971d87fb8e79c6714c1e9a47e51d630e6',52,'Demo initial version.',0,'2026-11-19 12:00:00'),
(330,321,2,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v2_DEMO.pdf',1055046,'4d43e4e7a1cd1e7bc480d65d1460d58200a47892685f8e8b4734a226e0111c3c',52,'Demo revised version.',1,'2026-11-28 12:00:00'),
(331,322,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_CargoInsurance_v1_DEMO.pdf',1055026,'f8eba514e2cdac7a53bd22bba40388c8c91f79b328c28d071dc46b173be45eee',52,'Demo supporting document.',1,'2026-11-27 15:30:00'),
(332,323,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_MainContract_v1_DEMO.pdf',1054897,'0207de44532003804cf8af0fb86fff8f500fc1172ae9c38f6f354ada906d8756',53,'Demo initial version.',1,'2026-11-06 12:00:00'),
(333,324,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_FoodSafetyCert_v1_DEMO.pdf',1054936,'25d0a60cdd111be6b1a6f1714ecc3ee047188f6af0dd8f69126f9e4a717b8576',53,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(334,325,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_BankGuarantee_v1_DEMO.pdf',1054904,'193aada0c54c6bb0f00de31d4b53c92667ff8c2fe3562dabfe43bbaf867b0010',53,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(335,326,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_MainContract_v1_DEMO.pdf',1054919,'c2daed50437bc4d1c041d897f68710449b50053550a67d2dc98e0e92bde4cd51',45,'Demo initial version.',1,'2026-10-24 12:00:00'),
(336,327,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_BankGuarantee_v1_DEMO.pdf',1054931,'657c73914945bc3ea3d0e08bffd2af9428e1356992edd84eb2f5ae4a36153793',45,'Demo supporting document.',1,'2026-11-01 15:30:00'),
(337,328,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_Other_v1_DEMO.pdf',1054938,'aa775965087739b6931a61d1f53dce84cca630fcd57202fe7d3e9a4ec54c6e51',45,'Demo supporting document.',1,'2026-11-07 15:30:00'),
(338,329,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_MainContract_v1_DEMO.pdf',1054966,'969253fbdda63c8c2ad347ecfb491b6bdf64e288014a269742325eac017a5b36',50,'Demo initial version.',1,'2026-10-11 12:00:00'),
(339,330,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_Other_v1_DEMO.pdf',1054945,'79bbe59a71234ed1f01ae4d16f45038ffe951cbdce4af3cbc17e12c54ab8e271',50,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(340,331,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_Appendix_v1_DEMO.pdf',1054926,'4c414ddb6f2324df2acd7db1096edf6e87bd944bc98452bb09bb5691723244dc',50,'Demo supporting document.',1,'2026-10-25 15:30:00'),
(341,332,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v1_DEMO.pdf',1054986,'8f8d6208f7a12f180ef65495775f2a364d9dc1d70bc768b87f64d1212b3065de',47,'Demo initial version.',0,'2026-09-28 12:00:00'),
(342,332,2,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v2_DEMO.pdf',1055038,'887fee0e4065c5c6f07567885c902bdb0a9e667c5f398c80d18c79b4c243f4f9',47,'Demo revised version.',1,'2026-10-07 12:00:00'),
(343,333,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_Appendix_v1_DEMO.pdf',1054938,'92d9b90ebdf83a04da7f0d05a3d4981ee9f3de421aed89e772770cd701cc531b',47,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(344,334,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_CargoInsurance_v1_DEMO.pdf',1054979,'1eb63519669419297f80c344dd4f18e6ce893c4e1773b7003cff479a0c1c7e37',47,'Demo supporting document.',1,'2026-10-12 15:30:00'),
(345,335,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_MainContract_v1_DEMO.pdf',1054924,'c680872955c2965c186d507612a628fc64db82603d094d6f7464120021b910f9',52,'Demo initial version.',1,'2026-09-15 12:00:00'),
(346,336,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_CargoInsurance_v1_DEMO.pdf',1054953,'28a46f7e6657e668a9956b18ef5c182f24901afad69928ce88f9b4786410048b',52,'Demo supporting document.',1,'2026-09-23 15:30:00'),
(347,337,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_FoodSafetyCert_v1_DEMO.pdf',1054933,'febf8bdde5ced3b9d8c324c6340311733258d29ca8bb7ff93b1a37e0f997486a',52,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(348,338,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_MainContract_v1_DEMO.pdf',1054980,'ada382e76b4f7eed7ccc3d1135bf716d5c9f19152381afad9264fe8be972b400',53,'Demo initial version.',1,'2026-09-02 12:00:00'),
(349,339,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_FoodSafetyCert_v1_DEMO.pdf',1055016,'a63081db9d42dfe5b84382c8517351399fbb1d71ec4a49a7c1d4b1ae24044215',53,'Demo supporting document.',1,'2026-09-10 15:30:00'),
(350,340,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_BankGuarantee_v1_DEMO.pdf',1055007,'e2ab7d830351f02565f652c284b75f25b94d5c91fc69cfa229e3a3d794098c2a',53,'Demo supporting document.',1,'2026-09-16 15:30:00'),
(351,341,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_MainContract_v1_DEMO.pdf',1055003,'80d728ddbdec0da8882611e8c2b5f2f9a99c152d9302295a07e817d220ae1409',46,'Demo initial version.',1,'2026-08-20 12:00:00'),
(352,342,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_BankGuarantee_v1_DEMO.pdf',1054983,'ebfed512d1bbed29b4c6f9b0c89e04e778b68b81c736e284fabc6bd1ee7bd53d',46,'Demo supporting document.',1,'2026-08-28 15:30:00'),
(353,343,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_Other_v1_DEMO.pdf',1054967,'37f4cf7b43e8be2c0d28298a120e102c12b880f78a125acf8c1e5ee729cd7be7',46,'Demo supporting document.',1,'2026-09-03 15:30:00'),
(354,344,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v1_DEMO.pdf',1054948,'31d44c81353a9e255b871f805617762f6d794712f6836be0a36a0edfec9e48c7',49,'Demo initial version.',0,'2026-08-07 12:00:00'),
(355,344,2,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v2_DEMO.pdf',1054977,'5f754b320a1e85e783ac683a7b709e880e8e0f573cf3cfd09f017e9de3dc6804',49,'Demo revised version.',1,'2026-08-16 12:00:00'),
(356,345,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_Other_v1_DEMO.pdf',1054896,'1560c755e75ba785dec0ccd21213257e7cf55186e8c9089b824a5631ce10a6ca',49,'Demo supporting document.',1,'2026-08-15 15:30:00'),
(357,346,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_Appendix_v1_DEMO.pdf',1054900,'f5bbf261d2daaef4548232c68e449a32e273e38d10fd4e0a78c68fe02633372d',49,'Demo supporting document.',1,'2026-08-21 15:30:00'),
(358,347,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_MainContract_v1_DEMO.pdf',1055034,'148f6bb632220d5f7b8ecceb6dd82c100c72b9ec8dde6739814a1bad29dcda6e',48,'Demo initial version.',1,'2026-07-25 12:00:00'),
(359,348,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_Appendix_v1_DEMO.pdf',1054975,'afcd4cba842320597a990a73a42ceffc6578f3d9d1138227560b3f67f8132825',48,'Demo supporting document.',1,'2026-08-02 15:30:00'),
(360,349,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_CargoInsurance_v1_DEMO.pdf',1055039,'cee969b04df50d17c6629b7d80427249d7b124ee49615fbfe8b020db8e45c960',48,'Demo supporting document.',1,'2026-08-08 15:30:00'),
(361,350,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_MainContract_v1_DEMO.pdf',1054895,'ca1eced22f70403f35cd7df874ce926ac5847d6189b1302eeeef48b028bc57e9',52,'Demo initial version.',1,'2026-07-12 12:00:00'),
(362,351,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_CargoInsurance_v1_DEMO.pdf',1054935,'e59a4d4ef2d2c18f8c05b48d19924fdfab8ff04053aaa2df23f2566c00849a4d',52,'Demo supporting document.',1,'2026-07-20 15:30:00'),
(363,352,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_FoodSafetyCert_v1_DEMO.pdf',1054915,'345c6d738982ba1f65d3999774393a26c30f2fdff8ba1cad0aca316573212d42',52,'Demo supporting document.',1,'2026-07-26 15:30:00'),
(364,353,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_MainContract_v1_DEMO.pdf',1054929,'21658684ce8b2af1191c39f38cad5c91196fcfa86469516f9f876b4b4bb4aa68',51,'Demo initial version.',1,'2025-04-29 12:00:00'),
(365,354,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_FoodSafetyCert_v1_DEMO.pdf',1054949,'e5cbc726d496958dd35c3d25c06fc04d720d1b261bf22fad65120dff98619872',51,'Demo supporting document.',1,'2025-05-07 15:30:00'),
(366,355,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_MainContract_v1_DEMO.pdf',1055054,'e1b294535b0d03b781e2d8dad10855dc46e0b1bf59edef73d25d152df33fa290',47,'Demo initial version.',1,'2025-04-28 12:00:00'),
(367,356,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_BankGuarantee_v1_DEMO.pdf',1055043,'2074be01855c48c2175ae1738f8d7e3e799b079666d2641c8aa81f81f8ca4c20',47,'Demo supporting document.',1,'2025-05-06 15:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(48,'VNM-DM-001','Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)','Supplier','DMTAX00000001','Số 11 Đường Đồng Khởi (địa chỉ hư cấu), Lâm Đồng','cp01@demo.partner.example','02838000001','Đại diện Hư cấu 1','DEMO-FICTIONAL-BL-0001','Active',NULL,'DM-PRC-01','2026-05-08 09:15:00','DM-ADM-01','2026-05-11 11:30:00'),
(49,'VNM-DM-002','Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)','Supplier','DMTAX00000002','Số 12 Đường Đồng Khởi (địa chỉ hư cấu), Sóc Trăng','cp02@demo.partner.example','02838000002','Đại diện Hư cấu 2','DEMO-FICTIONAL-BL-0002','Active',NULL,'DM-PRC-01','2026-05-11 09:15:00','DM-ADM-01','2026-05-14 11:30:00'),
(50,'VNM-DM-003','Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)','Supplier','DMTAX00000003','Số 13 Đường Đồng Khởi (địa chỉ hư cấu), Gia Lai','cp03@demo.partner.example','02838000003','Đại diện Hư cấu 3','DEMO-FICTIONAL-BL-0003','Active',NULL,'DM-PRC-01','2026-05-14 09:15:00','DM-ADM-01','2026-05-17 11:30:00'),
(51,'VNM-DM-004','Bao bì Sinh học Xanh Việt (Demo)','Supplier','DMTAX00000004','Số 14 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp04@demo.partner.example','02838000004','Đại diện Hư cấu 4','DEMO-FICTIONAL-BL-0004','Active',NULL,'DM-PRC-01','2026-05-17 09:15:00','DM-ADM-01','2026-05-20 11:30:00'),
(52,'VNM-DM-005','Công ty TNHH Bao bì Giấy Tân Tiến (Demo)','Supplier','DMTAX00000005','Số 15 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp05@demo.partner.example','02838000005','Đại diện Hư cấu 5','DEMO-FICTIONAL-BL-0005','Active',NULL,'DM-PRC-01','2026-05-20 09:15:00','DM-ADM-01','2026-05-23 11:30:00'),
(53,'VNM-DM-006','Nhựa Kỹ thuật Sài Gòn Xanh (Demo)','Supplier','DMTAX00000006','Số 16 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp06@demo.partner.example','02838000006','Đại diện Hư cấu 6','DEMO-FICTIONAL-BL-0006','Active',NULL,'DM-PRC-01','2026-05-23 09:15:00','DM-ADM-01','2026-05-26 11:30:00'),
(54,'VNM-DM-007','Vận tải Lạnh Miền Nam Xanh (Demo)','ServiceProvider','DMTAX00000007','Số 17 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp07@demo.partner.example','02838000007','Đại diện Hư cấu 7','DEMO-FICTIONAL-BL-0007','Active',NULL,'DM-PRC-01','2026-05-26 09:15:00','DM-ADM-01','2026-05-29 11:30:00'),
(55,'VNM-DM-008','Logistics Đường biển Hải Phòng Xanh (Demo)','ServiceProvider','DMTAX00000008','Số 18 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp08@demo.partner.example','02838000008','Đại diện Hư cấu 8','DEMO-FICTIONAL-BL-0008','Active',NULL,'DM-PRC-01','2026-05-29 09:15:00','DM-ADM-01','2026-06-01 11:30:00'),
(56,'VNM-DM-009','Kho vận Thông minh Bình Dương (Demo)','ServiceProvider','DMTAX00000009','Số 19 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp09@demo.partner.example','02838000009','Đại diện Hư cấu 9','DEMO-FICTIONAL-BL-0009','Active',NULL,'DM-PRC-01','2026-06-01 09:15:00','DM-ADM-01','2026-06-04 11:30:00'),
(57,'VNM-DM-010','Giao nhận Hàng không Tân Sơn Xanh (Demo)','ServiceProvider','DMTAX00000010','Số 20 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp10@demo.partner.example','02838000010','Đại diện Hư cấu 10','DEMO-FICTIONAL-BL-0010','Active',NULL,'DM-PRC-01','2026-06-04 09:15:00','DM-ADM-01','2026-06-07 11:30:00'),
(58,'VNM-DM-011','Thiết bị Chế biến Sữa Toàn Cầu (Demo)','Supplier','DMTAX00000011','Số 21 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp11@demo.partner.example','02838000011','Đại diện Hư cấu 11','DEMO-FICTIONAL-BL-0011','Active',NULL,'DM-PRC-01','2026-06-07 09:15:00','DM-ADM-01','2026-06-10 11:30:00'),
(59,'VNM-DM-012','Cơ khí Chính xác Đà Nẵng Xanh (Demo)','Supplier','DMTAX00000012','Số 22 Đường Đồng Khởi (địa chỉ hư cấu), Đà Nẵng','cp12@demo.partner.example','02838000012','Đại diện Hư cấu 12','DEMO-FICTIONAL-BL-0012','Active',NULL,'DM-PRC-01','2026-06-10 09:15:00','DM-ADM-01','2026-06-13 11:30:00'),
(60,'VNM-DM-013','Thiết bị Làm lạnh Công nghiệp Việt (Demo)','Supplier','DMTAX00000013','Số 23 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp13@demo.partner.example','02838000013','Đại diện Hư cấu 13','DEMO-FICTIONAL-BL-0013','Active',NULL,'DM-PRC-01','2026-06-13 09:15:00','DM-ADM-01','2026-06-16 11:30:00'),
(61,'VNM-DM-014','Bảo trì Công nghiệp Thăng Long Xanh (Demo)','ServiceProvider','DMTAX00000014','Số 24 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp14@demo.partner.example','02838000014','Đại diện Hư cấu 14','DEMO-FICTIONAL-BL-0014','Active',NULL,'DM-PRC-01','2026-06-16 09:15:00','DM-ADM-01','2026-06-19 11:30:00'),
(62,'VNM-DM-015','Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)','ServiceProvider','DMTAX00000015','Số 25 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp15@demo.partner.example','02838000015','Đại diện Hư cấu 15','DEMO-FICTIONAL-BL-0015','Active',NULL,'DM-PRC-01','2026-06-19 09:15:00','DM-ADM-01','2026-06-22 11:30:00'),
(63,'VNM-DM-016','Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)','ServiceProvider','DMTAX00000016','Số 26 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp16@demo.partner.example','02838000016','Đại diện Hư cấu 16','DEMO-FICTIONAL-BL-0016','Active',NULL,'DM-PRC-01','2026-06-22 09:15:00','DM-ADM-01','2026-06-25 11:30:00'),
(64,'VNM-DM-017','Công nghệ Phần mềm Sao Mai (Demo)','ServiceProvider','DMTAX00000017','Số 27 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp17@demo.partner.example','02838000017','Đại diện Hư cấu 17','DEMO-FICTIONAL-BL-0017','Active',NULL,'DM-PRC-01','2026-06-25 09:15:00','DM-ADM-01','2026-06-28 11:30:00'),
(65,'VNM-DM-018','Giải pháp Dữ liệu Đám mây Việt (Demo)','ServiceProvider','DMTAX00000018','Số 28 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp18@demo.partner.example','02838000018','Đại diện Hư cấu 18','DEMO-FICTIONAL-BL-0018','Active',NULL,'DM-PRC-01','2026-06-28 09:15:00','DM-ADM-01','2026-07-01 11:30:00'),
(66,'VNM-DM-019','Tự động hóa Nhà máy Số (Demo)','ServiceProvider','DMTAX00000019','Số 29 Đường Đồng Khởi (địa chỉ hư cấu), Bắc Ninh','cp19@demo.partner.example','02838000019','Đại diện Hư cấu 19','DEMO-FICTIONAL-BL-0019','Active',NULL,'DM-PRC-01','2026-07-01 09:15:00','DM-ADM-01','2026-07-04 11:30:00'),
(67,'VNM-DM-020','An ninh mạng Toàn Cầu Xanh (Demo)','ServiceProvider','DMTAX00000020','Số 30 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp20@demo.partner.example','02838000020','Đại diện Hư cấu 20','DEMO-FICTIONAL-BL-0020','Active',NULL,'DM-PRC-01','2026-07-04 09:15:00','DM-ADM-01','2026-07-07 11:30:00'),
(68,'VNM-DM-021','Truyền thông Thương hiệu Á Châu Xanh (Demo)','ServiceProvider','DMTAX00000021','Số 31 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp21@demo.partner.example','02838000021','Đại diện Hư cấu 21','DEMO-FICTIONAL-BL-0021','Active',NULL,'DM-PRC-01','2026-07-07 09:15:00','DM-ADM-01','2026-07-10 11:30:00'),
(69,'VNM-DM-022','Quảng cáo Số Sáng Tạo Việt (Demo)','ServiceProvider','DMTAX00000022','Số 32 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp22@demo.partner.example','02838000022','Đại diện Hư cấu 22','DEMO-FICTIONAL-BL-0022','Active',NULL,'DM-PRC-01','2026-07-10 09:15:00','DM-ADM-01','2026-07-13 11:30:00'),
(70,'VNM-DM-023','Nghiên cứu Thị trường Nam Á (Demo)','ServiceProvider','DMTAX00000023','Số 33 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp23@demo.partner.example','02838000023','Đại diện Hư cấu 23','DEMO-FICTIONAL-BL-0023','Active',NULL,'DM-PRC-01','2026-07-13 09:15:00','DM-ADM-01','2026-07-16 11:30:00'),
(71,'VNM-DM-024','Kho lạnh Thông minh Long An (Demo)','ServiceProvider','DMTAX00000024','Số 34 Đường Đồng Khởi (địa chỉ hư cấu), Long An','cp24@demo.partner.example','02838000024','Đại diện Hư cấu 24','DEMO-FICTIONAL-BL-0024','Active',NULL,'DM-PRC-01','2026-07-16 09:15:00','DM-ADM-01','2026-07-19 11:30:00'),
(72,'VNM-DM-025','Trung tâm Phân phối Miền Đông (Demo)','ServiceProvider','DMTAX00000025','Số 35 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp25@demo.partner.example','02838000025','Đại diện Hư cấu 25','DEMO-FICTIONAL-BL-0025','Active',NULL,'DM-PRC-01','2026-07-19 09:15:00','DM-ADM-01','2026-07-22 11:30:00'),
(73,'VNM-DM-026','Lưu kho Hàng khô Cần Thơ (Demo)','ServiceProvider','DMTAX00000026','Số 36 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp26@demo.partner.example','02838000026','Đại diện Hư cấu 26','DEMO-FICTIONAL-BL-0026','Active',NULL,'DM-PRC-01','2026-07-22 09:15:00','DM-ADM-01','2026-07-25 11:30:00'),
(74,'VNM-DM-027','Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)','ServiceProvider','DMTAX00000027','Số 37 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp27@demo.partner.example','02838000027','Đại diện Hư cấu 27','DEMO-FICTIONAL-BL-0027','Active',NULL,'DM-PRC-01','2026-07-25 09:15:00','DM-ADM-01','2026-07-28 11:30:00'),
(75,'VNM-DM-028','Phân tích Hóa lý Nguyên liệu Việt (Demo)','ServiceProvider','DMTAX00000028','Số 38 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp28@demo.partner.example','02838000028','Đại diện Hư cấu 28','DEMO-FICTIONAL-BL-0028','Active',NULL,'DM-PRC-01','2026-07-28 09:15:00','DM-ADM-01','2026-07-31 11:30:00'),
(76,'VNM-DM-029','Chứng nhận Chất lượng Quốc tế Xanh (Demo)','ServiceProvider','DMTAX00000029','Số 39 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp29@demo.partner.example','02838000029','Đại diện Hư cấu 29','DEMO-FICTIONAL-BL-0029','Active',NULL,'DM-PRC-01','2026-07-31 09:15:00','DM-ADM-01','2026-08-03 11:30:00'),
(77,'VNM-DM-030','Dịch vụ Hành chính Doanh nghiệp Việt (Demo)','ServiceProvider','DMTAX00000030','Số 40 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp30@demo.partner.example','02838000030','Đại diện Hư cấu 30','DEMO-FICTIONAL-BL-0030','Pending',NULL,'DM-PRC-01','2026-08-03 09:15:00',NULL,NULL),
(78,'VNM-DM-031','Tư vấn Nhân sự & Tiền lương (Demo)','ServiceProvider','DMTAX00000031','Số 41 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp31@demo.partner.example','02838000031','Đại diện Hư cấu 31','DEMO-FICTIONAL-BL-0031','Pending',NULL,'DM-PRC-01','2026-08-06 09:15:00',NULL,NULL),
(79,'VNM-DM-032','Phân phối Khu vực Đông Nam Bộ (Demo)','Customer','DMTAX00000032','Số 42 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp32@demo.partner.example','02838000032','Đại diện Hư cấu 32','DEMO-FICTIONAL-BL-0032','Active',NULL,'DM-PRC-01','2026-08-09 09:15:00','DM-ADM-01','2026-08-12 11:30:00'),
(80,'VNM-DM-033','Phân phối Kênh Hiện đại Miền Tây (Demo)','Customer','DMTAX00000033','Số 43 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp33@demo.partner.example','02838000033','Đại diện Hư cấu 33','DEMO-FICTIONAL-BL-0033','Active',NULL,'DM-PRC-01','2026-08-12 09:15:00','DM-ADM-01','2026-08-15 11:30:00'),
(81,'VNM-DM-034','Phân phối Kênh Truyền thống Miền Bắc (Demo)','Customer','DMTAX00000034','Số 44 Đường Đồng Khởi (địa chỉ hư cấu), Hải Dương','cp34@demo.partner.example','02838000034','Đại diện Hư cấu 34','DEMO-FICTIONAL-BL-0034','Rejected','Demo record: business license documentation incomplete.','DM-PRC-01','2026-08-15 09:15:00','DM-ADM-01','2026-08-18 11:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(8,'Finance & Accounting','Demonstration department created by the demo seeder.'),
(9,'Marketing & Communications','Demonstration department created by the demo seeder.'),
(10,'Quality Assurance','Demonstration department created by the demo seeder.'),
(11,'IT & Digital','Demonstration department created by the demo seeder.');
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(16,1,'VNPT SmartCA – Demo Partner 01','DEMO-SEED-0001','CN=VNPT SmartCA – Demo Partner 01, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,55,'2026-04-15 08:00:00','2029-03-10 18:00:00','Active',NULL,NULL,41,'2026-04-15 08:05:00','2026-04-15 08:05:00'),
(17,2,'Viettel MySign – Demo Partner 02','DEMO-SEED-0002','CN=Viettel MySign – Demo Partner 02, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,56,'2026-05-15 08:00:00','2029-01-09 18:00:00','Active',NULL,NULL,41,'2026-05-15 08:05:00','2026-05-15 08:05:00'),
(18,1,'VNPT SmartCA – Demo Partner 03','DEMO-SEED-0003','CN=VNPT SmartCA – Demo Partner 03, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,57,'2026-06-14 08:00:00','2028-11-10 18:00:00','Active',NULL,NULL,41,'2026-06-14 08:05:00','2026-06-14 08:05:00'),
(19,2,'Viettel MySign – Demo Partner 04','DEMO-SEED-0004','CN=Viettel MySign – Demo Partner 04, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,58,'2026-07-04 08:00:00','2028-10-21 18:00:00','Active',NULL,NULL,41,'2026-07-04 08:05:00','2026-07-04 08:05:00'),
(20,1,'VNPT SmartCA – Demo Admin','DEMO-SEED-0005','CN=VNPT SmartCA – Demo Admin, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,41,'2026-02-14 08:00:00','2029-05-29 18:00:00','Active',NULL,NULL,41,'2026-02-14 08:05:00','2026-02-14 08:05:00'),
(21,2,'Viettel MySign – Demo Manager','DEMO-SEED-0006','CN=Viettel MySign – Demo Manager, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,42,'2026-02-24 08:00:00','2029-05-09 18:00:00','Active',NULL,NULL,41,'2026-02-24 08:05:00','2026-02-24 08:05:00'),
(22,1,'VNPT SmartCA – Demo Shared Signer','DEMO-SEED-0007','CN=VNPT SmartCA – Demo Shared Signer, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-07-14 08:00:00','2028-08-02 18:00:00','Active',NULL,NULL,41,'2026-07-14 08:05:00','2026-07-14 08:05:00'),
(23,1,'VNPT SmartCA – Demo Expired Certificate','DEMO-SEED-0008','CN=VNPT SmartCA – Demo Expired Certificate, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2024-06-24 08:00:00','2026-06-14 18:00:00','Active',NULL,NULL,41,'2024-06-24 08:05:00','2024-06-24 08:05:00'),
(24,1,'VNPT SmartCA – Demo Certificate to Revoke','DEMO-SEED-0009','CN=VNPT SmartCA – Demo Certificate to Revoke, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-08-13 08:00:00','2028-04-24 18:00:00','Revoked','2026-11-05 09:00:00','Demo scenario: certificate revoked before confirmation.',41,'2026-08-13 08:05:00','2026-12-11 21:24:35');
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
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrecord`
--

LOCK TABLES `digitalsigningrecord` WRITE;
/*!40000 ALTER TABLE `digitalsigningrecord` DISABLE KEYS */;
INSERT INTO `digitalsigningrecord` VALUES
(19,29,16,55,'Phạm Đức Long','Giám đốc Điều hành','external','2026-11-21 14:30:00','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','DEMO-CEEEA593605E41D6E163100421047363A939AAC2FBB86E17DE35B794B0B8895E','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00001_demo_20261211_152432_bc6267.pdf','c33fb8c2ad2e20911482c61798177b80127dd1d856125a32cf1695fe6a8fb2e4','Integrity Verified (Demo)','2026-11-21 14:30:00','2026-12-11 21:24:32'),
(20,30,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-11-12 14:30:00','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','DEMO-242D2C1A21F0805B105A2301F14D7309AC24D977A269854547137D68E2E8FA32','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00002_demo_20261211_152432_baae90.pdf','f6e18dd59487642ea4eae33c1d621d77722ccf91126f566e0b7a33d3a49983d8','Integrity Verified (Demo)','2026-11-12 14:30:00','2026-12-11 21:24:32'),
(21,31,21,42,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-11-03 14:30:00','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','DEMO-1FDBC94A26DA3D395EE036ADBFC1D90F9C6C80434C92B58A8D53BB82CB0010C1','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00003_demo_20261211_152432_367414.pdf','47b202b1d203928603f6540f529a090caf58709148023730d55245b35daa045b','Integrity Verified (Demo)','2026-11-03 14:30:00','2026-12-11 21:24:32'),
(22,32,17,56,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','external','2026-10-25 14:30:00','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','DEMO-F816EDC2C5F68451CFC41BD8CA409C042481C1BDB85BDFA65B1311F2C4EF1151','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00004_demo_20261211_152433_ef0a6a.pdf','b066ad2e1d5a3d51336bc32226a38cb303f726655d45efffd663d59c5f0b561c','Integrity Verified (Demo)','2026-10-25 14:30:00','2026-12-11 21:24:33'),
(23,33,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-10-16 14:30:00','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','DEMO-0C3F625D1D474147CC2C6D823C39A647E9DB985E24C4CC3E4AD75DA2A6518AA5','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00005_demo_20261211_152433_7410e7.pdf','90cf739f2beda1b14af8e5d9206c053eeebc83e197267fbffb517a331c5b4f14','Integrity Verified (Demo)','2026-10-16 14:30:00','2026-12-11 21:24:33'),
(24,34,21,42,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-10-07 14:30:00','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','DEMO-1BD6B34127E8094626A4DA7CC2A19DEF76598DE99EB2F062D391F830D50A98C6','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00006_demo_20261211_152433_8afed5.pdf','3f08d2e399bd3972fb3045e75211ef104e13c03058b0c46e7fa87d624f944413','Integrity Verified (Demo)','2026-10-07 14:30:00','2026-12-11 21:24:33'),
(25,35,18,57,'Trần Văn Sơn','Giám đốc Tài chính','external','2026-09-28 14:30:00','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','DEMO-3DA915AC822371494F0576B1558454D1A913C6182E2259D83A64E5ECF01DBE44','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00007_demo_20261211_152433_fc3433.pdf','a1e1535b0336217c709698cb39e2ee750293c3301c5fcaf373cf82bbb7027c40','Integrity Verified (Demo)','2026-09-28 14:30:00','2026-12-11 21:24:33'),
(26,36,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-09-19 14:30:00','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','DEMO-1B142F44DA6076DA310E41D9B14482E7A70348C9CCA7D836DDC6F409C8040F64','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00008_demo_20261211_152433_f1605b.pdf','46719f3472da7b592cf08da664b5a27a68c256bb5c40ea1b19aa1b15c12277d8','Integrity Verified (Demo)','2026-09-19 14:30:00','2026-12-11 21:24:33'),
(27,37,21,42,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-09-10 14:30:00','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','DEMO-44BBF6D10D5C990697CFCFE9517903FFD138CB491731DD8E57D27D605594A69C','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00009_demo_20261211_152433_fae5f6.pdf','7f81be092cb2c8adf44b66d085ef7ea1d2dfdba3aa106162475e58040013a94a','Integrity Verified (Demo)','2026-09-10 14:30:00','2026-12-11 21:24:33'),
(28,38,19,58,'Lê Thị Mai Anh','Quản lý Hợp đồng','external','2026-09-01 14:30:00','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','DEMO-D5E0F6E2E642120BD49E8B0C9870CC7736E34D1DFAC98FBD88766390B913E70D','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00010_demo_20261211_152433_790654.pdf','40ccdd1a5c247b5153155045fb1c9bff00d07f9f5c5820fc853c4ee814895922','Integrity Verified (Demo)','2026-09-01 14:30:00','2026-12-11 21:24:33'),
(29,39,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-08-23 14:30:00','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','DEMO-E1757706610BEB30E718EAB198FF8351C8828617AABEEFB683CEAD0EFE9C7905','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00011_demo_20261211_152434_96174f.pdf','34e284fbc373d875f5157a3db82243d9dada5592baeff17f4b9f2d695a914e75','Integrity Verified (Demo)','2026-08-23 14:30:00','2026-12-11 21:24:34'),
(30,40,21,42,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-08-14 14:30:00','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','DEMO-77510F7D268FC2736992CE25C08ABD8D434CA97D36E3D196A892F2845D9894E3','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00012_demo_20261211_152434_92344e.pdf','c4ac260947bf4cfc67e367966ccdacccea362ba365a0405f46384ef31fca9a2a','Integrity Verified (Demo)','2026-08-14 14:30:00','2026-12-11 21:24:34'),
(31,41,22,59,'Hoàng Minh Quân','Giám đốc Vận hành','external','2026-08-05 14:30:00','5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb','DEMO-C8D7B5707CFEAE1DF32010266A9D09779BC4655B2D24464922C464179FB0912A','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00013_demo_20261211_152434_143007.pdf','00cae23c7c796236979052a0a25718e3b2c126bcf06320afc15a79029704d893','Integrity Verified (Demo)','2026-08-05 14:30:00','2026-12-11 21:24:34'),
(32,42,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-27 14:30:00','5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb','DEMO-429EEB32D238C35C47C945077326F96395C33ABF2DA39E1DA46940C805ABC0B2','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00014_demo_20261211_152434_a171fa.pdf','c7af281b14605f3b386c3a7e405344eaf186d21871bc3486e82e0386552b65f3','Integrity Verified (Demo)','2026-07-27 14:30:00','2026-12-11 21:24:34'),
(33,43,22,60,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','external','2026-07-18 14:30:00','7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41','DEMO-DEC93388D08DC9B628190F35F67CA570E01D99A80ACDA3B958E3D6AE3B185487','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00015_demo_20261211_152434_9b8986.pdf','7233eadfa7a76fd1d767db0d4949e5d47a7e7b7e75c649c7dadd3ff2cb982f40','Integrity Verified (Demo)','2026-07-18 14:30:00','2026-12-11 21:24:34'),
(34,44,20,41,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-09 14:30:00','7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41','DEMO-774DDF8DB40511472A8A8340DBF22CA34B675B031150D57B7173C6AA6DE69112','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00016_demo_20261211_152434_fa4341.pdf','dbaec68607d746512baca5795b69ef8bfc30bb0f11350433a5c746f75a7e74b7','Integrity Verified (Demo)','2026-07-09 14:30:00','2026-12-11 21:24:34'),
(35,45,22,61,'Đinh Công Thành','Giám đốc Kỹ thuật','external','2026-06-30 14:30:00','6c90e2330dc0f5229be03d90d56f25ec4cbd2885c3f66d22cf30cc51ae63f303','DEMO-5C0E1480F0B099EEAD50037DDE07E59B5F4C7CC3EA6E6EBAF1B185BDDA012C75','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00017_demo_20261211_152434_92c875.pdf','a8486752c2e94a69e09d14909352f4c0eb558a2fcc9b2020a8833a05ca32279b','Integrity Verified (Demo)','2026-06-30 14:30:00','2026-12-11 21:24:34'),
(36,46,22,62,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','external','2026-06-21 14:30:00','526cf33b1c2fd75ad377a28742b83710b194e55b03f37193510b4dbff9475dfa','DEMO-A6F08050CF401225203207C49A9FA6DA1F4257DF1105F254EC7F0EF24F5D9246','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00018_demo_20261211_152434_b6de82.pdf','d57e50d202a05854c156e44db77c696565bc89eb901e6903b06c5b00e12f1bdb','Integrity Verified (Demo)','2026-06-21 14:30:00','2026-12-11 21:24:35');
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
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrequest`
--

LOCK TABLES `digitalsigningrequest` WRITE;
/*!40000 ALTER TABLE `digitalsigningrequest` DISABLE KEYS */;
INSERT INTO `digitalsigningrequest` VALUES
(29,'DSR-2026-00001',127,232,224,55,'external',16,'Signed','SHA-256','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','file','127:232:55',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-11-21 10:30:00','2026-11-21 14:30:00','2026-11-17 09:15:00','2026-11-21 14:30:00'),
(30,'DSR-2026-00002',127,232,224,41,'internal',20,'Signed','SHA-256','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','file','127:232:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-11-12 10:30:00','2026-11-12 14:30:00','2026-11-08 09:15:00','2026-11-12 14:30:00'),
(31,'DSR-2026-00003',127,232,224,42,'internal',21,'Signed','SHA-256','22d4885698a84d8373d69a3dc6d0449320d6b5888b2b127d231135388e027911','file','127:232:42',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-11-03 10:30:00','2026-11-03 14:30:00','2026-10-30 09:15:00','2026-11-03 14:30:00'),
(32,'DSR-2026-00004',128,235,227,56,'external',17,'Signed','SHA-256','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','file','128:235:56',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-10-25 10:30:00','2026-10-25 14:30:00','2026-10-21 09:15:00','2026-10-25 14:30:00'),
(33,'DSR-2026-00005',128,235,227,41,'internal',20,'Signed','SHA-256','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','file','128:235:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-10-16 10:30:00','2026-10-16 14:30:00','2026-10-12 09:15:00','2026-10-16 14:30:00'),
(34,'DSR-2026-00006',128,235,227,42,'internal',21,'Signed','SHA-256','11f672d9b234c120db11398e6806a2080ddbb4b899d210b24eab237a091ee9c8','file','128:235:42',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-10-07 10:30:00','2026-10-07 14:30:00','2026-10-03 09:15:00','2026-10-07 14:30:00'),
(35,'DSR-2026-00007',129,238,230,57,'external',18,'Signed','SHA-256','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','file','129:238:57',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-09-28 10:30:00','2026-09-28 14:30:00','2026-09-24 09:15:00','2026-09-28 14:30:00'),
(36,'DSR-2026-00008',129,238,230,41,'internal',20,'Signed','SHA-256','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','file','129:238:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-09-19 10:30:00','2026-09-19 14:30:00','2026-09-15 09:15:00','2026-09-19 14:30:00'),
(37,'DSR-2026-00009',129,238,230,42,'internal',21,'Signed','SHA-256','6de02414d42d423a2eb6295e25efb7d0eb87556bcc7f98170908913c2e68177c','file','129:238:42',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-09-10 10:30:00','2026-09-10 14:30:00','2026-09-06 09:15:00','2026-09-10 14:30:00'),
(38,'DSR-2026-00010',130,241,233,58,'external',19,'Signed','SHA-256','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','file','130:241:58',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-09-01 10:30:00','2026-09-01 14:30:00','2026-08-28 09:15:00','2026-09-01 14:30:00'),
(39,'DSR-2026-00011',130,241,233,41,'internal',20,'Signed','SHA-256','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','file','130:241:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-08-23 10:30:00','2026-08-23 14:30:00','2026-08-19 09:15:00','2026-08-23 14:30:00'),
(40,'DSR-2026-00012',130,241,233,42,'internal',21,'Signed','SHA-256','8f7d1e89aaa722e76f3246118cfc61d4cce5af41ec81b99f7b2f298793b2d8b9','file','130:241:42',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-08-14 10:30:00','2026-08-14 14:30:00','2026-08-10 09:15:00','2026-08-14 14:30:00'),
(41,'DSR-2026-00013',131,244,236,59,'external',22,'Signed','SHA-256','5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb','file','131:244:59',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-08-05 10:30:00','2026-08-05 14:30:00','2026-08-01 09:15:00','2026-08-05 14:30:00'),
(42,'DSR-2026-00014',131,244,236,41,'internal',20,'Signed','SHA-256','5cf1c9c8b8df86df9ce2eed81f1658c45f0874893b1cf4360523c5d321436aeb','file','131:244:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-07-27 10:30:00','2026-07-27 14:30:00','2026-07-23 09:15:00','2026-07-27 14:30:00'),
(43,'DSR-2026-00015',132,247,239,60,'external',22,'Signed','SHA-256','7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41','file','132:247:60',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-07-18 10:30:00','2026-07-18 14:30:00','2026-07-14 09:15:00','2026-07-18 14:30:00'),
(44,'DSR-2026-00016',132,247,239,41,'internal',20,'Signed','SHA-256','7d934c422e19da1b44994dc7f7e15dad5b0967fcd80672ab394996f1252fed41','file','132:247:41',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-07-09 10:30:00','2026-07-09 14:30:00','2026-07-05 09:15:00','2026-07-09 14:30:00'),
(45,'DSR-2026-00017',133,250,242,61,'external',22,'Signed','SHA-256','6c90e2330dc0f5229be03d90d56f25ec4cbd2885c3f66d22cf30cc51ae63f303','file','133:250:61',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-06-30 10:30:00','2026-06-30 14:30:00','2026-06-26 09:15:00','2026-06-30 14:30:00'),
(46,'DSR-2026-00018',134,253,245,62,'external',22,'Signed','SHA-256','526cf33b1c2fd75ad377a28742b83710b194e55b03f37193510b4dbff9475dfa','file','134:253:62',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',41,'2026-06-21 10:30:00','2026-06-21 14:30:00','2026-06-17 09:15:00','2026-06-21 14:30:00'),
(47,'DSR-2026-00019',135,256,248,55,'external',16,'Pending','SHA-256','17e547632b7d335bbd0f93c0f506e79c57a65692041359e6e65b1141ab68f565','file','135:256:55',NULL,NULL,41,NULL,NULL,'2026-12-07 09:15:00','2026-12-07 09:15:00'),
(48,'DSR-2026-00020',136,258,250,56,'external',17,'Pending','SHA-256','5de008ed4d6c5f46a863f9880dccf90a267d972aebda6e48a22135f8400806ec','file','136:258:56',NULL,NULL,41,NULL,NULL,'2026-12-06 09:15:00','2026-12-06 09:15:00'),
(49,'DSR-2026-00021',137,260,252,57,'external',18,'Pending','SHA-256','9c88bb08ddf960d0ec2c37682b79135a4559b8c07bc670d38db1eb37e5d75646','file','137:260:57',NULL,NULL,41,NULL,NULL,'2026-12-09 09:15:00','2026-12-09 09:15:00'),
(50,'DSR-2026-00022',138,262,254,58,'external',19,'Pending','SHA-256','f0e19cd92e0cf84947b83286f33fa665fdb38b52ead0b551d82e7bda324abba7','file','138:262:58',NULL,NULL,41,NULL,NULL,'2026-12-08 09:15:00','2026-12-08 09:15:00'),
(51,'DSR-2026-00023',139,264,256,59,'external',22,'AwaitingConfirmation','SHA-256','6775fb42e8fbdd90da1d9d06d285629dfa691ea252e9ad2ff5c81ac0a21e272d','file','139:264:59',NULL,NULL,41,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(52,'DSR-2026-00024',140,267,259,60,'external',22,'AwaitingConfirmation','SHA-256','242375cfca62e4323d061c3c42e37b57fd42caea60be88510703bea36152156f','file','140:267:60',NULL,NULL,41,NULL,NULL,'2026-12-05 09:15:00','2026-12-06 10:20:00'),
(53,'DSR-2026-00025',141,270,262,61,'external',22,'AwaitingConfirmation','SHA-256','a3aa0f6832e22c65abc38fc0683d2ea53a2be1e3565fa845d2c56db8aeaa46e1','file','141:270:61',NULL,NULL,41,NULL,NULL,'2026-12-07 09:15:00','2026-12-08 10:20:00'),
(54,'DSR-2026-00026',142,273,265,62,'external',22,'AwaitingConfirmation','SHA-256','995afb6fb725351fdd1fb43b6b58394dcb2c0231271786ae1c7a3f87017b3a65','file','142:273:62',NULL,NULL,41,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(55,'DSR-2026-00027',143,276,268,55,'external',16,'Rejected','SHA-256','6d231bf3534e26a8e01747d5c91b4c2206d5348e7e02443c084d868cb2878857','file',NULL,NULL,'Demo: the counterparty declined the simulated signing request.',41,'2026-11-19 10:30:00','2026-11-19 11:00:00','2026-11-14 09:15:00','2026-11-19 11:00:00'),
(56,'DSR-2026-00028',144,278,270,59,'external',24,'Failed','SHA-256','4de6cf0b8274e6fb4758a50a158c790448500c77dbd9d5fca7cc9b7e0fa08a82','file',NULL,'This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.',NULL,41,'2026-11-06 10:30:00','2026-11-06 12:00:00','2026-10-31 09:15:00','2026-11-06 12:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=357 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(196,116,'MainContract','[DEMO] VM-2026-017 – Main Agreement',1,'2026-11-26 11:00:00'),
(197,116,'CargoInsurance','[DEMO] VM-2026-017 – Cargo & Liability Insurance Certificate',1,'2026-12-04 15:00:00'),
(198,116,'FoodSafetyCert','[DEMO] VM-2026-017 – Food Safety Management Certificate',1,'2026-12-10 15:00:00'),
(199,117,'MainContract','[DEMO] VM-2026-018 – Main Agreement',1,'2026-11-21 11:00:00'),
(200,117,'FoodSafetyCert','[DEMO] VM-2026-018 – Food Safety Management Certificate',1,'2026-11-29 15:00:00'),
(201,117,'BankGuarantee','[DEMO] VM-2026-018 – Bank Guarantee Confirmation',1,'2026-12-05 15:00:00'),
(202,118,'MainContract','[DEMO] VM-2026-019 – Main Agreement',1,'2026-11-16 11:00:00'),
(203,118,'BankGuarantee','[DEMO] VM-2026-019 – Bank Guarantee Confirmation',1,'2026-11-24 15:00:00'),
(204,118,'Other','[DEMO] VM-2026-019 – Compliance & Reporting Schedule',0,'2026-11-30 15:00:00'),
(205,119,'MainContract','[DEMO] VM-2026-020 – Main Agreement',1,'2026-11-11 11:00:00'),
(206,119,'Other','[DEMO] VM-2026-020 – Compliance & Reporting Schedule',0,'2026-11-19 15:00:00'),
(207,119,'Appendix','[DEMO] VM-2026-020 – Appendix A – Commercial Terms',1,'2026-11-25 15:00:00'),
(208,120,'MainContract','[DEMO] VM-2026-021 – Main Agreement',1,'2026-11-06 11:00:00'),
(209,120,'Appendix','[DEMO] VM-2026-021 – Appendix A – Commercial Terms',1,'2026-11-14 15:00:00'),
(210,120,'CargoInsurance','[DEMO] VM-2026-021 – Cargo & Liability Insurance Certificate',1,'2026-11-20 15:00:00'),
(211,121,'MainContract','[DEMO] VM-2026-022 – Main Agreement',1,'2026-10-27 11:00:00'),
(212,121,'CargoInsurance','[DEMO] VM-2026-022 – Cargo & Liability Insurance Certificate',1,'2026-11-04 15:00:00'),
(213,121,'FoodSafetyCert','[DEMO] VM-2026-022 – Food Safety Management Certificate',1,'2026-11-10 15:00:00'),
(214,122,'MainContract','[DEMO] VM-2026-023 – Main Agreement',1,'2026-10-16 11:00:00'),
(215,122,'FoodSafetyCert','[DEMO] VM-2026-023 – Food Safety Management Certificate',1,'2026-10-24 15:00:00'),
(216,123,'MainContract','[DEMO] VM-2026-024 – Main Agreement',1,'2026-10-11 11:00:00'),
(217,123,'BankGuarantee','[DEMO] VM-2026-024 – Bank Guarantee Confirmation',1,'2026-10-19 15:00:00'),
(218,124,'MainContract','[DEMO] VM-2026-025 – Main Agreement',1,'2026-10-06 11:00:00'),
(219,124,'Other','[DEMO] VM-2026-025 – Compliance & Reporting Schedule',0,'2026-10-14 15:00:00'),
(220,125,'MainContract','[DEMO] VM-2026-026 – Main Agreement',1,'2026-10-01 11:00:00'),
(221,125,'Appendix','[DEMO] VM-2026-026 – Appendix A – Commercial Terms',1,'2026-10-09 15:00:00'),
(222,126,'MainContract','[DEMO] VM-2026-027 – Main Agreement',1,'2026-09-21 11:00:00'),
(223,126,'CargoInsurance','[DEMO] VM-2026-027 – Cargo & Liability Insurance Certificate',1,'2026-09-29 15:00:00'),
(224,127,'MainContract','[DEMO] VM-2026-028 – Main Agreement',1,'2026-06-21 11:00:00'),
(225,127,'FoodSafetyCert','[DEMO] VM-2026-028 – Food Safety Management Certificate',1,'2026-06-29 15:00:00'),
(226,127,'BankGuarantee','[DEMO] VM-2026-028 – Bank Guarantee Confirmation',1,'2026-07-05 15:00:00'),
(227,128,'MainContract','[DEMO] VM-2026-029 – Main Agreement',1,'2026-06-12 11:00:00'),
(228,128,'BankGuarantee','[DEMO] VM-2026-029 – Bank Guarantee Confirmation',1,'2026-06-20 15:00:00'),
(229,128,'Other','[DEMO] VM-2026-029 – Compliance & Reporting Schedule',0,'2026-06-26 15:00:00'),
(230,129,'MainContract','[DEMO] VM-2026-030 – Main Agreement',1,'2026-06-03 11:00:00'),
(231,129,'Other','[DEMO] VM-2026-030 – Compliance & Reporting Schedule',0,'2026-06-11 15:00:00'),
(232,129,'Appendix','[DEMO] VM-2026-030 – Appendix A – Commercial Terms',1,'2026-06-17 15:00:00'),
(233,130,'MainContract','[DEMO] VM-2026-031 – Main Agreement',1,'2026-05-25 11:00:00'),
(234,130,'Appendix','[DEMO] VM-2026-031 – Appendix A – Commercial Terms',1,'2026-06-02 15:00:00'),
(235,130,'CargoInsurance','[DEMO] VM-2026-031 – Cargo & Liability Insurance Certificate',1,'2026-06-08 15:00:00'),
(236,131,'MainContract','[DEMO] VM-2026-032 – Main Agreement',1,'2026-05-16 11:00:00'),
(237,131,'CargoInsurance','[DEMO] VM-2026-032 – Cargo & Liability Insurance Certificate',1,'2026-05-24 15:00:00'),
(238,131,'FoodSafetyCert','[DEMO] VM-2026-032 – Food Safety Management Certificate',1,'2026-05-30 15:00:00'),
(239,132,'MainContract','[DEMO] VM-2026-033 – Main Agreement',1,'2026-05-07 11:00:00'),
(240,132,'FoodSafetyCert','[DEMO] VM-2026-033 – Food Safety Management Certificate',1,'2026-05-15 15:00:00'),
(241,132,'BankGuarantee','[DEMO] VM-2026-033 – Bank Guarantee Confirmation',1,'2026-05-21 15:00:00'),
(242,133,'MainContract','[DEMO] VM-2026-034 – Main Agreement',1,'2026-04-28 11:00:00'),
(243,133,'BankGuarantee','[DEMO] VM-2026-034 – Bank Guarantee Confirmation',1,'2026-05-06 15:00:00'),
(244,133,'Other','[DEMO] VM-2026-034 – Compliance & Reporting Schedule',0,'2026-05-12 15:00:00'),
(245,134,'MainContract','[DEMO] VM-2026-035 – Main Agreement',1,'2026-04-19 11:00:00'),
(246,134,'Other','[DEMO] VM-2026-035 – Compliance & Reporting Schedule',0,'2026-04-27 15:00:00'),
(247,134,'Appendix','[DEMO] VM-2026-035 – Appendix A – Commercial Terms',1,'2026-05-03 15:00:00'),
(248,135,'MainContract','[DEMO] VM-2026-036 – Main Agreement',1,'2026-09-28 11:00:00'),
(249,135,'Appendix','[DEMO] VM-2026-036 – Appendix A – Commercial Terms',1,'2026-10-06 15:00:00'),
(250,136,'MainContract','[DEMO] VM-2026-037 – Main Agreement',1,'2026-09-26 11:00:00'),
(251,136,'CargoInsurance','[DEMO] VM-2026-037 – Cargo & Liability Insurance Certificate',1,'2026-10-04 15:00:00'),
(252,137,'MainContract','[DEMO] VM-2026-038 – Main Agreement',1,'2026-09-24 11:00:00'),
(253,137,'FoodSafetyCert','[DEMO] VM-2026-038 – Food Safety Management Certificate',1,'2026-10-02 15:00:00'),
(254,138,'MainContract','[DEMO] VM-2026-039 – Main Agreement',1,'2026-09-22 11:00:00'),
(255,138,'BankGuarantee','[DEMO] VM-2026-039 – Bank Guarantee Confirmation',1,'2026-09-30 15:00:00'),
(256,139,'MainContract','[DEMO] VM-2026-040 – Main Agreement',1,'2026-09-20 11:00:00'),
(257,139,'Other','[DEMO] VM-2026-040 – Compliance & Reporting Schedule',0,'2026-09-28 15:00:00'),
(258,139,'Appendix','[DEMO] VM-2026-040 – Appendix A – Commercial Terms',1,'2026-10-04 15:00:00'),
(259,140,'MainContract','[DEMO] VM-2026-041 – Main Agreement',1,'2026-09-18 11:00:00'),
(260,140,'Appendix','[DEMO] VM-2026-041 – Appendix A – Commercial Terms',1,'2026-09-26 15:00:00'),
(261,140,'CargoInsurance','[DEMO] VM-2026-041 – Cargo & Liability Insurance Certificate',1,'2026-10-02 15:00:00'),
(262,141,'MainContract','[DEMO] VM-2026-042 – Main Agreement',1,'2026-09-16 11:00:00'),
(263,141,'CargoInsurance','[DEMO] VM-2026-042 – Cargo & Liability Insurance Certificate',1,'2026-09-24 15:00:00'),
(264,141,'FoodSafetyCert','[DEMO] VM-2026-042 – Food Safety Management Certificate',1,'2026-09-30 15:00:00'),
(265,142,'MainContract','[DEMO] VM-2026-043 – Main Agreement',1,'2026-09-14 11:00:00'),
(266,142,'FoodSafetyCert','[DEMO] VM-2026-043 – Food Safety Management Certificate',1,'2026-09-22 15:00:00'),
(267,142,'BankGuarantee','[DEMO] VM-2026-043 – Bank Guarantee Confirmation',1,'2026-09-28 15:00:00'),
(268,143,'MainContract','[DEMO] VM-2026-044 – Main Agreement',1,'2026-09-12 11:00:00'),
(269,143,'BankGuarantee','[DEMO] VM-2026-044 – Bank Guarantee Confirmation',1,'2026-09-20 15:00:00'),
(270,144,'MainContract','[DEMO] VM-2026-045 – Main Agreement',1,'2026-09-10 11:00:00'),
(271,144,'Other','[DEMO] VM-2026-045 – Compliance & Reporting Schedule',0,'2026-09-18 15:00:00'),
(272,144,'Appendix','[DEMO] VM-2026-045 – Appendix A – Commercial Terms',1,'2026-09-24 15:00:00'),
(273,145,'MainContract','[DEMO] VM-2026-046 – Main Agreement',0,'2025-11-12 11:00:00'),
(274,146,'MainContract','[DEMO] VM-2026-047 – Main Agreement',0,'2025-10-30 11:00:00'),
(275,147,'MainContract','[DEMO] VM-2026-048 – Main Agreement',0,'2025-10-17 11:00:00'),
(276,148,'MainContract','[DEMO] VM-2026-049 – Main Agreement',0,'2026-11-28 11:00:00'),
(277,149,'MainContract','[DEMO] VM-2026-050 – Main Agreement',0,'2026-11-15 11:00:00'),
(278,150,'MainContract','[DEMO] VM-2026-051 – Main Agreement',0,'2026-11-02 11:00:00'),
(279,151,'MainContract','[DEMO] VM-2026-052 – Main Agreement',0,'2026-10-20 11:00:00'),
(280,152,'MainContract','[DEMO] VM-2026-053 – Main Agreement',0,'2026-10-07 11:00:00'),
(281,153,'MainContract','[DEMO] VM-2026-054 – Main Agreement',0,'2026-09-24 11:00:00'),
(282,154,'MainContract','[DEMO] VM-2026-055 – Main Agreement',0,'2026-09-11 11:00:00'),
(283,155,'MainContract','[DEMO] VM-2026-056 – Main Agreement',0,'2026-08-29 11:00:00'),
(284,156,'MainContract','[DEMO] VM-2026-057 – Main Agreement',0,'2026-08-16 11:00:00'),
(285,157,'MainContract','[DEMO] VM-2026-058 – Main Agreement',0,'2026-08-03 11:00:00'),
(286,158,'MainContract','[DEMO] VM-2026-059 – Main Agreement',0,'2026-07-21 11:00:00'),
(287,159,'MainContract','[DEMO] VM-2026-060 – Main Agreement',0,'2026-07-08 11:00:00'),
(288,160,'MainContract','[DEMO] VM-2026-061 – Main Agreement',0,'2026-06-25 11:00:00'),
(289,161,'MainContract','[DEMO] VM-2026-062 – Main Agreement',0,'2026-06-12 11:00:00'),
(290,162,'MainContract','[DEMO] VM-2026-063 – Main Agreement',0,'2026-05-30 11:00:00'),
(291,163,'MainContract','[DEMO] VM-2026-064 – Main Agreement',0,'2026-05-17 11:00:00'),
(292,163,'BankGuarantee','[DEMO] VM-2026-064 – Bank Guarantee Confirmation',0,'2026-05-25 15:00:00'),
(293,164,'MainContract','[DEMO] VM-2026-065 – Main Agreement',0,'2026-05-04 11:00:00'),
(294,164,'Other','[DEMO] VM-2026-065 – Compliance & Reporting Schedule',0,'2026-05-12 15:00:00'),
(295,165,'MainContract','[DEMO] VM-2026-066 – Main Agreement',0,'2026-04-21 11:00:00'),
(296,165,'Appendix','[DEMO] VM-2026-066 – Appendix A – Commercial Terms',0,'2026-04-29 15:00:00'),
(297,166,'MainContract','[DEMO] VM-2026-067 – Main Agreement',0,'2026-04-08 11:00:00'),
(298,166,'CargoInsurance','[DEMO] VM-2026-067 – Cargo & Liability Insurance Certificate',0,'2026-04-16 15:00:00'),
(299,167,'MainContract','[DEMO] VM-2026-068 – Main Agreement',0,'2026-03-26 11:00:00'),
(300,167,'FoodSafetyCert','[DEMO] VM-2026-068 – Food Safety Management Certificate',0,'2026-04-03 15:00:00'),
(301,168,'MainContract','[DEMO] VM-2026-069 – Main Agreement',0,'2026-03-13 11:00:00'),
(302,168,'BankGuarantee','[DEMO] VM-2026-069 – Bank Guarantee Confirmation',0,'2026-03-21 15:00:00'),
(303,169,'MainContract','[DEMO] VM-2026-070 – Main Agreement',0,'2026-02-28 11:00:00'),
(304,169,'Other','[DEMO] VM-2026-070 – Compliance & Reporting Schedule',0,'2026-03-08 15:00:00'),
(305,170,'MainContract','[DEMO] VM-2026-071 – Main Agreement',0,'2026-02-15 11:00:00'),
(306,170,'Appendix','[DEMO] VM-2026-071 – Appendix A – Commercial Terms',0,'2026-02-23 15:00:00'),
(307,171,'MainContract','[DEMO] VM-2026-072 – Main Agreement',0,'2026-02-02 11:00:00'),
(308,171,'CargoInsurance','[DEMO] VM-2026-072 – Cargo & Liability Insurance Certificate',0,'2026-02-10 15:00:00'),
(309,172,'MainContract','[DEMO] VM-2026-073 – Main Agreement',0,'2026-01-20 11:00:00'),
(310,173,'MainContract','[DEMO] VM-2026-074 – Main Agreement',0,'2026-01-07 11:00:00'),
(311,174,'MainContract','[DEMO] VM-2026-075 – Main Agreement',0,'2025-12-25 11:00:00'),
(312,175,'MainContract','[DEMO] VM-2026-076 – Main Agreement',0,'2025-12-12 11:00:00'),
(313,176,'MainContract','[DEMO] VM-2026-077 – Main Agreement',0,'2025-11-29 11:00:00'),
(314,177,'MainContract','[DEMO] VM-2026-078 – Main Agreement',0,'2025-11-16 11:00:00'),
(315,178,'MainContract','[DEMO] VM-2026-079 – Main Agreement',1,'2025-11-03 11:00:00'),
(316,178,'BankGuarantee','[DEMO] VM-2026-079 – Bank Guarantee Confirmation',1,'2025-11-11 15:00:00'),
(317,179,'MainContract','[DEMO] VM-2026-080 – Main Agreement',1,'2025-10-21 11:00:00'),
(318,179,'Other','[DEMO] VM-2026-080 – Compliance & Reporting Schedule',0,'2025-10-29 15:00:00'),
(319,180,'MainContract','[DEMO] VM-2026-081 – Main Agreement',1,'2026-12-02 11:00:00'),
(320,180,'Appendix','[DEMO] VM-2026-081 – Appendix A – Commercial Terms',1,'2026-12-10 15:00:00'),
(321,181,'MainContract','[DEMO] VM-2026-082 – Main Agreement',1,'2026-11-19 11:00:00'),
(322,181,'CargoInsurance','[DEMO] VM-2026-082 – Cargo & Liability Insurance Certificate',1,'2026-11-27 15:00:00'),
(323,182,'MainContract','[DEMO] VM-2026-083 – Main Agreement',1,'2026-11-06 11:00:00'),
(324,182,'FoodSafetyCert','[DEMO] VM-2026-083 – Food Safety Management Certificate',1,'2026-11-14 15:00:00'),
(325,182,'BankGuarantee','[DEMO] VM-2026-083 – Bank Guarantee Confirmation',1,'2026-11-20 15:00:00'),
(326,183,'MainContract','[DEMO] VM-2026-084 – Main Agreement',1,'2026-10-24 11:00:00'),
(327,183,'BankGuarantee','[DEMO] VM-2026-084 – Bank Guarantee Confirmation',1,'2026-11-01 15:00:00'),
(328,183,'Other','[DEMO] VM-2026-084 – Compliance & Reporting Schedule',0,'2026-11-07 15:00:00'),
(329,184,'MainContract','[DEMO] VM-2026-085 – Main Agreement',1,'2026-10-11 11:00:00'),
(330,184,'Other','[DEMO] VM-2026-085 – Compliance & Reporting Schedule',0,'2026-10-19 15:00:00'),
(331,184,'Appendix','[DEMO] VM-2026-085 – Appendix A – Commercial Terms',1,'2026-10-25 15:00:00'),
(332,185,'MainContract','[DEMO] VM-2026-086 – Main Agreement',1,'2026-09-28 11:00:00'),
(333,185,'Appendix','[DEMO] VM-2026-086 – Appendix A – Commercial Terms',1,'2026-10-06 15:00:00'),
(334,185,'CargoInsurance','[DEMO] VM-2026-086 – Cargo & Liability Insurance Certificate',1,'2026-10-12 15:00:00'),
(335,186,'MainContract','[DEMO] VM-2026-087 – Main Agreement',1,'2026-09-15 11:00:00'),
(336,186,'CargoInsurance','[DEMO] VM-2026-087 – Cargo & Liability Insurance Certificate',1,'2026-09-23 15:00:00'),
(337,186,'FoodSafetyCert','[DEMO] VM-2026-087 – Food Safety Management Certificate',1,'2026-09-29 15:00:00'),
(338,187,'MainContract','[DEMO] VM-2026-088 – Main Agreement',1,'2026-09-02 11:00:00'),
(339,187,'FoodSafetyCert','[DEMO] VM-2026-088 – Food Safety Management Certificate',1,'2026-09-10 15:00:00'),
(340,187,'BankGuarantee','[DEMO] VM-2026-088 – Bank Guarantee Confirmation',1,'2026-09-16 15:00:00'),
(341,188,'MainContract','[DEMO] VM-2026-089 – Main Agreement',1,'2026-08-20 11:00:00'),
(342,188,'BankGuarantee','[DEMO] VM-2026-089 – Bank Guarantee Confirmation',1,'2026-08-28 15:00:00'),
(343,188,'Other','[DEMO] VM-2026-089 – Compliance & Reporting Schedule',0,'2026-09-03 15:00:00'),
(344,189,'MainContract','[DEMO] VM-2026-090 – Main Agreement',1,'2026-08-07 11:00:00'),
(345,189,'Other','[DEMO] VM-2026-090 – Compliance & Reporting Schedule',0,'2026-08-15 15:00:00'),
(346,189,'Appendix','[DEMO] VM-2026-090 – Appendix A – Commercial Terms',1,'2026-08-21 15:00:00'),
(347,190,'MainContract','[DEMO] VM-2026-091 – Main Agreement',1,'2026-07-25 11:00:00'),
(348,190,'Appendix','[DEMO] VM-2026-091 – Appendix A – Commercial Terms',1,'2026-08-02 15:00:00'),
(349,190,'CargoInsurance','[DEMO] VM-2026-091 – Cargo & Liability Insurance Certificate',1,'2026-08-08 15:00:00'),
(350,191,'MainContract','[DEMO] VM-2026-092 – Main Agreement',1,'2026-07-12 11:00:00'),
(351,191,'CargoInsurance','[DEMO] VM-2026-092 – Cargo & Liability Insurance Certificate',1,'2026-07-20 15:00:00'),
(352,191,'FoodSafetyCert','[DEMO] VM-2026-092 – Food Safety Management Certificate',1,'2026-07-26 15:00:00'),
(353,192,'MainContract','[DEMO] VM-2026-093 – Main Agreement',1,'2025-04-29 11:00:00'),
(354,192,'FoodSafetyCert','[DEMO] VM-2026-093 – Food Safety Management Certificate',1,'2025-05-07 15:00:00'),
(355,193,'MainContract','[DEMO] VM-2026-094 – Main Agreement',1,'2025-04-28 11:00:00'),
(356,193,'BankGuarantee','[DEMO] VM-2026-094 – Bank Guarantee Confirmation',1,'2025-05-06 15:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=269 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(192,41,163,NULL,78,'[DEMO] Manager approval required: VM-2026-064','The demonstration contract \"Corporate Administrative Services Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-05-25 09:00:00',NULL),
(193,51,163,NULL,78,'[DEMO] Your contract is awaiting manager approval: VM-2026-064','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-05-25 09:00:00','2026-05-26 10:00:00'),
(194,41,164,NULL,51,'[DEMO] Manager approval required: VM-2026-065','The demonstration contract \"Aseptic Carton Packaging Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-05-12 09:00:00','2026-05-13 10:00:00'),
(195,46,164,NULL,51,'[DEMO] Your contract is awaiting manager approval: VM-2026-065','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-05-12 09:00:00',NULL),
(196,41,165,NULL,58,'[DEMO] Manager approval required: VM-2026-066','The demonstration contract \"Filling Line Upgrade Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-29 09:00:00',NULL),
(197,47,165,NULL,58,'[DEMO] Your contract is awaiting manager approval: VM-2026-066','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-29 09:00:00','2026-04-30 10:00:00'),
(198,41,166,NULL,65,'[DEMO] Manager approval required: VM-2026-067','The demonstration contract \"Cybersecurity Monitoring Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-04-16 09:00:00','2026-04-17 10:00:00'),
(199,54,166,NULL,65,'[DEMO] Your contract is awaiting manager approval: VM-2026-067','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-04-16 09:00:00',NULL),
(200,41,167,NULL,72,'[DEMO] Manager approval required: VM-2026-068','The demonstration contract \"Regional Distribution Centre Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-03 09:00:00',NULL),
(201,49,167,NULL,72,'[DEMO] Your contract is awaiting manager approval: VM-2026-068','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-03 09:00:00','2026-04-04 10:00:00'),
(202,41,168,NULL,79,'[DEMO] Manager approval required: VM-2026-069','The demonstration contract \"General Trade Distribution Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-03-21 09:00:00','2026-03-22 10:00:00'),
(203,50,168,NULL,79,'[DEMO] Your contract is awaiting manager approval: VM-2026-069','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-03-21 09:00:00',NULL),
(204,41,169,NULL,52,'[DEMO] Manager approval required: VM-2026-070','The demonstration contract \"PET Bottle Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-03-08 09:00:00',NULL),
(205,47,169,NULL,52,'[DEMO] Your contract is awaiting manager approval: VM-2026-070','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-03-08 09:00:00','2026-03-09 10:00:00'),
(206,41,170,NULL,59,'[DEMO] Manager approval required: VM-2026-071','The demonstration contract \"Industrial Refrigeration System Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-02-23 09:00:00','2026-02-24 10:00:00'),
(207,48,170,NULL,59,'[DEMO] Your contract is awaiting manager approval: VM-2026-071','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-02-23 09:00:00',NULL),
(208,41,171,NULL,66,'[DEMO] Manager approval required: VM-2026-072','The demonstration contract \"ERP Application Support Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-02-10 09:00:00',NULL),
(209,54,171,NULL,66,'[DEMO] Your contract is awaiting manager approval: VM-2026-072','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-02-10 09:00:00','2026-02-11 10:00:00'),
(210,50,172,NULL,73,'[DEMO] Revision requested: VM-2026-073','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-01-23 14:00:00','2026-01-24 10:00:00'),
(211,41,172,NULL,73,'[DEMO] Revision history: VM-2026-073','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-01-23 14:00:00',NULL),
(212,49,173,NULL,80,'[DEMO] Revision requested: VM-2026-074','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-01-10 14:00:00',NULL),
(213,41,173,NULL,80,'[DEMO] Revision history: VM-2026-074','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-01-10 14:00:00','2026-01-11 10:00:00'),
(214,48,174,NULL,53,'[DEMO] Revision requested: VM-2026-075','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-28 14:00:00','2025-12-29 10:00:00'),
(215,41,174,NULL,53,'[DEMO] Revision history: VM-2026-075','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-28 14:00:00',NULL),
(216,45,175,NULL,60,'[DEMO] Revision requested: VM-2026-076','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-12-15 14:00:00',NULL),
(217,41,175,NULL,60,'[DEMO] Revision history: VM-2026-076','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-12-15 14:00:00','2025-12-16 10:00:00'),
(218,54,176,NULL,67,'[DEMO] Revision requested: VM-2026-077','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-02 14:00:00','2025-12-03 10:00:00'),
(219,41,176,NULL,67,'[DEMO] Revision history: VM-2026-077','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-02 14:00:00',NULL),
(220,53,177,NULL,74,'[DEMO] Revision requested: VM-2026-078','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-11-19 14:00:00',NULL),
(221,41,177,NULL,74,'[DEMO] Revision history: VM-2026-078','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-11-19 14:00:00','2025-11-20 10:00:00'),
(222,48,129,NULL,50,'[DEMO] Contract expiring soon: VM-2026-030','Demonstration contract \"Seasonal Milk Volume Commitment\" expires on 2026-12-22.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(223,41,129,NULL,50,'[DEMO] Expiry review required: VM-2026-030','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(224,47,132,NULL,53,'[DEMO] Contract expiring soon: VM-2026-033','Demonstration contract \"PET Bottle Supply Agreement\" expires on 2026-12-25.','Warning',0,'2026-12-08 08:00:00',NULL),
(225,41,132,NULL,53,'[DEMO] Expiry review required: VM-2026-033','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(226,50,184,NULL,55,'[DEMO] Contract expiring soon: VM-2026-085','Demonstration contract \"Regional Distribution Logistics Agreement\" expires on 2026-12-20.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(227,41,184,NULL,55,'[DEMO] Expiry review required: VM-2026-085','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(228,53,187,NULL,76,'[DEMO] Contract expiring soon: VM-2026-088','Demonstration contract \"Microbiological Testing Agreement\" expires on 2026-12-23.','Warning',0,'2026-12-08 08:00:00',NULL),
(229,41,187,NULL,76,'[DEMO] Expiry review required: VM-2026-088','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(230,48,190,NULL,63,'[DEMO] Contract expiring soon: VM-2026-091','Demonstration contract \"Preventive Maintenance Service Agreement\" expires on 2026-12-26.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(231,41,190,NULL,63,'[DEMO] Expiry review required: VM-2026-091','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(232,52,191,NULL,70,'[DEMO] Contract expiring soon: VM-2026-092','Demonstration contract \"Digital Campaign Production Agreement\" expires on 2026-12-27.','Warning',0,'2026-12-08 08:00:00',NULL),
(233,41,191,NULL,70,'[DEMO] Expiry review required: VM-2026-092','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(234,45,NULL,NULL,48,'[DEMO] Proposal update: CP-2026-002','Your demonstration contract request \"Raw Dairy Milk Supply Agreement\" has a new review decision.','Info',1,'2026-11-18 11:00:00','2026-11-19 10:00:00'),
(235,46,NULL,NULL,49,'[DEMO] Proposal update: CP-2026-003','Your demonstration contract request \"Organic Alfalfa & Feed Supply Agreement\" has a new review decision.','Info',0,'2026-11-11 11:00:00',NULL),
(236,47,NULL,NULL,50,'[DEMO] Proposal update: CP-2026-004','Your demonstration contract request \"Fresh Milk Collection Agreement\" has a new review decision.','Info',1,'2026-11-04 11:00:00','2026-11-05 10:00:00'),
(237,48,NULL,NULL,51,'[DEMO] Proposal update: CP-2026-005','Your demonstration contract request \"Sustainable Packaging Development Agreement\" has a new review decision.','Info',0,'2026-10-28 11:00:00',NULL),
(238,45,NULL,NULL,52,'[DEMO] Proposal update: CP-2026-006','Your demonstration contract request \"Primary Packaging Supply Agreement\" has a new review decision.','Info',1,'2026-10-21 11:00:00','2026-10-22 10:00:00'),
(239,46,NULL,NULL,53,'[DEMO] Proposal update: CP-2026-007','Your demonstration contract request \"Aseptic Carton Packaging Agreement\" has a new review decision.','Info',0,'2026-10-14 11:00:00',NULL),
(240,55,NULL,NULL,48,'[DEMO] Partner profile approved: VNM-DM-001','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-11-30 10:00:00',NULL),
(241,56,NULL,NULL,49,'[DEMO] Partner profile approved: VNM-DM-002','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-03 10:00:00','2026-12-04 10:00:00'),
(242,57,NULL,NULL,50,'[DEMO] Partner profile approved: VNM-DM-003','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-06 10:00:00',NULL),
(243,58,NULL,NULL,51,'[DEMO] Partner profile approved: VNM-DM-004','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-09 10:00:00','2026-12-10 10:00:00'),
(244,59,NULL,NULL,52,'[DEMO] Partner profile approved: VNM-DM-005','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-12 10:00:00',NULL),
(245,55,127,NULL,48,'[DEMO] Signing completed (demo): VM-2026-028','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-19 10:00:00','2026-08-20 10:00:00'),
(246,56,128,NULL,49,'[DEMO] Signing completed (demo): VM-2026-029','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-08-10 10:00:00',NULL),
(247,57,129,NULL,50,'[DEMO] Signing completed (demo): VM-2026-030','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-01 10:00:00','2026-08-02 10:00:00'),
(248,58,130,NULL,51,'[DEMO] Signing completed (demo): VM-2026-031','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-23 10:00:00',NULL),
(249,59,131,NULL,52,'[DEMO] Signing completed (demo): VM-2026-032','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-07-14 10:00:00','2026-07-15 10:00:00'),
(250,60,132,NULL,53,'[DEMO] Signing completed (demo): VM-2026-033','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-05 10:00:00',NULL),
(251,61,133,NULL,54,'[DEMO] Signing completed (demo): VM-2026-034','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-06-26 10:00:00','2026-06-27 10:00:00'),
(252,62,134,NULL,55,'[DEMO] Signing completed (demo): VM-2026-035','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-06-17 10:00:00',NULL),
(253,55,135,NULL,48,'[DEMO] Signing request pending: VM-2026-036','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-16 10:00:00',NULL),
(254,45,135,NULL,48,'[DEMO] Demo signing request created: VM-2026-036','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-16 10:00:00','2026-11-17 10:00:00'),
(255,56,136,NULL,49,'[DEMO] Signing request pending: VM-2026-037','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-14 10:00:00',NULL),
(256,46,136,NULL,49,'[DEMO] Demo signing request created: VM-2026-037','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-14 10:00:00','2026-11-15 10:00:00'),
(257,57,137,NULL,50,'[DEMO] Signing request pending: VM-2026-038','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-12 10:00:00',NULL),
(258,47,137,NULL,50,'[DEMO] Demo signing request created: VM-2026-038','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-12 10:00:00','2026-11-13 10:00:00'),
(259,58,138,NULL,51,'[DEMO] Signing request pending: VM-2026-039','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-10 10:00:00',NULL),
(260,48,138,NULL,51,'[DEMO] Demo signing request created: VM-2026-039','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-10 10:00:00','2026-11-11 10:00:00'),
(261,59,139,NULL,52,'[DEMO] Awaiting your confirmation (demo): VM-2026-040','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-08 10:00:00',NULL),
(262,60,140,NULL,53,'[DEMO] Awaiting your confirmation (demo): VM-2026-041','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-06 10:00:00',NULL),
(263,61,141,NULL,54,'[DEMO] Awaiting your confirmation (demo): VM-2026-042','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-04 10:00:00',NULL),
(264,62,142,NULL,55,'[DEMO] Awaiting your confirmation (demo): VM-2026-043','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-02 10:00:00',NULL),
(265,55,143,NULL,48,'[DEMO] Signing request rejected (demo): VM-2026-044','The designated signer rejected the demonstration signing request. No signature was produced.','Warning',1,'2026-10-31 10:00:00','2026-11-01 10:00:00'),
(266,45,143,NULL,48,'[DEMO] Signer rejected the demo request: VM-2026-044','The external signer rejected the simulated signing request.','Info',0,'2026-10-31 10:00:00',NULL),
(267,46,144,NULL,52,'[DEMO] Demo signing failed: VM-2026-045','The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.','Warning',0,'2026-10-29 10:00:00',NULL),
(268,41,144,NULL,52,'[DEMO] Signing failure recorded: VM-2026-045','A failed demonstration signing attempt is recorded for review.','Info',1,'2026-10-29 10:00:00','2026-10-30 10:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(48,160,53,43,'Pending','[DEMO-SEED C045 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-06-24 09:30:00',NULL),
(49,161,54,44,'Pending','[DEMO-SEED C046 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-06-11 09:30:00',NULL),
(50,162,55,43,'Pending','[DEMO-SEED C047 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-05-29 09:30:00',NULL),
(51,163,56,43,'Approved','[DEMO-SEED C048 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-17 10:00:00','2026-05-20 14:00:00'),
(52,164,57,44,'Approved','[DEMO-SEED C049 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-04 10:00:00','2026-05-07 14:00:00'),
(53,165,58,43,'Approved','[DEMO-SEED C050 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-21 10:00:00','2026-04-24 14:00:00'),
(54,166,59,44,'Approved','[DEMO-SEED C051 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-08 10:00:00','2026-04-11 14:00:00'),
(55,167,60,43,'Approved','[DEMO-SEED C052 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-26 10:00:00','2026-03-29 14:00:00'),
(56,168,61,44,'Approved','[DEMO-SEED C053 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-13 10:00:00','2026-03-16 14:00:00'),
(57,169,62,43,'Approved','[DEMO-SEED C054 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-28 10:00:00','2026-03-03 14:00:00'),
(58,170,63,44,'Approved','[DEMO-SEED C055 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-15 10:00:00','2026-02-18 14:00:00'),
(59,171,64,43,'Approved','[DEMO-SEED C056 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-02 10:00:00','2026-02-05 14:00:00'),
(60,172,65,43,'RevisionRequired','[DEMO-SEED C057 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-01-20 10:00:00','2026-01-22 16:00:00'),
(61,172,65,43,'Approved','[DEMO-SEED C057 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-16 09:00:00','2026-01-18 11:00:00'),
(62,173,66,44,'Rejected','[DEMO-SEED C058 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-01-07 10:00:00','2026-01-09 16:00:00'),
(63,173,66,44,'Approved','[DEMO-SEED C058 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-03 09:00:00','2026-01-05 11:00:00'),
(64,174,67,43,'RevisionRequired','[DEMO-SEED C059 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-25 10:00:00','2025-12-27 16:00:00'),
(65,175,68,44,'RevisionRequired','[DEMO-SEED C060 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-12 10:00:00','2025-12-14 16:00:00'),
(66,176,69,43,'Rejected','[DEMO-SEED C061 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2025-11-29 10:00:00','2025-12-01 16:00:00'),
(67,177,70,44,'RevisionRequired','[DEMO-SEED C062 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-11-16 10:00:00','2025-11-18 16:00:00'),
(68,122,71,43,'Approved','[DEMO-SEED C007 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-16 10:00:00','2026-10-19 14:30:00'),
(69,123,72,44,'Approved','[DEMO-SEED C008 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-11 10:00:00','2026-10-14 14:30:00'),
(70,124,73,43,'Approved','[DEMO-SEED C009 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-06 10:00:00','2026-10-09 14:30:00'),
(71,125,74,44,'Approved','[DEMO-SEED C010 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-01 10:00:00','2026-10-04 14:30:00'),
(72,126,75,43,'Approved','[DEMO-SEED C011 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-21 10:00:00','2026-09-24 14:30:00'),
(73,135,76,44,'Approved','[DEMO-SEED C020 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-28 10:00:00','2026-10-01 14:30:00'),
(74,136,77,43,'Approved','[DEMO-SEED C021 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-26 10:00:00','2026-09-29 14:30:00'),
(75,116,78,44,'Approved','[DEMO-SEED C001 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-26 10:00:00','2026-11-29 14:30:00'),
(76,117,79,43,'Approved','[DEMO-SEED C002 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-21 10:00:00','2026-11-24 14:30:00'),
(77,118,80,44,'Approved','[DEMO-SEED C003 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-16 10:00:00','2026-11-19 14:30:00'),
(78,119,81,43,'Approved','[DEMO-SEED C004 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-11 10:00:00','2026-11-14 14:30:00'),
(79,120,82,44,'Approved','[DEMO-SEED C005 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-06 10:00:00','2026-11-09 14:30:00'),
(80,121,83,43,'Approved','[DEMO-SEED C006 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-27 10:00:00','2026-10-30 14:30:00');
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
('DM-ADM-01',41,1,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng'),
('DM-CON-01',47,2,'Bùi Thanh Hà','Chuyên viên Quản trị Hợp đồng'),
('DM-CON-02',48,2,'Nguyễn Đức Thịnh','Điều phối viên Hợp đồng'),
('DM-FIN-01',51,8,'Cao Thị Ngọc','Kế toán Hợp đồng'),
('DM-IT-01',54,11,'Nguyễn Bảo Châu','Chuyên viên Hệ thống'),
('DM-LEG-01',43,1,'Phạm Thùy Dương','Chuyên viên Pháp chế Cấp cao'),
('DM-LEG-02',44,1,'Đỗ Minh Khôi','Chuyên viên Pháp chế'),
('DM-LOG-01',49,3,'Trương Mỹ Linh','Chuyên viên Điều phối Vận tải'),
('DM-LOG-02',50,3,'Hồ Văn Kiên','Chuyên viên Kho vận'),
('DM-MGR-01',42,2,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng'),
('DM-MKT-01',52,9,'Đặng Quỳnh Trang','Chuyên viên Marketing'),
('DM-PRC-01',45,2,'Lê Ngọc Hân','Chuyên viên Thu mua'),
('DM-PRC-02',46,2,'Võ Anh Tuấn','Chuyên viên Thu mua Nguyên liệu'),
('DM-QA-01',53,10,'Phan Văn Lộc','Chuyên viên Đảm bảo Chất lượng'),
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
) ENGINE=InnoDB AUTO_INCREMENT=665 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(372,116,45,NULL,'Draft','[DEMO-SEED C001 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(373,116,45,'Draft','PendingReview','[DEMO-SEED C001 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(374,116,45,'PendingReview','PendingApproval','[DEMO-SEED C001 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(375,116,41,'PendingApproval','Approved','[DEMO-SEED C001 SH-4] Demo status transition recorded by the seeder.','2026-12-04 13:52:00'),
(376,116,41,'Approved','Active','[DEMO-SEED C001 SH-5] Demo status transition recorded by the seeder.','2026-12-07 14:05:00'),
(377,117,46,NULL,'Draft','[DEMO-SEED C002 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(378,117,46,'Draft','PendingReview','[DEMO-SEED C002 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(379,117,46,'PendingReview','PendingApproval','[DEMO-SEED C002 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(380,117,41,'PendingApproval','Approved','[DEMO-SEED C002 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(381,117,41,'Approved','Active','[DEMO-SEED C002 SH-5] Demo status transition recorded by the seeder.','2026-12-02 14:05:00'),
(382,118,47,NULL,'Draft','[DEMO-SEED C003 SH-1] Demo status transition recorded by the seeder.','2026-11-15 10:13:00'),
(383,118,47,'Draft','PendingReview','[DEMO-SEED C003 SH-2] Demo status transition recorded by the seeder.','2026-11-18 11:26:00'),
(384,118,47,'PendingReview','PendingApproval','[DEMO-SEED C003 SH-3] Demo status transition recorded by the seeder.','2026-11-21 12:39:00'),
(385,118,41,'PendingApproval','Approved','[DEMO-SEED C003 SH-4] Demo status transition recorded by the seeder.','2026-11-24 13:52:00'),
(386,118,41,'Approved','Active','[DEMO-SEED C003 SH-5] Demo status transition recorded by the seeder.','2026-11-27 14:05:00'),
(387,119,48,NULL,'Draft','[DEMO-SEED C004 SH-1] Demo status transition recorded by the seeder.','2026-11-10 10:13:00'),
(388,119,48,'Draft','PendingReview','[DEMO-SEED C004 SH-2] Demo status transition recorded by the seeder.','2026-11-13 11:26:00'),
(389,119,48,'PendingReview','PendingApproval','[DEMO-SEED C004 SH-3] Demo status transition recorded by the seeder.','2026-11-16 12:39:00'),
(390,119,41,'PendingApproval','Approved','[DEMO-SEED C004 SH-4] Demo status transition recorded by the seeder.','2026-11-19 13:52:00'),
(391,119,41,'Approved','Active','[DEMO-SEED C004 SH-5] Demo status transition recorded by the seeder.','2026-11-22 14:05:00'),
(392,120,45,NULL,'Draft','[DEMO-SEED C005 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(393,120,45,'Draft','PendingReview','[DEMO-SEED C005 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(394,120,45,'PendingReview','PendingApproval','[DEMO-SEED C005 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(395,120,41,'PendingApproval','Approved','[DEMO-SEED C005 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(396,120,41,'Approved','Active','[DEMO-SEED C005 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(397,121,46,NULL,'Draft','[DEMO-SEED C006 SH-1] Demo status transition recorded by the seeder.','2026-10-26 10:13:00'),
(398,121,46,'Draft','PendingReview','[DEMO-SEED C006 SH-2] Demo status transition recorded by the seeder.','2026-10-29 11:26:00'),
(399,121,46,'PendingReview','PendingApproval','[DEMO-SEED C006 SH-3] Demo status transition recorded by the seeder.','2026-11-01 12:39:00'),
(400,121,41,'PendingApproval','Approved','[DEMO-SEED C006 SH-4] Demo status transition recorded by the seeder.','2026-11-04 13:52:00'),
(401,121,41,'Approved','Active','[DEMO-SEED C006 SH-5] Demo status transition recorded by the seeder.','2026-11-07 14:05:00'),
(402,122,49,NULL,'Draft','[DEMO-SEED C007 SH-1] Demo status transition recorded by the seeder.','2026-10-15 10:13:00'),
(403,122,49,'Draft','PendingReview','[DEMO-SEED C007 SH-2] Demo status transition recorded by the seeder.','2026-10-18 11:26:00'),
(404,122,49,'PendingReview','PendingApproval','[DEMO-SEED C007 SH-3] Demo status transition recorded by the seeder.','2026-10-21 12:39:00'),
(405,122,41,'PendingApproval','Approved','[DEMO-SEED C007 SH-4] Demo status transition recorded by the seeder.','2026-10-24 13:52:00'),
(406,123,50,NULL,'Draft','[DEMO-SEED C008 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(407,123,50,'Draft','PendingReview','[DEMO-SEED C008 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(408,123,50,'PendingReview','PendingApproval','[DEMO-SEED C008 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(409,123,41,'PendingApproval','Approved','[DEMO-SEED C008 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(410,124,45,NULL,'Draft','[DEMO-SEED C009 SH-1] Demo status transition recorded by the seeder.','2026-10-05 10:13:00'),
(411,124,45,'Draft','PendingReview','[DEMO-SEED C009 SH-2] Demo status transition recorded by the seeder.','2026-10-08 11:26:00'),
(412,124,45,'PendingReview','PendingApproval','[DEMO-SEED C009 SH-3] Demo status transition recorded by the seeder.','2026-10-11 12:39:00'),
(413,124,41,'PendingApproval','Approved','[DEMO-SEED C009 SH-4] Demo status transition recorded by the seeder.','2026-10-14 13:52:00'),
(414,125,46,NULL,'Draft','[DEMO-SEED C010 SH-1] Demo status transition recorded by the seeder.','2026-09-30 10:13:00'),
(415,125,46,'Draft','PendingReview','[DEMO-SEED C010 SH-2] Demo status transition recorded by the seeder.','2026-10-03 11:26:00'),
(416,125,46,'PendingReview','PendingApproval','[DEMO-SEED C010 SH-3] Demo status transition recorded by the seeder.','2026-10-06 12:39:00'),
(417,125,41,'PendingApproval','Approved','[DEMO-SEED C010 SH-4] Demo status transition recorded by the seeder.','2026-10-09 13:52:00'),
(418,126,47,NULL,'Draft','[DEMO-SEED C011 SH-1] Demo status transition recorded by the seeder.','2026-09-20 10:13:00'),
(419,126,47,'Draft','PendingReview','[DEMO-SEED C011 SH-2] Demo status transition recorded by the seeder.','2026-09-23 11:26:00'),
(420,126,47,'PendingReview','PendingApproval','[DEMO-SEED C011 SH-3] Demo status transition recorded by the seeder.','2026-09-26 12:39:00'),
(421,126,41,'PendingApproval','Approved','[DEMO-SEED C011 SH-4] Demo status transition recorded by the seeder.','2026-09-29 13:52:00'),
(422,127,46,NULL,'Draft','[DEMO-SEED C012 SH-1] Demo status transition recorded by the seeder.','2026-06-20 10:13:00'),
(423,127,46,'Draft','PendingReview','[DEMO-SEED C012 SH-2] Demo status transition recorded by the seeder.','2026-06-23 11:26:00'),
(424,127,46,'PendingReview','PendingApproval','[DEMO-SEED C012 SH-3] Demo status transition recorded by the seeder.','2026-06-26 12:39:00'),
(425,127,41,'PendingApproval','Approved','[DEMO-SEED C012 SH-4] Demo status transition recorded by the seeder.','2026-06-29 13:52:00'),
(426,127,41,'Approved','Active','[DEMO-SEED C012 SH-5] Demo status transition recorded by the seeder.','2026-07-02 14:05:00'),
(427,128,47,NULL,'Draft','[DEMO-SEED C013 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(428,128,47,'Draft','PendingReview','[DEMO-SEED C013 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(429,128,47,'PendingReview','PendingApproval','[DEMO-SEED C013 SH-3] Demo status transition recorded by the seeder.','2026-06-17 12:39:00'),
(430,128,41,'PendingApproval','Approved','[DEMO-SEED C013 SH-4] Demo status transition recorded by the seeder.','2026-06-20 13:52:00'),
(431,128,41,'Approved','Active','[DEMO-SEED C013 SH-5] Demo status transition recorded by the seeder.','2026-06-23 14:05:00'),
(432,129,48,NULL,'Draft','[DEMO-SEED C014 SH-1] Demo status transition recorded by the seeder.','2026-06-02 10:13:00'),
(433,129,48,'Draft','PendingReview','[DEMO-SEED C014 SH-2] Demo status transition recorded by the seeder.','2026-06-05 11:26:00'),
(434,129,48,'PendingReview','PendingApproval','[DEMO-SEED C014 SH-3] Demo status transition recorded by the seeder.','2026-06-08 12:39:00'),
(435,129,41,'PendingApproval','Approved','[DEMO-SEED C014 SH-4] Demo status transition recorded by the seeder.','2026-06-11 13:52:00'),
(436,129,41,'Approved','Active','[DEMO-SEED C014 SH-5] Demo status transition recorded by the seeder.','2026-06-14 14:05:00'),
(437,130,45,NULL,'Draft','[DEMO-SEED C015 SH-1] Demo status transition recorded by the seeder.','2026-05-24 10:13:00'),
(438,130,45,'Draft','PendingReview','[DEMO-SEED C015 SH-2] Demo status transition recorded by the seeder.','2026-05-27 11:26:00'),
(439,130,45,'PendingReview','PendingApproval','[DEMO-SEED C015 SH-3] Demo status transition recorded by the seeder.','2026-05-30 12:39:00'),
(440,130,41,'PendingApproval','Approved','[DEMO-SEED C015 SH-4] Demo status transition recorded by the seeder.','2026-06-02 13:52:00'),
(441,130,41,'Approved','Active','[DEMO-SEED C015 SH-5] Demo status transition recorded by the seeder.','2026-06-05 14:05:00'),
(442,131,46,NULL,'Draft','[DEMO-SEED C016 SH-1] Demo status transition recorded by the seeder.','2026-05-15 10:13:00'),
(443,131,46,'Draft','PendingReview','[DEMO-SEED C016 SH-2] Demo status transition recorded by the seeder.','2026-05-18 11:26:00'),
(444,131,46,'PendingReview','PendingApproval','[DEMO-SEED C016 SH-3] Demo status transition recorded by the seeder.','2026-05-21 12:39:00'),
(445,131,41,'PendingApproval','Approved','[DEMO-SEED C016 SH-4] Demo status transition recorded by the seeder.','2026-05-24 13:52:00'),
(446,131,41,'Approved','Active','[DEMO-SEED C016 SH-5] Demo status transition recorded by the seeder.','2026-05-27 14:05:00'),
(447,132,47,NULL,'Draft','[DEMO-SEED C017 SH-1] Demo status transition recorded by the seeder.','2026-05-06 10:13:00'),
(448,132,47,'Draft','PendingReview','[DEMO-SEED C017 SH-2] Demo status transition recorded by the seeder.','2026-05-09 11:26:00'),
(449,132,47,'PendingReview','PendingApproval','[DEMO-SEED C017 SH-3] Demo status transition recorded by the seeder.','2026-05-12 12:39:00'),
(450,132,41,'PendingApproval','Approved','[DEMO-SEED C017 SH-4] Demo status transition recorded by the seeder.','2026-05-15 13:52:00'),
(451,132,41,'Approved','Active','[DEMO-SEED C017 SH-5] Demo status transition recorded by the seeder.','2026-05-18 14:05:00'),
(452,133,50,NULL,'Draft','[DEMO-SEED C018 SH-1] Demo status transition recorded by the seeder.','2026-04-27 10:13:00'),
(453,133,50,'Draft','PendingReview','[DEMO-SEED C018 SH-2] Demo status transition recorded by the seeder.','2026-04-30 11:26:00'),
(454,133,50,'PendingReview','PendingApproval','[DEMO-SEED C018 SH-3] Demo status transition recorded by the seeder.','2026-05-03 12:39:00'),
(455,133,41,'PendingApproval','Approved','[DEMO-SEED C018 SH-4] Demo status transition recorded by the seeder.','2026-05-06 13:52:00'),
(456,133,41,'Approved','Active','[DEMO-SEED C018 SH-5] Demo status transition recorded by the seeder.','2026-05-09 14:05:00'),
(457,134,49,NULL,'Draft','[DEMO-SEED C019 SH-1] Demo status transition recorded by the seeder.','2026-04-18 10:13:00'),
(458,134,49,'Draft','PendingReview','[DEMO-SEED C019 SH-2] Demo status transition recorded by the seeder.','2026-04-21 11:26:00'),
(459,134,49,'PendingReview','PendingApproval','[DEMO-SEED C019 SH-3] Demo status transition recorded by the seeder.','2026-04-24 12:39:00'),
(460,134,41,'PendingApproval','Approved','[DEMO-SEED C019 SH-4] Demo status transition recorded by the seeder.','2026-04-27 13:52:00'),
(461,134,41,'Approved','Active','[DEMO-SEED C019 SH-5] Demo status transition recorded by the seeder.','2026-04-30 14:05:00'),
(462,135,45,NULL,'Draft','[DEMO-SEED C020 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(463,135,45,'Draft','PendingReview','[DEMO-SEED C020 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(464,135,45,'PendingReview','PendingApproval','[DEMO-SEED C020 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(465,135,41,'PendingApproval','Approved','[DEMO-SEED C020 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(466,136,46,NULL,'Draft','[DEMO-SEED C021 SH-1] Demo status transition recorded by the seeder.','2026-09-25 10:13:00'),
(467,136,46,'Draft','PendingReview','[DEMO-SEED C021 SH-2] Demo status transition recorded by the seeder.','2026-09-28 11:26:00'),
(468,136,46,'PendingReview','PendingApproval','[DEMO-SEED C021 SH-3] Demo status transition recorded by the seeder.','2026-10-01 12:39:00'),
(469,136,41,'PendingApproval','Approved','[DEMO-SEED C021 SH-4] Demo status transition recorded by the seeder.','2026-10-04 13:52:00'),
(470,137,47,NULL,'Draft','[DEMO-SEED C022 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(471,137,47,'Draft','PendingReview','[DEMO-SEED C022 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(472,137,47,'PendingReview','PendingApproval','[DEMO-SEED C022 SH-3] Demo status transition recorded by the seeder.','2026-09-29 12:39:00'),
(473,137,41,'PendingApproval','Approved','[DEMO-SEED C022 SH-4] Demo status transition recorded by the seeder.','2026-10-02 13:52:00'),
(474,138,48,NULL,'Draft','[DEMO-SEED C023 SH-1] Demo status transition recorded by the seeder.','2026-09-21 10:13:00'),
(475,138,48,'Draft','PendingReview','[DEMO-SEED C023 SH-2] Demo status transition recorded by the seeder.','2026-09-24 11:26:00'),
(476,138,48,'PendingReview','PendingApproval','[DEMO-SEED C023 SH-3] Demo status transition recorded by the seeder.','2026-09-27 12:39:00'),
(477,138,41,'PendingApproval','Approved','[DEMO-SEED C023 SH-4] Demo status transition recorded by the seeder.','2026-09-30 13:52:00'),
(478,139,45,NULL,'Draft','[DEMO-SEED C024 SH-1] Demo status transition recorded by the seeder.','2026-09-19 10:13:00'),
(479,139,45,'Draft','PendingReview','[DEMO-SEED C024 SH-2] Demo status transition recorded by the seeder.','2026-09-22 11:26:00'),
(480,139,45,'PendingReview','PendingApproval','[DEMO-SEED C024 SH-3] Demo status transition recorded by the seeder.','2026-09-25 12:39:00'),
(481,139,41,'PendingApproval','Approved','[DEMO-SEED C024 SH-4] Demo status transition recorded by the seeder.','2026-09-28 13:52:00'),
(482,139,41,'Approved','Active','[DEMO-SEED C024 SH-5] Demo status transition recorded by the seeder.','2026-10-01 14:05:00'),
(483,140,46,NULL,'Draft','[DEMO-SEED C025 SH-1] Demo status transition recorded by the seeder.','2026-09-17 10:13:00'),
(484,140,46,'Draft','PendingReview','[DEMO-SEED C025 SH-2] Demo status transition recorded by the seeder.','2026-09-20 11:26:00'),
(485,140,46,'PendingReview','PendingApproval','[DEMO-SEED C025 SH-3] Demo status transition recorded by the seeder.','2026-09-23 12:39:00'),
(486,140,41,'PendingApproval','Approved','[DEMO-SEED C025 SH-4] Demo status transition recorded by the seeder.','2026-09-26 13:52:00'),
(487,140,41,'Approved','Active','[DEMO-SEED C025 SH-5] Demo status transition recorded by the seeder.','2026-09-29 14:05:00'),
(488,141,49,NULL,'Draft','[DEMO-SEED C026 SH-1] Demo status transition recorded by the seeder.','2026-09-15 10:13:00'),
(489,141,49,'Draft','PendingReview','[DEMO-SEED C026 SH-2] Demo status transition recorded by the seeder.','2026-09-18 11:26:00'),
(490,141,49,'PendingReview','PendingApproval','[DEMO-SEED C026 SH-3] Demo status transition recorded by the seeder.','2026-09-21 12:39:00'),
(491,141,41,'PendingApproval','Approved','[DEMO-SEED C026 SH-4] Demo status transition recorded by the seeder.','2026-09-24 13:52:00'),
(492,141,41,'Approved','Active','[DEMO-SEED C026 SH-5] Demo status transition recorded by the seeder.','2026-09-27 14:05:00'),
(493,142,50,NULL,'Draft','[DEMO-SEED C027 SH-1] Demo status transition recorded by the seeder.','2026-09-13 10:13:00'),
(494,142,50,'Draft','PendingReview','[DEMO-SEED C027 SH-2] Demo status transition recorded by the seeder.','2026-09-16 11:26:00'),
(495,142,50,'PendingReview','PendingApproval','[DEMO-SEED C027 SH-3] Demo status transition recorded by the seeder.','2026-09-19 12:39:00'),
(496,142,41,'PendingApproval','Approved','[DEMO-SEED C027 SH-4] Demo status transition recorded by the seeder.','2026-09-22 13:52:00'),
(497,142,41,'Approved','Active','[DEMO-SEED C027 SH-5] Demo status transition recorded by the seeder.','2026-09-25 14:05:00'),
(498,143,45,NULL,'Draft','[DEMO-SEED C028 SH-1] Demo status transition recorded by the seeder.','2026-09-11 10:13:00'),
(499,143,45,'Draft','PendingReview','[DEMO-SEED C028 SH-2] Demo status transition recorded by the seeder.','2026-09-14 11:26:00'),
(500,143,45,'PendingReview','PendingApproval','[DEMO-SEED C028 SH-3] Demo status transition recorded by the seeder.','2026-09-17 12:39:00'),
(501,143,41,'PendingApproval','Approved','[DEMO-SEED C028 SH-4] Demo status transition recorded by the seeder.','2026-09-20 13:52:00'),
(502,144,46,NULL,'Draft','[DEMO-SEED C029 SH-1] Demo status transition recorded by the seeder.','2026-09-09 10:13:00'),
(503,144,46,'Draft','PendingReview','[DEMO-SEED C029 SH-2] Demo status transition recorded by the seeder.','2026-09-12 11:26:00'),
(504,144,46,'PendingReview','PendingApproval','[DEMO-SEED C029 SH-3] Demo status transition recorded by the seeder.','2026-09-15 12:39:00'),
(505,144,41,'PendingApproval','Approved','[DEMO-SEED C029 SH-4] Demo status transition recorded by the seeder.','2026-09-18 13:52:00'),
(506,144,41,'Approved','Active','[DEMO-SEED C029 SH-5] Demo status transition recorded by the seeder.','2026-09-21 14:05:00'),
(507,145,49,NULL,'Draft','[DEMO-SEED C030 SH-1] Demo status transition recorded by the seeder.','2025-11-11 10:13:00'),
(508,146,48,NULL,'Draft','[DEMO-SEED C031 SH-1] Demo status transition recorded by the seeder.','2025-10-29 10:13:00'),
(509,147,52,NULL,'Draft','[DEMO-SEED C032 SH-1] Demo status transition recorded by the seeder.','2025-10-16 10:13:00'),
(510,148,53,NULL,'Draft','[DEMO-SEED C033 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(511,149,47,NULL,'Draft','[DEMO-SEED C034 SH-1] Demo status transition recorded by the seeder.','2026-11-14 10:13:00'),
(512,150,50,NULL,'Draft','[DEMO-SEED C035 SH-1] Demo status transition recorded by the seeder.','2026-11-01 10:13:00'),
(513,151,45,NULL,'Draft','[DEMO-SEED C036 SH-1] Demo status transition recorded by the seeder.','2026-10-19 10:13:00'),
(514,152,52,NULL,'Draft','[DEMO-SEED C037 SH-1] Demo status transition recorded by the seeder.','2026-10-06 10:13:00'),
(515,153,53,NULL,'Draft','[DEMO-SEED C038 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(516,154,48,NULL,'Draft','[DEMO-SEED C039 SH-1] Demo status transition recorded by the seeder.','2026-09-10 10:13:00'),
(517,155,49,NULL,'Draft','[DEMO-SEED C040 SH-1] Demo status transition recorded by the seeder.','2026-08-28 10:13:00'),
(518,156,46,NULL,'Draft','[DEMO-SEED C041 SH-1] Demo status transition recorded by the seeder.','2026-08-15 10:13:00'),
(519,157,52,NULL,'Draft','[DEMO-SEED C042 SH-1] Demo status transition recorded by the seeder.','2026-08-02 10:13:00'),
(520,158,51,NULL,'Draft','[DEMO-SEED C043 SH-1] Demo status transition recorded by the seeder.','2026-07-20 10:13:00'),
(521,159,45,NULL,'Draft','[DEMO-SEED C044 SH-1] Demo status transition recorded by the seeder.','2026-07-07 10:13:00'),
(522,160,50,NULL,'Draft','[DEMO-SEED C045 SH-1] Demo status transition recorded by the seeder.','2026-06-24 10:13:00'),
(523,160,50,'Draft','PendingReview','[DEMO-SEED C045 SH-2] Demo status transition recorded by the seeder.','2026-06-27 11:26:00'),
(524,161,54,NULL,'Draft','[DEMO-SEED C046 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(525,161,54,'Draft','PendingReview','[DEMO-SEED C046 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(526,162,50,NULL,'Draft','[DEMO-SEED C047 SH-1] Demo status transition recorded by the seeder.','2026-05-29 10:13:00'),
(527,162,50,'Draft','PendingReview','[DEMO-SEED C047 SH-2] Demo status transition recorded by the seeder.','2026-06-01 11:26:00'),
(528,163,51,NULL,'Draft','[DEMO-SEED C048 SH-1] Demo status transition recorded by the seeder.','2026-05-16 10:13:00'),
(529,163,51,'Draft','PendingReview','[DEMO-SEED C048 SH-2] Demo status transition recorded by the seeder.','2026-05-19 11:26:00'),
(530,163,51,'PendingReview','PendingApproval','[DEMO-SEED C048 SH-3] Demo status transition recorded by the seeder.','2026-05-22 12:39:00'),
(531,164,46,NULL,'Draft','[DEMO-SEED C049 SH-1] Demo status transition recorded by the seeder.','2026-05-03 10:13:00'),
(532,164,46,'Draft','PendingReview','[DEMO-SEED C049 SH-2] Demo status transition recorded by the seeder.','2026-05-06 11:26:00'),
(533,164,46,'PendingReview','PendingApproval','[DEMO-SEED C049 SH-3] Demo status transition recorded by the seeder.','2026-05-09 12:39:00'),
(534,165,47,NULL,'Draft','[DEMO-SEED C050 SH-1] Demo status transition recorded by the seeder.','2026-04-20 10:13:00'),
(535,165,47,'Draft','PendingReview','[DEMO-SEED C050 SH-2] Demo status transition recorded by the seeder.','2026-04-23 11:26:00'),
(536,165,47,'PendingReview','PendingApproval','[DEMO-SEED C050 SH-3] Demo status transition recorded by the seeder.','2026-04-26 12:39:00'),
(537,166,54,NULL,'Draft','[DEMO-SEED C051 SH-1] Demo status transition recorded by the seeder.','2026-04-07 10:13:00'),
(538,166,54,'Draft','PendingReview','[DEMO-SEED C051 SH-2] Demo status transition recorded by the seeder.','2026-04-10 11:26:00'),
(539,166,54,'PendingReview','PendingApproval','[DEMO-SEED C051 SH-3] Demo status transition recorded by the seeder.','2026-04-13 12:39:00'),
(540,167,49,NULL,'Draft','[DEMO-SEED C052 SH-1] Demo status transition recorded by the seeder.','2026-03-25 10:13:00'),
(541,167,49,'Draft','PendingReview','[DEMO-SEED C052 SH-2] Demo status transition recorded by the seeder.','2026-03-28 11:26:00'),
(542,167,49,'PendingReview','PendingApproval','[DEMO-SEED C052 SH-3] Demo status transition recorded by the seeder.','2026-03-31 12:39:00'),
(543,168,50,NULL,'Draft','[DEMO-SEED C053 SH-1] Demo status transition recorded by the seeder.','2026-03-12 10:13:00'),
(544,168,50,'Draft','PendingReview','[DEMO-SEED C053 SH-2] Demo status transition recorded by the seeder.','2026-03-15 11:26:00'),
(545,168,50,'PendingReview','PendingApproval','[DEMO-SEED C053 SH-3] Demo status transition recorded by the seeder.','2026-03-18 12:39:00'),
(546,169,47,NULL,'Draft','[DEMO-SEED C054 SH-1] Demo status transition recorded by the seeder.','2026-02-27 10:13:00'),
(547,169,47,'Draft','PendingReview','[DEMO-SEED C054 SH-2] Demo status transition recorded by the seeder.','2026-03-02 11:26:00'),
(548,169,47,'PendingReview','PendingApproval','[DEMO-SEED C054 SH-3] Demo status transition recorded by the seeder.','2026-03-05 12:39:00'),
(549,170,48,NULL,'Draft','[DEMO-SEED C055 SH-1] Demo status transition recorded by the seeder.','2026-02-14 10:13:00'),
(550,170,48,'Draft','PendingReview','[DEMO-SEED C055 SH-2] Demo status transition recorded by the seeder.','2026-02-17 11:26:00'),
(551,170,48,'PendingReview','PendingApproval','[DEMO-SEED C055 SH-3] Demo status transition recorded by the seeder.','2026-02-20 12:39:00'),
(552,171,54,NULL,'Draft','[DEMO-SEED C056 SH-1] Demo status transition recorded by the seeder.','2026-02-01 10:13:00'),
(553,171,54,'Draft','PendingReview','[DEMO-SEED C056 SH-2] Demo status transition recorded by the seeder.','2026-02-04 11:26:00'),
(554,171,54,'PendingReview','PendingApproval','[DEMO-SEED C056 SH-3] Demo status transition recorded by the seeder.','2026-02-07 12:39:00'),
(555,172,50,NULL,'Draft','[DEMO-SEED C057 SH-1] Demo status transition recorded by the seeder.','2026-01-19 10:13:00'),
(556,172,50,'Draft','PendingReview','[DEMO-SEED C057 SH-2] Demo status transition recorded by the seeder.','2026-01-22 11:26:00'),
(557,172,50,'PendingReview','PendingApproval','[DEMO-SEED C057 SH-3] Demo status transition recorded by the seeder.','2026-01-25 12:39:00'),
(558,172,50,'PendingApproval','RevisionRequested','[DEMO-SEED C057 SH-4] Demo status transition recorded by the seeder.','2026-01-28 13:52:00'),
(559,173,49,NULL,'Draft','[DEMO-SEED C058 SH-1] Demo status transition recorded by the seeder.','2026-01-06 10:13:00'),
(560,173,49,'Draft','PendingReview','[DEMO-SEED C058 SH-2] Demo status transition recorded by the seeder.','2026-01-09 11:26:00'),
(561,173,49,'PendingReview','PendingApproval','[DEMO-SEED C058 SH-3] Demo status transition recorded by the seeder.','2026-01-12 12:39:00'),
(562,173,49,'PendingApproval','RevisionRequested','[DEMO-SEED C058 SH-4] Demo status transition recorded by the seeder.','2026-01-15 13:52:00'),
(563,174,48,NULL,'Draft','[DEMO-SEED C059 SH-1] Demo status transition recorded by the seeder.','2025-12-24 10:13:00'),
(564,174,48,'Draft','PendingReview','[DEMO-SEED C059 SH-2] Demo status transition recorded by the seeder.','2025-12-27 11:26:00'),
(565,174,48,'PendingReview','PendingApproval','[DEMO-SEED C059 SH-3] Demo status transition recorded by the seeder.','2025-12-30 12:39:00'),
(566,174,48,'PendingApproval','RevisionRequested','[DEMO-SEED C059 SH-4] Demo status transition recorded by the seeder.','2026-01-02 13:52:00'),
(567,175,45,NULL,'Draft','[DEMO-SEED C060 SH-1] Demo status transition recorded by the seeder.','2025-12-11 10:13:00'),
(568,175,45,'Draft','PendingReview','[DEMO-SEED C060 SH-2] Demo status transition recorded by the seeder.','2025-12-14 11:26:00'),
(569,175,45,'PendingReview','PendingApproval','[DEMO-SEED C060 SH-3] Demo status transition recorded by the seeder.','2025-12-17 12:39:00'),
(570,175,45,'PendingApproval','RevisionRequested','[DEMO-SEED C060 SH-4] Demo status transition recorded by the seeder.','2025-12-20 13:52:00'),
(571,176,54,NULL,'Draft','[DEMO-SEED C061 SH-1] Demo status transition recorded by the seeder.','2025-11-28 10:13:00'),
(572,176,54,'Draft','PendingReview','[DEMO-SEED C061 SH-2] Demo status transition recorded by the seeder.','2025-12-01 11:26:00'),
(573,176,54,'PendingReview','PendingApproval','[DEMO-SEED C061 SH-3] Demo status transition recorded by the seeder.','2025-12-04 12:39:00'),
(574,176,54,'PendingApproval','RevisionRequested','[DEMO-SEED C061 SH-4] Demo status transition recorded by the seeder.','2025-12-07 13:52:00'),
(575,177,53,NULL,'Draft','[DEMO-SEED C062 SH-1] Demo status transition recorded by the seeder.','2025-11-15 10:13:00'),
(576,177,53,'Draft','PendingReview','[DEMO-SEED C062 SH-2] Demo status transition recorded by the seeder.','2025-11-18 11:26:00'),
(577,177,53,'PendingReview','PendingApproval','[DEMO-SEED C062 SH-3] Demo status transition recorded by the seeder.','2025-11-21 12:39:00'),
(578,177,53,'PendingApproval','RevisionRequested','[DEMO-SEED C062 SH-4] Demo status transition recorded by the seeder.','2025-11-24 13:52:00'),
(579,178,50,NULL,'Draft','[DEMO-SEED C063 SH-1] Demo status transition recorded by the seeder.','2025-11-02 10:13:00'),
(580,178,50,'Draft','PendingReview','[DEMO-SEED C063 SH-2] Demo status transition recorded by the seeder.','2025-11-05 11:26:00'),
(581,178,50,'PendingReview','PendingApproval','[DEMO-SEED C063 SH-3] Demo status transition recorded by the seeder.','2025-11-08 12:39:00'),
(582,178,41,'PendingApproval','Approved','[DEMO-SEED C063 SH-4] Demo status transition recorded by the seeder.','2025-11-11 13:52:00'),
(583,179,49,NULL,'Draft','[DEMO-SEED C064 SH-1] Demo status transition recorded by the seeder.','2025-10-20 10:13:00'),
(584,179,49,'Draft','PendingReview','[DEMO-SEED C064 SH-2] Demo status transition recorded by the seeder.','2025-10-23 11:26:00'),
(585,179,49,'PendingReview','PendingApproval','[DEMO-SEED C064 SH-3] Demo status transition recorded by the seeder.','2025-10-26 12:39:00'),
(586,179,41,'PendingApproval','Approved','[DEMO-SEED C064 SH-4] Demo status transition recorded by the seeder.','2025-10-29 13:52:00'),
(587,180,46,NULL,'Draft','[DEMO-SEED C065 SH-1] Demo status transition recorded by the seeder.','2026-12-01 10:13:00'),
(588,180,46,'Draft','PendingReview','[DEMO-SEED C065 SH-2] Demo status transition recorded by the seeder.','2026-12-04 11:26:00'),
(589,180,46,'PendingReview','PendingApproval','[DEMO-SEED C065 SH-3] Demo status transition recorded by the seeder.','2026-12-07 12:39:00'),
(590,180,41,'PendingApproval','Approved','[DEMO-SEED C065 SH-4] Demo status transition recorded by the seeder.','2026-12-10 13:52:00'),
(591,181,52,NULL,'Draft','[DEMO-SEED C066 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(592,181,52,'Draft','PendingReview','[DEMO-SEED C066 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(593,181,52,'PendingReview','PendingApproval','[DEMO-SEED C066 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(594,181,41,'PendingApproval','Approved','[DEMO-SEED C066 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(595,182,53,NULL,'Draft','[DEMO-SEED C067 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(596,182,53,'Draft','PendingReview','[DEMO-SEED C067 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(597,182,53,'PendingReview','PendingApproval','[DEMO-SEED C067 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(598,182,41,'PendingApproval','Approved','[DEMO-SEED C067 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(599,182,41,'Approved','Active','[DEMO-SEED C067 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(600,183,45,NULL,'Draft','[DEMO-SEED C068 SH-1] Demo status transition recorded by the seeder.','2026-10-23 10:13:00'),
(601,183,45,'Draft','PendingReview','[DEMO-SEED C068 SH-2] Demo status transition recorded by the seeder.','2026-10-26 11:26:00'),
(602,183,45,'PendingReview','PendingApproval','[DEMO-SEED C068 SH-3] Demo status transition recorded by the seeder.','2026-10-29 12:39:00'),
(603,183,41,'PendingApproval','Approved','[DEMO-SEED C068 SH-4] Demo status transition recorded by the seeder.','2026-11-01 13:52:00'),
(604,183,41,'Approved','Active','[DEMO-SEED C068 SH-5] Demo status transition recorded by the seeder.','2026-11-04 14:05:00'),
(605,184,50,NULL,'Draft','[DEMO-SEED C069 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(606,184,50,'Draft','PendingReview','[DEMO-SEED C069 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(607,184,50,'PendingReview','PendingApproval','[DEMO-SEED C069 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(608,184,41,'PendingApproval','Approved','[DEMO-SEED C069 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(609,184,41,'Approved','Active','[DEMO-SEED C069 SH-5] Demo status transition recorded by the seeder.','2026-10-22 14:05:00'),
(610,185,47,NULL,'Draft','[DEMO-SEED C070 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(611,185,47,'Draft','PendingReview','[DEMO-SEED C070 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(612,185,47,'PendingReview','PendingApproval','[DEMO-SEED C070 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(613,185,41,'PendingApproval','Approved','[DEMO-SEED C070 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(614,185,41,'Approved','Active','[DEMO-SEED C070 SH-5] Demo status transition recorded by the seeder.','2026-10-09 14:05:00'),
(615,186,52,NULL,'Draft','[DEMO-SEED C071 SH-1] Demo status transition recorded by the seeder.','2026-09-14 10:13:00'),
(616,186,52,'Draft','PendingReview','[DEMO-SEED C071 SH-2] Demo status transition recorded by the seeder.','2026-09-17 11:26:00'),
(617,186,52,'PendingReview','PendingApproval','[DEMO-SEED C071 SH-3] Demo status transition recorded by the seeder.','2026-09-20 12:39:00'),
(618,186,41,'PendingApproval','Approved','[DEMO-SEED C071 SH-4] Demo status transition recorded by the seeder.','2026-09-23 13:52:00'),
(619,186,41,'Approved','Active','[DEMO-SEED C071 SH-5] Demo status transition recorded by the seeder.','2026-09-26 14:05:00'),
(620,187,53,NULL,'Draft','[DEMO-SEED C072 SH-1] Demo status transition recorded by the seeder.','2026-09-01 10:13:00'),
(621,187,53,'Draft','PendingReview','[DEMO-SEED C072 SH-2] Demo status transition recorded by the seeder.','2026-09-04 11:26:00'),
(622,187,53,'PendingReview','PendingApproval','[DEMO-SEED C072 SH-3] Demo status transition recorded by the seeder.','2026-09-07 12:39:00'),
(623,187,41,'PendingApproval','Approved','[DEMO-SEED C072 SH-4] Demo status transition recorded by the seeder.','2026-09-10 13:52:00'),
(624,187,41,'Approved','Active','[DEMO-SEED C072 SH-5] Demo status transition recorded by the seeder.','2026-09-13 14:05:00'),
(625,188,46,NULL,'Draft','[DEMO-SEED C073 SH-1] Demo status transition recorded by the seeder.','2026-08-19 10:13:00'),
(626,188,46,'Draft','PendingReview','[DEMO-SEED C073 SH-2] Demo status transition recorded by the seeder.','2026-08-22 11:26:00'),
(627,188,46,'PendingReview','PendingApproval','[DEMO-SEED C073 SH-3] Demo status transition recorded by the seeder.','2026-08-25 12:39:00'),
(628,188,41,'PendingApproval','Approved','[DEMO-SEED C073 SH-4] Demo status transition recorded by the seeder.','2026-08-28 13:52:00'),
(629,188,41,'Approved','Active','[DEMO-SEED C073 SH-5] Demo status transition recorded by the seeder.','2026-08-31 14:05:00'),
(630,189,49,NULL,'Draft','[DEMO-SEED C074 SH-1] Demo status transition recorded by the seeder.','2026-08-06 10:13:00'),
(631,189,49,'Draft','PendingReview','[DEMO-SEED C074 SH-2] Demo status transition recorded by the seeder.','2026-08-09 11:26:00'),
(632,189,49,'PendingReview','PendingApproval','[DEMO-SEED C074 SH-3] Demo status transition recorded by the seeder.','2026-08-12 12:39:00'),
(633,189,41,'PendingApproval','Approved','[DEMO-SEED C074 SH-4] Demo status transition recorded by the seeder.','2026-08-15 13:52:00'),
(634,189,41,'Approved','Active','[DEMO-SEED C074 SH-5] Demo status transition recorded by the seeder.','2026-08-18 14:05:00'),
(635,190,48,NULL,'Draft','[DEMO-SEED C075 SH-1] Demo status transition recorded by the seeder.','2026-07-24 10:13:00'),
(636,190,48,'Draft','PendingReview','[DEMO-SEED C075 SH-2] Demo status transition recorded by the seeder.','2026-07-27 11:26:00'),
(637,190,48,'PendingReview','PendingApproval','[DEMO-SEED C075 SH-3] Demo status transition recorded by the seeder.','2026-07-30 12:39:00'),
(638,190,41,'PendingApproval','Approved','[DEMO-SEED C075 SH-4] Demo status transition recorded by the seeder.','2026-08-02 13:52:00'),
(639,190,41,'Approved','Active','[DEMO-SEED C075 SH-5] Demo status transition recorded by the seeder.','2026-08-05 14:05:00'),
(640,191,52,NULL,'Draft','[DEMO-SEED C076 SH-1] Demo status transition recorded by the seeder.','2026-07-11 10:13:00'),
(641,191,52,'Draft','PendingReview','[DEMO-SEED C076 SH-2] Demo status transition recorded by the seeder.','2026-07-14 11:26:00'),
(642,191,52,'PendingReview','PendingApproval','[DEMO-SEED C076 SH-3] Demo status transition recorded by the seeder.','2026-07-17 12:39:00'),
(643,191,41,'PendingApproval','Approved','[DEMO-SEED C076 SH-4] Demo status transition recorded by the seeder.','2026-07-20 13:52:00'),
(644,191,41,'Approved','Active','[DEMO-SEED C076 SH-5] Demo status transition recorded by the seeder.','2026-07-23 14:05:00'),
(645,192,51,NULL,'Draft','[DEMO-SEED C077 SH-1] Demo status transition recorded by the seeder.','2025-04-28 10:13:00'),
(646,192,51,'Draft','PendingReview','[DEMO-SEED C077 SH-2] Demo status transition recorded by the seeder.','2025-05-01 11:26:00'),
(647,192,51,'PendingReview','PendingApproval','[DEMO-SEED C077 SH-3] Demo status transition recorded by the seeder.','2025-05-04 12:39:00'),
(648,192,41,'PendingApproval','Approved','[DEMO-SEED C077 SH-4] Demo status transition recorded by the seeder.','2025-05-07 13:52:00'),
(649,192,41,'Approved','Active','[DEMO-SEED C077 SH-5] Demo status transition recorded by the seeder.','2025-05-10 14:05:00'),
(650,192,41,'Active','Closed','[DEMO-SEED C077 SH-6] Demo status transition recorded by the seeder.','2025-05-13 15:18:00'),
(651,193,47,NULL,'Draft','[DEMO-SEED C078 SH-1] Demo status transition recorded by the seeder.','2025-04-27 10:13:00'),
(652,193,47,'Draft','PendingReview','[DEMO-SEED C078 SH-2] Demo status transition recorded by the seeder.','2025-04-30 11:26:00'),
(653,193,47,'PendingReview','PendingApproval','[DEMO-SEED C078 SH-3] Demo status transition recorded by the seeder.','2025-05-03 12:39:00'),
(654,193,41,'PendingApproval','Approved','[DEMO-SEED C078 SH-4] Demo status transition recorded by the seeder.','2025-05-06 13:52:00'),
(655,193,41,'Approved','Active','[DEMO-SEED C078 SH-5] Demo status transition recorded by the seeder.','2025-05-09 14:05:00'),
(656,193,41,'Active','Closed','[DEMO-SEED C078 SH-6] Demo status transition recorded by the seeder.','2025-05-12 15:18:00'),
(657,127,41,'Active','Signed','[DEMO-SEED C012 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-11-03 14:30:00'),
(658,128,41,'Active','Signed','[DEMO-SEED C013 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-10-07 14:30:00'),
(659,129,41,'Active','Signed','[DEMO-SEED C014 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-09-10 14:30:00'),
(660,130,41,'Active','Signed','[DEMO-SEED C015 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-08-14 14:30:00'),
(661,131,41,'Active','Signed','[DEMO-SEED C016 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-27 14:30:00'),
(662,132,41,'Active','Signed','[DEMO-SEED C017 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-09 14:30:00'),
(663,133,41,'Active','Signed','[DEMO-SEED C018 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-30 14:30:00'),
(664,134,41,'Active','Signed','[DEMO-SEED C019 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-21 14:30:00');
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

-- Dump completed on 2026-12-11 21:27:37

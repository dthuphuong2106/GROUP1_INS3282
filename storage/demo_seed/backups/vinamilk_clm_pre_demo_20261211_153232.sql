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
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(85,1,'dm.adm01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:25','2026-04-10 09:00:00'),
(86,1,'dm.mgr01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:26','2026-03-23 09:00:00'),
(87,2,'dm.leg01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:27','2026-04-01 09:00:00'),
(88,2,'dm.leg02@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-16 09:00:00'),
(89,2,'dm.prc01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:28','2026-03-08 09:00:00'),
(90,2,'dm.prc02@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-28 09:00:00'),
(91,2,'dm.con01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-25 09:00:00'),
(92,2,'dm.con02@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-21 09:00:00'),
(93,2,'dm.log01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:29','2026-03-02 09:00:00'),
(94,2,'dm.log02@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-24 09:00:00'),
(95,2,'dm.fin01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(96,2,'dm.mkt01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-25 09:00:00'),
(97,2,'dm.qa01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-04-22 09:00:00'),
(98,2,'dm.it01@demo.vinamilk.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-04-10 09:00:00'),
(99,3,'partner01@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-11 21:30:30','2026-02-14 09:00:00'),
(100,3,'partner02@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-19 09:00:00'),
(101,3,'partner03@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-02-24 09:00:00'),
(102,3,'partner04@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-01 09:00:00'),
(103,3,'partner05@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-06 09:00:00'),
(104,3,'partner06@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-11 09:00:00'),
(105,3,'partner07@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-16 09:00:00'),
(106,3,'partner08@demo.partner.example','$2y$12$99mnFs2U1k2kT/DUAIKBle3XgskZLoKhM9dMbhLBowxGgnVg6EGfS','Active','en','2026-12-10 08:45:00','2026-03-21 09:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=389 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(295,316,139,86,1,NULL,'Pending','[DEMO-SEED C045 AP-1] Awaiting manager approval (opened together with the legal review).','2026-06-24 09:30:00',NULL,NULL,NULL),
(296,317,140,86,1,NULL,'Pending','[DEMO-SEED C046 AP-1] Awaiting manager approval (opened together with the legal review).','2026-06-11 09:30:00',NULL,NULL,NULL),
(297,318,141,86,1,NULL,'Pending','[DEMO-SEED C047 AP-1] Awaiting manager approval (opened together with the legal review).','2026-05-29 09:30:00',NULL,NULL,NULL),
(298,319,142,86,1,NULL,'Approved','[DEMO-SEED C048 AP-1] Budget owner approved the demonstration request.','2026-05-21 09:00:00','2026-05-22 10:00:00',NULL,NULL),
(299,319,142,85,2,NULL,'Approved','[DEMO-SEED C048 AP-2] Department director approved the demonstration request.','2026-05-23 09:00:00','2026-05-24 10:00:00',NULL,NULL),
(300,319,142,85,3,NULL,'Pending','[DEMO-SEED C048 AP-3] Awaiting final manager approval.','2026-05-25 09:00:00',NULL,NULL,NULL),
(301,320,143,86,1,NULL,'Approved','[DEMO-SEED C049 AP-1] Budget owner approved the demonstration request.','2026-05-08 09:00:00','2026-05-09 10:00:00',NULL,NULL),
(302,320,143,85,2,NULL,'Approved','[DEMO-SEED C049 AP-2] Department director approved the demonstration request.','2026-05-10 09:00:00','2026-05-11 10:00:00',NULL,NULL),
(303,320,143,85,3,NULL,'Pending','[DEMO-SEED C049 AP-3] Awaiting final manager approval.','2026-05-12 09:00:00',NULL,NULL,NULL),
(304,321,144,86,1,NULL,'Approved','[DEMO-SEED C050 AP-1] Budget owner approved the demonstration request.','2026-04-25 09:00:00','2026-04-26 10:00:00',NULL,NULL),
(305,321,144,85,2,NULL,'Approved','[DEMO-SEED C050 AP-2] Department director approved the demonstration request.','2026-04-27 09:00:00','2026-04-28 10:00:00',NULL,NULL),
(306,321,144,85,3,NULL,'Pending','[DEMO-SEED C050 AP-3] Awaiting final manager approval.','2026-04-29 09:00:00',NULL,NULL,NULL),
(307,322,145,86,1,NULL,'Approved','[DEMO-SEED C051 AP-1] Budget owner approved the demonstration request.','2026-04-12 09:00:00','2026-04-13 10:00:00',NULL,NULL),
(308,322,145,85,2,NULL,'Approved','[DEMO-SEED C051 AP-2] Department director approved the demonstration request.','2026-04-14 09:00:00','2026-04-15 10:00:00',NULL,NULL),
(309,322,145,85,3,NULL,'Pending','[DEMO-SEED C051 AP-3] Awaiting final manager approval.','2026-04-16 09:00:00',NULL,NULL,NULL),
(310,323,146,86,1,NULL,'Approved','[DEMO-SEED C052 AP-1] Budget owner approved the demonstration request.','2026-03-30 09:00:00','2026-03-31 10:00:00',NULL,NULL),
(311,323,146,85,2,NULL,'Approved','[DEMO-SEED C052 AP-2] Department director approved the demonstration request.','2026-04-01 09:00:00','2026-04-02 10:00:00',NULL,NULL),
(312,323,146,85,3,NULL,'Pending','[DEMO-SEED C052 AP-3] Awaiting final manager approval.','2026-04-03 09:00:00',NULL,NULL,NULL),
(313,324,147,86,1,NULL,'Approved','[DEMO-SEED C053 AP-1] Budget owner approved the demonstration request.','2026-03-17 09:00:00','2026-03-18 10:00:00',NULL,NULL),
(314,324,147,85,2,NULL,'Approved','[DEMO-SEED C053 AP-2] Department director approved the demonstration request.','2026-03-19 09:00:00','2026-03-20 10:00:00',NULL,NULL),
(315,324,147,85,3,NULL,'Pending','[DEMO-SEED C053 AP-3] Awaiting final manager approval.','2026-03-21 09:00:00',NULL,NULL,NULL),
(316,325,148,86,1,NULL,'Approved','[DEMO-SEED C054 AP-1] Budget owner approved the demonstration request.','2026-03-04 09:00:00','2026-03-05 10:00:00',NULL,NULL),
(317,325,148,85,2,NULL,'Approved','[DEMO-SEED C054 AP-2] Department director approved the demonstration request.','2026-03-06 09:00:00','2026-03-07 10:00:00',NULL,NULL),
(318,325,148,85,3,NULL,'Pending','[DEMO-SEED C054 AP-3] Awaiting final manager approval.','2026-03-08 09:00:00',NULL,NULL,NULL),
(319,326,149,86,1,NULL,'Approved','[DEMO-SEED C055 AP-1] Budget owner approved the demonstration request.','2026-02-19 09:00:00','2026-02-20 10:00:00',NULL,NULL),
(320,326,149,85,2,NULL,'Approved','[DEMO-SEED C055 AP-2] Department director approved the demonstration request.','2026-02-21 09:00:00','2026-02-22 10:00:00',NULL,NULL),
(321,326,149,85,3,NULL,'Pending','[DEMO-SEED C055 AP-3] Awaiting final manager approval.','2026-02-23 09:00:00',NULL,NULL,NULL),
(322,327,150,86,1,NULL,'Approved','[DEMO-SEED C056 AP-1] Budget owner approved the demonstration request.','2026-02-06 09:00:00','2026-02-07 10:00:00',NULL,NULL),
(323,327,150,85,2,NULL,'Approved','[DEMO-SEED C056 AP-2] Department director approved the demonstration request.','2026-02-08 09:00:00','2026-02-09 10:00:00',NULL,NULL),
(324,327,150,85,3,NULL,'Pending','[DEMO-SEED C056 AP-3] Awaiting final manager approval.','2026-02-10 09:00:00',NULL,NULL,NULL),
(325,328,151,86,1,NULL,'Approved','[DEMO-SEED C057 AP-1] Preliminary manager approval recorded.','2026-01-24 09:00:00','2026-01-25 10:00:00',NULL,NULL),
(326,328,151,85,2,NULL,'Rejected','[DEMO-SEED C057 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-26 09:00:00','2026-01-27 10:00:00',NULL,NULL),
(327,329,152,86,1,NULL,'Approved','[DEMO-SEED C058 AP-1] Preliminary manager approval recorded.','2026-01-11 09:00:00','2026-01-12 10:00:00',NULL,NULL),
(328,329,152,85,2,NULL,'Rejected','[DEMO-SEED C058 AP-2] Final approval withheld pending the revision requested by Legal.','2026-01-13 09:00:00','2026-01-14 10:00:00',NULL,NULL),
(329,330,153,86,1,NULL,'Approved','[DEMO-SEED C059 AP-1] Preliminary manager approval recorded.','2025-12-29 09:00:00','2025-12-30 10:00:00',NULL,NULL),
(330,330,153,85,2,NULL,'Rejected','[DEMO-SEED C059 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-31 09:00:00','2026-01-01 10:00:00',NULL,NULL),
(331,331,154,86,1,NULL,'Approved','[DEMO-SEED C060 AP-1] Preliminary manager approval recorded.','2025-12-16 09:00:00','2025-12-17 10:00:00',NULL,NULL),
(332,331,154,85,2,NULL,'Rejected','[DEMO-SEED C060 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-18 09:00:00','2025-12-19 10:00:00',NULL,NULL),
(333,332,155,86,1,NULL,'Approved','[DEMO-SEED C061 AP-1] Preliminary manager approval recorded.','2025-12-03 09:00:00','2025-12-04 10:00:00',NULL,NULL),
(334,332,155,85,2,NULL,'Rejected','[DEMO-SEED C061 AP-2] Final approval withheld pending the revision requested by Legal.','2025-12-05 09:00:00','2025-12-06 10:00:00',NULL,NULL),
(335,333,156,86,1,NULL,'Approved','[DEMO-SEED C062 AP-1] Preliminary manager approval recorded.','2025-11-20 09:00:00','2025-11-21 10:00:00',NULL,NULL),
(336,333,156,85,2,NULL,'Rejected','[DEMO-SEED C062 AP-2] Final approval withheld pending the revision requested by Legal.','2025-11-22 09:00:00','2025-11-23 10:00:00',NULL,NULL),
(337,278,157,85,1,NULL,'Approved','[DEMO-SEED C007 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-21 11:00:00','2026-10-22 15:00:00',NULL,NULL),
(338,278,157,86,2,NULL,'Approved','[DEMO-SEED C007 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-23 11:00:00','2026-10-24 15:00:00',NULL,NULL),
(339,278,157,85,3,NULL,'Approved','[DEMO-SEED C007 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-25 11:00:00','2026-10-26 15:00:00',NULL,NULL),
(340,278,157,86,4,NULL,'Approved','[DEMO-SEED C007 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-27 11:00:00','2026-10-28 15:00:00',NULL,NULL),
(341,279,158,85,1,NULL,'Approved','[DEMO-SEED C008 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-16 11:00:00','2026-10-17 15:00:00',NULL,NULL),
(342,279,158,86,2,NULL,'Approved','[DEMO-SEED C008 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-18 11:00:00','2026-10-19 15:00:00',NULL,NULL),
(343,279,158,85,3,NULL,'Approved','[DEMO-SEED C008 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-20 11:00:00','2026-10-21 15:00:00',NULL,NULL),
(344,279,158,86,4,NULL,'Approved','[DEMO-SEED C008 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-22 11:00:00','2026-10-23 15:00:00',NULL,NULL),
(345,280,159,85,1,NULL,'Approved','[DEMO-SEED C009 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-11 11:00:00','2026-10-12 15:00:00',NULL,NULL),
(346,280,159,86,2,NULL,'Approved','[DEMO-SEED C009 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-13 11:00:00','2026-10-14 15:00:00',NULL,NULL),
(347,280,159,85,3,NULL,'Approved','[DEMO-SEED C009 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-15 11:00:00','2026-10-16 15:00:00',NULL,NULL),
(348,280,159,86,4,NULL,'Approved','[DEMO-SEED C009 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-17 11:00:00','2026-10-18 15:00:00',NULL,NULL),
(349,281,160,85,1,NULL,'Approved','[DEMO-SEED C010 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-06 11:00:00','2026-10-07 15:00:00',NULL,NULL),
(350,281,160,86,2,NULL,'Approved','[DEMO-SEED C010 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-08 11:00:00','2026-10-09 15:00:00',NULL,NULL),
(351,281,160,85,3,NULL,'Approved','[DEMO-SEED C010 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-10 11:00:00','2026-10-11 15:00:00',NULL,NULL),
(352,281,160,86,4,NULL,'Approved','[DEMO-SEED C010 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-12 11:00:00','2026-10-13 15:00:00',NULL,NULL),
(353,282,161,85,1,NULL,'Approved','[DEMO-SEED C011 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-09-26 11:00:00','2026-09-27 15:00:00',NULL,NULL),
(354,282,161,86,2,NULL,'Approved','[DEMO-SEED C011 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-09-28 11:00:00','2026-09-29 15:00:00',NULL,NULL),
(355,282,161,85,3,NULL,'Approved','[DEMO-SEED C011 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-09-30 11:00:00','2026-10-01 15:00:00',NULL,NULL),
(356,282,161,86,4,NULL,'Approved','[DEMO-SEED C011 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-02 11:00:00','2026-10-03 15:00:00',NULL,NULL),
(357,291,162,85,1,NULL,'Approved','[DEMO-SEED C020 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(358,291,162,86,2,NULL,'Approved','[DEMO-SEED C020 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(359,291,162,85,3,NULL,'Approved','[DEMO-SEED C020 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(360,291,162,86,4,NULL,'Approved','[DEMO-SEED C020 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-09 11:00:00','2026-10-10 15:00:00',NULL,NULL),
(361,292,163,85,1,NULL,'Approved','[DEMO-SEED C021 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-10-01 11:00:00','2026-10-02 15:00:00',NULL,NULL),
(362,292,163,86,2,NULL,'Approved','[DEMO-SEED C021 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-10-03 11:00:00','2026-10-04 15:00:00',NULL,NULL),
(363,292,163,85,3,NULL,'Approved','[DEMO-SEED C021 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-10-05 11:00:00','2026-10-06 15:00:00',NULL,NULL),
(364,292,163,86,4,NULL,'Approved','[DEMO-SEED C021 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-10-07 11:00:00','2026-10-08 15:00:00',NULL,NULL),
(365,272,164,85,1,NULL,'Approved','[DEMO-SEED C001 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-12-01 11:00:00','2026-12-02 15:00:00',NULL,NULL),
(366,272,164,86,2,NULL,'Approved','[DEMO-SEED C001 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-12-03 11:00:00','2026-12-04 15:00:00',NULL,NULL),
(367,272,164,85,3,NULL,'Approved','[DEMO-SEED C001 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-12-05 11:00:00','2026-12-06 15:00:00',NULL,NULL),
(368,272,164,86,4,NULL,'Approved','[DEMO-SEED C001 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-07 11:00:00','2026-12-08 15:00:00',NULL,NULL),
(369,273,165,85,1,NULL,'Approved','[DEMO-SEED C002 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-26 11:00:00','2026-11-27 15:00:00',NULL,NULL),
(370,273,165,86,2,NULL,'Approved','[DEMO-SEED C002 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-28 11:00:00','2026-11-29 15:00:00',NULL,NULL),
(371,273,165,85,3,NULL,'Approved','[DEMO-SEED C002 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-30 11:00:00','2026-12-01 15:00:00',NULL,NULL),
(372,273,165,86,4,NULL,'Approved','[DEMO-SEED C002 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-12-02 11:00:00','2026-12-03 15:00:00',NULL,NULL),
(373,274,166,85,1,NULL,'Approved','[DEMO-SEED C003 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-21 11:00:00','2026-11-22 15:00:00',NULL,NULL),
(374,274,166,86,2,NULL,'Approved','[DEMO-SEED C003 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-23 11:00:00','2026-11-24 15:00:00',NULL,NULL),
(375,274,166,85,3,NULL,'Approved','[DEMO-SEED C003 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-25 11:00:00','2026-11-26 15:00:00',NULL,NULL),
(376,274,166,86,4,NULL,'Approved','[DEMO-SEED C003 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-27 11:00:00','2026-11-28 15:00:00',NULL,NULL),
(377,275,167,85,1,NULL,'Approved','[DEMO-SEED C004 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-16 11:00:00','2026-11-17 15:00:00',NULL,NULL),
(378,275,167,86,2,NULL,'Approved','[DEMO-SEED C004 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-18 11:00:00','2026-11-19 15:00:00',NULL,NULL),
(379,275,167,85,3,NULL,'Approved','[DEMO-SEED C004 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-20 11:00:00','2026-11-21 15:00:00',NULL,NULL),
(380,275,167,86,4,NULL,'Approved','[DEMO-SEED C004 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-22 11:00:00','2026-11-23 15:00:00',NULL,NULL),
(381,276,168,85,1,NULL,'Approved','[DEMO-SEED C005 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-11 11:00:00','2026-11-12 15:00:00',NULL,NULL),
(382,276,168,86,2,NULL,'Approved','[DEMO-SEED C005 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-13 11:00:00','2026-11-14 15:00:00',NULL,NULL),
(383,276,168,85,3,NULL,'Approved','[DEMO-SEED C005 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-15 11:00:00','2026-11-16 15:00:00',NULL,NULL),
(384,276,168,86,4,NULL,'Approved','[DEMO-SEED C005 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-17 11:00:00','2026-11-18 15:00:00',NULL,NULL),
(385,277,169,85,1,NULL,'Approved','[DEMO-SEED C006 AP-1] Approval level 1 recorded in the demonstration workflow.','2026-11-01 11:00:00','2026-11-02 15:00:00',NULL,NULL),
(386,277,169,86,2,NULL,'Approved','[DEMO-SEED C006 AP-2] Approval level 2 recorded in the demonstration workflow.','2026-11-03 11:00:00','2026-11-04 15:00:00',NULL,NULL),
(387,277,169,85,3,NULL,'Approved','[DEMO-SEED C006 AP-3] Approval level 3 recorded in the demonstration workflow.','2026-11-05 11:00:00','2026-11-06 15:00:00',NULL,NULL),
(388,277,169,86,4,NULL,'Approved','[DEMO-SEED C006 AP-4] Approval level 4 recorded in the demonstration workflow.','2026-11-07 11:00:00','2026-11-08 15:00:00',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=789 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(658,104,'PROPOSAL_DECISION','ContractProposal',135,'{\"seed_key\":\"AUD-P-5\",\"proposalCode\":\"CP-2026-007\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-13 15:20:00'),
(659,86,'APPROVAL_APPROVED','Contract',279,'{\"seed_key\":\"AUD-W-7\",\"contractCode\":\"VM-2026-024\",\"demo\":true}','127.0.0.1','2026-10-16 12:25:00'),
(660,85,'PROPOSAL_DECISION','ContractProposal',134,'{\"seed_key\":\"AUD-P-4\",\"proposalCode\":\"CP-2026-006\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-19 14:20:00'),
(661,87,'REVIEW_APPROVED','Contract',278,'{\"seed_key\":\"AUD-W-6\",\"contractCode\":\"VM-2026-023\",\"demo\":true}','127.0.0.1','2026-10-20 11:25:00'),
(662,90,'SUBMIT_REVIEW','Contract',277,'{\"seed_key\":\"AUD-C-5\",\"contractCode\":\"VM-2026-022\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-10-23 14:15:00'),
(663,102,'PROPOSAL_DECISION','ContractProposal',133,'{\"seed_key\":\"AUD-P-3\",\"proposalCode\":\"CP-2026-005\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-10-29 13:20:00'),
(664,86,'APPROVAL_APPROVED','Contract',277,'{\"seed_key\":\"AUD-W-5\",\"contractCode\":\"VM-2026-022\",\"demo\":true}','127.0.0.1','2026-10-30 16:25:00'),
(665,85,'APPROVE_COUNTERPARTY','Counterparty',116,'{\"seed_key\":\"AUD-CP-0\",\"code\":\"VNM-DM-001\",\"name\":\"Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-01 10:30:00'),
(666,89,'CREATE','Contract',276,'{\"seed_key\":\"AUD-C-4\",\"contractCode\":\"VM-2026-021\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-01 13:15:00'),
(667,85,'PROPOSAL_DECISION','ContractProposal',132,'{\"seed_key\":\"AUD-P-2\",\"proposalCode\":\"CP-2026-004\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-04 12:20:00'),
(668,85,'APPROVE_COUNTERPARTY','Counterparty',117,'{\"seed_key\":\"AUD-CP-1\",\"code\":\"VNM-DM-002\",\"name\":\"Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-05 10:30:00'),
(669,85,'APPROVE_COUNTERPARTY','Counterparty',118,'{\"seed_key\":\"AUD-CP-2\",\"code\":\"VNM-DM-003\",\"name\":\"Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)\",\"demo\":true}','127.0.0.1','2026-11-09 10:30:00'),
(670,92,'SUBMIT_REVIEW','Contract',275,'{\"seed_key\":\"AUD-C-3\",\"contractCode\":\"VM-2026-020\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-09 12:15:00'),
(671,100,'PROPOSAL_DECISION','ContractProposal',131,'{\"seed_key\":\"AUD-P-1\",\"proposalCode\":\"CP-2026-003\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-10 11:20:00'),
(672,89,'UPLOAD_VERSION','Document',518,'{\"seed_key\":\"AUD-D-0\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-11 14:10:00'),
(673,85,'APPROVE_COUNTERPARTY','Counterparty',119,'{\"seed_key\":\"AUD-CP-3\",\"code\":\"VNM-DM-004\",\"name\":\"Bao bì Sinh học Xanh Việt (Demo)\",\"demo\":true}','127.0.0.1','2026-11-13 10:30:00'),
(674,91,'CREATE','Contract',274,'{\"seed_key\":\"AUD-C-2\",\"contractCode\":\"VM-2026-019\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-13 11:15:00'),
(675,89,'UPLOAD_VERSION','Document',519,'{\"seed_key\":\"AUD-D-1\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Food Safety Management Certificate\",\"demo\":true}','127.0.0.1','2026-11-13 14:10:00'),
(676,87,'REVIEW_APPROVED','Contract',276,'{\"seed_key\":\"AUD-W-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-13 15:25:00'),
(677,89,'UPLOAD_VERSION','Document',520,'{\"seed_key\":\"AUD-D-2\",\"contractCode\":\"VM-2026-017\",\"document\":\"[DEMO] VM-2026-017 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-15 14:10:00'),
(678,85,'PROPOSAL_DECISION','ContractProposal',130,'{\"seed_key\":\"AUD-P-0\",\"proposalCode\":\"CP-2026-002\",\"decision\":\"ContractCreated\",\"demo\":true}','127.0.0.1','2026-11-16 10:20:00'),
(679,90,'SUBMIT_REVIEW','Contract',273,'{\"seed_key\":\"AUD-C-1\",\"contractCode\":\"VM-2026-018\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-17 10:15:00'),
(680,85,'APPROVE_COUNTERPARTY','Counterparty',120,'{\"seed_key\":\"AUD-CP-4\",\"code\":\"VNM-DM-005\",\"name\":\"Công ty TNHH Bao bì Giấy Tân Tiến (Demo)\",\"demo\":true}','127.0.0.1','2026-11-17 10:30:00'),
(681,90,'UPLOAD_VERSION','Document',521,'{\"seed_key\":\"AUD-D-3\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-17 14:10:00'),
(682,86,'APPROVAL_APPROVED','Contract',275,'{\"seed_key\":\"AUD-W-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-17 14:25:00'),
(683,90,'UPLOAD_VERSION','Document',522,'{\"seed_key\":\"AUD-D-4\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Bank Guarantee Confirmation\",\"demo\":true}','127.0.0.1','2026-11-19 14:10:00'),
(684,85,'SET_ACTIVE','Contract',276,'{\"seed_key\":\"AUD-A-4\",\"contractCode\":\"VM-2026-021\",\"demo\":true}','127.0.0.1','2026-11-20 09:45:00'),
(685,89,'CREATE','Contract',272,'{\"seed_key\":\"AUD-C-0\",\"contractCode\":\"VM-2026-017\",\"status\":\"Active\",\"demo\":true}','127.0.0.1','2026-11-21 09:15:00'),
(686,85,'APPROVE_COUNTERPARTY','Counterparty',121,'{\"seed_key\":\"AUD-CP-5\",\"code\":\"VNM-DM-006\",\"name\":\"Nhựa Kỹ thuật Sài Gòn Xanh (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 10:30:00'),
(687,87,'REVIEW_APPROVED','Contract',274,'{\"seed_key\":\"AUD-W-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-21 13:25:00'),
(688,90,'UPLOAD_VERSION','Document',523,'{\"seed_key\":\"AUD-D-5\",\"contractCode\":\"VM-2026-018\",\"document\":\"[DEMO] VM-2026-018 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-21 14:10:00'),
(689,91,'UPLOAD_VERSION','Document',524,'{\"seed_key\":\"AUD-D-6\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Main Agreement\",\"demo\":true}','127.0.0.1','2026-11-23 14:10:00'),
(690,85,'SET_ACTIVE','Contract',275,'{\"seed_key\":\"AUD-A-3\",\"contractCode\":\"VM-2026-020\",\"demo\":true}','127.0.0.1','2026-11-25 09:45:00'),
(691,86,'APPROVAL_APPROVED','Contract',273,'{\"seed_key\":\"AUD-W-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-11-25 12:25:00'),
(692,91,'UPLOAD_VERSION','Document',525,'{\"seed_key\":\"AUD-D-7\",\"contractCode\":\"VM-2026-019\",\"document\":\"[DEMO] VM-2026-019 – Compliance & Reporting Schedule\",\"demo\":true}','127.0.0.1','2026-11-25 14:10:00'),
(693,87,'REVIEW_APPROVED','Contract',272,'{\"seed_key\":\"AUD-W-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-11-29 11:25:00'),
(694,85,'SET_ACTIVE','Contract',274,'{\"seed_key\":\"AUD-A-2\",\"contractCode\":\"VM-2026-019\",\"demo\":true}','127.0.0.1','2026-11-30 09:45:00'),
(695,85,'EXPIRY_ALERT','Contract',346,'{\"seed_key\":\"AUD-X-4\",\"contractCode\":\"VM-2026-091\",\"endDate\":\"2026-12-26\",\"demo\":true}','127.0.0.1','2026-12-05 08:05:00'),
(696,85,'SET_ACTIVE','Contract',273,'{\"seed_key\":\"AUD-A-1\",\"contractCode\":\"VM-2026-018\",\"demo\":true}','127.0.0.1','2026-12-05 09:45:00'),
(697,85,'EXPIRY_ALERT','Contract',343,'{\"seed_key\":\"AUD-X-3\",\"contractCode\":\"VM-2026-088\",\"endDate\":\"2026-12-23\",\"demo\":true}','127.0.0.1','2026-12-06 08:05:00'),
(698,85,'EXPIRY_ALERT','Contract',340,'{\"seed_key\":\"AUD-X-2\",\"contractCode\":\"VM-2026-085\",\"endDate\":\"2026-12-20\",\"demo\":true}','127.0.0.1','2026-12-07 08:05:00'),
(699,85,'EXPIRY_ALERT','Contract',288,'{\"seed_key\":\"AUD-X-1\",\"contractCode\":\"VM-2026-033\",\"endDate\":\"2026-12-25\",\"demo\":true}','127.0.0.1','2026-12-08 08:05:00'),
(700,85,'EXPIRY_ALERT','Contract',285,'{\"seed_key\":\"AUD-X-0\",\"contractCode\":\"VM-2026-030\",\"endDate\":\"2026-12-22\",\"demo\":true}','127.0.0.1','2026-12-09 08:05:00'),
(701,85,'SET_ACTIVE','Contract',272,'{\"seed_key\":\"AUD-A-0\",\"contractCode\":\"VM-2026-017\",\"demo\":true}','127.0.0.1','2026-12-10 09:45:00'),
(702,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',85,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-17 09:15:00'),
(703,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',85,'{\"requestCode\":\"DSR-2026-00001\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-18 10:20:00'),
(704,99,'SIGNING_SIMULATED','DigitalSigningRequest',85,'{\"requestCode\":\"DSR-2026-00001\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Phạm Đức Long\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"recordId\":55,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-21 14:30:00'),
(705,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',86,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-08 09:15:00'),
(706,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',86,'{\"requestCode\":\"DSR-2026-00002\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-11-09 10:20:00'),
(707,85,'SIGNING_SIMULATED','DigitalSigningRequest',86,'{\"requestCode\":\"DSR-2026-00002\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"recordId\":56,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-12 14:30:00'),
(708,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',87,'{\"contractCode\":\"VM-2026-028\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-30 09:15:00'),
(709,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',87,'{\"requestCode\":\"DSR-2026-00003\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-31 10:20:00'),
(710,86,'SIGNING_SIMULATED','DigitalSigningRequest',87,'{\"requestCode\":\"DSR-2026-00003\",\"contractCode\":\"VM-2026-028\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5\",\"recordId\":57,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-11-03 14:30:00'),
(711,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',88,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-21 09:15:00'),
(712,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',88,'{\"requestCode\":\"DSR-2026-00004\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"demo\":true}','127.0.0.1','2026-10-22 10:20:00'),
(713,100,'SIGNING_SIMULATED','DigitalSigningRequest',88,'{\"requestCode\":\"DSR-2026-00004\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Thị Hồng Vân\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"recordId\":58,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-25 14:30:00'),
(714,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',89,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-12 09:15:00'),
(715,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',89,'{\"requestCode\":\"DSR-2026-00005\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-10-13 10:20:00'),
(716,85,'SIGNING_SIMULATED','DigitalSigningRequest',89,'{\"requestCode\":\"DSR-2026-00005\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"recordId\":59,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-16 14:30:00'),
(717,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',90,'{\"contractCode\":\"VM-2026-029\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-03 09:15:00'),
(718,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',90,'{\"requestCode\":\"DSR-2026-00006\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-10-04 10:20:00'),
(719,86,'SIGNING_SIMULATED','DigitalSigningRequest',90,'{\"requestCode\":\"DSR-2026-00006\",\"contractCode\":\"VM-2026-029\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865\",\"recordId\":60,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-10-07 14:30:00'),
(720,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',91,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-24 09:15:00'),
(721,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',91,'{\"requestCode\":\"DSR-2026-00007\",\"signer\":\"Trần Văn Sơn\",\"demo\":true}','127.0.0.1','2026-09-25 10:20:00'),
(722,101,'SIGNING_SIMULATED','DigitalSigningRequest',91,'{\"requestCode\":\"DSR-2026-00007\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Văn Sơn\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"recordId\":61,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-28 14:30:00'),
(723,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',92,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-15 09:15:00'),
(724,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',92,'{\"requestCode\":\"DSR-2026-00008\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-09-16 10:20:00'),
(725,85,'SIGNING_SIMULATED','DigitalSigningRequest',92,'{\"requestCode\":\"DSR-2026-00008\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"recordId\":62,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-19 14:30:00'),
(726,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',93,'{\"contractCode\":\"VM-2026-030\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-09-06 09:15:00'),
(727,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',93,'{\"requestCode\":\"DSR-2026-00009\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-09-07 10:20:00'),
(728,86,'SIGNING_SIMULATED','DigitalSigningRequest',93,'{\"requestCode\":\"DSR-2026-00009\",\"contractCode\":\"VM-2026-030\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a\",\"recordId\":63,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-10 14:30:00'),
(729,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',94,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-28 09:15:00'),
(730,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',94,'{\"requestCode\":\"DSR-2026-00010\",\"signer\":\"Lê Thị Mai Anh\",\"demo\":true}','127.0.0.1','2026-08-29 10:20:00'),
(731,102,'SIGNING_SIMULATED','DigitalSigningRequest',94,'{\"requestCode\":\"DSR-2026-00010\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Lê Thị Mai Anh\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"recordId\":64,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-09-01 14:30:00'),
(732,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',95,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-19 09:15:00'),
(733,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',95,'{\"requestCode\":\"DSR-2026-00011\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-08-20 10:20:00'),
(734,85,'SIGNING_SIMULATED','DigitalSigningRequest',95,'{\"requestCode\":\"DSR-2026-00011\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"recordId\":65,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-23 14:30:00'),
(735,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',96,'{\"contractCode\":\"VM-2026-031\",\"version\":1,\"signer\":\"Trần Quốc Bảo\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0006\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-10 09:15:00'),
(736,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',96,'{\"requestCode\":\"DSR-2026-00012\",\"signer\":\"Trần Quốc Bảo\",\"demo\":true}','127.0.0.1','2026-08-11 10:20:00'),
(737,86,'SIGNING_SIMULATED','DigitalSigningRequest',96,'{\"requestCode\":\"DSR-2026-00012\",\"contractCode\":\"VM-2026-031\",\"signer\":\"Trần Quốc Bảo\",\"documentHash\":\"be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff\",\"recordId\":66,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-14 14:30:00'),
(738,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',97,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-08-01 09:15:00'),
(739,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',97,'{\"requestCode\":\"DSR-2026-00013\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-08-02 10:20:00'),
(740,103,'SIGNING_SIMULATED','DigitalSigningRequest',97,'{\"requestCode\":\"DSR-2026-00013\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Hoàng Minh Quân\",\"documentHash\":\"22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961\",\"recordId\":67,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-08-05 14:30:00'),
(741,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',98,'{\"contractCode\":\"VM-2026-032\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-23 09:15:00'),
(742,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',98,'{\"requestCode\":\"DSR-2026-00014\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-24 10:20:00'),
(743,85,'SIGNING_SIMULATED','DigitalSigningRequest',98,'{\"requestCode\":\"DSR-2026-00014\",\"contractCode\":\"VM-2026-032\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961\",\"recordId\":68,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-27 14:30:00'),
(744,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',99,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-14 09:15:00'),
(745,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',99,'{\"requestCode\":\"DSR-2026-00015\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-07-15 10:20:00'),
(746,104,'SIGNING_SIMULATED','DigitalSigningRequest',99,'{\"requestCode\":\"DSR-2026-00015\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Vũ Thị Thanh Nga\",\"documentHash\":\"6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba\",\"recordId\":69,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-18 14:30:00'),
(747,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',100,'{\"contractCode\":\"VM-2026-033\",\"version\":1,\"signer\":\"Nguyễn Hữu Minh\",\"party\":\"internal\",\"certificate\":\"DEMO-SEED-0005\",\"documentHash\":\"6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-07-05 09:15:00'),
(748,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',100,'{\"requestCode\":\"DSR-2026-00016\",\"signer\":\"Nguyễn Hữu Minh\",\"demo\":true}','127.0.0.1','2026-07-06 10:20:00'),
(749,85,'SIGNING_SIMULATED','DigitalSigningRequest',100,'{\"requestCode\":\"DSR-2026-00016\",\"contractCode\":\"VM-2026-033\",\"signer\":\"Nguyễn Hữu Minh\",\"documentHash\":\"6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba\",\"recordId\":70,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-07-09 14:30:00'),
(750,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',101,'{\"contractCode\":\"VM-2026-034\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"75ccfc625f8432c8fd9ccc53bb9d1fb8e76750fe66ec9b2cc3b9cc29a7a81aec\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-26 09:15:00'),
(751,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',101,'{\"requestCode\":\"DSR-2026-00017\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-06-27 10:20:00'),
(752,105,'SIGNING_SIMULATED','DigitalSigningRequest',101,'{\"requestCode\":\"DSR-2026-00017\",\"contractCode\":\"VM-2026-034\",\"signer\":\"Đinh Công Thành\",\"documentHash\":\"75ccfc625f8432c8fd9ccc53bb9d1fb8e76750fe66ec9b2cc3b9cc29a7a81aec\",\"recordId\":71,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-30 14:30:00'),
(753,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',102,'{\"contractCode\":\"VM-2026-035\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"57e1d342788be4421b486116bafea088e9f14fb8595cfbaa8bc3cd5d81d19d43\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-06-17 09:15:00'),
(754,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',102,'{\"requestCode\":\"DSR-2026-00018\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-06-18 10:20:00'),
(755,106,'SIGNING_SIMULATED','DigitalSigningRequest',102,'{\"requestCode\":\"DSR-2026-00018\",\"contractCode\":\"VM-2026-035\",\"signer\":\"Ngô Thị Bích Ngọc\",\"documentHash\":\"57e1d342788be4421b486116bafea088e9f14fb8595cfbaa8bc3cd5d81d19d43\",\"recordId\":72,\"verification\":\"Integrity Verified (Demo)\",\"demo\":true}','127.0.0.1','2026-06-21 14:30:00'),
(756,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',103,'{\"contractCode\":\"VM-2026-036\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"b535eac1b9ce451bb619f9c7bf8f19ab468598b776247bb369c30af8273297d7\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(757,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',104,'{\"contractCode\":\"VM-2026-037\",\"version\":1,\"signer\":\"Nguyễn Thị Hồng Vân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0002\",\"documentHash\":\"8a8eb39604c97eb08384f96a3463f2cffc4731a4ebeba99da060eff339d765da\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(758,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',105,'{\"contractCode\":\"VM-2026-038\",\"version\":1,\"signer\":\"Trần Văn Sơn\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0003\",\"documentHash\":\"44e0c9e03a2788d040107edb0eaadc5d7a230556b84be1919376e7b721a703d0\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-09 09:15:00'),
(759,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',106,'{\"contractCode\":\"VM-2026-039\",\"version\":1,\"signer\":\"Lê Thị Mai Anh\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0004\",\"documentHash\":\"71d9e296b11802b1f5532e720ba828770ec40ebff41c84a5ba0e4d6afe63f2e8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-08 09:15:00'),
(760,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',107,'{\"contractCode\":\"VM-2026-040\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"0c7adfbc28c48e4b2f921d8e2a0099186986621a99fbe5121f5d7c4261e137ec\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(761,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',107,'{\"requestCode\":\"DSR-2026-00023\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(762,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',108,'{\"contractCode\":\"VM-2026-041\",\"version\":1,\"signer\":\"Vũ Thị Thanh Nga\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"af44b20651bd82659afe17a6247f2511ceeb99be060f77afcec5b9167adb1b90\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-05 09:15:00'),
(763,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',108,'{\"requestCode\":\"DSR-2026-00024\",\"signer\":\"Vũ Thị Thanh Nga\",\"demo\":true}','127.0.0.1','2026-12-06 10:20:00'),
(764,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',109,'{\"contractCode\":\"VM-2026-042\",\"version\":1,\"signer\":\"Đinh Công Thành\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"d300ace61f70bf2a89a52d5b6be046e4c6d764fc1b39e4456bad7dcc0e2e604b\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-07 09:15:00'),
(765,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',109,'{\"requestCode\":\"DSR-2026-00025\",\"signer\":\"Đinh Công Thành\",\"demo\":true}','127.0.0.1','2026-12-08 10:20:00'),
(766,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',110,'{\"contractCode\":\"VM-2026-043\",\"version\":1,\"signer\":\"Ngô Thị Bích Ngọc\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0007\",\"documentHash\":\"d6216fd13d315586462bbb58a55dc31893af59090189a3ef8aa1e50fde038a16\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-12-06 09:15:00'),
(767,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',110,'{\"requestCode\":\"DSR-2026-00026\",\"signer\":\"Ngô Thị Bích Ngọc\",\"demo\":true}','127.0.0.1','2026-12-07 10:20:00'),
(768,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',111,'{\"contractCode\":\"VM-2026-044\",\"version\":1,\"signer\":\"Phạm Đức Long\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0001\",\"documentHash\":\"d62901002c0f6fab2daeecf1b926764d2160b5e0c10b153464526b270c6235f8\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-11-14 09:15:00'),
(769,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',111,'{\"requestCode\":\"DSR-2026-00027\",\"signer\":\"Phạm Đức Long\",\"demo\":true}','127.0.0.1','2026-11-15 10:20:00'),
(770,99,'SIGNING_REJECTED','DigitalSigningRequest',111,'{\"requestCode\":\"DSR-2026-00027\",\"note\":\"Demo: the counterparty declined the simulated signing request.\",\"demo\":true}','127.0.0.1','2026-11-19 11:00:00'),
(771,85,'SIGNING_REQUEST_CREATED','DigitalSigningRequest',112,'{\"contractCode\":\"VM-2026-045\",\"version\":1,\"signer\":\"Hoàng Minh Quân\",\"party\":\"external\",\"certificate\":\"DEMO-SEED-0009\",\"documentHash\":\"264660abeb47bee5c966bc784c70c739e50e6729f0c5496a9acbfcabd3f78eab\",\"hashSource\":\"file\",\"demo\":true}','127.0.0.1','2026-10-31 09:15:00'),
(772,85,'SIGNING_REQUEST_SENT','DigitalSigningRequest',112,'{\"requestCode\":\"DSR-2026-00028\",\"signer\":\"Hoàng Minh Quân\",\"demo\":true}','127.0.0.1','2026-11-01 10:20:00'),
(773,103,'SIGNING_FAILED','DigitalSigningRequest',112,'{\"requestCode\":\"DSR-2026-00028\",\"error\":\"This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.\",\"demo\":true}','127.0.0.1','2026-11-06 12:00:00'),
(774,85,'SIGNING_COMPLETED','Contract',283,'{\"seed_key\":\"AUD-SIGN-C012\",\"demo\":true,\"contractCode\":\"VM-2026-028\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-11-03 14:30:00'),
(775,85,'SIGNING_COMPLETED','Contract',284,'{\"seed_key\":\"AUD-SIGN-C013\",\"demo\":true,\"contractCode\":\"VM-2026-029\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-10-07 14:30:00'),
(776,85,'SIGNING_COMPLETED','Contract',285,'{\"seed_key\":\"AUD-SIGN-C014\",\"demo\":true,\"contractCode\":\"VM-2026-030\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-09-10 14:30:00'),
(777,85,'SIGNING_COMPLETED','Contract',286,'{\"seed_key\":\"AUD-SIGN-C015\",\"demo\":true,\"contractCode\":\"VM-2026-031\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-08-14 14:30:00'),
(778,85,'SIGNING_COMPLETED','Contract',287,'{\"seed_key\":\"AUD-SIGN-C016\",\"demo\":true,\"contractCode\":\"VM-2026-032\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-27 14:30:00'),
(779,85,'SIGNING_COMPLETED','Contract',288,'{\"seed_key\":\"AUD-SIGN-C017\",\"demo\":true,\"contractCode\":\"VM-2026-033\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-07-09 14:30:00'),
(780,85,'SIGNING_COMPLETED','Contract',289,'{\"seed_key\":\"AUD-SIGN-C018\",\"demo\":true,\"contractCode\":\"VM-2026-034\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-30 14:30:00'),
(781,85,'SIGNING_COMPLETED','Contract',290,'{\"seed_key\":\"AUD-SIGN-C019\",\"demo\":true,\"contractCode\":\"VM-2026-035\",\"note\":\"All signatures are simulated demo records and are not legally valid.\"}','127.0.0.1','2026-06-21 14:30:00'),
(782,85,'DEMO_SEED_COMPLETED','DemoSeed',NULL,'{\"demo\":true,\"seed_version\":1,\"anchor\":\"2026-12-11\",\"core\":{\"documents\":161,\"versions\":164,\"reviews\":33,\"approvals\":94,\"history\":285,\"notifications\":77,\"audit\":44,\"backfilled_files\":16},\"signing\":{\"requests\":28,\"signed\":18,\"records\":18,\"rejected\":1,\"failed\":1,\"pending\":4,\"awaiting\":4,\"skipped\":0,\"errors\":[],\"finalised_contracts\":8},\"note\":\"All seeded records are fictional demonstration data.\"}','127.0.0.1','2026-12-11 21:29:57'),
(783,85,'LOGIN','Account',85,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:30:25'),
(784,86,'LOGIN','Account',86,'{\"role\":\"Manager\\/Admin\"}','::1','2026-12-11 21:30:26'),
(785,87,'LOGIN','Account',87,'{\"role\":\"Staff\"}','::1','2026-12-11 21:30:27'),
(786,89,'LOGIN','Account',89,'{\"role\":\"Staff\"}','::1','2026-12-11 21:30:28'),
(787,93,'LOGIN','Account',93,'{\"role\":\"Staff\"}','::1','2026-12-11 21:30:29'),
(788,99,'LOGIN','Account',99,'{\"role\":\"External\"}','::1','2026-12-11 21:30:30');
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
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(38,99,116,'Phạm Đức Long','Giám đốc Điều hành','0901000001',1),
(39,100,117,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','0901000002',1),
(40,101,118,'Trần Văn Sơn','Giám đốc Tài chính','0901000003',1),
(41,102,119,'Lê Thị Mai Anh','Quản lý Hợp đồng','0901000004',1),
(42,103,120,'Hoàng Minh Quân','Giám đốc Vận hành','0901000005',1),
(43,104,121,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','0901000006',1),
(44,105,122,'Đinh Công Thành','Giám đốc Kỹ thuật','0901000007',1),
(45,106,123,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','0901000008',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=350 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(272,'VM-2026-017','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED C001] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-12-10','2028-12-09','2028-11-09',1,'Active','2026-11-20 00:00:00','2026-12-07 14:05:00'),
(273,'VM-2026-018','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED C002] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-12-05','2029-12-04','2029-11-04',1,'Active','2026-11-15 00:00:00','2026-12-02 14:05:00'),
(274,'VM-2026-019','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED C003] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-11-30','2028-11-29','2028-10-30',1,'Active','2026-11-10 00:00:00','2026-11-27 14:05:00'),
(275,'VM-2026-020','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED C004] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-11-25','2029-11-24','2029-10-25',1,'Active','2026-11-05 00:00:00','2026-11-22 14:05:00'),
(276,'VM-2026-021','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED C005] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',23500000000.00,'VND','2026-11-20','2028-11-19','2028-10-20',1,'Active','2026-10-31 00:00:00','2026-11-17 14:05:00'),
(277,'VM-2026-022','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED C006] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',48000000000.00,'VND','2026-11-10','2029-11-09','2029-10-10',1,'Active','2026-10-21 00:00:00','2026-11-07 14:05:00'),
(278,'VM-2026-023','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED C007] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',92000000000.00,'VND','2026-10-30','2028-10-29','2028-09-29',0,'Approved','2026-10-10 00:00:00','2026-10-24 13:52:00'),
(279,'VM-2026-024','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED C008] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1850000000.00,'VND','2026-10-25','2029-10-24','2029-09-24',0,'Approved','2026-10-05 00:00:00','2026-10-19 13:52:00'),
(280,'VM-2026-025','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED C009] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',4200000000.00,'VND','2026-10-20','2028-10-19','2028-09-19',0,'Approved','2026-09-30 00:00:00','2026-10-14 13:52:00'),
(281,'VM-2026-026','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED C010] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',7600000000.00,'VND','2026-10-15','2029-10-14','2029-09-14',0,'Approved','2026-09-25 00:00:00','2026-10-09 13:52:00'),
(282,'VM-2026-027','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED C011] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',12800000000.00,'VND','2026-10-05','2028-10-04','2028-09-04',0,'Approved','2026-09-15 00:00:00','2026-09-29 13:52:00'),
(283,'VM-2026-028','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,116,'DM-PRC-02','[DEMO-SEED C012] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-07-10','2027-05-20','2027-04-20',1,'Signed','2026-06-15 09:05:00','2026-11-03 14:30:00'),
(284,'VM-2026-029','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,117,'DM-CON-01','[DEMO-SEED C013] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-07-01','2027-06-29','2027-05-30',1,'Signed','2026-06-06 09:05:00','2026-10-07 14:30:00'),
(285,'VM-2026-030','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,118,'DM-CON-02','[DEMO-SEED C014] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',68000000000.00,'VND','2026-06-22','2026-12-22','2026-11-22',1,'Signed','2026-05-28 09:05:00','2026-09-10 14:30:00'),
(286,'VM-2026-031','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,119,'DM-PRC-01','[DEMO-SEED C015] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',95000000000.00,'VND','2026-06-13','2027-09-17','2027-08-18',1,'Signed','2026-05-19 09:05:00','2026-08-14 14:30:00'),
(287,'VM-2026-032','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,120,'DM-PRC-02','[DEMO-SEED C016] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',138000000000.00,'VND','2026-06-04','2027-10-27','2027-09-27',1,'Signed','2026-05-10 09:05:00','2026-07-27 14:30:00'),
(288,'VM-2026-033','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,121,'DM-CON-01','[DEMO-SEED C017] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',18000000000.00,'VND','2026-05-26','2026-12-25','2026-11-25',1,'Signed','2026-05-01 09:05:00','2026-07-09 14:30:00'),
(289,'VM-2026-034','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,122,'DM-LOG-02','[DEMO-SEED C018] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',26500000000.00,'VND','2026-05-17','2028-01-15','2027-12-16',1,'Signed','2026-04-22 09:05:00','2026-06-30 14:30:00'),
(290,'VM-2026-035','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,123,'DM-LOG-01','[DEMO-SEED C019] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',42000000000.00,'VND','2026-05-08','2028-02-24','2028-01-25',1,'Signed','2026-04-13 09:05:00','2026-06-21 14:30:00'),
(291,'VM-2026-036','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED C020] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-10-07','2027-09-27','2027-08-28',0,'Approved','2026-09-22 10:20:00','2026-10-06 13:52:00'),
(292,'VM-2026-037','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED C021] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-10-05','2027-10-04','2027-09-04',0,'Approved','2026-09-20 10:20:00','2026-10-04 13:52:00'),
(293,'VM-2026-038','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED C022] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-10-03','2027-10-11','2027-09-11',0,'Approved','2026-09-18 10:20:00','2026-10-02 13:52:00'),
(294,'VM-2026-039','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED C023] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-10-01','2027-10-18','2027-09-18',0,'Approved','2026-09-16 10:20:00','2026-09-30 13:52:00'),
(295,'VM-2026-040','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED C024] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-29','2027-10-25','2027-09-25',1,'Active','2026-09-14 10:20:00','2026-10-01 14:05:00'),
(296,'VM-2026-041','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED C025] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-27','2027-11-01','2027-10-02',1,'Active','2026-09-12 10:20:00','2026-09-29 14:05:00'),
(297,'VM-2026-042','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED C026] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',14200000000.00,'VND','2026-09-25','2027-11-08','2027-10-09',1,'Active','2026-09-10 10:20:00','2026-09-27 14:05:00'),
(298,'VM-2026-043','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED C027] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',22500000000.00,'VND','2026-09-23','2027-11-15','2027-10-16',1,'Active','2026-09-08 10:20:00','2026-09-25 14:05:00'),
(299,'VM-2026-044','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED C028] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5500000000.00,'VND','2026-09-21','2027-11-22','2027-10-23',0,'Approved','2026-09-06 10:20:00','2026-09-20 13:52:00'),
(300,'VM-2026-045','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,120,'DM-PRC-02','[DEMO-SEED C029] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',8800000000.00,'VND','2026-09-19','2027-11-29','2027-10-30',1,'Active','2026-09-04 10:20:00','2026-09-21 14:05:00'),
(301,'VM-2026-046','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED C030] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-10','2028-01-10','2027-12-11',0,'Draft','2025-11-06 11:30:00','2025-11-11 10:13:00'),
(302,'VM-2026-047','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,129,'DM-CON-02','[DEMO-SEED C031] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-11','2028-01-11','2027-12-12',0,'Draft','2025-10-24 12:37:00','2025-10-29 10:13:00'),
(303,'VM-2026-048','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,17,136,'DM-MKT-01','[DEMO-SEED C032] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-12','2028-01-12','2027-12-13',0,'Draft','2025-10-11 13:44:00','2025-10-16 10:13:00'),
(304,'VM-2026-049','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,18,143,'DM-QA-01','[DEMO-SEED C033] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-13','2028-01-13','2027-12-14',0,'Draft','2026-11-22 14:51:00','2026-11-27 10:13:00'),
(305,'VM-2026-050','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,116,'DM-CON-01','[DEMO-SEED C034] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',950000.00,'USD','2027-01-14','2028-01-14','2027-12-15',0,'Draft','2026-11-09 15:58:00','2026-11-14 10:13:00'),
(306,'VM-2026-051','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED C035] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-15','2028-01-15','2027-12-16',0,'Draft','2026-10-27 16:05:00','2026-11-01 10:13:00'),
(307,'VM-2026-052','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,130,'DM-PRC-01','[DEMO-SEED C036] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2027-01-16','2028-01-16','2027-12-17',0,'Draft','2026-10-14 08:12:00','2026-10-19 10:13:00'),
(308,'VM-2026-053','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,17,137,'DM-MKT-01','[DEMO-SEED C037] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2027-01-17','2028-01-17','2027-12-18',0,'Draft','2026-10-01 09:19:00','2026-10-06 10:13:00'),
(309,'VM-2026-054','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,18,144,'DM-QA-01','[DEMO-SEED C038] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2027-01-18','2028-01-18','2027-12-19',0,'Draft','2026-09-18 10:26:00','2026-09-23 10:13:00'),
(310,'VM-2026-055','Seasonal Milk Volume Commitment (Hợp đồng Cam kết Sản lượng Sữa theo Mùa)',1,2,117,'DM-CON-02','[DEMO-SEED C039] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2027-01-19','2028-01-19','2027-12-20',0,'Draft','2026-09-05 11:33:00','2026-09-10 10:13:00'),
(311,'VM-2026-056','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,124,'DM-LOG-01','[DEMO-SEED C040] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-31','2027-12-31','2027-12-01',0,'Draft','2026-08-23 12:40:00','2026-08-28 10:13:00'),
(312,'VM-2026-057','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,131,'DM-PRC-02','[DEMO-SEED C041] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-01','2028-01-01','2027-12-02',0,'Draft','2026-08-10 13:47:00','2026-08-15 10:13:00'),
(313,'VM-2026-058','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,17,138,'DM-MKT-01','[DEMO-SEED C042] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2027-01-02','2028-01-02','2027-12-03',0,'Draft','2026-07-28 14:54:00','2026-08-02 10:13:00'),
(314,'VM-2026-059','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,16,145,'DM-FIN-01','[DEMO-SEED C043] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2027-01-03','2028-01-03','2027-12-04',0,'Draft','2026-07-15 15:01:00','2026-07-20 10:13:00'),
(315,'VM-2026-060','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,118,'DM-PRC-01','[DEMO-SEED C044] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2027-01-04','2028-01-04','2027-12-05',0,'Draft','2026-07-02 16:08:00','2026-07-07 10:13:00'),
(316,'VM-2026-061','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,125,'DM-LOG-02','[DEMO-SEED C045] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-23','2028-12-22','2028-11-22',0,'PendingReview','2026-06-19 08:15:00','2026-06-27 11:26:00'),
(317,'VM-2026-062','Factory Automation Integration Agreement (Hợp đồng Tích hợp Tự động hóa Nhà máy)',3,19,132,'DM-IT-01','[DEMO-SEED C046] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-24','2027-12-24','2027-11-24',0,'PendingReview','2026-06-06 09:22:00','2026-06-14 11:26:00'),
(318,'VM-2026-063','Dry Goods Storage Agreement (Hợp đồng Lưu kho Hàng khô)',3,3,139,'DM-LOG-02','[DEMO-SEED C047] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingReview','2026-05-24 10:29:00','2026-06-01 11:26:00'),
(319,'VM-2026-064','Corporate Administrative Services Agreement (Hợp đồng Dịch vụ Hành chính Doanh nghiệp)',3,16,146,'DM-FIN-01','[DEMO-SEED C048] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-24','2028-12-23','2028-11-23',0,'PendingApproval','2026-05-11 11:36:00','2026-05-22 12:39:00'),
(320,'VM-2026-065','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,119,'DM-PRC-02','[DEMO-SEED C049] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-12-25','2028-12-24','2028-11-24',0,'PendingApproval','2026-04-28 12:43:00','2026-05-09 12:39:00'),
(321,'VM-2026-066','Filling Line Upgrade Agreement (Hợp đồng Nâng cấp Dây chuyền Chiết rót)',1,2,126,'DM-CON-01','[DEMO-SEED C050] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2026-12-16','2028-12-15','2028-11-15',0,'PendingApproval','2026-04-15 13:50:00','2026-04-26 12:39:00'),
(322,'VM-2026-067','Cybersecurity Monitoring Agreement (Hợp đồng Giám sát An ninh mạng)',3,19,133,'DM-IT-01','[DEMO-SEED C051] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1250000.00,'USD','2026-12-17','2028-12-16','2028-11-16',0,'PendingApproval','2026-04-02 14:57:00','2026-04-13 12:39:00'),
(323,'VM-2026-068','Regional Distribution Centre Agreement (Hợp đồng Thuê Trung tâm Phân phối)',3,3,140,'DM-LOG-01','[DEMO-SEED C052] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'PendingApproval','2026-03-20 15:04:00','2026-03-31 12:39:00'),
(324,'VM-2026-069','General Trade Distribution Agreement (Hợp đồng Phân phối Kênh Truyền thống)',2,3,147,'DM-LOG-02','[DEMO-SEED C053] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'PendingApproval','2026-03-07 16:11:00','2026-03-18 12:39:00'),
(325,'VM-2026-070','PET Bottle Supply Agreement (Hợp đồng Cung ứng Chai PET)',1,2,120,'DM-CON-01','[DEMO-SEED C054] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'PendingApproval','2026-02-22 08:18:00','2026-03-05 12:39:00'),
(326,'VM-2026-071','Industrial Refrigeration System Supply Agreement (Hợp đồng Cung cấp Hệ thống Làm lạnh Công nghiệp)',1,2,127,'DM-CON-02','[DEMO-SEED C055] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-21','2028-12-20','2028-11-20',0,'PendingApproval','2026-02-09 09:25:00','2026-02-20 12:39:00'),
(327,'VM-2026-072','ERP Application Support Agreement (Hợp đồng Hỗ trợ Ứng dụng ERP)',3,19,134,'DM-IT-01','[DEMO-SEED C056] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-22','2028-12-21','2028-11-21',0,'PendingApproval','2026-01-27 10:32:00','2026-02-07 12:39:00'),
(328,'VM-2026-073','Cold Storage Capacity Agreement (Hợp đồng Thuê Kho lạnh)',3,3,141,'DM-LOG-02','[DEMO-SEED C057] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-31','2028-07-03','2028-06-03',0,'RevisionRequested','2026-01-14 11:39:00','2026-01-28 13:52:00'),
(329,'VM-2026-074','Modern Trade Distribution Agreement (Hợp đồng Phân phối Kênh Hiện đại)',2,3,148,'DM-LOG-01','[DEMO-SEED C058] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2027-01-01','2028-07-04','2028-06-04',0,'RevisionRequested','2026-01-01 12:46:00','2026-01-15 13:52:00'),
(330,'VM-2026-075','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,121,'DM-CON-02','[DEMO-SEED C059] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2027-01-02','2028-07-05','2028-06-05',0,'RevisionRequested','2025-12-19 13:53:00','2026-01-02 13:52:00'),
(331,'VM-2026-076','UHT Processing Equipment Purchase Agreement (Hợp đồng Mua sắm Thiết bị Chế biến UHT)',1,2,128,'DM-PRC-01','[DEMO-SEED C060] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-12-19','2028-06-21','2028-05-22',0,'RevisionRequested','2025-12-06 14:00:00','2025-12-20 13:52:00'),
(332,'VM-2026-077','Cloud Data Platform Service Agreement (Hợp đồng Dịch vụ Nền tảng Dữ liệu Đám mây)',3,19,135,'DM-IT-01','[DEMO-SEED C061] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-12-20','2028-06-22','2028-05-23',0,'RevisionRequested','2025-11-23 15:07:00','2025-12-07 13:52:00'),
(333,'VM-2026-078','Product Certification Support Agreement (Hợp đồng Hỗ trợ Chứng nhận Sản phẩm)',3,18,142,'DM-QA-01','[DEMO-SEED C062] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-12-21','2028-06-23','2028-05-24',0,'RevisionRequested','2025-11-10 16:14:00','2025-11-24 13:52:00'),
(334,'VM-2026-079','Regional Distributor Agreement (Hợp đồng Phân phối Khu vực)',2,3,149,'DM-LOG-02','[DEMO-SEED C063] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-12-17','2028-12-16','2028-11-16',0,'Approved','2025-10-28 08:21:00','2025-11-11 13:52:00'),
(335,'VM-2026-080','Domestic Refrigerated Transport Agreement (Hợp đồng Vận tải Hàng lạnh Nội địa)',4,3,122,'DM-LOG-01','[DEMO-SEED C064] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-12-18','2028-12-17','2028-11-17',0,'Approved','2025-10-15 09:28:00','2025-10-29 13:52:00'),
(336,'VM-2026-081','Electrical Safety Inspection Agreement (Hợp đồng Kiểm tra An toàn Điện)',3,2,129,'DM-PRC-02','[DEMO-SEED C065] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-12-19','2028-12-18','2028-11-18',0,'Approved','2026-11-26 10:35:00','2026-12-10 13:52:00'),
(337,'VM-2026-082','Brand Communications Retainer Agreement (Hợp đồng Truyền thông Thương hiệu)',3,17,136,'DM-MKT-01','[DEMO-SEED C066] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-12-20','2028-12-19','2028-11-19',0,'Approved','2026-11-13 11:42:00','2026-11-27 13:52:00'),
(338,'VM-2026-083','Chemical & Physical Analysis Agreement (Hợp đồng Phân tích Hóa lý)',3,18,143,'DM-QA-01','[DEMO-SEED C067] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-11-15','2028-04-21','2028-03-22',1,'Active','2026-10-31 12:49:00','2026-11-17 14:05:00'),
(339,'VM-2026-084','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED C068] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',420000.00,'USD','2026-11-03','2028-04-27','2028-03-28',1,'Active','2026-10-18 13:56:00','2026-11-04 14:05:00'),
(340,'VM-2026-085','Regional Distribution Logistics Agreement (Hợp đồng Logistics Phân phối Khu vực)',4,3,123,'DM-LOG-02','[DEMO-SEED C069] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2026-10-22','2026-12-20','2026-11-20',1,'Active','2026-10-05 14:03:00','2026-10-22 14:05:00'),
(341,'VM-2026-086','Boiler & Steam System Maintenance Agreement (Hợp đồng Bảo dưỡng Hệ thống Lò hơi)',3,2,130,'DM-CON-01','[DEMO-SEED C070] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',46500000000.00,'VND','2026-10-10','2028-05-09','2028-04-09',1,'Active','2026-09-22 15:10:00','2026-10-09 14:05:00'),
(342,'VM-2026-087','Market Research Services Agreement (Hợp đồng Dịch vụ Nghiên cứu Thị trường)',3,17,137,'DM-MKT-01','[DEMO-SEED C071] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',72000000000.00,'VND','2026-09-28','2028-05-15','2028-04-15',1,'Active','2026-09-09 16:17:00','2026-09-26 14:05:00'),
(343,'VM-2026-088','Microbiological Testing Agreement (Hợp đồng Kiểm nghiệm Vi sinh)',3,18,144,'DM-QA-01','[DEMO-SEED C072] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',680000000.00,'VND','2026-09-16','2026-12-23','2026-11-23',1,'Active','2026-08-27 08:24:00','2026-09-13 14:05:00'),
(344,'VM-2026-089','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED C073] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',1450000000.00,'VND','2026-09-04','2028-05-27','2028-04-27',1,'Active','2026-08-14 09:31:00','2026-08-31 14:05:00'),
(345,'VM-2026-090','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,124,'DM-LOG-01','[DEMO-SEED C074] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',3200000000.00,'VND','2026-08-23','2028-06-02','2028-05-03',1,'Active','2026-08-01 10:38:00','2026-08-18 14:05:00'),
(346,'VM-2026-091','Preventive Maintenance Service Agreement (Hợp đồng Dịch vụ Bảo trì Phòng ngừa)',3,2,131,'DM-CON-02','[DEMO-SEED C075] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',5800000000.00,'VND','2026-08-11','2026-12-26','2026-11-26',1,'Active','2026-07-19 11:45:00','2026-08-05 14:05:00'),
(347,'VM-2026-092','Digital Campaign Production Agreement (Hợp đồng Sản xuất Chiến dịch Số)',3,17,138,'DM-MKT-01','[DEMO-SEED C076] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',9400000000.00,'VND','2026-07-30','2026-12-27','2026-11-27',1,'Active','2026-07-06 12:52:00','2026-07-23 14:05:00'),
(348,'VM-2026-093','Payroll Processing Services Agreement (Hợp đồng Dịch vụ Xử lý Bảng lương)',3,16,145,'DM-FIN-01','[DEMO-SEED C077] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',17600000000.00,'VND','2025-05-08','2026-08-06',NULL,0,'Closed','2025-04-23 13:59:00','2025-05-13 15:18:00'),
(349,'VM-2026-094','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED C078] [DEMONSTRATION DATA] Fictional contract record generated for a training demonstration. All parties, values and dates are invented; this is not a real Vinamilk agreement and has no legal effect.',28400000000.00,'VND','2025-05-07','2026-08-05',NULL,0,'Closed','2025-04-22 14:06:00','2025-05-12 15:18:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=174 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractproposal`
--

LOCK TABLES `contractproposal` WRITE;
/*!40000 ALTER TABLE `contractproposal` DISABLE KEYS */;
INSERT INTO `contractproposal` VALUES
(1,'CP-2026-001','test',2,1,1,'VNM-104','test',1000000.00,'VND',NULL,NULL,'ContractCreated','ok',6,'2026-12-11 17:57:10','ok',1,'2026-12-11 17:57:48',30,'2026-12-11 17:56:35','2026-12-11 17:57:48','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-12-11 17:57:48',NULL),
(130,'CP-2026-002','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P01] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-12-06','2028-12-05','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',99,'2026-11-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-11-13 10:15:00',272,'2026-11-11 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-20 10:30:00','Demo conversion: both reviewers approved the request.'),
(131,'CP-2026-003','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P02] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-29','2029-11-28','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',100,'2026-11-10 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-11-07 10:15:00',273,'2026-11-04 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(132,'CP-2026-004','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED P03] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-22','2028-11-21','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',101,'2026-11-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-11-01 10:15:00',274,'2026-10-28 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(133,'CP-2026-005','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED P04] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-15','2029-11-14','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',102,'2026-10-29 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-10-26 10:15:00',275,'2026-10-21 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-11-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(134,'CP-2026-006','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED P05] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-08','2028-11-07','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',103,'2026-10-23 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-10-16 10:15:00',276,'2026-10-14 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-31 10:30:00','Demo conversion: both reviewers approved the request.'),
(135,'CP-2026-007','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED P06] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-11-01','2029-10-31','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',104,'2026-10-12 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-10-10 10:15:00',277,'2026-10-07 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-21 10:30:00','Demo conversion: both reviewers approved the request.'),
(136,'CP-2026-008','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED P07] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-25','2028-10-24','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',105,'2026-10-06 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-10-04 10:15:00',278,'2026-09-30 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-10 10:30:00','Demo conversion: both reviewers approved the request.'),
(137,'CP-2026-009','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED P08] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-18','2029-10-17','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',106,'2026-09-30 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-09-28 10:15:00',279,'2026-09-23 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-10-05 10:30:00','Demo conversion: both reviewers approved the request.'),
(138,'CP-2026-010','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P09] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-11','2028-10-10','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',99,'2026-09-24 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-09-18 10:15:00',280,'2026-09-16 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-30 10:30:00','Demo conversion: both reviewers approved the request.'),
(139,'CP-2026-011','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P10] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-10-04','2029-10-03','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',100,'2026-09-18 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-09-12 10:15:00',281,'2026-09-09 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-25 10:30:00','Demo conversion: both reviewers approved the request.'),
(140,'CP-2026-012','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED P11] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-27','2028-09-26','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',101,'2026-09-07 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-09-06 10:15:00',282,'2026-09-02 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-09-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(141,'CP-2026-013','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED P12] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-20','2029-09-19','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',102,'2026-09-01 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-08-31 10:15:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(142,'CP-2026-014','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED P13] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-13','2028-09-12','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',103,'2026-08-26 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-08-21 10:15:00',NULL,'2026-08-19 09:10:00','2026-08-31 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(143,'CP-2026-015','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED P14] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-09-06','2029-09-05','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',104,'2026-08-20 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-08-15 10:15:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(144,'CP-2026-016','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED P15] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-30','2028-08-29','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',105,'2026-08-14 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-08-09 10:15:00',NULL,'2026-08-05 09:10:00','2026-08-17 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(145,'CP-2026-017','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED P16] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-23','2029-08-22','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',106,'2026-08-03 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-08-03 10:15:00',NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(146,'CP-2026-018','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P17] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-16','2028-08-15','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',99,'2026-07-28 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-07-24 10:15:00',NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(147,'CP-2026-019','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P18] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-09','2029-08-08','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',100,'2026-07-22 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-07-18 10:15:00',NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(148,'CP-2026-020','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED P19] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-08-02','2028-08-01','FullyApproved','Demo review: counterparty has reviewed and accepts the proposed terms.',101,'2026-07-16 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-07-12 10:15:00',NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Approved','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(149,'CP-2026-021','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED P20] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-07-26','2029-07-25','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(150,'CP-2026-022','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED P21] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-12-06','2028-12-05','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(151,'CP-2026-023','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED P22] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-11-29','2029-11-28','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',85,'2026-11-07 11:00:00',NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(152,'CP-2026-024','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED P23] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-11-22','2028-11-21','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-28 09:10:00','2026-11-09 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(153,'CP-2026-025','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED P24] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-11-15','2029-11-14','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-21 09:10:00','2026-11-02 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(154,'CP-2026-026','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P25] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-11-08','2028-11-07','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',85,'2026-10-16 11:00:00',NULL,'2026-10-14 09:10:00','2026-10-26 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(155,'CP-2026-027','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P26] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-11-01','2029-10-31','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-07 09:10:00','2026-10-19 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(156,'CP-2026-028','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED P27] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-10-25','2028-10-24','PendingReview',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-30 09:10:00','2026-10-12 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(157,'CP-2026-029','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED P28] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-10-18','2029-10-17','PendingReview',NULL,NULL,NULL,'Demo review: Admin decision recorded; awaiting the counterparty review.',85,'2026-09-28 11:00:00',NULL,'2026-09-23 09:10:00','2026-10-05 16:00:00','Pending','Approved',1,NULL,NULL,NULL,NULL,NULL,NULL),
(158,'CP-2026-030','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED P29] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-10-11','2028-10-10','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-16 09:10:00','2026-12-11 21:29:42','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-27 09:20:00',89,NULL,NULL),
(159,'CP-2026-031','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED P30] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-10-04','2029-10-03','RevisionRequired',NULL,104,'2026-09-18 10:40:00','Demo comment: the estimated value requires an additional budget approval.',85,'2026-09-12 15:10:00',NULL,'2026-09-09 09:10:00','2026-09-21 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(160,'CP-2026-032','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED P31] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-09-27','2028-09-26','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-02 09:10:00','2026-12-11 21:29:42','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-09-10 09:20:00',93,NULL,NULL),
(161,'CP-2026-033','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED P32] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-09-20','2029-09-19','RevisionRequired',NULL,106,'2026-09-01 10:40:00','Demo comment: the estimated value requires an additional budget approval.',85,'2026-08-31 15:10:00',NULL,'2026-08-26 09:10:00','2026-09-07 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(162,'CP-2026-034','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P33] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-09-13','2028-09-12','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-19 09:10:00','2026-12-11 21:29:42','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-29 09:20:00',89,NULL,NULL),
(163,'CP-2026-035','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P34] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-09-06','2029-09-05','RevisionRequired',NULL,100,'2026-08-20 10:40:00','Demo comment: the estimated value requires an additional budget approval.',85,'2026-08-15 15:10:00',NULL,'2026-08-12 09:10:00','2026-08-24 16:00:00','Approved','RevisionRequired',1,'admin','Demo comment: the estimated value requires an additional budget approval.',NULL,NULL,NULL,NULL),
(164,'CP-2026-036','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,118,'DM-CON-01','[DEMO-SEED P35] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-08-30','2028-08-29','RevisionRequired','Demo comment: please clarify the delivery schedule and penalty clause.',NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-05 09:10:00','2026-12-11 21:29:42','Pending','Pending',2,'partner','Demo comment: please clarify the delivery schedule and penalty clause.','2026-08-17 09:20:00',91,NULL,NULL),
(165,'CP-2026-037','Sustainable Packaging Development Agreement (Hợp đồng Phát triển Bao bì Bền vững)',1,2,119,'DM-CON-02','[DEMO-SEED P36] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',1850000000.00,'VND','2026-08-23','2029-08-22','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 09:10:00','2026-08-10 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(166,'CP-2026-038','Primary Packaging Supply Agreement (Hợp đồng Cung ứng Bao bì Sơ cấp)',1,2,120,'DM-PRC-01','[DEMO-SEED P37] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',4200000000.00,'VND','2026-08-16','2028-08-15','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 09:10:00','2026-08-03 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(167,'CP-2026-039','Aseptic Carton Packaging Agreement (Hợp đồng Cung ứng Bao bì Vô trùng)',1,2,121,'DM-PRC-02','[DEMO-SEED P38] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',7600000000.00,'VND','2026-08-09','2029-08-08','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 09:10:00','2026-07-27 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(168,'CP-2026-040','Ocean Freight & Customs Clearance Agreement (Hợp đồng Vận tải Biển & Thông quan)',4,3,122,'DM-LOG-01','[DEMO-SEED P39] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',12800000000.00,'VND','2026-08-02','2028-08-01','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-08 09:10:00','2026-07-20 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(169,'CP-2026-041','Warehouse-to-Plant Transfer Agreement (Hợp đồng Trung chuyển Kho – Nhà máy)',4,3,123,'DM-LOG-02','[DEMO-SEED P40] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',23500000000.00,'VND','2026-07-26','2029-07-25','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-01 09:10:00','2026-07-13 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(170,'CP-2026-042','Raw Dairy Milk Supply Agreement (Hợp đồng Cung ứng Sữa tươi Nguyên liệu)',1,2,116,'DM-PRC-01','[DEMO-SEED P41] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',48000000000.00,'VND','2026-12-06','2028-12-05','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-11 09:10:00','2026-11-23 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(171,'CP-2026-043','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,117,'DM-PRC-02','[DEMO-SEED P42] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',92000000000.00,'VND','2026-11-29','2029-11-28','Withdrawn',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-04 09:10:00','2026-11-16 16:00:00','Pending','Pending',1,NULL,NULL,NULL,NULL,NULL,NULL),
(172,'CP-2026-044','Organic Alfalfa & Feed Supply Agreement (Hợp đồng Cung ứng Cỏ Alfalfa Hữu cơ)',1,2,116,'DM-PRC-02','[DEMO-SEED P43] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',26500000000.00,'VND','2026-06-30','2028-06-29','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',99,'2026-06-13 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-06-08 10:15:00',283,'2026-06-05 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-15 10:30:00','Demo conversion: both reviewers approved the request.'),
(173,'CP-2026-045','Fresh Milk Collection Agreement (Hợp đồng Thu gom Sữa tươi)',1,2,117,'DM-CON-01','[DEMO-SEED P44] [DEMONSTRATION DATA] Fictional contract request. All details are invented.',42000000000.00,'VND','2026-06-21','2029-06-20','ContractCreated','Demo review: counterparty has reviewed and accepts the proposed terms.',100,'2026-06-04 14:30:00','Demo review: request complies with procurement and legal guidelines.',85,'2026-05-30 10:15:00',284,'2026-05-27 09:10:00','2026-12-11 21:29:42','Approved','Approved',1,NULL,NULL,NULL,NULL,'2026-06-06 10:30:00','Demo conversion: both reviewers approved the request.');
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
) ENGINE=InnoDB AUTO_INCREMENT=483 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
(360,130,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-11 10:00:00'),
(361,130,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-13 11:11:00'),
(362,130,1,'PartnerApproved','Partner',99,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-16 12:22:00'),
(363,130,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P01\"}','2026-11-20 13:33:00'),
(364,131,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-04 10:00:00'),
(365,131,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-07 11:11:00'),
(366,131,1,'PartnerApproved','Partner',100,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-10 12:22:00'),
(367,131,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P02\"}','2026-11-15 13:33:00'),
(368,132,1,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P03\"}','2026-10-28 10:00:00'),
(369,132,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-01 11:11:00'),
(370,132,1,'PartnerApproved','Partner',101,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-04 12:22:00'),
(371,132,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P03\"}','2026-11-10 13:33:00'),
(372,133,1,'Submitted',NULL,92,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-21 10:00:00'),
(373,133,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-26 11:11:00'),
(374,133,1,'PartnerApproved','Partner',102,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P04\"}','2026-10-29 12:22:00'),
(375,133,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P04\"}','2026-11-05 13:33:00'),
(376,134,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-14 10:00:00'),
(377,134,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-16 11:11:00'),
(378,134,1,'PartnerApproved','Partner',103,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-23 12:22:00'),
(379,134,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P05\"}','2026-10-31 13:33:00'),
(380,135,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-07 10:00:00'),
(381,135,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-10 11:11:00'),
(382,135,1,'PartnerApproved','Partner',104,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-12 12:22:00'),
(383,135,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P06\"}','2026-10-21 13:33:00'),
(384,136,1,'Submitted',NULL,93,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P07\"}','2026-09-30 10:00:00'),
(385,136,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-04 11:11:00'),
(386,136,1,'PartnerApproved','Partner',105,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-06 12:22:00'),
(387,136,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P07\"}','2026-10-10 13:33:00'),
(388,137,1,'Submitted',NULL,94,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-23 10:00:00'),
(389,137,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-28 11:11:00'),
(390,137,1,'PartnerApproved','Partner',106,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P08\"}','2026-09-30 12:22:00'),
(391,137,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P08\"}','2026-10-05 13:33:00'),
(392,138,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-16 10:00:00'),
(393,138,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-18 11:11:00'),
(394,138,1,'PartnerApproved','Partner',99,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-24 12:22:00'),
(395,138,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P09\"}','2026-09-30 13:33:00'),
(396,139,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-09 10:00:00'),
(397,139,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-12 11:11:00'),
(398,139,1,'PartnerApproved','Partner',100,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-18 12:22:00'),
(399,139,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P10\"}','2026-09-25 13:33:00'),
(400,140,1,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-02 10:00:00'),
(401,140,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-06 11:11:00'),
(402,140,1,'PartnerApproved','Partner',101,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-07 12:22:00'),
(403,140,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P11\"}','2026-09-15 13:33:00'),
(404,141,1,'Submitted',NULL,92,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-26 10:00:00'),
(405,141,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P12\"}','2026-08-31 11:11:00'),
(406,141,1,'PartnerApproved','Partner',102,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P12\"}','2026-09-01 12:22:00'),
(407,142,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-19 10:00:00'),
(408,142,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-21 11:11:00'),
(409,142,1,'PartnerApproved','Partner',103,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P13\"}','2026-08-26 12:22:00'),
(410,143,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-12 10:00:00'),
(411,143,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-15 11:11:00'),
(412,143,1,'PartnerApproved','Partner',104,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P14\"}','2026-08-20 12:22:00'),
(413,144,1,'Submitted',NULL,93,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-05 10:00:00'),
(414,144,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-09 11:11:00'),
(415,144,1,'PartnerApproved','Partner',105,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P15\"}','2026-08-14 12:22:00'),
(416,145,1,'Submitted',NULL,94,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P16\"}','2026-07-29 10:00:00'),
(417,145,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 11:11:00'),
(418,145,1,'PartnerApproved','Partner',106,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P16\"}','2026-08-03 12:22:00'),
(419,146,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-22 10:00:00'),
(420,146,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-24 11:11:00'),
(421,146,1,'PartnerApproved','Partner',99,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P17\"}','2026-07-28 12:22:00'),
(422,147,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-15 10:00:00'),
(423,147,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-18 11:11:00'),
(424,147,1,'PartnerApproved','Partner',100,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P18\"}','2026-07-22 12:22:00'),
(425,148,1,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-08 10:00:00'),
(426,148,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-12 11:11:00'),
(427,148,1,'PartnerApproved','Partner',101,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P19\"}','2026-07-16 12:22:00'),
(428,149,1,'Submitted',NULL,92,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P20\"}','2026-07-01 10:00:00'),
(429,150,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P21\"}','2026-11-11 10:00:00'),
(430,151,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-04 10:00:00'),
(431,151,1,'AdminApproved','Admin',85,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P22\"}','2026-11-07 11:11:00'),
(432,152,1,'Submitted',NULL,93,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P23\"}','2026-10-28 10:00:00'),
(433,153,1,'Submitted',NULL,94,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P24\"}','2026-10-21 10:00:00'),
(434,154,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-14 10:00:00'),
(435,154,1,'AdminApproved','Admin',85,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P25\"}','2026-10-16 11:11:00'),
(436,155,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P26\"}','2026-10-07 10:00:00'),
(437,156,1,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P27\"}','2026-09-30 10:00:00'),
(438,157,1,'Submitted',NULL,92,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-23 10:00:00'),
(439,157,1,'AdminApproved','Admin',85,'Demo review: Admin decision recorded; awaiting the counterparty review.','{\"demo\":true,\"seed\":\"P28\"}','2026-09-28 11:11:00'),
(440,158,2,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-16 10:00:00'),
(441,158,2,'PartnerRevisionRequested','Partner',103,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 11:11:00'),
(442,158,2,'Resubmitted',NULL,89,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P29\"}','2026-09-27 12:22:00'),
(443,159,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-09 10:00:00'),
(444,159,1,'AdminRevisionRequested','Admin',85,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-12 11:11:00'),
(445,159,1,'PartnerApproved','Partner',104,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P30\"}','2026-09-18 12:22:00'),
(446,160,2,'Submitted',NULL,93,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-02 10:00:00'),
(447,160,2,'PartnerRevisionRequested','Partner',105,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 11:11:00'),
(448,160,2,'Resubmitted',NULL,93,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P31\"}','2026-09-10 12:22:00'),
(449,161,1,'Submitted',NULL,94,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-26 10:00:00'),
(450,161,1,'AdminRevisionRequested','Admin',85,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P32\"}','2026-08-31 11:11:00'),
(451,161,1,'PartnerApproved','Partner',106,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P32\"}','2026-09-01 12:22:00'),
(452,162,2,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-19 10:00:00'),
(453,162,2,'PartnerRevisionRequested','Partner',99,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 11:11:00'),
(454,162,2,'Resubmitted',NULL,89,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P33\"}','2026-08-29 12:22:00'),
(455,163,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-12 10:00:00'),
(456,163,1,'AdminRevisionRequested','Admin',85,'Demo comment: the estimated value requires an additional budget approval.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-15 11:11:00'),
(457,163,1,'PartnerApproved','Partner',100,'Counterparty decision recorded.','{\"demo\":true,\"seed\":\"P34\"}','2026-08-20 12:22:00'),
(458,164,2,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-05 10:00:00'),
(459,164,2,'PartnerRevisionRequested','Partner',101,'Demo comment: please clarify the delivery schedule and penalty clause.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 11:11:00'),
(460,164,2,'Resubmitted',NULL,91,'Request corrected and resubmitted; both decisions reset to Pending.','{\"demo\":true,\"seed\":\"P35\"}','2026-08-17 12:22:00'),
(461,165,1,'Submitted',NULL,92,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P36\"}','2026-07-29 10:00:00'),
(462,165,1,'Withdrawn',NULL,92,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P36\"}','2026-08-12 11:11:00'),
(463,166,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P37\"}','2026-07-22 10:00:00'),
(464,166,1,'Withdrawn',NULL,89,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P37\"}','2026-08-05 11:11:00'),
(465,167,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-15 10:00:00'),
(466,167,1,'Withdrawn',NULL,90,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P38\"}','2026-07-29 11:11:00'),
(467,168,1,'Submitted',NULL,93,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-08 10:00:00'),
(468,168,1,'Withdrawn',NULL,93,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P39\"}','2026-07-22 11:11:00'),
(469,169,1,'Submitted',NULL,94,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-01 10:00:00'),
(470,169,1,'Withdrawn',NULL,94,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P40\"}','2026-07-15 11:11:00'),
(471,170,1,'Submitted',NULL,89,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-11 10:00:00'),
(472,170,1,'Withdrawn',NULL,89,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P41\"}','2026-11-25 11:11:00'),
(473,171,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-04 10:00:00'),
(474,171,1,'Withdrawn',NULL,90,'Request withdrawn by the proposing staff member.','{\"demo\":true,\"seed\":\"P42\"}','2026-11-18 11:11:00'),
(475,172,1,'Submitted',NULL,90,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-05 10:00:00'),
(476,172,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-08 11:11:00'),
(477,172,1,'PartnerApproved','Partner',99,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-13 12:22:00'),
(478,172,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P43\"}','2026-06-15 13:33:00'),
(479,173,1,'Submitted',NULL,91,'Request submitted for independent Admin and External review.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-27 10:00:00'),
(480,173,1,'AdminApproved','Admin',85,'Demo review: request complies with procurement and legal guidelines.','{\"demo\":true,\"seed\":\"P44\"}','2026-05-30 11:11:00'),
(481,173,1,'PartnerApproved','Partner',100,'Demo review: counterparty has reviewed and accepts the proposed terms.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-04 12:22:00'),
(482,173,1,'ContractCreated',NULL,85,'Official contract created after both parties approved.','{\"demo\":true,\"seed\":\"P44\"}','2026-06-06 13:33:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(139,316,94,'InternalApproval','Internal','InProgress','[DEMO-SEED C045 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-06-24 09:30:00',NULL,NULL,NULL),
(140,317,98,'InternalApproval','Internal','InProgress','[DEMO-SEED C046 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-06-11 09:30:00',NULL,NULL,NULL),
(141,318,94,'InternalApproval','Internal','InProgress','[DEMO-SEED C047 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-29 09:30:00',NULL,NULL,NULL),
(142,319,95,'InternalApproval','Internal','InProgress','[DEMO-SEED C048 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-16 09:30:00',NULL,NULL,NULL),
(143,320,90,'InternalApproval','Internal','InProgress','[DEMO-SEED C049 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-05-03 09:30:00',NULL,NULL,NULL),
(144,321,91,'InternalApproval','Internal','InProgress','[DEMO-SEED C050 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-20 09:30:00',NULL,NULL,NULL),
(145,322,98,'InternalApproval','Internal','InProgress','[DEMO-SEED C051 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-04-07 09:30:00',NULL,NULL,NULL),
(146,323,93,'InternalApproval','Internal','InProgress','[DEMO-SEED C052 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-25 09:30:00',NULL,NULL,NULL),
(147,324,94,'InternalApproval','Internal','InProgress','[DEMO-SEED C053 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-03-12 09:30:00',NULL,NULL,NULL),
(148,325,91,'InternalApproval','Internal','InProgress','[DEMO-SEED C054 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-27 09:30:00',NULL,NULL,NULL),
(149,326,92,'InternalApproval','Internal','InProgress','[DEMO-SEED C055 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-14 09:30:00',NULL,NULL,NULL),
(150,327,98,'InternalApproval','Internal','InProgress','[DEMO-SEED C056 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-02-01 09:30:00',NULL,NULL,NULL),
(151,328,94,'InternalApproval','Internal','InProgress','[DEMO-SEED C057 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-19 09:30:00',NULL,NULL,NULL),
(152,329,93,'InternalApproval','Internal','InProgress','[DEMO-SEED C058 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-01-06 09:30:00',NULL,NULL,NULL),
(153,330,92,'InternalApproval','Internal','InProgress','[DEMO-SEED C059 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-24 09:30:00',NULL,NULL,NULL),
(154,331,89,'InternalApproval','Internal','InProgress','[DEMO-SEED C060 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-12-11 09:30:00',NULL,NULL,NULL),
(155,332,98,'InternalApproval','Internal','InProgress','[DEMO-SEED C061 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-28 09:30:00',NULL,NULL,NULL),
(156,333,97,'InternalApproval','Internal','InProgress','[DEMO-SEED C062 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2025-11-15 09:30:00',NULL,NULL,NULL),
(157,278,93,'InternalApproval','Internal','Completed','[DEMO-SEED C007 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-11-01 16:00:00'),
(158,279,94,'InternalApproval','Internal','Completed','[DEMO-SEED C008 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-27 16:00:00'),
(159,280,89,'InternalApproval','Internal','Completed','[DEMO-SEED C009 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-22 16:00:00'),
(160,281,90,'InternalApproval','Internal','Completed','[DEMO-SEED C010 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-30 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-17 16:00:00'),
(161,282,91,'InternalApproval','Internal','Completed','[DEMO-SEED C011 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-07 16:00:00'),
(162,291,89,'InternalApproval','Internal','Completed','[DEMO-SEED C020 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-27 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-14 16:00:00'),
(163,292,90,'InternalApproval','Internal','Completed','[DEMO-SEED C021 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-09-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-10-12 16:00:00'),
(164,272,89,'InternalApproval','Internal','Completed','[DEMO-SEED C001 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-25 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-12-12 16:00:00'),
(165,273,90,'InternalApproval','Internal','Completed','[DEMO-SEED C002 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-20 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-12-07 16:00:00'),
(166,274,91,'InternalApproval','Internal','Completed','[DEMO-SEED C003 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-15 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-12-02 16:00:00'),
(167,275,92,'InternalApproval','Internal','Completed','[DEMO-SEED C004 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-10 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-11-27 16:00:00'),
(168,276,89,'InternalApproval','Internal','Completed','[DEMO-SEED C005 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-11-05 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-11-22 16:00:00'),
(169,277,90,'InternalApproval','Internal','Completed','[DEMO-SEED C006 CR-IA] [DEMO] Internal approval workflow for a demonstration contract.','2026-10-26 09:30:00','Demo workflow completed: legal review and manager approval satisfied.',85,'2026-11-12 16:00:00'),
(170,272,89,'Supplement','Counterparty','Pending','[DEMO-SEED C001 CR-1] [DEMO] Supplement change request created for the demonstration.','2026-12-30 10:00:00',NULL,NULL,NULL),
(171,273,90,'Revision','Internal','InProgress','[DEMO-SEED C002 CR-2] [DEMO] Revision change request created for the demonstration.','2026-12-29 10:00:00',NULL,NULL,NULL),
(172,274,91,'ExternalReview','Counterparty','Completed','[DEMO-SEED C003 CR-3] [DEMO] ExternalReview change request created for the demonstration.','2026-12-28 10:00:00','Demo completion: supporting documents received.',85,'2027-01-03 15:00:00'),
(173,275,92,'Supplement','Internal','Cancelled','[DEMO-SEED C004 CR-4] [DEMO] Supplement change request created for the demonstration.','2026-12-27 10:00:00',NULL,NULL,NULL),
(174,276,89,'Revision','Counterparty','Pending','[DEMO-SEED C005 CR-5] [DEMO] Revision change request created for the demonstration.','2026-12-26 10:00:00',NULL,NULL,NULL),
(175,277,90,'ExternalReview','Internal','InProgress','[DEMO-SEED C006 CR-6] [DEMO] ExternalReview change request created for the demonstration.','2026-12-20 10:00:00',NULL,NULL,NULL),
(176,283,90,'Supplement','Counterparty','Completed','[DEMO-SEED C012 CR-7] [DEMO] Supplement change request created for the demonstration.','2026-08-23 10:00:00','Demo completion: supporting documents received.',85,'2026-08-29 15:00:00'),
(177,284,91,'Revision','Internal','Cancelled','[DEMO-SEED C013 CR-8] [DEMO] Revision change request created for the demonstration.','2026-08-18 10:00:00',NULL,NULL,NULL),
(178,285,92,'ExternalReview','Counterparty','Pending','[DEMO-SEED C014 CR-9] [DEMO] ExternalReview change request created for the demonstration.','2026-08-13 10:00:00',NULL,NULL,NULL),
(179,286,89,'Supplement','Internal','InProgress','[DEMO-SEED C015 CR-10] [DEMO] Supplement change request created for the demonstration.','2026-08-08 10:00:00',NULL,NULL,NULL),
(180,287,90,'Revision','Counterparty','Completed','[DEMO-SEED C016 CR-11] [DEMO] Revision change request created for the demonstration.','2026-08-03 10:00:00','Demo completion: supporting documents received.',85,'2026-08-09 15:00:00'),
(181,288,91,'ExternalReview','Internal','Cancelled','[DEMO-SEED C017 CR-12] [DEMO] ExternalReview change request created for the demonstration.','2026-07-29 10:00:00',NULL,NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=696 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(532,518,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_MainContract_v1_DEMO.pdf',1054896,'b62e2f48dd54497e477e6019dc1f35a65fdf09c0ab432f1137f965bedc858525',89,'Demo initial version.',1,'2026-11-26 12:00:00'),
(533,519,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_FoodSafetyCert_v1_DEMO.pdf',1054963,'f956b3d86b5bb9e8bb46681ddfe30e8747cdd7257fe6fb2fc7afbaf6209d5a0b',89,'Demo supporting document.',1,'2026-12-04 15:30:00'),
(534,520,1,'/storage/demo_seed/contracts/VM-2026-017/VM-2026-017_BankGuarantee_v1_DEMO.pdf',1054908,'8ff03957b5abd5b5dfaa631a6f8527c09593ed6e5bb9bb41c61b83b6673a1479',89,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(535,521,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_MainContract_v1_DEMO.pdf',1054980,'ba51cc89d47b8aee3e3a04e4c0a88a8147c5982c2ad65d72f1844b4077fb3991',90,'Demo initial version.',1,'2026-11-21 12:00:00'),
(536,522,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_BankGuarantee_v1_DEMO.pdf',1054983,'2f18ecc270a8ad161ef4b7ce925aa53727ddd42cf5e51e5b14506c81a3845e7f',90,'Demo supporting document.',1,'2026-11-29 15:30:00'),
(537,523,1,'/storage/demo_seed/contracts/VM-2026-018/VM-2026-018_Other_v1_DEMO.pdf',1054967,'dbfaaa030c50f5a06aed753999268a4370aabaf431eb45dc315ccf0249930544',90,'Demo supporting document.',1,'2026-12-05 15:30:00'),
(538,524,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_MainContract_v1_DEMO.pdf',1054985,'1898d6ed70048448dcf1ceede397d5a3f839d6a24a0af9adb06e13849cf79aa3',91,'Demo initial version.',1,'2026-11-16 12:00:00'),
(539,525,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_Other_v1_DEMO.pdf',1055004,'a18069e379f9a6f56617881af634b43a2a4f8fe7a1bad22c708d4d87d951cddc',91,'Demo supporting document.',1,'2026-11-24 15:30:00'),
(540,526,1,'/storage/demo_seed/contracts/VM-2026-019/VM-2026-019_Appendix_v1_DEMO.pdf',1055008,'be227b1dc6719615c5a5b6cfaf4abf2f02441cf35a20a55def9b9df20762f80d',91,'Demo supporting document.',1,'2026-11-30 15:30:00'),
(541,527,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_MainContract_v1_DEMO.pdf',1054837,'476796533cb89f85ccb0e9d7c399b96d52b3b2a11883f123edb46a2b46b3e14b',92,'Demo initial version.',1,'2026-11-11 12:00:00'),
(542,528,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_Appendix_v1_DEMO.pdf',1054812,'175f69298f10a8beab11fe7d298cb1fcd9d9011f91811254fdb2e88bf382f6ff',92,'Demo supporting document.',1,'2026-11-19 15:30:00'),
(543,529,1,'/storage/demo_seed/contracts/VM-2026-020/VM-2026-020_CargoInsurance_v1_DEMO.pdf',1054876,'920802eeae329d5e7e46ffe6b319b1bf251b81fafaf07087bdd9ecec0e0e527c',92,'Demo supporting document.',1,'2026-11-25 15:30:00'),
(544,530,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_MainContract_v1_DEMO.pdf',1054858,'87bcd711cce760033b59555c6ebfbfe3e548c1d32e397275079340d38d73870f',89,'Demo initial version.',1,'2026-11-06 12:00:00'),
(545,531,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_CargoInsurance_v1_DEMO.pdf',1054933,'debc049f03a76f58d5ea8ea56affc0e2ccd1ef3562179861173b68c9a3eb5ca2',89,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(546,532,1,'/storage/demo_seed/contracts/VM-2026-021/VM-2026-021_FoodSafetyCert_v1_DEMO.pdf',1054890,'7f0a42c04154656f7583885fc0ddf315f58417f273262d018add0640f1cc2ab6',89,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(547,533,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_MainContract_v1_DEMO.pdf',1054854,'92951efd01a1e55677fda1963739b88bca1355679b3bbd2a719ad378a79bf035',90,'Demo initial version.',1,'2026-10-27 12:00:00'),
(548,534,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_FoodSafetyCert_v1_DEMO.pdf',1054886,'4e7e09751fa3ce1e5e3b1ce9b2a981b0d62c94415769335aeae43533721f4e49',90,'Demo supporting document.',1,'2026-11-04 15:30:00'),
(549,535,1,'/storage/demo_seed/contracts/VM-2026-022/VM-2026-022_BankGuarantee_v1_DEMO.pdf',1054854,'2d7ab8cab34f71be4f79fd0adc86609a7696a164f5d3e00bdaa4b8f396e1b9cb',90,'Demo supporting document.',1,'2026-11-10 15:30:00'),
(550,536,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_MainContract_v1_DEMO.pdf',1054852,'acb4354ca4e6c353a84efb36658538dde38b0ad55e5955bf3d74cdea381748b6',93,'Demo initial version.',1,'2026-10-16 12:00:00'),
(551,537,1,'/storage/demo_seed/contracts/VM-2026-023/VM-2026-023_BankGuarantee_v1_DEMO.pdf',1054862,'1996cb8967eb15d42625034d124a9acbf89267c75281fb84fbfa42fc179e8947',93,'Demo supporting document.',1,'2026-10-24 15:30:00'),
(552,538,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_MainContract_v1_DEMO.pdf',1054958,'09729fa11571691054f872cc3648ebbabf7edac3edcbabdb369bae397e03766d',94,'Demo initial version.',1,'2026-10-11 12:00:00'),
(553,539,1,'/storage/demo_seed/contracts/VM-2026-024/VM-2026-024_Other_v1_DEMO.pdf',1054930,'e84b95da6352ef760db829d6e06410bb91e350ffb7942161398b981013e1731b',94,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(554,540,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_MainContract_v1_DEMO.pdf',1054904,'dacc5fe8d235e489fbc03103e41d62461522a7979d400e820e873f0b031dcc8d',89,'Demo initial version.',1,'2026-10-06 12:00:00'),
(555,541,1,'/storage/demo_seed/contracts/VM-2026-025/VM-2026-025_Appendix_v1_DEMO.pdf',1054927,'fa35dfe5f20b7e199b106406c83395c28ce41f55cb2a1cc5ea51f210046a3973',89,'Demo supporting document.',1,'2026-10-14 15:30:00'),
(556,542,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_MainContract_v1_DEMO.pdf',1054965,'0ecbcbd6d697418b990b0f7746d919fddf4e43317f3f2e32cd36019fae09852e',90,'Demo initial version.',1,'2026-10-01 12:00:00'),
(557,543,1,'/storage/demo_seed/contracts/VM-2026-026/VM-2026-026_CargoInsurance_v1_DEMO.pdf',1055020,'6006eed8e84425a378f2b24c0fa5cd112b548df0f30d60e56f73a207560f39aa',90,'Demo supporting document.',1,'2026-10-09 15:30:00'),
(558,544,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_MainContract_v1_DEMO.pdf',1055016,'2927eeda5565bea6b8ad297904e9237589aeea8620fa0a9542e41064d443926e',91,'Demo initial version.',1,'2026-09-21 12:00:00'),
(559,545,1,'/storage/demo_seed/contracts/VM-2026-027/VM-2026-027_FoodSafetyCert_v1_DEMO.pdf',1055060,'15c81948e5abe5606d5d94209e9d1da3a9324f86b87032b7030b60d0430f9cda',91,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(560,546,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_MainContract_v1_DEMO.pdf',1054928,'a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5',90,'Demo initial version.',1,'2026-06-21 12:00:00'),
(561,547,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_BankGuarantee_v1_DEMO.pdf',1054931,'526d9e40fe60553045884eba98eb9bc96c6d6c2f2609db0645de21f3f14a074d',90,'Demo supporting document.',1,'2026-06-29 15:30:00'),
(562,548,1,'/storage/demo_seed/contracts/VM-2026-028/VM-2026-028_Other_v1_DEMO.pdf',1054938,'6dbc47aa89dc953bd87bd8e07cba2025082f2e842cc4e65e9de2ff77e60c73ad',90,'Demo supporting document.',1,'2026-07-05 15:30:00'),
(563,549,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_MainContract_v1_DEMO.pdf',1054948,'9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865',91,'Demo initial version.',1,'2026-06-12 12:00:00'),
(564,550,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_Other_v1_DEMO.pdf',1054944,'8f2f31a2fa0c964c7c9f2f051cb02e022f6444b9492d87223a64473e516f56b3',91,'Demo supporting document.',1,'2026-06-20 15:30:00'),
(565,551,1,'/storage/demo_seed/contracts/VM-2026-029/VM-2026-029_Appendix_v1_DEMO.pdf',1054948,'7f837e1cdb84889d33106514b7cad1c53d30f8224aa4effba6a010cc3eda0e65',91,'Demo supporting document.',1,'2026-06-26 15:30:00'),
(566,552,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_MainContract_v1_DEMO.pdf',1054962,'59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a',92,'Demo initial version.',1,'2026-06-03 12:00:00'),
(567,553,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_Appendix_v1_DEMO.pdf',1054985,'027f9a5f9362f4f3c2fcfed8d611957d83954529243510a867e954a863a57a0f',92,'Demo supporting document.',1,'2026-06-11 15:30:00'),
(568,554,1,'/storage/demo_seed/contracts/VM-2026-030/VM-2026-030_CargoInsurance_v1_DEMO.pdf',1055049,'dd66b25f7b56bc6fac4c24277ab4a223d888923e95057d101a9e8c54f57f8947',92,'Demo supporting document.',1,'2026-06-17 15:30:00'),
(569,555,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_MainContract_v1_DEMO.pdf',1054824,'be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff',89,'Demo initial version.',1,'2026-05-25 12:00:00'),
(570,556,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_CargoInsurance_v1_DEMO.pdf',1054853,'25a2617c711b4f3f33d77784b1045e52a48dd947e2fa1a0dea2fe9ef336a82f5',89,'Demo supporting document.',1,'2026-06-02 15:30:00'),
(571,557,1,'/storage/demo_seed/contracts/VM-2026-031/VM-2026-031_FoodSafetyCert_v1_DEMO.pdf',1054856,'761a78fbc126283faeb6bd47c8d6a1f6f0925c57a4bb199e04dfca4a218158ba',89,'Demo supporting document.',1,'2026-06-08 15:30:00'),
(572,558,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_MainContract_v1_DEMO.pdf',1054881,'22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961',90,'Demo initial version.',1,'2026-05-16 12:00:00'),
(573,559,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_FoodSafetyCert_v1_DEMO.pdf',1054936,'7f1005c9e96fff8dd427c82a79c189414b1199d20bb4aaf8e950023689b6b285',90,'Demo supporting document.',1,'2026-05-24 15:30:00'),
(574,560,1,'/storage/demo_seed/contracts/VM-2026-032/VM-2026-032_BankGuarantee_v1_DEMO.pdf',1054881,'ab59638fac555a3686a951a1219e3882d72a17d88d3c44549fb6cc866e8ef782',90,'Demo supporting document.',1,'2026-05-30 15:30:00'),
(575,561,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_MainContract_v1_DEMO.pdf',1054872,'6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba',91,'Demo initial version.',1,'2026-05-07 12:00:00'),
(576,562,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_BankGuarantee_v1_DEMO.pdf',1054877,'1f66c928a38b22f8b57b378794bedbdee911a095652da6cf6335151e974f1159',91,'Demo supporting document.',1,'2026-05-15 15:30:00'),
(577,563,1,'/storage/demo_seed/contracts/VM-2026-033/VM-2026-033_Other_v1_DEMO.pdf',1054838,'7c87dfd5242fde1c4ea8f4d68ccbd2867320227d8c0f09a4705c73f826513fbb',91,'Demo supporting document.',1,'2026-05-21 15:30:00'),
(578,564,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_MainContract_v1_DEMO.pdf',1054889,'75ccfc625f8432c8fd9ccc53bb9d1fb8e76750fe66ec9b2cc3b9cc29a7a81aec',94,'Demo initial version.',1,'2026-04-28 12:00:00'),
(579,565,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_Other_v1_DEMO.pdf',1054838,'b9f3e8d9f9dd2e5d2a5cb68bd58c756a4955075e5dba5e2aa30735381054a42a',94,'Demo supporting document.',1,'2026-05-06 15:30:00'),
(580,566,1,'/storage/demo_seed/contracts/VM-2026-034/VM-2026-034_Appendix_v1_DEMO.pdf',1054842,'29dc5b75d0f8a500fc1d5aed9524a4445618b9d463605f3f794fc90e7dc444c8',94,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(581,567,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_MainContract_v1_DEMO.pdf',1054989,'57e1d342788be4421b486116bafea088e9f14fb8595cfbaa8bc3cd5d81d19d43',93,'Demo initial version.',1,'2026-04-19 12:00:00'),
(582,568,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_Appendix_v1_DEMO.pdf',1054949,'e971313b1193c8f452408f423df177fce67d2e41ad7a21a7c48c4070791f392b',93,'Demo supporting document.',1,'2026-04-27 15:30:00'),
(583,569,1,'/storage/demo_seed/contracts/VM-2026-035/VM-2026-035_CargoInsurance_v1_DEMO.pdf',1054967,'7a2b06d17cb7fb8b8f78be8ad144771fdfb7a91dafb59a515a1a6ec1854ed957',93,'Demo supporting document.',1,'2026-05-03 15:30:00'),
(584,570,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_MainContract_v1_DEMO.pdf',1054927,'b535eac1b9ce451bb619f9c7bf8f19ab468598b776247bb369c30af8273297d7',89,'Demo initial version.',1,'2026-09-28 12:00:00'),
(585,571,1,'/storage/demo_seed/contracts/VM-2026-036/VM-2026-036_CargoInsurance_v1_DEMO.pdf',1054945,'724c2955e2bccdf5e236633fbb1e8611c45f24f5296d689d63a45acfd615f38e',89,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(586,572,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_MainContract_v1_DEMO.pdf',1055011,'8a8eb39604c97eb08384f96a3463f2cffc4731a4ebeba99da060eff339d765da',90,'Demo initial version.',1,'2026-09-26 12:00:00'),
(587,573,1,'/storage/demo_seed/contracts/VM-2026-037/VM-2026-037_FoodSafetyCert_v1_DEMO.pdf',1055023,'dd0ba11b2b10531bd4d7953253a35baa9266b08a18246bf870752ec7d4e65185',90,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(588,574,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_MainContract_v1_DEMO.pdf',1055039,'44e0c9e03a2788d040107edb0eaadc5d7a230556b84be1919376e7b721a703d0',91,'Demo initial version.',1,'2026-09-24 12:00:00'),
(589,575,1,'/storage/demo_seed/contracts/VM-2026-038/VM-2026-038_BankGuarantee_v1_DEMO.pdf',1055005,'dca146ffda272e2cb91c97e991ff993a1945fba789d30e6558c696dd3ea76b62',91,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(590,576,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_MainContract_v1_DEMO.pdf',1054868,'71d9e296b11802b1f5532e720ba828770ec40ebff41c84a5ba0e4d6afe63f2e8',92,'Demo initial version.',1,'2026-09-22 12:00:00'),
(591,577,1,'/storage/demo_seed/contracts/VM-2026-039/VM-2026-039_Other_v1_DEMO.pdf',1054816,'8f147c6f3dca592c3de60fbcb529e2f10a0e1572418d3fec03efc63f1b9eeb4b',92,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(592,578,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_MainContract_v1_DEMO.pdf',1054904,'0c7adfbc28c48e4b2f921d8e2a0099186986621a99fbe5121f5d7c4261e137ec',89,'Demo initial version.',1,'2026-09-20 12:00:00'),
(593,579,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_Appendix_v1_DEMO.pdf',1054938,'e941d5bc5bbc6c65aa85a3bf961347bf47097099f291dd46688db97397896797',89,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(594,580,1,'/storage/demo_seed/contracts/VM-2026-040/VM-2026-040_CargoInsurance_v1_DEMO.pdf',1054933,'4567e926662667bec6ff1af12f75c5b97ff92b5b4b32c3a3e24086045430c3b4',89,'Demo supporting document.',1,'2026-10-04 15:30:00'),
(595,581,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_MainContract_v1_DEMO.pdf',1054900,'af44b20651bd82659afe17a6247f2511ceeb99be060f77afcec5b9167adb1b90',90,'Demo initial version.',1,'2026-09-18 12:00:00'),
(596,582,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_CargoInsurance_v1_DEMO.pdf',1054929,'004468bf16d6d980c25afe055b1699370978f96f8eae0cbae23d707d52dbcf00',90,'Demo supporting document.',1,'2026-09-26 15:30:00'),
(597,583,1,'/storage/demo_seed/contracts/VM-2026-041/VM-2026-041_FoodSafetyCert_v1_DEMO.pdf',1054886,'1bd646d69100fd71f977847bc5767a367de1ea43f9552e052c54f256b972a1ba',90,'Demo supporting document.',1,'2026-10-02 15:30:00'),
(598,584,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_MainContract_v1_DEMO.pdf',1054890,'d300ace61f70bf2a89a52d5b6be046e4c6d764fc1b39e4456bad7dcc0e2e604b',93,'Demo initial version.',1,'2026-09-16 12:00:00'),
(599,585,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_FoodSafetyCert_v1_DEMO.pdf',1054886,'76b9bb11a23271c126833c59dbf007871fa9fdde4ac97b2e951aed96b10e7279',93,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(600,586,1,'/storage/demo_seed/contracts/VM-2026-042/VM-2026-042_BankGuarantee_v1_DEMO.pdf',1054877,'aadef88f559d5408d8d6b7a8ff791f502b7ae72eb0a7c19fe5bb23133a8ed8e5',93,'Demo supporting document.',1,'2026-09-30 15:30:00'),
(601,587,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_MainContract_v1_DEMO.pdf',1054973,'d6216fd13d315586462bbb58a55dc31893af59090189a3ef8aa1e50fde038a16',94,'Demo initial version.',1,'2026-09-14 12:00:00'),
(602,588,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_BankGuarantee_v1_DEMO.pdf',1054961,'4869faa25651db8188f5bd544dfbad9355e2a9cc7417e87db6dfe04a7d06c875',94,'Demo supporting document.',1,'2026-09-22 15:30:00'),
(603,589,1,'/storage/demo_seed/contracts/VM-2026-043/VM-2026-043_Other_v1_DEMO.pdf',1054945,'3efb8f481b0f4b0dfcdf189914275d0e4882cf676c6c90f2ad5b0ecf845e3c6f',94,'Demo supporting document.',1,'2026-09-28 15:30:00'),
(604,590,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_MainContract_v1_DEMO.pdf',1054927,'d62901002c0f6fab2daeecf1b926764d2160b5e0c10b153464526b270c6235f8',89,'Demo initial version.',1,'2026-09-12 12:00:00'),
(605,591,1,'/storage/demo_seed/contracts/VM-2026-044/VM-2026-044_Other_v1_DEMO.pdf',1054923,'380968fe2c79911034f275118263ced2b77524f4b383b24d2e1b5f91ae988844',89,'Demo supporting document.',1,'2026-09-20 15:30:00'),
(606,592,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_MainContract_v1_DEMO.pdf',1054927,'264660abeb47bee5c966bc784c70c739e50e6729f0c5496a9acbfcabd3f78eab',90,'Demo initial version.',1,'2026-09-10 12:00:00'),
(607,593,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_Appendix_v1_DEMO.pdf',1054961,'6a0f8f7eb8b85a3825892f2c86ee83af1c8911507b21536f823ba68b92b82615',90,'Demo supporting document.',1,'2026-09-18 15:30:00'),
(608,594,1,'/storage/demo_seed/contracts/VM-2026-045/VM-2026-045_CargoInsurance_v1_DEMO.pdf',1054979,'d8ec5daa4aa0243ee98a516799dd33a9c10e6eb2d55f80e6f470ce97526d1a59',90,'Demo supporting document.',1,'2026-09-24 15:30:00'),
(609,595,1,'/storage/demo_seed/contracts/VM-2026-046/VM-2026-046_MainContract_v1_DEMO.pdf',1054886,'ebf22b1b57e939ee248d03202175b681b6b29ba70937db64866c870ca8b7339b',93,'Demo initial version.',1,'2025-11-12 12:00:00'),
(610,596,1,'/storage/demo_seed/contracts/VM-2026-047/VM-2026-047_MainContract_v1_DEMO.pdf',1054990,'50501e4669edaa5d19de433a947aae0991cdabfa6665b4f81bf347694d25d812',92,'Demo initial version.',1,'2025-10-30 12:00:00'),
(611,597,1,'/storage/demo_seed/contracts/VM-2026-048/VM-2026-048_MainContract_v1_DEMO.pdf',1055008,'47d89d4bc3cefa48dbccf761f528279a28439bfeaeb9a0cbab4c916447fcf100',96,'Demo initial version.',1,'2025-10-17 12:00:00'),
(612,598,1,'/storage/demo_seed/contracts/VM-2026-049/VM-2026-049_MainContract_v1_DEMO.pdf',1054919,'977188309d277143794b2c503a5e55dce30ac7b110b05492dc5f78b712d7fee1',97,'Demo initial version.',1,'2026-11-28 12:00:00'),
(613,599,1,'/storage/demo_seed/contracts/VM-2026-050/VM-2026-050_MainContract_v1_DEMO.pdf',1054892,'af3f2742330e897287d449eda4a1cf21dd790431feb7a3c2879e0749b6b6de42',91,'Demo initial version.',1,'2026-11-15 12:00:00'),
(614,600,1,'/storage/demo_seed/contracts/VM-2026-051/VM-2026-051_MainContract_v1_DEMO.pdf',1054946,'f46a62e3defa76b1e0c376dcdac7f87729f972217b35833ced4121d6e0a64ceb',94,'Demo initial version.',1,'2026-11-02 12:00:00'),
(615,601,1,'/storage/demo_seed/contracts/VM-2026-052/VM-2026-052_MainContract_v1_DEMO.pdf',1054947,'d0678bba624f97d9265136ed1abb8acbd4e76d2425eb5637c22d693246c077f8',89,'Demo initial version.',1,'2026-10-20 12:00:00'),
(616,602,1,'/storage/demo_seed/contracts/VM-2026-053/VM-2026-053_MainContract_v1_DEMO.pdf',1054886,'f7cabb96044fde851efd720bd64f04b47f1b70c19b3d0ce837102891c4c7509f',96,'Demo initial version.',1,'2026-10-07 12:00:00'),
(617,603,1,'/storage/demo_seed/contracts/VM-2026-054/VM-2026-054_MainContract_v1_DEMO.pdf',1055023,'98ae2e9687c9fdef85973df36eb76c96685439519bcd389ec96778f24308fabb',97,'Demo initial version.',1,'2026-09-24 12:00:00'),
(618,604,1,'/storage/demo_seed/contracts/VM-2026-055/VM-2026-055_MainContract_v1_DEMO.pdf',1054967,'6c029e84a99f14d86fab5d8be64bf1a92c8e5bcfd036f5f18b0cbb9151ae70c2',92,'Demo initial version.',1,'2026-09-11 12:00:00'),
(619,605,1,'/storage/demo_seed/contracts/VM-2026-056/VM-2026-056_MainContract_v1_DEMO.pdf',1054936,'ea1317238810083469d77cb91bcffbc310d42f2fac6270ef258eda58b7763db1',93,'Demo initial version.',1,'2026-08-29 12:00:00'),
(620,606,1,'/storage/demo_seed/contracts/VM-2026-057/VM-2026-057_MainContract_v1_DEMO.pdf',1055022,'eb86f8c3c9bf2a0ba3eb6914c4033bca80f60ae5310ba6683875de67f690594e',90,'Demo initial version.',1,'2026-08-16 12:00:00'),
(621,607,1,'/storage/demo_seed/contracts/VM-2026-058/VM-2026-058_MainContract_v1_DEMO.pdf',1054922,'e8df0fb17d53cc9080c0c6fb1b18cc90d55e7b8bdbc2fd872ec2b4786f420d4e',96,'Demo initial version.',1,'2026-08-03 12:00:00'),
(622,608,1,'/storage/demo_seed/contracts/VM-2026-059/VM-2026-059_MainContract_v1_DEMO.pdf',1054925,'4b9fdc415dc324b7a94d044eb3edd19522842fb2875d8b074775b50b577e694b',95,'Demo initial version.',1,'2026-07-21 12:00:00'),
(623,609,1,'/storage/demo_seed/contracts/VM-2026-060/VM-2026-060_MainContract_v1_DEMO.pdf',1055004,'e17e7114357b45c58720cc567c9dab04bc7002a14d59564fbadb609df589dcb7',89,'Demo initial version.',1,'2026-07-08 12:00:00'),
(624,610,1,'/storage/demo_seed/contracts/VM-2026-061/VM-2026-061_MainContract_v1_DEMO.pdf',1054937,'1a943b442dbe86848be8e64c9bbfb71c3e3d29b1250bdf9ffe5fc2c8a56da278',94,'Demo initial version.',1,'2026-06-25 12:00:00'),
(625,611,1,'/storage/demo_seed/contracts/VM-2026-062/VM-2026-062_MainContract_v1_DEMO.pdf',1054836,'71a3b1157ceca43c572c8b21b7910cf59f6881b40d2c095ed749e13cf6ddbd24',98,'Demo initial version.',1,'2026-06-12 12:00:00'),
(626,612,1,'/storage/demo_seed/contracts/VM-2026-063/VM-2026-063_MainContract_v1_DEMO.pdf',1054761,'843d21a1733ca44f6a6f45368490603a1bad106aae95bbaf4797185cb7a9110a',94,'Demo initial version.',1,'2026-05-30 12:00:00'),
(627,613,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_MainContract_v1_DEMO.pdf',1054979,'37a4159058addf0cd490d17a635663d3b6d49b7d780589ca28e9f8f8e7b136bf',95,'Demo initial version.',1,'2026-05-17 12:00:00'),
(628,614,1,'/storage/demo_seed/contracts/VM-2026-064/VM-2026-064_Other_v1_DEMO.pdf',1054904,'902a4d4cdeb021b13baebd132d8ad4a086900852bdadf287df2ca6d654813225',95,'Demo supporting document.',1,'2026-05-25 15:30:00'),
(629,615,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_MainContract_v1_DEMO.pdf',1054883,'b88a375a8de3e8fa758925c815ba156444929b95fe441bd7b9db74d940b89f0b',90,'Demo initial version.',1,'2026-05-04 12:00:00'),
(630,616,1,'/storage/demo_seed/contracts/VM-2026-065/VM-2026-065_Appendix_v1_DEMO.pdf',1054848,'08c8b1858dd95a4b03d5c163ee43c6fa4198f0ec790c84c29fd6a13dbe3fa20d',90,'Demo supporting document.',1,'2026-05-12 15:30:00'),
(631,617,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_MainContract_v1_DEMO.pdf',1054868,'507a0f25a936353f659ec8b105f5253808aaa07ae3f2bdb739776787b1c8d896',91,'Demo initial version.',1,'2026-04-21 12:00:00'),
(632,618,1,'/storage/demo_seed/contracts/VM-2026-066/VM-2026-066_CargoInsurance_v1_DEMO.pdf',1054959,'f4f7f3d26bb97875df54d5d69378b279406a2d5ef8540f5a425590c0d910991c',91,'Demo supporting document.',1,'2026-04-29 15:30:00'),
(633,619,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_MainContract_v1_DEMO.pdf',1054953,'8cb8fff69917556fd087072fc8ff07fb9bf1c055ae4dbbf6e7d917f22d8ff304',98,'Demo initial version.',1,'2026-04-08 12:00:00'),
(634,620,1,'/storage/demo_seed/contracts/VM-2026-067/VM-2026-067_FoodSafetyCert_v1_DEMO.pdf',1054962,'a35fd5a319aab42bd1ba538f0d192fd54ae789da2e3ad0de4808c526b09b49d5',98,'Demo supporting document.',1,'2026-04-16 15:30:00'),
(635,621,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_MainContract_v1_DEMO.pdf',1054894,'8169c2f98fb71c151dd8f5de141fe2d62855629785867235ee67bcd6006c1ca5',93,'Demo initial version.',1,'2026-03-26 12:00:00'),
(636,622,1,'/storage/demo_seed/contracts/VM-2026-068/VM-2026-068_BankGuarantee_v1_DEMO.pdf',1054924,'cd7eb6088e08ea7dcf7e78603e7d099c17c5bdaf0386b4f479e460b66a1ec487',93,'Demo supporting document.',1,'2026-04-03 15:30:00'),
(637,623,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_MainContract_v1_DEMO.pdf',1054934,'b720160ec1a288a5ed7c81bb2c0f6608734c02f6589d5fea9bd23afca6e1ff76',94,'Demo initial version.',1,'2026-03-13 12:00:00'),
(638,624,1,'/storage/demo_seed/contracts/VM-2026-069/VM-2026-069_Other_v1_DEMO.pdf',1054910,'13214a6e4520c35952633d876526a7f41a663f530f6918c1f1c850fd0483516d',94,'Demo supporting document.',1,'2026-03-21 15:30:00'),
(639,625,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_MainContract_v1_DEMO.pdf',1054912,'eb0ca62f1cd6ac21549dc98ae356e93c213fa541fc5fd8d8a44e8d5a416d453b',91,'Demo initial version.',1,'2026-02-28 12:00:00'),
(640,626,1,'/storage/demo_seed/contracts/VM-2026-070/VM-2026-070_Appendix_v1_DEMO.pdf',1054951,'0788e1091f7848d8528511faa92838e14630c5ddc10a78e47668172a594b2c9b',91,'Demo supporting document.',1,'2026-03-08 15:30:00'),
(641,627,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_MainContract_v1_DEMO.pdf',1055004,'a54a69db1576c47cce2a1c5b668a36357134b909dcf52aa6009dc39420907757',92,'Demo initial version.',1,'2026-02-15 12:00:00'),
(642,628,1,'/storage/demo_seed/contracts/VM-2026-071/VM-2026-071_CargoInsurance_v1_DEMO.pdf',1054977,'f5b531775b883f7c60bfdaa3d3100117b1a01d5793287078d3a22bdf8f1d161e',92,'Demo supporting document.',1,'2026-02-23 15:30:00'),
(643,629,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_MainContract_v1_DEMO.pdf',1054895,'c569e895e1ba1b654608fc47839af1215e9c16bf821a2c3cd8866e4b97b96cae',98,'Demo initial version.',1,'2026-02-02 12:00:00'),
(644,630,1,'/storage/demo_seed/contracts/VM-2026-072/VM-2026-072_FoodSafetyCert_v1_DEMO.pdf',1054931,'020938f4f60bb94bb985f50076d2a15e9c318f31c9a814c76815709b918661fe',98,'Demo supporting document.',1,'2026-02-10 15:30:00'),
(645,631,1,'/storage/demo_seed/contracts/VM-2026-073/VM-2026-073_MainContract_v1_DEMO.pdf',1054878,'a0484389dfcf3ec73b4ce2e0c2e77274e5e5d3b9a4fb4a4190359ef4c5b0b5c2',94,'Demo initial version.',1,'2026-01-20 12:00:00'),
(646,632,1,'/storage/demo_seed/contracts/VM-2026-074/VM-2026-074_MainContract_v1_DEMO.pdf',1054998,'82fa7b2f50c71a25fe4228151cfdff093081b1433453113ae9098ba6371d9dfa',93,'Demo initial version.',1,'2026-01-07 12:00:00'),
(647,633,1,'/storage/demo_seed/contracts/VM-2026-075/VM-2026-075_MainContract_v1_DEMO.pdf',1054980,'30ac2110c2b6521983ad5457930d04b05d8a6eaddc039e95bd12a217599f62ea',92,'Demo initial version.',1,'2025-12-25 12:00:00'),
(648,634,1,'/storage/demo_seed/contracts/VM-2026-076/VM-2026-076_MainContract_v1_DEMO.pdf',1055014,'2e15209c42c824baba3eaa9b5b1223ca8c77181e30d310e13a736be0af600649',89,'Demo initial version.',1,'2025-12-12 12:00:00'),
(649,635,1,'/storage/demo_seed/contracts/VM-2026-077/VM-2026-077_MainContract_v1_DEMO.pdf',1054930,'e368158cc0253be9b903ee7ff60668cf22473a3af427ac0780db7357ddc3edbf',98,'Demo initial version.',1,'2025-11-29 12:00:00'),
(650,636,1,'/storage/demo_seed/contracts/VM-2026-078/VM-2026-078_MainContract_v1_DEMO.pdf',1055009,'624b103c1145011625a87d15442152ee0e2d8b93ae26ddae225b0a6ca978bfcb',97,'Demo initial version.',1,'2025-11-16 12:00:00'),
(651,637,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_MainContract_v1_DEMO.pdf',1054932,'1705083094508209b74cec4ac1b02de1372d8245a5a65eb715873925baac6ff2',94,'Demo initial version.',1,'2025-11-03 12:00:00'),
(652,638,1,'/storage/demo_seed/contracts/VM-2026-079/VM-2026-079_Other_v1_DEMO.pdf',1054932,'30d617fbf7d8e4051e05899f3007fe473194fa50cd625933c1aee7fe4ea474e3',94,'Demo supporting document.',1,'2025-11-11 15:30:00'),
(653,639,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_MainContract_v1_DEMO.pdf',1054890,'03143cdf0d23461ab26dcea8a8c6f239a7a47dd63430e6f22c599a445f033e60',93,'Demo initial version.',1,'2025-10-21 12:00:00'),
(654,640,1,'/storage/demo_seed/contracts/VM-2026-080/VM-2026-080_Appendix_v1_DEMO.pdf',1054873,'edc0aae689b5563b3e1765af197519a25074b336901b73f3b5739e211d95258a',93,'Demo supporting document.',1,'2025-10-29 15:30:00'),
(655,641,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_MainContract_v1_DEMO.pdf',1054936,'618ea399fbc2b6c5a29687eb40c86cc5614ee4d47b43555f0bf9ea96bddef127',90,'Demo initial version.',1,'2026-12-02 12:00:00'),
(656,642,1,'/storage/demo_seed/contracts/VM-2026-081/VM-2026-081_CargoInsurance_v1_DEMO.pdf',1054972,'9fc6ba1982e246ce9ef2b087fb409d9092805c9f7edc85cb172cb8373a2d5b90',90,'Demo supporting document.',1,'2026-12-10 15:30:00'),
(657,643,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v1_DEMO.pdf',1055017,'dd0fa514208d9c58a68693e631c218a0195edc43f3e56502f03f95b86b2b80a4',96,'Demo initial version.',0,'2026-11-19 12:00:00'),
(658,643,2,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_MainContract_v2_DEMO.pdf',1055046,'f305d05d3f7f4401d899723464a24aeb747f6f315b66e73c24eb8dc2000ac98b',96,'Demo revised version.',1,'2026-11-28 12:00:00'),
(659,644,1,'/storage/demo_seed/contracts/VM-2026-082/VM-2026-082_FoodSafetyCert_v1_DEMO.pdf',1055006,'0078cfc349336dd55f5d308d75c27dd23370f5c6aabfb29eb83cedd82103476a',96,'Demo supporting document.',1,'2026-11-27 15:30:00'),
(660,645,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_MainContract_v1_DEMO.pdf',1054897,'8c5da3eb947391ef8d40f9a82611c66d71f7a2d9e66d34b423c959376e763711',97,'Demo initial version.',1,'2026-11-06 12:00:00'),
(661,646,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_BankGuarantee_v1_DEMO.pdf',1054927,'cff42ab98bc411807b9c83404aa4207c0c1c004b9dc89867a2291cfe9c431e9d',97,'Demo supporting document.',1,'2026-11-14 15:30:00'),
(662,647,1,'/storage/demo_seed/contracts/VM-2026-083/VM-2026-083_Other_v1_DEMO.pdf',1054865,'e72e4b693c795d4de00c59e16f2888423fcd73b6d722edc17b586ed854a355af',97,'Demo supporting document.',1,'2026-11-20 15:30:00'),
(663,648,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_MainContract_v1_DEMO.pdf',1054919,'eb4189e78dc7b0dc45aec343f5ae44564efbb6a590e4bb41fa90dc9a8546029e',89,'Demo initial version.',1,'2026-10-24 12:00:00'),
(664,649,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_Other_v1_DEMO.pdf',1054915,'5054c83713591bdf395e41ca454b3e0b82bd90d66bae73598db80f699f1e6e35',89,'Demo supporting document.',1,'2026-11-01 15:30:00'),
(665,650,1,'/storage/demo_seed/contracts/VM-2026-084/VM-2026-084_Appendix_v1_DEMO.pdf',1054942,'9e7e373f9b122df1e3c4639063de27fcaa2b295db48e56fb3d9ef39a32b3c475',89,'Demo supporting document.',1,'2026-11-07 15:30:00'),
(666,651,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_MainContract_v1_DEMO.pdf',1054966,'1ea866b978d1fe766fa8d0776438c883811f306a46f05c1a6c4a6db0a9bd4665',94,'Demo initial version.',1,'2026-10-11 12:00:00'),
(667,652,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_Appendix_v1_DEMO.pdf',1054949,'7b36202c3da2a4db6bcd7acd4ee0279d5c12bcee933699198991ba1e0c7a6d77',94,'Demo supporting document.',1,'2026-10-19 15:30:00'),
(668,653,1,'/storage/demo_seed/contracts/VM-2026-085/VM-2026-085_CargoInsurance_v1_DEMO.pdf',1054990,'d38d7ecbc0c038e0a6c4f58862aa32eafdad83f8169740e2de7c79189da43025',94,'Demo supporting document.',1,'2026-10-25 15:30:00'),
(669,654,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v1_DEMO.pdf',1054986,'861aa2219bc9794dd358803c0ce39e9b1f4f85f390180a126bbe7643fc0531d2',91,'Demo initial version.',0,'2026-09-28 12:00:00'),
(670,654,2,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_MainContract_v2_DEMO.pdf',1055038,'8b18ee7c10d9aed041c1818bd315fbc1aff40ee8c95d26b62747c40a61282952',91,'Demo revised version.',1,'2026-10-07 12:00:00'),
(671,655,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_CargoInsurance_v1_DEMO.pdf',1054979,'32956a1e32284789e9aac1131624e987497eac86393cada5f76365f6ad757a11',91,'Demo supporting document.',1,'2026-10-06 15:30:00'),
(672,656,1,'/storage/demo_seed/contracts/VM-2026-086/VM-2026-086_FoodSafetyCert_v1_DEMO.pdf',1054959,'6542e24d7567e43c72534182c7da76dcdf6c6044f1a3afcd61044f265a82acad',91,'Demo supporting document.',1,'2026-10-12 15:30:00'),
(673,657,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_MainContract_v1_DEMO.pdf',1054924,'98971ac9805a2bf7d24c33c930ea222042e0705b971c19df4532d4bd6e3d430e',96,'Demo initial version.',1,'2026-09-15 12:00:00'),
(674,658,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_FoodSafetyCert_v1_DEMO.pdf',1054933,'36f633edeae63902e681178de331d5286f73cabaff132bdcdacfe65a7ba61f06',96,'Demo supporting document.',1,'2026-09-23 15:30:00'),
(675,659,1,'/storage/demo_seed/contracts/VM-2026-087/VM-2026-087_BankGuarantee_v1_DEMO.pdf',1054924,'a1698df43fe6c4248855e1b979b01b95d6dd25fb0d9a23b9866528e104ac52d3',96,'Demo supporting document.',1,'2026-09-29 15:30:00'),
(676,660,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_MainContract_v1_DEMO.pdf',1054980,'9948ff5e9f78033dce04c1263daade25fac04cc7e05426e0033c557cbac3272f',97,'Demo initial version.',1,'2026-09-02 12:00:00'),
(677,661,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_BankGuarantee_v1_DEMO.pdf',1055007,'3bdf826933c89d0a28d2edb28dc730f3ca8b99711e8491aa0d822aa719da7f50',97,'Demo supporting document.',1,'2026-09-10 15:30:00'),
(678,662,1,'/storage/demo_seed/contracts/VM-2026-088/VM-2026-088_Other_v1_DEMO.pdf',1054968,'07d200b60462b783c7948f8434c77a4da3402cc3c3c210fd30f5ea9fcd70b3f9',97,'Demo supporting document.',1,'2026-09-16 15:30:00'),
(679,663,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_MainContract_v1_DEMO.pdf',1055003,'69bb52f83670c44e0c2616bbc601f73b9661827963e838eb2901b563708c80f5',90,'Demo initial version.',1,'2026-08-20 12:00:00'),
(680,664,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_Other_v1_DEMO.pdf',1054967,'4d497c5b9056e1327a3322d1ae5d8abeeb7882f9fccabe442a69736e6be2be6f',90,'Demo supporting document.',1,'2026-08-28 15:30:00'),
(681,665,1,'/storage/demo_seed/contracts/VM-2026-089/VM-2026-089_Appendix_v1_DEMO.pdf',1054971,'b7b065feb4c50b1f60ce378a9444b5496b3fd8c24e3ae758f072e56fbf9bfbf4',90,'Demo supporting document.',1,'2026-09-03 15:30:00'),
(682,666,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v1_DEMO.pdf',1054948,'cd356dfdc2e0d3e10004a230f7fe780bfb1bd4f205e719a1f367fca4a4e29e6a',93,'Demo initial version.',0,'2026-08-07 12:00:00'),
(683,666,2,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_MainContract_v2_DEMO.pdf',1054977,'7f2205a5d72b81fad8469e55e86d09e604d865e2e0b364e1e2030bd27890a152',93,'Demo revised version.',1,'2026-08-16 12:00:00'),
(684,667,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_Appendix_v1_DEMO.pdf',1054923,'7572cf68e3959b61398d1f4e3da0d0bc0bdb008c9946f6892347b7d5323790dc',93,'Demo supporting document.',1,'2026-08-15 15:30:00'),
(685,668,1,'/storage/demo_seed/contracts/VM-2026-090/VM-2026-090_CargoInsurance_v1_DEMO.pdf',1054941,'a80416faf02588150db87ab8038b8007ea182d5303b323076174a69b74eac351',93,'Demo supporting document.',1,'2026-08-21 15:30:00'),
(686,669,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_MainContract_v1_DEMO.pdf',1055034,'a9964a34521645b4ded1c0a2c2a024d11bdacc5177a27f35ee3f973e751c0e25',92,'Demo initial version.',1,'2026-07-25 12:00:00'),
(687,670,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_CargoInsurance_v1_DEMO.pdf',1055039,'abe7abee84620b4b7cfd9b064f283ed9843e122868fda40d4f9bc6836ba2c36b',92,'Demo supporting document.',1,'2026-08-02 15:30:00'),
(688,671,1,'/storage/demo_seed/contracts/VM-2026-091/VM-2026-091_FoodSafetyCert_v1_DEMO.pdf',1055019,'e111e3794f288777b7bdd8635c0987311e8ef6fae476a625f6263937148ddca2',92,'Demo supporting document.',1,'2026-08-08 15:30:00'),
(689,672,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_MainContract_v1_DEMO.pdf',1054895,'312b7f8453acd8ae52c9b216fed64aeb4a2094451bd1ce18db27dc11511020f8',96,'Demo initial version.',1,'2026-07-12 12:00:00'),
(690,673,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_FoodSafetyCert_v1_DEMO.pdf',1054915,'96c0744b558a7c0a82fcfcb49ea1344b3fbe75ceaa7d9aea437d5f528ea4f554',96,'Demo supporting document.',1,'2026-07-20 15:30:00'),
(691,674,1,'/storage/demo_seed/contracts/VM-2026-092/VM-2026-092_BankGuarantee_v1_DEMO.pdf',1054906,'8559187d7e33f447e9bb724ffa9693af3e8c575b28ea5cac4297faf1900ddaa1',96,'Demo supporting document.',1,'2026-07-26 15:30:00'),
(692,675,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_MainContract_v1_DEMO.pdf',1054929,'bcad836ac6e850396020f1416974d60d6e61930c441d811a21e67c29fc6aee42',95,'Demo initial version.',1,'2025-04-29 12:00:00'),
(693,676,1,'/storage/demo_seed/contracts/VM-2026-093/VM-2026-093_BankGuarantee_v1_DEMO.pdf',1054940,'62ea55010685220e8217311a8af250fb0a61ea916898f1906c5e75e6232e7133',95,'Demo supporting document.',1,'2025-05-07 15:30:00'),
(694,677,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_MainContract_v1_DEMO.pdf',1055054,'3dcdda9775df770ed53e0e950ae0720848a6593c2700f620a151c04652d951fd',91,'Demo initial version.',1,'2025-04-28 12:00:00'),
(695,678,1,'/storage/demo_seed/contracts/VM-2026-094/VM-2026-094_Other_v1_DEMO.pdf',1055027,'2bd365cb2734d569babe1cb1cce4e24786a4e444a5e28b40ae0775ac14bd0430',91,'Demo supporting document.',1,'2025-05-06 15:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=150 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(116,'VNM-DM-001','Nông nghiệp Bò sữa Cao Nguyên Xanh (Demo)','Supplier','DMTAX00000001','Số 11 Đường Đồng Khởi (địa chỉ hư cấu), Lâm Đồng','cp01@demo.partner.example','02838000001','Đại diện Hư cấu 1','DEMO-FICTIONAL-BL-0001','Active',NULL,'DM-PRC-01','2026-05-08 09:15:00','DM-ADM-01','2026-05-11 11:30:00'),
(117,'VNM-DM-002','Trang trại Sữa Tươi Đồng Bằng Xanh (Demo)','Supplier','DMTAX00000002','Số 12 Đường Đồng Khởi (địa chỉ hư cấu), Sóc Trăng','cp02@demo.partner.example','02838000002','Đại diện Hư cấu 2','DEMO-FICTIONAL-BL-0002','Active',NULL,'DM-PRC-01','2026-05-11 09:15:00','DM-ADM-01','2026-05-14 11:30:00'),
(118,'VNM-DM-003','Hợp tác xã Chăn nuôi Bò sữa Tây Nguyên (Demo)','Supplier','DMTAX00000003','Số 13 Đường Đồng Khởi (địa chỉ hư cấu), Gia Lai','cp03@demo.partner.example','02838000003','Đại diện Hư cấu 3','DEMO-FICTIONAL-BL-0003','Active',NULL,'DM-PRC-01','2026-05-14 09:15:00','DM-ADM-01','2026-05-17 11:30:00'),
(119,'VNM-DM-004','Bao bì Sinh học Xanh Việt (Demo)','Supplier','DMTAX00000004','Số 14 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp04@demo.partner.example','02838000004','Đại diện Hư cấu 4','DEMO-FICTIONAL-BL-0004','Active',NULL,'DM-PRC-01','2026-05-17 09:15:00','DM-ADM-01','2026-05-20 11:30:00'),
(120,'VNM-DM-005','Công ty TNHH Bao bì Giấy Tân Tiến (Demo)','Supplier','DMTAX00000005','Số 15 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp05@demo.partner.example','02838000005','Đại diện Hư cấu 5','DEMO-FICTIONAL-BL-0005','Active',NULL,'DM-PRC-01','2026-05-20 09:15:00','DM-ADM-01','2026-05-23 11:30:00'),
(121,'VNM-DM-006','Nhựa Kỹ thuật Sài Gòn Xanh (Demo)','Supplier','DMTAX00000006','Số 16 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp06@demo.partner.example','02838000006','Đại diện Hư cấu 6','DEMO-FICTIONAL-BL-0006','Active',NULL,'DM-PRC-01','2026-05-23 09:15:00','DM-ADM-01','2026-05-26 11:30:00'),
(122,'VNM-DM-007','Vận tải Lạnh Miền Nam Xanh (Demo)','ServiceProvider','DMTAX00000007','Số 17 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp07@demo.partner.example','02838000007','Đại diện Hư cấu 7','DEMO-FICTIONAL-BL-0007','Active',NULL,'DM-PRC-01','2026-05-26 09:15:00','DM-ADM-01','2026-05-29 11:30:00'),
(123,'VNM-DM-008','Logistics Đường biển Hải Phòng Xanh (Demo)','ServiceProvider','DMTAX00000008','Số 18 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp08@demo.partner.example','02838000008','Đại diện Hư cấu 8','DEMO-FICTIONAL-BL-0008','Active',NULL,'DM-PRC-01','2026-05-29 09:15:00','DM-ADM-01','2026-06-01 11:30:00'),
(124,'VNM-DM-009','Kho vận Thông minh Bình Dương (Demo)','ServiceProvider','DMTAX00000009','Số 19 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp09@demo.partner.example','02838000009','Đại diện Hư cấu 9','DEMO-FICTIONAL-BL-0009','Active',NULL,'DM-PRC-01','2026-06-01 09:15:00','DM-ADM-01','2026-06-04 11:30:00'),
(125,'VNM-DM-010','Giao nhận Hàng không Tân Sơn Xanh (Demo)','ServiceProvider','DMTAX00000010','Số 20 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp10@demo.partner.example','02838000010','Đại diện Hư cấu 10','DEMO-FICTIONAL-BL-0010','Active',NULL,'DM-PRC-01','2026-06-04 09:15:00','DM-ADM-01','2026-06-07 11:30:00'),
(126,'VNM-DM-011','Thiết bị Chế biến Sữa Toàn Cầu (Demo)','Supplier','DMTAX00000011','Số 21 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp11@demo.partner.example','02838000011','Đại diện Hư cấu 11','DEMO-FICTIONAL-BL-0011','Active',NULL,'DM-PRC-01','2026-06-07 09:15:00','DM-ADM-01','2026-06-10 11:30:00'),
(127,'VNM-DM-012','Cơ khí Chính xác Đà Nẵng Xanh (Demo)','Supplier','DMTAX00000012','Số 22 Đường Đồng Khởi (địa chỉ hư cấu), Đà Nẵng','cp12@demo.partner.example','02838000012','Đại diện Hư cấu 12','DEMO-FICTIONAL-BL-0012','Active',NULL,'DM-PRC-01','2026-06-10 09:15:00','DM-ADM-01','2026-06-13 11:30:00'),
(128,'VNM-DM-013','Thiết bị Làm lạnh Công nghiệp Việt (Demo)','Supplier','DMTAX00000013','Số 23 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp13@demo.partner.example','02838000013','Đại diện Hư cấu 13','DEMO-FICTIONAL-BL-0013','Active',NULL,'DM-PRC-01','2026-06-13 09:15:00','DM-ADM-01','2026-06-16 11:30:00'),
(129,'VNM-DM-014','Bảo trì Công nghiệp Thăng Long Xanh (Demo)','ServiceProvider','DMTAX00000014','Số 24 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp14@demo.partner.example','02838000014','Đại diện Hư cấu 14','DEMO-FICTIONAL-BL-0014','Active',NULL,'DM-PRC-01','2026-06-16 09:15:00','DM-ADM-01','2026-06-19 11:30:00'),
(130,'VNM-DM-015','Dịch vụ Kỹ thuật Nhà máy Bình An (Demo)','ServiceProvider','DMTAX00000015','Số 25 Đường Đồng Khởi (địa chỉ hư cấu), Bình Dương','cp15@demo.partner.example','02838000015','Đại diện Hư cấu 15','DEMO-FICTIONAL-BL-0015','Active',NULL,'DM-PRC-01','2026-06-19 09:15:00','DM-ADM-01','2026-06-22 11:30:00'),
(131,'VNM-DM-016','Bảo dưỡng Hệ thống Lò hơi Việt Xanh (Demo)','ServiceProvider','DMTAX00000016','Số 26 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp16@demo.partner.example','02838000016','Đại diện Hư cấu 16','DEMO-FICTIONAL-BL-0016','Active',NULL,'DM-PRC-01','2026-06-22 09:15:00','DM-ADM-01','2026-06-25 11:30:00'),
(132,'VNM-DM-017','Công nghệ Phần mềm Sao Mai (Demo)','ServiceProvider','DMTAX00000017','Số 27 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp17@demo.partner.example','02838000017','Đại diện Hư cấu 17','DEMO-FICTIONAL-BL-0017','Active',NULL,'DM-PRC-01','2026-06-25 09:15:00','DM-ADM-01','2026-06-28 11:30:00'),
(133,'VNM-DM-018','Giải pháp Dữ liệu Đám mây Việt (Demo)','ServiceProvider','DMTAX00000018','Số 28 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp18@demo.partner.example','02838000018','Đại diện Hư cấu 18','DEMO-FICTIONAL-BL-0018','Active',NULL,'DM-PRC-01','2026-06-28 09:15:00','DM-ADM-01','2026-07-01 11:30:00'),
(134,'VNM-DM-019','Tự động hóa Nhà máy Số (Demo)','ServiceProvider','DMTAX00000019','Số 29 Đường Đồng Khởi (địa chỉ hư cấu), Bắc Ninh','cp19@demo.partner.example','02838000019','Đại diện Hư cấu 19','DEMO-FICTIONAL-BL-0019','Active',NULL,'DM-PRC-01','2026-07-01 09:15:00','DM-ADM-01','2026-07-04 11:30:00'),
(135,'VNM-DM-020','An ninh mạng Toàn Cầu Xanh (Demo)','ServiceProvider','DMTAX00000020','Số 30 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp20@demo.partner.example','02838000020','Đại diện Hư cấu 20','DEMO-FICTIONAL-BL-0020','Active',NULL,'DM-PRC-01','2026-07-04 09:15:00','DM-ADM-01','2026-07-07 11:30:00'),
(136,'VNM-DM-021','Truyền thông Thương hiệu Á Châu Xanh (Demo)','ServiceProvider','DMTAX00000021','Số 31 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp21@demo.partner.example','02838000021','Đại diện Hư cấu 21','DEMO-FICTIONAL-BL-0021','Active',NULL,'DM-PRC-01','2026-07-07 09:15:00','DM-ADM-01','2026-07-10 11:30:00'),
(137,'VNM-DM-022','Quảng cáo Số Sáng Tạo Việt (Demo)','ServiceProvider','DMTAX00000022','Số 32 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp22@demo.partner.example','02838000022','Đại diện Hư cấu 22','DEMO-FICTIONAL-BL-0022','Active',NULL,'DM-PRC-01','2026-07-10 09:15:00','DM-ADM-01','2026-07-13 11:30:00'),
(138,'VNM-DM-023','Nghiên cứu Thị trường Nam Á (Demo)','ServiceProvider','DMTAX00000023','Số 33 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp23@demo.partner.example','02838000023','Đại diện Hư cấu 23','DEMO-FICTIONAL-BL-0023','Active',NULL,'DM-PRC-01','2026-07-13 09:15:00','DM-ADM-01','2026-07-16 11:30:00'),
(139,'VNM-DM-024','Kho lạnh Thông minh Long An (Demo)','ServiceProvider','DMTAX00000024','Số 34 Đường Đồng Khởi (địa chỉ hư cấu), Long An','cp24@demo.partner.example','02838000024','Đại diện Hư cấu 24','DEMO-FICTIONAL-BL-0024','Active',NULL,'DM-PRC-01','2026-07-16 09:15:00','DM-ADM-01','2026-07-19 11:30:00'),
(140,'VNM-DM-025','Trung tâm Phân phối Miền Đông (Demo)','ServiceProvider','DMTAX00000025','Số 35 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp25@demo.partner.example','02838000025','Đại diện Hư cấu 25','DEMO-FICTIONAL-BL-0025','Active',NULL,'DM-PRC-01','2026-07-19 09:15:00','DM-ADM-01','2026-07-22 11:30:00'),
(141,'VNM-DM-026','Lưu kho Hàng khô Cần Thơ (Demo)','ServiceProvider','DMTAX00000026','Số 36 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp26@demo.partner.example','02838000026','Đại diện Hư cấu 26','DEMO-FICTIONAL-BL-0026','Active',NULL,'DM-PRC-01','2026-07-22 09:15:00','DM-ADM-01','2026-07-25 11:30:00'),
(142,'VNM-DM-027','Kiểm nghiệm Vi sinh An Toàn Thực Phẩm (Demo)','ServiceProvider','DMTAX00000027','Số 37 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp27@demo.partner.example','02838000027','Đại diện Hư cấu 27','DEMO-FICTIONAL-BL-0027','Active',NULL,'DM-PRC-01','2026-07-25 09:15:00','DM-ADM-01','2026-07-28 11:30:00'),
(143,'VNM-DM-028','Phân tích Hóa lý Nguyên liệu Việt (Demo)','ServiceProvider','DMTAX00000028','Số 38 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp28@demo.partner.example','02838000028','Đại diện Hư cấu 28','DEMO-FICTIONAL-BL-0028','Active',NULL,'DM-PRC-01','2026-07-28 09:15:00','DM-ADM-01','2026-07-31 11:30:00'),
(144,'VNM-DM-029','Chứng nhận Chất lượng Quốc tế Xanh (Demo)','ServiceProvider','DMTAX00000029','Số 39 Đường Đồng Khởi (địa chỉ hư cấu), Hải Phòng','cp29@demo.partner.example','02838000029','Đại diện Hư cấu 29','DEMO-FICTIONAL-BL-0029','Active',NULL,'DM-PRC-01','2026-07-31 09:15:00','DM-ADM-01','2026-08-03 11:30:00'),
(145,'VNM-DM-030','Dịch vụ Hành chính Doanh nghiệp Việt (Demo)','ServiceProvider','DMTAX00000030','Số 40 Đường Đồng Khởi (địa chỉ hư cấu), Hà Nội','cp30@demo.partner.example','02838000030','Đại diện Hư cấu 30','DEMO-FICTIONAL-BL-0030','Pending',NULL,'DM-PRC-01','2026-08-03 09:15:00',NULL,NULL),
(146,'VNM-DM-031','Tư vấn Nhân sự & Tiền lương (Demo)','ServiceProvider','DMTAX00000031','Số 41 Đường Đồng Khởi (địa chỉ hư cấu), TP. Hồ Chí Minh','cp31@demo.partner.example','02838000031','Đại diện Hư cấu 31','DEMO-FICTIONAL-BL-0031','Pending',NULL,'DM-PRC-01','2026-08-06 09:15:00',NULL,NULL),
(147,'VNM-DM-032','Phân phối Khu vực Đông Nam Bộ (Demo)','Customer','DMTAX00000032','Số 42 Đường Đồng Khởi (địa chỉ hư cấu), Đồng Nai','cp32@demo.partner.example','02838000032','Đại diện Hư cấu 32','DEMO-FICTIONAL-BL-0032','Active',NULL,'DM-PRC-01','2026-08-09 09:15:00','DM-ADM-01','2026-08-12 11:30:00'),
(148,'VNM-DM-033','Phân phối Kênh Hiện đại Miền Tây (Demo)','Customer','DMTAX00000033','Số 43 Đường Đồng Khởi (địa chỉ hư cấu), Cần Thơ','cp33@demo.partner.example','02838000033','Đại diện Hư cấu 33','DEMO-FICTIONAL-BL-0033','Active',NULL,'DM-PRC-01','2026-08-12 09:15:00','DM-ADM-01','2026-08-15 11:30:00'),
(149,'VNM-DM-034','Phân phối Kênh Truyền thống Miền Bắc (Demo)','Customer','DMTAX00000034','Số 44 Đường Đồng Khởi (địa chỉ hư cấu), Hải Dương','cp34@demo.partner.example','02838000034','Đại diện Hư cấu 34','DEMO-FICTIONAL-BL-0034','Rejected','Demo record: business license documentation incomplete.','DM-PRC-01','2026-08-15 09:15:00','DM-ADM-01','2026-08-18 11:30:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(16,'Finance & Accounting','Demonstration department created by the demo seeder.'),
(17,'Marketing & Communications','Demonstration department created by the demo seeder.'),
(18,'Quality Assurance','Demonstration department created by the demo seeder.'),
(19,'IT & Digital','Demonstration department created by the demo seeder.');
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
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(34,1,'VNPT SmartCA – Demo Partner 01','DEMO-SEED-0001','CN=VNPT SmartCA – Demo Partner 01, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,99,'2026-04-15 08:00:00','2029-03-10 18:00:00','Active',NULL,NULL,85,'2026-04-15 08:05:00','2026-04-15 08:05:00'),
(35,2,'Viettel MySign – Demo Partner 02','DEMO-SEED-0002','CN=Viettel MySign – Demo Partner 02, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,100,'2026-05-15 08:00:00','2029-01-09 18:00:00','Active',NULL,NULL,85,'2026-05-15 08:05:00','2026-05-15 08:05:00'),
(36,1,'VNPT SmartCA – Demo Partner 03','DEMO-SEED-0003','CN=VNPT SmartCA – Demo Partner 03, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,101,'2026-06-14 08:00:00','2028-11-10 18:00:00','Active',NULL,NULL,85,'2026-06-14 08:05:00','2026-06-14 08:05:00'),
(37,2,'Viettel MySign – Demo Partner 04','DEMO-SEED-0004','CN=Viettel MySign – Demo Partner 04, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,102,'2026-07-04 08:00:00','2028-10-21 18:00:00','Active',NULL,NULL,85,'2026-07-04 08:05:00','2026-07-04 08:05:00'),
(38,1,'VNPT SmartCA – Demo Admin','DEMO-SEED-0005','CN=VNPT SmartCA – Demo Admin, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,85,'2026-02-14 08:00:00','2029-05-29 18:00:00','Active',NULL,NULL,85,'2026-02-14 08:05:00','2026-02-14 08:05:00'),
(39,2,'Viettel MySign – Demo Manager','DEMO-SEED-0006','CN=Viettel MySign – Demo Manager, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,86,'2026-02-24 08:00:00','2029-05-09 18:00:00','Active',NULL,NULL,85,'2026-02-24 08:05:00','2026-02-24 08:05:00'),
(40,1,'VNPT SmartCA – Demo Shared Signer','DEMO-SEED-0007','CN=VNPT SmartCA – Demo Shared Signer, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-07-14 08:00:00','2028-08-02 18:00:00','Active',NULL,NULL,85,'2026-07-14 08:05:00','2026-07-14 08:05:00'),
(41,1,'VNPT SmartCA – Demo Expired Certificate','DEMO-SEED-0008','CN=VNPT SmartCA – Demo Expired Certificate, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2024-06-24 08:00:00','2026-06-14 18:00:00','Active',NULL,NULL,85,'2024-06-24 08:05:00','2024-06-24 08:05:00'),
(42,1,'VNPT SmartCA – Demo Certificate to Revoke','DEMO-SEED-0009','CN=VNPT SmartCA – Demo Certificate to Revoke, O=Vinamilk Demo, OU=Fictional Counterparty, C=VN','CN=Fictional Demo CA, O=Vinamilk Demonstration Environment, C=VN','RSA',2048,NULL,'2026-08-13 08:00:00','2028-04-24 18:00:00','Revoked','2026-11-05 09:00:00','Demo scenario: certificate revoked before confirmation.',85,'2026-08-13 08:05:00','2026-12-11 21:29:56');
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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrecord`
--

LOCK TABLES `digitalsigningrecord` WRITE;
/*!40000 ALTER TABLE `digitalsigningrecord` DISABLE KEYS */;
INSERT INTO `digitalsigningrecord` VALUES
(55,85,34,99,'Phạm Đức Long','Giám đốc Điều hành','external','2026-11-21 14:30:00','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','DEMO-BC6D938D77CA6A6A70174A51C63E17ECFB93E8F85FCCE8015C840B17F08B1562','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00001_demo_20261211_152954_ab5a15.pdf','06df4f98a68b9487e3e7d8cd57c2bc14d36c3c9b57c8afe64655583f721bd708','Integrity Verified (Demo)','2026-11-21 14:30:00','2026-12-11 21:29:54'),
(56,86,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-11-12 14:30:00','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','DEMO-37818A06625AF6BB5B2CBC1434239BF133A4807E8B22DCDCE5F78AD3BB3DAC28','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00002_demo_20261211_152954_a01183.pdf','aa7747012e907b6cd0e90712917c6010f9a98ce5079ad56dc5c535afde961768','Integrity Verified (Demo)','2026-11-12 14:30:00','2026-12-11 21:29:54'),
(57,87,39,86,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-11-03 14:30:00','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','DEMO-C93333C1B318FFF877F67B29ACF43340428C06C072A41928DFF3CED149868A54','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00003_demo_20261211_152954_a90973.pdf','f09c8e6decbc36f4522100b480dd15f36014346686a463137f481f77c6067ecb','Integrity Verified (Demo)','2026-11-03 14:30:00','2026-12-11 21:29:54'),
(58,88,35,100,'Nguyễn Thị Hồng Vân','Trưởng phòng Kinh doanh','external','2026-10-25 14:30:00','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','DEMO-13045CC302C899007AE1FC41A66F3597B0700E7D97E12C2A4C86349D764964AD','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00004_demo_20261211_152954_4a14fa.pdf','abfb59315648eb4eea95c2580355e4973a0db7a613d74e59d7bde2e8c0cdb77c','Integrity Verified (Demo)','2026-10-25 14:30:00','2026-12-11 21:29:54'),
(59,89,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-10-16 14:30:00','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','DEMO-D4CF2D4FACE8356D0E62CFCB435197F6AB1257F3BA8426C7487535CE02AB1AC0','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00005_demo_20261211_152954_0ad58a.pdf','8bbc16d9fdddc7695d2581b03f078dc92d8f6948182f5ffb254e7589dc8b1562','Integrity Verified (Demo)','2026-10-16 14:30:00','2026-12-11 21:29:54'),
(60,90,39,86,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-10-07 14:30:00','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','DEMO-172BAF84687AF1515A7B88797F99B724F8B63972D674517F1A82A2A1993AB9F1','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00006_demo_20261211_152954_099352.pdf','9ef30f2a176384bca0f7a397779dba58962c60e335828bd80d71471e382c31ec','Integrity Verified (Demo)','2026-10-07 14:30:00','2026-12-11 21:29:54'),
(61,91,36,101,'Trần Văn Sơn','Giám đốc Tài chính','external','2026-09-28 14:30:00','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','DEMO-93DE38D4F2EDE63CDCD099D96409BADC91D61B032E036EA65C4C026371170EA2','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00007_demo_20261211_152955_a520f7.pdf','551cb895decc35f1656807a082e747f08f0511ea15d243de1114002694622af2','Integrity Verified (Demo)','2026-09-28 14:30:00','2026-12-11 21:29:55'),
(62,92,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-09-19 14:30:00','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','DEMO-CD17E309455E01E036C168F50A8581145DEF440C5AC7BADDCD28F2AE1635E1DB','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00008_demo_20261211_152955_3eff08.pdf','a8fdf15cb11b36bdc07b5e01d428424ed6a2900ec0aa32ff00bc770cf1aab12f','Integrity Verified (Demo)','2026-09-19 14:30:00','2026-12-11 21:29:55'),
(63,93,39,86,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-09-10 14:30:00','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','DEMO-AC532D14BD0E6D24C50C0060C06F24AE71C7C44C1F0A9AB17335A0A33260A91F','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00009_demo_20261211_152955_d298cd.pdf','3f98dcd12b4e31882e312d58de0801dedf808be9611f0e23ca946f41c788c092','Integrity Verified (Demo)','2026-09-10 14:30:00','2026-12-11 21:29:55'),
(64,94,37,102,'Lê Thị Mai Anh','Quản lý Hợp đồng','external','2026-09-01 14:30:00','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','DEMO-43B6AB86F917D70CAE411FB88999178E98AC13B1176ECE5EC6020CDF7F3B24E8','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00010_demo_20261211_152955_404058.pdf','4001d9a7e5529c95534e3ffa163784cb332320d29ab3aa5b963b784c1d0fc3c6','Integrity Verified (Demo)','2026-09-01 14:30:00','2026-12-11 21:29:55'),
(65,95,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-08-23 14:30:00','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','DEMO-73547C9B6183DDFB84CFAFE0B211B8C7372522C92094BEAD111EDBF66CD74B48','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00011_demo_20261211_152955_57c99e.pdf','589ef658cd3632d9da8758dfcbff37063db8e8198001c55fd8d573a66eb6e516','Integrity Verified (Demo)','2026-08-23 14:30:00','2026-12-11 21:29:55'),
(66,96,39,86,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng','internal','2026-08-14 14:30:00','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','DEMO-83A96486752A60740781BEF849A202F334CE386608C40438C842F93A10DECE9A','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00012_demo_20261211_152955_f84eb6.pdf','cd8f80d3cb5183c45e32956b3e6152f20400f5f57e5d24e88237f7ded098f127','Integrity Verified (Demo)','2026-08-14 14:30:00','2026-12-11 21:29:55'),
(67,97,40,103,'Hoàng Minh Quân','Giám đốc Vận hành','external','2026-08-05 14:30:00','22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961','DEMO-E447A644F4F9CC769FFE02ABE1C275FF401C172AEDA2962F0CCA9614BA7ACB18','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00013_demo_20261211_152955_d7ce70.pdf','a72835e0e4f14b069c81ffbba222f0d15bc6cc88074a1bd87a4a4dae21f37423','Integrity Verified (Demo)','2026-08-05 14:30:00','2026-12-11 21:29:55'),
(68,98,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-27 14:30:00','22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961','DEMO-F78C6D6486699A2B6495B79F485B8020E93F8C76B4DCA8FFDBEBC640D429EB6C','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00014_demo_20261211_152956_a65670.pdf','1d2534f8bd8a2826d1bba977998ad121c79c21fae4e47c5d2d4ef6f92e2bb7d0','Integrity Verified (Demo)','2026-07-27 14:30:00','2026-12-11 21:29:56'),
(69,99,40,104,'Vũ Thị Thanh Nga','Trưởng phòng Pháp chế','external','2026-07-18 14:30:00','6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba','DEMO-330FA74AA47B3CF6D0349B5FC26FE39EA3677E1BA5706CFF9D81BB2E55D0310F','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00015_demo_20261211_152956_c58b8e.pdf','51c1e0704839e9de9d1cf7532c6bef8bc6f766735f301720046b540942f303c1','Integrity Verified (Demo)','2026-07-18 14:30:00','2026-12-11 21:29:56'),
(70,100,38,85,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng','internal','2026-07-09 14:30:00','6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba','DEMO-1BF658413566E7A6D449EA7014F20F5F26C37EDE2F69EB22764698786AD50AC7','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00016_demo_20261211_152956_293e17.pdf','0a01d9623a254b980d50d3f28c6361702de163eec740c855cc47beb4c9751ba9','Integrity Verified (Demo)','2026-07-09 14:30:00','2026-12-11 21:29:56'),
(71,101,40,105,'Đinh Công Thành','Giám đốc Kỹ thuật','external','2026-06-30 14:30:00','75ccfc625f8432c8fd9ccc53bb9d1fb8e76750fe66ec9b2cc3b9cc29a7a81aec','DEMO-C31B2B0749B4C1E647124B6CF9F95E7037AFC9FFF658056715AC245286C4B830','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00017_demo_20261211_152956_1b112c.pdf','19408323c181b251712e469f2f4124fb3a7c0cb2bb90b5197112a27dbfa0d1b6','Integrity Verified (Demo)','2026-06-30 14:30:00','2026-12-11 21:29:56'),
(72,102,40,106,'Ngô Thị Bích Ngọc','Quản lý Cung ứng','external','2026-06-21 14:30:00','57e1d342788be4421b486116bafea088e9f14fb8595cfbaa8bc3cd5d81d19d43','DEMO-01AB8A5E1A299A077228664F7652DFACC4FEF7215ECB9DBBD26E4A09F689C2E2','SHA-256','/storage/signatures/demo/DSR_DSR-2026-00018_demo_20261211_152956_68c108.pdf','47f655591dee83fef01f554dd371753e0003f5bffa431d13205fed0a1556586a','Integrity Verified (Demo)','2026-06-21 14:30:00','2026-12-11 21:29:56');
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
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digitalsigningrequest`
--

LOCK TABLES `digitalsigningrequest` WRITE;
/*!40000 ALTER TABLE `digitalsigningrequest` DISABLE KEYS */;
INSERT INTO `digitalsigningrequest` VALUES
(85,'DSR-2026-00001',283,560,546,99,'external',34,'Signed','SHA-256','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','file','283:560:99',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-11-21 10:30:00','2026-11-21 14:30:00','2026-11-17 09:15:00','2026-11-21 14:30:00'),
(86,'DSR-2026-00002',283,560,546,85,'internal',38,'Signed','SHA-256','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','file','283:560:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-11-12 10:30:00','2026-11-12 14:30:00','2026-11-08 09:15:00','2026-11-12 14:30:00'),
(87,'DSR-2026-00003',283,560,546,86,'internal',39,'Signed','SHA-256','a51abab85792253a75d8aa75bf1ff1cbce2a5f3cf24c1b00a72f40e64f0fd7f5','file','283:560:86',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-11-03 10:30:00','2026-11-03 14:30:00','2026-10-30 09:15:00','2026-11-03 14:30:00'),
(88,'DSR-2026-00004',284,563,549,100,'external',35,'Signed','SHA-256','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','file','284:563:100',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-10-25 10:30:00','2026-10-25 14:30:00','2026-10-21 09:15:00','2026-10-25 14:30:00'),
(89,'DSR-2026-00005',284,563,549,85,'internal',38,'Signed','SHA-256','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','file','284:563:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-10-16 10:30:00','2026-10-16 14:30:00','2026-10-12 09:15:00','2026-10-16 14:30:00'),
(90,'DSR-2026-00006',284,563,549,86,'internal',39,'Signed','SHA-256','9e167636f54eb1d3399dbc3c7b3aabf1f99ad5dd44664c9eec8e4c428920d865','file','284:563:86',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-10-07 10:30:00','2026-10-07 14:30:00','2026-10-03 09:15:00','2026-10-07 14:30:00'),
(91,'DSR-2026-00007',285,566,552,101,'external',36,'Signed','SHA-256','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','file','285:566:101',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-09-28 10:30:00','2026-09-28 14:30:00','2026-09-24 09:15:00','2026-09-28 14:30:00'),
(92,'DSR-2026-00008',285,566,552,85,'internal',38,'Signed','SHA-256','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','file','285:566:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-09-19 10:30:00','2026-09-19 14:30:00','2026-09-15 09:15:00','2026-09-19 14:30:00'),
(93,'DSR-2026-00009',285,566,552,86,'internal',39,'Signed','SHA-256','59d75947f52f3fd6ddd99bb53c202c8afd2bb757efa60b0e9fa5d100364f104a','file','285:566:86',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-09-10 10:30:00','2026-09-10 14:30:00','2026-09-06 09:15:00','2026-09-10 14:30:00'),
(94,'DSR-2026-00010',286,569,555,102,'external',37,'Signed','SHA-256','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','file','286:569:102',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-09-01 10:30:00','2026-09-01 14:30:00','2026-08-28 09:15:00','2026-09-01 14:30:00'),
(95,'DSR-2026-00011',286,569,555,85,'internal',38,'Signed','SHA-256','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','file','286:569:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-08-23 10:30:00','2026-08-23 14:30:00','2026-08-19 09:15:00','2026-08-23 14:30:00'),
(96,'DSR-2026-00012',286,569,555,86,'internal',39,'Signed','SHA-256','be35f34757cdd8b4a06c3bb6a311c95eff673be36f52cb2fac0f1897eb0779ff','file','286:569:86',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-08-14 10:30:00','2026-08-14 14:30:00','2026-08-10 09:15:00','2026-08-14 14:30:00'),
(97,'DSR-2026-00013',287,572,558,103,'external',40,'Signed','SHA-256','22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961','file','287:572:103',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-08-05 10:30:00','2026-08-05 14:30:00','2026-08-01 09:15:00','2026-08-05 14:30:00'),
(98,'DSR-2026-00014',287,572,558,85,'internal',38,'Signed','SHA-256','22cd12c306edd1dc85efd3e05d902218e064468975b807cf823e1467af5e1961','file','287:572:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-07-27 10:30:00','2026-07-27 14:30:00','2026-07-23 09:15:00','2026-07-27 14:30:00'),
(99,'DSR-2026-00015',288,575,561,104,'external',40,'Signed','SHA-256','6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba','file','288:575:104',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-07-18 10:30:00','2026-07-18 14:30:00','2026-07-14 09:15:00','2026-07-18 14:30:00'),
(100,'DSR-2026-00016',288,575,561,85,'internal',38,'Signed','SHA-256','6458d83033bde27432168b5e389d9efa5108e4be18557e72f16cbe9864090eba','file','288:575:85',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-07-09 10:30:00','2026-07-09 14:30:00','2026-07-05 09:15:00','2026-07-09 14:30:00'),
(101,'DSR-2026-00017',289,578,564,105,'external',40,'Signed','SHA-256','75ccfc625f8432c8fd9ccc53bb9d1fb8e76750fe66ec9b2cc3b9cc29a7a81aec','file','289:578:105',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-06-30 10:30:00','2026-06-30 14:30:00','2026-06-26 09:15:00','2026-06-30 14:30:00'),
(102,'DSR-2026-00018',290,581,567,106,'external',40,'Signed','SHA-256','57e1d342788be4421b486116bafea088e9f14fb8595cfbaa8bc3cd5d81d19d43','file','290:581:106',NULL,'Demo: signer reviewed the exact document version and consented to the simulated signing.',85,'2026-06-21 10:30:00','2026-06-21 14:30:00','2026-06-17 09:15:00','2026-06-21 14:30:00'),
(103,'DSR-2026-00019',291,584,570,99,'external',34,'Pending','SHA-256','b535eac1b9ce451bb619f9c7bf8f19ab468598b776247bb369c30af8273297d7','file','291:584:99',NULL,NULL,85,NULL,NULL,'2026-12-07 09:15:00','2026-12-07 09:15:00'),
(104,'DSR-2026-00020',292,586,572,100,'external',35,'Pending','SHA-256','8a8eb39604c97eb08384f96a3463f2cffc4731a4ebeba99da060eff339d765da','file','292:586:100',NULL,NULL,85,NULL,NULL,'2026-12-06 09:15:00','2026-12-06 09:15:00'),
(105,'DSR-2026-00021',293,588,574,101,'external',36,'Pending','SHA-256','44e0c9e03a2788d040107edb0eaadc5d7a230556b84be1919376e7b721a703d0','file','293:588:101',NULL,NULL,85,NULL,NULL,'2026-12-09 09:15:00','2026-12-09 09:15:00'),
(106,'DSR-2026-00022',294,590,576,102,'external',37,'Pending','SHA-256','71d9e296b11802b1f5532e720ba828770ec40ebff41c84a5ba0e4d6afe63f2e8','file','294:590:102',NULL,NULL,85,NULL,NULL,'2026-12-08 09:15:00','2026-12-08 09:15:00'),
(107,'DSR-2026-00023',295,592,578,103,'external',40,'AwaitingConfirmation','SHA-256','0c7adfbc28c48e4b2f921d8e2a0099186986621a99fbe5121f5d7c4261e137ec','file','295:592:103',NULL,NULL,85,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(108,'DSR-2026-00024',296,595,581,104,'external',40,'AwaitingConfirmation','SHA-256','af44b20651bd82659afe17a6247f2511ceeb99be060f77afcec5b9167adb1b90','file','296:595:104',NULL,NULL,85,NULL,NULL,'2026-12-05 09:15:00','2026-12-06 10:20:00'),
(109,'DSR-2026-00025',297,598,584,105,'external',40,'AwaitingConfirmation','SHA-256','d300ace61f70bf2a89a52d5b6be046e4c6d764fc1b39e4456bad7dcc0e2e604b','file','297:598:105',NULL,NULL,85,NULL,NULL,'2026-12-07 09:15:00','2026-12-08 10:20:00'),
(110,'DSR-2026-00026',298,601,587,106,'external',40,'AwaitingConfirmation','SHA-256','d6216fd13d315586462bbb58a55dc31893af59090189a3ef8aa1e50fde038a16','file','298:601:106',NULL,NULL,85,NULL,NULL,'2026-12-06 09:15:00','2026-12-07 10:20:00'),
(111,'DSR-2026-00027',299,604,590,99,'external',34,'Rejected','SHA-256','d62901002c0f6fab2daeecf1b926764d2160b5e0c10b153464526b270c6235f8','file',NULL,NULL,'Demo: the counterparty declined the simulated signing request.',85,'2026-11-19 10:30:00','2026-11-19 11:00:00','2026-11-14 09:15:00','2026-11-19 11:00:00'),
(112,'DSR-2026-00028',300,606,592,103,'external',42,'Failed','SHA-256','264660abeb47bee5c966bc784c70c739e50e6729f0c5496a9acbfcabd3f78eab','file',NULL,'This certificate is not usable for signing (status: Revoked). Activate a valid certificate before signing.',NULL,85,'2026-11-06 10:30:00','2026-11-06 12:00:00','2026-10-31 09:15:00','2026-11-06 12:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=679 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(518,272,'MainContract','[DEMO] VM-2026-017 – Main Agreement',1,'2026-11-26 11:00:00'),
(519,272,'FoodSafetyCert','[DEMO] VM-2026-017 – Food Safety Management Certificate',1,'2026-12-04 15:00:00'),
(520,272,'BankGuarantee','[DEMO] VM-2026-017 – Bank Guarantee Confirmation',1,'2026-12-10 15:00:00'),
(521,273,'MainContract','[DEMO] VM-2026-018 – Main Agreement',1,'2026-11-21 11:00:00'),
(522,273,'BankGuarantee','[DEMO] VM-2026-018 – Bank Guarantee Confirmation',1,'2026-11-29 15:00:00'),
(523,273,'Other','[DEMO] VM-2026-018 – Compliance & Reporting Schedule',0,'2026-12-05 15:00:00'),
(524,274,'MainContract','[DEMO] VM-2026-019 – Main Agreement',1,'2026-11-16 11:00:00'),
(525,274,'Other','[DEMO] VM-2026-019 – Compliance & Reporting Schedule',0,'2026-11-24 15:00:00'),
(526,274,'Appendix','[DEMO] VM-2026-019 – Appendix A – Commercial Terms',1,'2026-11-30 15:00:00'),
(527,275,'MainContract','[DEMO] VM-2026-020 – Main Agreement',1,'2026-11-11 11:00:00'),
(528,275,'Appendix','[DEMO] VM-2026-020 – Appendix A – Commercial Terms',1,'2026-11-19 15:00:00'),
(529,275,'CargoInsurance','[DEMO] VM-2026-020 – Cargo & Liability Insurance Certificate',1,'2026-11-25 15:00:00'),
(530,276,'MainContract','[DEMO] VM-2026-021 – Main Agreement',1,'2026-11-06 11:00:00'),
(531,276,'CargoInsurance','[DEMO] VM-2026-021 – Cargo & Liability Insurance Certificate',1,'2026-11-14 15:00:00'),
(532,276,'FoodSafetyCert','[DEMO] VM-2026-021 – Food Safety Management Certificate',1,'2026-11-20 15:00:00'),
(533,277,'MainContract','[DEMO] VM-2026-022 – Main Agreement',1,'2026-10-27 11:00:00'),
(534,277,'FoodSafetyCert','[DEMO] VM-2026-022 – Food Safety Management Certificate',1,'2026-11-04 15:00:00'),
(535,277,'BankGuarantee','[DEMO] VM-2026-022 – Bank Guarantee Confirmation',1,'2026-11-10 15:00:00'),
(536,278,'MainContract','[DEMO] VM-2026-023 – Main Agreement',1,'2026-10-16 11:00:00'),
(537,278,'BankGuarantee','[DEMO] VM-2026-023 – Bank Guarantee Confirmation',1,'2026-10-24 15:00:00'),
(538,279,'MainContract','[DEMO] VM-2026-024 – Main Agreement',1,'2026-10-11 11:00:00'),
(539,279,'Other','[DEMO] VM-2026-024 – Compliance & Reporting Schedule',0,'2026-10-19 15:00:00'),
(540,280,'MainContract','[DEMO] VM-2026-025 – Main Agreement',1,'2026-10-06 11:00:00'),
(541,280,'Appendix','[DEMO] VM-2026-025 – Appendix A – Commercial Terms',1,'2026-10-14 15:00:00'),
(542,281,'MainContract','[DEMO] VM-2026-026 – Main Agreement',1,'2026-10-01 11:00:00'),
(543,281,'CargoInsurance','[DEMO] VM-2026-026 – Cargo & Liability Insurance Certificate',1,'2026-10-09 15:00:00'),
(544,282,'MainContract','[DEMO] VM-2026-027 – Main Agreement',1,'2026-09-21 11:00:00'),
(545,282,'FoodSafetyCert','[DEMO] VM-2026-027 – Food Safety Management Certificate',1,'2026-09-29 15:00:00'),
(546,283,'MainContract','[DEMO] VM-2026-028 – Main Agreement',1,'2026-06-21 11:00:00'),
(547,283,'BankGuarantee','[DEMO] VM-2026-028 – Bank Guarantee Confirmation',1,'2026-06-29 15:00:00'),
(548,283,'Other','[DEMO] VM-2026-028 – Compliance & Reporting Schedule',0,'2026-07-05 15:00:00'),
(549,284,'MainContract','[DEMO] VM-2026-029 – Main Agreement',1,'2026-06-12 11:00:00'),
(550,284,'Other','[DEMO] VM-2026-029 – Compliance & Reporting Schedule',0,'2026-06-20 15:00:00'),
(551,284,'Appendix','[DEMO] VM-2026-029 – Appendix A – Commercial Terms',1,'2026-06-26 15:00:00'),
(552,285,'MainContract','[DEMO] VM-2026-030 – Main Agreement',1,'2026-06-03 11:00:00'),
(553,285,'Appendix','[DEMO] VM-2026-030 – Appendix A – Commercial Terms',1,'2026-06-11 15:00:00'),
(554,285,'CargoInsurance','[DEMO] VM-2026-030 – Cargo & Liability Insurance Certificate',1,'2026-06-17 15:00:00'),
(555,286,'MainContract','[DEMO] VM-2026-031 – Main Agreement',1,'2026-05-25 11:00:00'),
(556,286,'CargoInsurance','[DEMO] VM-2026-031 – Cargo & Liability Insurance Certificate',1,'2026-06-02 15:00:00'),
(557,286,'FoodSafetyCert','[DEMO] VM-2026-031 – Food Safety Management Certificate',1,'2026-06-08 15:00:00'),
(558,287,'MainContract','[DEMO] VM-2026-032 – Main Agreement',1,'2026-05-16 11:00:00'),
(559,287,'FoodSafetyCert','[DEMO] VM-2026-032 – Food Safety Management Certificate',1,'2026-05-24 15:00:00'),
(560,287,'BankGuarantee','[DEMO] VM-2026-032 – Bank Guarantee Confirmation',1,'2026-05-30 15:00:00'),
(561,288,'MainContract','[DEMO] VM-2026-033 – Main Agreement',1,'2026-05-07 11:00:00'),
(562,288,'BankGuarantee','[DEMO] VM-2026-033 – Bank Guarantee Confirmation',1,'2026-05-15 15:00:00'),
(563,288,'Other','[DEMO] VM-2026-033 – Compliance & Reporting Schedule',0,'2026-05-21 15:00:00'),
(564,289,'MainContract','[DEMO] VM-2026-034 – Main Agreement',1,'2026-04-28 11:00:00'),
(565,289,'Other','[DEMO] VM-2026-034 – Compliance & Reporting Schedule',0,'2026-05-06 15:00:00'),
(566,289,'Appendix','[DEMO] VM-2026-034 – Appendix A – Commercial Terms',1,'2026-05-12 15:00:00'),
(567,290,'MainContract','[DEMO] VM-2026-035 – Main Agreement',1,'2026-04-19 11:00:00'),
(568,290,'Appendix','[DEMO] VM-2026-035 – Appendix A – Commercial Terms',1,'2026-04-27 15:00:00'),
(569,290,'CargoInsurance','[DEMO] VM-2026-035 – Cargo & Liability Insurance Certificate',1,'2026-05-03 15:00:00'),
(570,291,'MainContract','[DEMO] VM-2026-036 – Main Agreement',1,'2026-09-28 11:00:00'),
(571,291,'CargoInsurance','[DEMO] VM-2026-036 – Cargo & Liability Insurance Certificate',1,'2026-10-06 15:00:00'),
(572,292,'MainContract','[DEMO] VM-2026-037 – Main Agreement',1,'2026-09-26 11:00:00'),
(573,292,'FoodSafetyCert','[DEMO] VM-2026-037 – Food Safety Management Certificate',1,'2026-10-04 15:00:00'),
(574,293,'MainContract','[DEMO] VM-2026-038 – Main Agreement',1,'2026-09-24 11:00:00'),
(575,293,'BankGuarantee','[DEMO] VM-2026-038 – Bank Guarantee Confirmation',1,'2026-10-02 15:00:00'),
(576,294,'MainContract','[DEMO] VM-2026-039 – Main Agreement',1,'2026-09-22 11:00:00'),
(577,294,'Other','[DEMO] VM-2026-039 – Compliance & Reporting Schedule',0,'2026-09-30 15:00:00'),
(578,295,'MainContract','[DEMO] VM-2026-040 – Main Agreement',1,'2026-09-20 11:00:00'),
(579,295,'Appendix','[DEMO] VM-2026-040 – Appendix A – Commercial Terms',1,'2026-09-28 15:00:00'),
(580,295,'CargoInsurance','[DEMO] VM-2026-040 – Cargo & Liability Insurance Certificate',1,'2026-10-04 15:00:00'),
(581,296,'MainContract','[DEMO] VM-2026-041 – Main Agreement',1,'2026-09-18 11:00:00'),
(582,296,'CargoInsurance','[DEMO] VM-2026-041 – Cargo & Liability Insurance Certificate',1,'2026-09-26 15:00:00'),
(583,296,'FoodSafetyCert','[DEMO] VM-2026-041 – Food Safety Management Certificate',1,'2026-10-02 15:00:00'),
(584,297,'MainContract','[DEMO] VM-2026-042 – Main Agreement',1,'2026-09-16 11:00:00'),
(585,297,'FoodSafetyCert','[DEMO] VM-2026-042 – Food Safety Management Certificate',1,'2026-09-24 15:00:00'),
(586,297,'BankGuarantee','[DEMO] VM-2026-042 – Bank Guarantee Confirmation',1,'2026-09-30 15:00:00'),
(587,298,'MainContract','[DEMO] VM-2026-043 – Main Agreement',1,'2026-09-14 11:00:00'),
(588,298,'BankGuarantee','[DEMO] VM-2026-043 – Bank Guarantee Confirmation',1,'2026-09-22 15:00:00'),
(589,298,'Other','[DEMO] VM-2026-043 – Compliance & Reporting Schedule',0,'2026-09-28 15:00:00'),
(590,299,'MainContract','[DEMO] VM-2026-044 – Main Agreement',1,'2026-09-12 11:00:00'),
(591,299,'Other','[DEMO] VM-2026-044 – Compliance & Reporting Schedule',0,'2026-09-20 15:00:00'),
(592,300,'MainContract','[DEMO] VM-2026-045 – Main Agreement',1,'2026-09-10 11:00:00'),
(593,300,'Appendix','[DEMO] VM-2026-045 – Appendix A – Commercial Terms',1,'2026-09-18 15:00:00'),
(594,300,'CargoInsurance','[DEMO] VM-2026-045 – Cargo & Liability Insurance Certificate',1,'2026-09-24 15:00:00'),
(595,301,'MainContract','[DEMO] VM-2026-046 – Main Agreement',0,'2025-11-12 11:00:00'),
(596,302,'MainContract','[DEMO] VM-2026-047 – Main Agreement',0,'2025-10-30 11:00:00'),
(597,303,'MainContract','[DEMO] VM-2026-048 – Main Agreement',0,'2025-10-17 11:00:00'),
(598,304,'MainContract','[DEMO] VM-2026-049 – Main Agreement',0,'2026-11-28 11:00:00'),
(599,305,'MainContract','[DEMO] VM-2026-050 – Main Agreement',0,'2026-11-15 11:00:00'),
(600,306,'MainContract','[DEMO] VM-2026-051 – Main Agreement',0,'2026-11-02 11:00:00'),
(601,307,'MainContract','[DEMO] VM-2026-052 – Main Agreement',0,'2026-10-20 11:00:00'),
(602,308,'MainContract','[DEMO] VM-2026-053 – Main Agreement',0,'2026-10-07 11:00:00'),
(603,309,'MainContract','[DEMO] VM-2026-054 – Main Agreement',0,'2026-09-24 11:00:00'),
(604,310,'MainContract','[DEMO] VM-2026-055 – Main Agreement',0,'2026-09-11 11:00:00'),
(605,311,'MainContract','[DEMO] VM-2026-056 – Main Agreement',0,'2026-08-29 11:00:00'),
(606,312,'MainContract','[DEMO] VM-2026-057 – Main Agreement',0,'2026-08-16 11:00:00'),
(607,313,'MainContract','[DEMO] VM-2026-058 – Main Agreement',0,'2026-08-03 11:00:00'),
(608,314,'MainContract','[DEMO] VM-2026-059 – Main Agreement',0,'2026-07-21 11:00:00'),
(609,315,'MainContract','[DEMO] VM-2026-060 – Main Agreement',0,'2026-07-08 11:00:00'),
(610,316,'MainContract','[DEMO] VM-2026-061 – Main Agreement',0,'2026-06-25 11:00:00'),
(611,317,'MainContract','[DEMO] VM-2026-062 – Main Agreement',0,'2026-06-12 11:00:00'),
(612,318,'MainContract','[DEMO] VM-2026-063 – Main Agreement',0,'2026-05-30 11:00:00'),
(613,319,'MainContract','[DEMO] VM-2026-064 – Main Agreement',0,'2026-05-17 11:00:00'),
(614,319,'Other','[DEMO] VM-2026-064 – Compliance & Reporting Schedule',0,'2026-05-25 15:00:00'),
(615,320,'MainContract','[DEMO] VM-2026-065 – Main Agreement',0,'2026-05-04 11:00:00'),
(616,320,'Appendix','[DEMO] VM-2026-065 – Appendix A – Commercial Terms',0,'2026-05-12 15:00:00'),
(617,321,'MainContract','[DEMO] VM-2026-066 – Main Agreement',0,'2026-04-21 11:00:00'),
(618,321,'CargoInsurance','[DEMO] VM-2026-066 – Cargo & Liability Insurance Certificate',0,'2026-04-29 15:00:00'),
(619,322,'MainContract','[DEMO] VM-2026-067 – Main Agreement',0,'2026-04-08 11:00:00'),
(620,322,'FoodSafetyCert','[DEMO] VM-2026-067 – Food Safety Management Certificate',0,'2026-04-16 15:00:00'),
(621,323,'MainContract','[DEMO] VM-2026-068 – Main Agreement',0,'2026-03-26 11:00:00'),
(622,323,'BankGuarantee','[DEMO] VM-2026-068 – Bank Guarantee Confirmation',0,'2026-04-03 15:00:00'),
(623,324,'MainContract','[DEMO] VM-2026-069 – Main Agreement',0,'2026-03-13 11:00:00'),
(624,324,'Other','[DEMO] VM-2026-069 – Compliance & Reporting Schedule',0,'2026-03-21 15:00:00'),
(625,325,'MainContract','[DEMO] VM-2026-070 – Main Agreement',0,'2026-02-28 11:00:00'),
(626,325,'Appendix','[DEMO] VM-2026-070 – Appendix A – Commercial Terms',0,'2026-03-08 15:00:00'),
(627,326,'MainContract','[DEMO] VM-2026-071 – Main Agreement',0,'2026-02-15 11:00:00'),
(628,326,'CargoInsurance','[DEMO] VM-2026-071 – Cargo & Liability Insurance Certificate',0,'2026-02-23 15:00:00'),
(629,327,'MainContract','[DEMO] VM-2026-072 – Main Agreement',0,'2026-02-02 11:00:00'),
(630,327,'FoodSafetyCert','[DEMO] VM-2026-072 – Food Safety Management Certificate',0,'2026-02-10 15:00:00'),
(631,328,'MainContract','[DEMO] VM-2026-073 – Main Agreement',0,'2026-01-20 11:00:00'),
(632,329,'MainContract','[DEMO] VM-2026-074 – Main Agreement',0,'2026-01-07 11:00:00'),
(633,330,'MainContract','[DEMO] VM-2026-075 – Main Agreement',0,'2025-12-25 11:00:00'),
(634,331,'MainContract','[DEMO] VM-2026-076 – Main Agreement',0,'2025-12-12 11:00:00'),
(635,332,'MainContract','[DEMO] VM-2026-077 – Main Agreement',0,'2025-11-29 11:00:00'),
(636,333,'MainContract','[DEMO] VM-2026-078 – Main Agreement',0,'2025-11-16 11:00:00'),
(637,334,'MainContract','[DEMO] VM-2026-079 – Main Agreement',1,'2025-11-03 11:00:00'),
(638,334,'Other','[DEMO] VM-2026-079 – Compliance & Reporting Schedule',0,'2025-11-11 15:00:00'),
(639,335,'MainContract','[DEMO] VM-2026-080 – Main Agreement',1,'2025-10-21 11:00:00'),
(640,335,'Appendix','[DEMO] VM-2026-080 – Appendix A – Commercial Terms',1,'2025-10-29 15:00:00'),
(641,336,'MainContract','[DEMO] VM-2026-081 – Main Agreement',1,'2026-12-02 11:00:00'),
(642,336,'CargoInsurance','[DEMO] VM-2026-081 – Cargo & Liability Insurance Certificate',1,'2026-12-10 15:00:00'),
(643,337,'MainContract','[DEMO] VM-2026-082 – Main Agreement',1,'2026-11-19 11:00:00'),
(644,337,'FoodSafetyCert','[DEMO] VM-2026-082 – Food Safety Management Certificate',1,'2026-11-27 15:00:00'),
(645,338,'MainContract','[DEMO] VM-2026-083 – Main Agreement',1,'2026-11-06 11:00:00'),
(646,338,'BankGuarantee','[DEMO] VM-2026-083 – Bank Guarantee Confirmation',1,'2026-11-14 15:00:00'),
(647,338,'Other','[DEMO] VM-2026-083 – Compliance & Reporting Schedule',0,'2026-11-20 15:00:00'),
(648,339,'MainContract','[DEMO] VM-2026-084 – Main Agreement',1,'2026-10-24 11:00:00'),
(649,339,'Other','[DEMO] VM-2026-084 – Compliance & Reporting Schedule',0,'2026-11-01 15:00:00'),
(650,339,'Appendix','[DEMO] VM-2026-084 – Appendix A – Commercial Terms',1,'2026-11-07 15:00:00'),
(651,340,'MainContract','[DEMO] VM-2026-085 – Main Agreement',1,'2026-10-11 11:00:00'),
(652,340,'Appendix','[DEMO] VM-2026-085 – Appendix A – Commercial Terms',1,'2026-10-19 15:00:00'),
(653,340,'CargoInsurance','[DEMO] VM-2026-085 – Cargo & Liability Insurance Certificate',1,'2026-10-25 15:00:00'),
(654,341,'MainContract','[DEMO] VM-2026-086 – Main Agreement',1,'2026-09-28 11:00:00'),
(655,341,'CargoInsurance','[DEMO] VM-2026-086 – Cargo & Liability Insurance Certificate',1,'2026-10-06 15:00:00'),
(656,341,'FoodSafetyCert','[DEMO] VM-2026-086 – Food Safety Management Certificate',1,'2026-10-12 15:00:00'),
(657,342,'MainContract','[DEMO] VM-2026-087 – Main Agreement',1,'2026-09-15 11:00:00'),
(658,342,'FoodSafetyCert','[DEMO] VM-2026-087 – Food Safety Management Certificate',1,'2026-09-23 15:00:00'),
(659,342,'BankGuarantee','[DEMO] VM-2026-087 – Bank Guarantee Confirmation',1,'2026-09-29 15:00:00'),
(660,343,'MainContract','[DEMO] VM-2026-088 – Main Agreement',1,'2026-09-02 11:00:00'),
(661,343,'BankGuarantee','[DEMO] VM-2026-088 – Bank Guarantee Confirmation',1,'2026-09-10 15:00:00'),
(662,343,'Other','[DEMO] VM-2026-088 – Compliance & Reporting Schedule',0,'2026-09-16 15:00:00'),
(663,344,'MainContract','[DEMO] VM-2026-089 – Main Agreement',1,'2026-08-20 11:00:00'),
(664,344,'Other','[DEMO] VM-2026-089 – Compliance & Reporting Schedule',0,'2026-08-28 15:00:00'),
(665,344,'Appendix','[DEMO] VM-2026-089 – Appendix A – Commercial Terms',1,'2026-09-03 15:00:00'),
(666,345,'MainContract','[DEMO] VM-2026-090 – Main Agreement',1,'2026-08-07 11:00:00'),
(667,345,'Appendix','[DEMO] VM-2026-090 – Appendix A – Commercial Terms',1,'2026-08-15 15:00:00'),
(668,345,'CargoInsurance','[DEMO] VM-2026-090 – Cargo & Liability Insurance Certificate',1,'2026-08-21 15:00:00'),
(669,346,'MainContract','[DEMO] VM-2026-091 – Main Agreement',1,'2026-07-25 11:00:00'),
(670,346,'CargoInsurance','[DEMO] VM-2026-091 – Cargo & Liability Insurance Certificate',1,'2026-08-02 15:00:00'),
(671,346,'FoodSafetyCert','[DEMO] VM-2026-091 – Food Safety Management Certificate',1,'2026-08-08 15:00:00'),
(672,347,'MainContract','[DEMO] VM-2026-092 – Main Agreement',1,'2026-07-12 11:00:00'),
(673,347,'FoodSafetyCert','[DEMO] VM-2026-092 – Food Safety Management Certificate',1,'2026-07-20 15:00:00'),
(674,347,'BankGuarantee','[DEMO] VM-2026-092 – Bank Guarantee Confirmation',1,'2026-07-26 15:00:00'),
(675,348,'MainContract','[DEMO] VM-2026-093 – Main Agreement',1,'2025-04-29 11:00:00'),
(676,348,'BankGuarantee','[DEMO] VM-2026-093 – Bank Guarantee Confirmation',1,'2025-05-07 15:00:00'),
(677,349,'MainContract','[DEMO] VM-2026-094 – Main Agreement',1,'2025-04-28 11:00:00'),
(678,349,'Other','[DEMO] VM-2026-094 – Compliance & Reporting Schedule',0,'2025-05-06 15:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=423 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(346,85,319,NULL,146,'[DEMO] Manager approval required: VM-2026-064','The demonstration contract \"Corporate Administrative Services Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-05-25 09:00:00',NULL),
(347,95,319,NULL,146,'[DEMO] Your contract is awaiting manager approval: VM-2026-064','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-05-25 09:00:00','2026-05-26 10:00:00'),
(348,85,320,NULL,119,'[DEMO] Manager approval required: VM-2026-065','The demonstration contract \"Aseptic Carton Packaging Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-05-12 09:00:00','2026-05-13 10:00:00'),
(349,90,320,NULL,119,'[DEMO] Your contract is awaiting manager approval: VM-2026-065','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-05-12 09:00:00',NULL),
(350,85,321,NULL,126,'[DEMO] Manager approval required: VM-2026-066','The demonstration contract \"Filling Line Upgrade Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-29 09:00:00',NULL),
(351,91,321,NULL,126,'[DEMO] Your contract is awaiting manager approval: VM-2026-066','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-29 09:00:00','2026-04-30 10:00:00'),
(352,85,322,NULL,133,'[DEMO] Manager approval required: VM-2026-067','The demonstration contract \"Cybersecurity Monitoring Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-04-16 09:00:00','2026-04-17 10:00:00'),
(353,98,322,NULL,133,'[DEMO] Your contract is awaiting manager approval: VM-2026-067','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-04-16 09:00:00',NULL),
(354,85,323,NULL,140,'[DEMO] Manager approval required: VM-2026-068','The demonstration contract \"Regional Distribution Centre Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-04-03 09:00:00',NULL),
(355,93,323,NULL,140,'[DEMO] Your contract is awaiting manager approval: VM-2026-068','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-04-03 09:00:00','2026-04-04 10:00:00'),
(356,85,324,NULL,147,'[DEMO] Manager approval required: VM-2026-069','The demonstration contract \"General Trade Distribution Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-03-21 09:00:00','2026-03-22 10:00:00'),
(357,94,324,NULL,147,'[DEMO] Your contract is awaiting manager approval: VM-2026-069','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-03-21 09:00:00',NULL),
(358,85,325,NULL,120,'[DEMO] Manager approval required: VM-2026-070','The demonstration contract \"PET Bottle Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-03-08 09:00:00',NULL),
(359,91,325,NULL,120,'[DEMO] Your contract is awaiting manager approval: VM-2026-070','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-03-08 09:00:00','2026-03-09 10:00:00'),
(360,85,326,NULL,127,'[DEMO] Manager approval required: VM-2026-071','The demonstration contract \"Industrial Refrigeration System Supply Agreement\" completed legal review and is awaiting final manager approval.','Warning',1,'2026-02-23 09:00:00','2026-02-24 10:00:00'),
(361,92,326,NULL,127,'[DEMO] Your contract is awaiting manager approval: VM-2026-071','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',0,'2026-02-23 09:00:00',NULL),
(362,85,327,NULL,134,'[DEMO] Manager approval required: VM-2026-072','The demonstration contract \"ERP Application Support Agreement\" completed legal review and is awaiting final manager approval.','Warning',0,'2026-02-10 09:00:00',NULL),
(363,98,327,NULL,134,'[DEMO] Your contract is awaiting manager approval: VM-2026-072','Legal review is complete. The contract remains in Pending Approval for demonstration purposes.','Info',1,'2026-02-10 09:00:00','2026-02-11 10:00:00'),
(364,94,328,NULL,141,'[DEMO] Revision requested: VM-2026-073','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2026-01-23 14:00:00','2026-01-24 10:00:00'),
(365,85,328,NULL,141,'[DEMO] Revision history: VM-2026-073','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2026-01-23 14:00:00',NULL),
(366,93,329,NULL,148,'[DEMO] Revision requested: VM-2026-074','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2026-01-10 14:00:00',NULL),
(367,85,329,NULL,148,'[DEMO] Revision history: VM-2026-074','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2026-01-10 14:00:00','2026-01-11 10:00:00'),
(368,92,330,NULL,121,'[DEMO] Revision requested: VM-2026-075','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-28 14:00:00','2025-12-29 10:00:00'),
(369,85,330,NULL,121,'[DEMO] Revision history: VM-2026-075','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-28 14:00:00',NULL),
(370,89,331,NULL,128,'[DEMO] Revision requested: VM-2026-076','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-12-15 14:00:00',NULL),
(371,85,331,NULL,128,'[DEMO] Revision history: VM-2026-076','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-12-15 14:00:00','2025-12-16 10:00:00'),
(372,98,332,NULL,135,'[DEMO] Revision requested: VM-2026-077','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',1,'2025-12-02 14:00:00','2025-12-03 10:00:00'),
(373,85,332,NULL,135,'[DEMO] Revision history: VM-2026-077','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',0,'2025-12-02 14:00:00',NULL),
(374,97,333,NULL,142,'[DEMO] Revision requested: VM-2026-078','Legal review returned the demonstration contract for revision. Update the request and resubmit.','Warning',0,'2025-11-19 14:00:00',NULL),
(375,85,333,NULL,142,'[DEMO] Revision history: VM-2026-078','A demonstration contract has a pending revision request; the workflow history is available on the contract page.','Info',1,'2025-11-19 14:00:00','2025-11-20 10:00:00'),
(376,92,285,NULL,118,'[DEMO] Contract expiring soon: VM-2026-030','Demonstration contract \"Seasonal Milk Volume Commitment\" expires on 2026-12-22.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(377,85,285,NULL,118,'[DEMO] Expiry review required: VM-2026-030','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(378,91,288,NULL,121,'[DEMO] Contract expiring soon: VM-2026-033','Demonstration contract \"PET Bottle Supply Agreement\" expires on 2026-12-25.','Warning',0,'2026-12-08 08:00:00',NULL),
(379,85,288,NULL,121,'[DEMO] Expiry review required: VM-2026-033','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(380,94,340,NULL,123,'[DEMO] Contract expiring soon: VM-2026-085','Demonstration contract \"Regional Distribution Logistics Agreement\" expires on 2026-12-20.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(381,85,340,NULL,123,'[DEMO] Expiry review required: VM-2026-085','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(382,97,343,NULL,144,'[DEMO] Contract expiring soon: VM-2026-088','Demonstration contract \"Microbiological Testing Agreement\" expires on 2026-12-23.','Warning',0,'2026-12-08 08:00:00',NULL),
(383,85,343,NULL,144,'[DEMO] Expiry review required: VM-2026-088','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(384,92,346,NULL,131,'[DEMO] Contract expiring soon: VM-2026-091','Demonstration contract \"Preventive Maintenance Service Agreement\" expires on 2026-12-26.','Warning',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(385,85,346,NULL,131,'[DEMO] Expiry review required: VM-2026-091','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',0,'2026-12-08 08:00:00',NULL),
(386,96,347,NULL,138,'[DEMO] Contract expiring soon: VM-2026-092','Demonstration contract \"Digital Campaign Production Agreement\" expires on 2026-12-27.','Warning',0,'2026-12-08 08:00:00',NULL),
(387,85,347,NULL,138,'[DEMO] Expiry review required: VM-2026-092','This demonstration contract is within the 30-day expiry window and needs a renewal decision.','Info',1,'2026-12-08 08:00:00','2026-12-09 10:00:00'),
(388,89,NULL,NULL,116,'[DEMO] Proposal update: CP-2026-002','Your demonstration contract request \"Raw Dairy Milk Supply Agreement\" has a new review decision.','Info',1,'2026-11-18 11:00:00','2026-11-19 10:00:00'),
(389,90,NULL,NULL,117,'[DEMO] Proposal update: CP-2026-003','Your demonstration contract request \"Organic Alfalfa & Feed Supply Agreement\" has a new review decision.','Info',0,'2026-11-11 11:00:00',NULL),
(390,91,NULL,NULL,118,'[DEMO] Proposal update: CP-2026-004','Your demonstration contract request \"Fresh Milk Collection Agreement\" has a new review decision.','Info',1,'2026-11-04 11:00:00','2026-11-05 10:00:00'),
(391,92,NULL,NULL,119,'[DEMO] Proposal update: CP-2026-005','Your demonstration contract request \"Sustainable Packaging Development Agreement\" has a new review decision.','Info',0,'2026-10-28 11:00:00',NULL),
(392,89,NULL,NULL,120,'[DEMO] Proposal update: CP-2026-006','Your demonstration contract request \"Primary Packaging Supply Agreement\" has a new review decision.','Info',1,'2026-10-21 11:00:00','2026-10-22 10:00:00'),
(393,90,NULL,NULL,121,'[DEMO] Proposal update: CP-2026-007','Your demonstration contract request \"Aseptic Carton Packaging Agreement\" has a new review decision.','Info',0,'2026-10-14 11:00:00',NULL),
(394,99,NULL,NULL,116,'[DEMO] Partner profile approved: VNM-DM-001','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-11-30 10:00:00','2026-12-11 21:31:41'),
(395,100,NULL,NULL,117,'[DEMO] Partner profile approved: VNM-DM-002','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-03 10:00:00','2026-12-04 10:00:00'),
(396,101,NULL,NULL,118,'[DEMO] Partner profile approved: VNM-DM-003','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-06 10:00:00',NULL),
(397,102,NULL,NULL,119,'[DEMO] Partner profile approved: VNM-DM-004','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',1,'2026-12-09 10:00:00','2026-12-10 10:00:00'),
(398,103,NULL,NULL,120,'[DEMO] Partner profile approved: VNM-DM-005','The demonstration partner profile was reviewed and approved for use in sample contracts.','Success',0,'2026-12-12 10:00:00',NULL),
(399,99,283,NULL,116,'[DEMO] Signing completed (demo): VM-2026-028','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-19 10:00:00','2026-08-20 10:00:00'),
(400,100,284,NULL,117,'[DEMO] Signing completed (demo): VM-2026-029','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-08-10 10:00:00',NULL),
(401,101,285,NULL,118,'[DEMO] Signing completed (demo): VM-2026-030','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-08-01 10:00:00','2026-08-02 10:00:00'),
(402,102,286,NULL,119,'[DEMO] Signing completed (demo): VM-2026-031','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-23 10:00:00',NULL),
(403,103,287,NULL,120,'[DEMO] Signing completed (demo): VM-2026-032','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-07-14 10:00:00','2026-07-15 10:00:00'),
(404,104,288,NULL,121,'[DEMO] Signing completed (demo): VM-2026-033','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-07-05 10:00:00',NULL),
(405,105,289,NULL,122,'[DEMO] Signing completed (demo): VM-2026-034','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',1,'2026-06-26 10:00:00','2026-06-27 10:00:00'),
(406,106,290,NULL,123,'[DEMO] Signing completed (demo): VM-2026-035','The simulated signing workflow for this contract has completed. This is a demo record only and is not legally valid.','Success',0,'2026-06-17 10:00:00',NULL),
(407,99,291,NULL,116,'[DEMO] Signing request pending: VM-2026-036','A demonstration signing request is waiting to be sent for confirmation.','Info',1,'2026-11-16 10:00:00','2026-12-11 21:31:41'),
(408,89,291,NULL,116,'[DEMO] Demo signing request created: VM-2026-036','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-16 10:00:00','2026-11-17 10:00:00'),
(409,100,292,NULL,117,'[DEMO] Signing request pending: VM-2026-037','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-14 10:00:00',NULL),
(410,90,292,NULL,117,'[DEMO] Demo signing request created: VM-2026-037','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-14 10:00:00','2026-11-15 10:00:00'),
(411,101,293,NULL,118,'[DEMO] Signing request pending: VM-2026-038','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-12 10:00:00',NULL),
(412,91,293,NULL,118,'[DEMO] Demo signing request created: VM-2026-038','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-12 10:00:00','2026-11-13 10:00:00'),
(413,102,294,NULL,119,'[DEMO] Signing request pending: VM-2026-039','A demonstration signing request is waiting to be sent for confirmation.','Info',0,'2026-11-10 10:00:00',NULL),
(414,92,294,NULL,119,'[DEMO] Demo signing request created: VM-2026-039','A simulated signing request was created for this contract. No real signature is produced.','Info',1,'2026-11-10 10:00:00','2026-11-11 10:00:00'),
(415,103,295,NULL,120,'[DEMO] Awaiting your confirmation (demo): VM-2026-040','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-08 10:00:00',NULL),
(416,104,296,NULL,121,'[DEMO] Awaiting your confirmation (demo): VM-2026-041','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-06 10:00:00',NULL),
(417,105,297,NULL,122,'[DEMO] Awaiting your confirmation (demo): VM-2026-042','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-04 10:00:00',NULL),
(418,106,298,NULL,123,'[DEMO] Awaiting your confirmation (demo): VM-2026-043','Please review the document version and confirm the simulated signing request.','Warning',0,'2026-11-02 10:00:00',NULL),
(419,99,299,NULL,116,'[DEMO] Signing request rejected (demo): VM-2026-044','The designated signer rejected the demonstration signing request. No signature was produced.','Warning',1,'2026-10-31 10:00:00','2026-11-01 10:00:00'),
(420,89,299,NULL,116,'[DEMO] Signer rejected the demo request: VM-2026-044','The external signer rejected the simulated signing request.','Info',0,'2026-10-31 10:00:00',NULL),
(421,90,300,NULL,120,'[DEMO] Demo signing failed: VM-2026-045','The simulated signing failed because the demo certificate was revoked before confirmation. No signature was produced.','Warning',0,'2026-10-29 10:00:00',NULL),
(422,85,300,NULL,120,'[DEMO] Signing failure recorded: VM-2026-045','A failed demonstration signing attempt is recorded for review.','Info',1,'2026-10-29 10:00:00','2026-10-30 10:00:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(114,316,139,87,'Pending','[DEMO-SEED C045 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-06-24 09:30:00',NULL),
(115,317,140,88,'Pending','[DEMO-SEED C046 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-06-11 09:30:00',NULL),
(116,318,141,87,'Pending','[DEMO-SEED C047 RV-1] Submitted for legal review; awaiting the reviewer decision.','2026-05-29 09:30:00',NULL),
(117,319,142,87,'Approved','[DEMO-SEED C048 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-17 10:00:00','2026-05-20 14:00:00'),
(118,320,143,88,'Approved','[DEMO-SEED C049 RV-1] Legal review approved. Awaiting the manager approval level.','2026-05-04 10:00:00','2026-05-07 14:00:00'),
(119,321,144,87,'Approved','[DEMO-SEED C050 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-21 10:00:00','2026-04-24 14:00:00'),
(120,322,145,88,'Approved','[DEMO-SEED C051 RV-1] Legal review approved. Awaiting the manager approval level.','2026-04-08 10:00:00','2026-04-11 14:00:00'),
(121,323,146,87,'Approved','[DEMO-SEED C052 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-26 10:00:00','2026-03-29 14:00:00'),
(122,324,147,88,'Approved','[DEMO-SEED C053 RV-1] Legal review approved. Awaiting the manager approval level.','2026-03-13 10:00:00','2026-03-16 14:00:00'),
(123,325,148,87,'Approved','[DEMO-SEED C054 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-28 10:00:00','2026-03-03 14:00:00'),
(124,326,149,88,'Approved','[DEMO-SEED C055 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-15 10:00:00','2026-02-18 14:00:00'),
(125,327,150,87,'Approved','[DEMO-SEED C056 RV-1] Legal review approved. Awaiting the manager approval level.','2026-02-02 10:00:00','2026-02-05 14:00:00'),
(126,328,151,87,'RevisionRequired','[DEMO-SEED C057 RV-RV] Demo review: please clarify the termination and penalty clauses.','2026-01-20 10:00:00','2026-01-22 16:00:00'),
(127,328,151,87,'Approved','[DEMO-SEED C057 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-16 09:00:00','2026-01-18 11:00:00'),
(128,329,152,88,'Rejected','[DEMO-SEED C058 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2026-01-07 10:00:00','2026-01-09 16:00:00'),
(129,329,152,88,'Approved','[DEMO-SEED C058 RV-0] Earlier demo review, superseded by a later revision request.','2026-01-03 09:00:00','2026-01-05 11:00:00'),
(130,330,153,87,'RevisionRequired','[DEMO-SEED C059 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-25 10:00:00','2025-12-27 16:00:00'),
(131,331,154,88,'RevisionRequired','[DEMO-SEED C060 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-12-12 10:00:00','2025-12-14 16:00:00'),
(132,332,155,87,'Rejected','[DEMO-SEED C061 RV-RJ] Demo review: the liability cap is not acceptable; request rejected.','2025-11-29 10:00:00','2025-12-01 16:00:00'),
(133,333,156,88,'RevisionRequired','[DEMO-SEED C062 RV-RV] Demo review: please clarify the termination and penalty clauses.','2025-11-16 10:00:00','2025-11-18 16:00:00'),
(134,278,157,87,'Approved','[DEMO-SEED C007 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-16 10:00:00','2026-10-19 14:30:00'),
(135,279,158,88,'Approved','[DEMO-SEED C008 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-11 10:00:00','2026-10-14 14:30:00'),
(136,280,159,87,'Approved','[DEMO-SEED C009 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-06 10:00:00','2026-10-09 14:30:00'),
(137,281,160,88,'Approved','[DEMO-SEED C010 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-01 10:00:00','2026-10-04 14:30:00'),
(138,282,161,87,'Approved','[DEMO-SEED C011 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-21 10:00:00','2026-09-24 14:30:00'),
(139,291,162,88,'Approved','[DEMO-SEED C020 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-28 10:00:00','2026-10-01 14:30:00'),
(140,292,163,87,'Approved','[DEMO-SEED C021 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-09-26 10:00:00','2026-09-29 14:30:00'),
(141,272,164,88,'Approved','[DEMO-SEED C001 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-26 10:00:00','2026-11-29 14:30:00'),
(142,273,165,87,'Approved','[DEMO-SEED C002 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-21 10:00:00','2026-11-24 14:30:00'),
(143,274,166,88,'Approved','[DEMO-SEED C003 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-16 10:00:00','2026-11-19 14:30:00'),
(144,275,167,87,'Approved','[DEMO-SEED C004 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-11 10:00:00','2026-11-14 14:30:00'),
(145,276,168,88,'Approved','[DEMO-SEED C005 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-11-06 10:00:00','2026-11-09 14:30:00'),
(146,277,169,87,'Approved','[DEMO-SEED C006 RV-1] Legal review completed. Standard clauses accepted; no blocking risk identified.','2026-10-27 10:00:00','2026-10-30 14:30:00');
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
('DM-ADM-01',85,1,'Nguyễn Hữu Minh','Quản trị viên Hệ thống Hợp đồng'),
('DM-CON-01',91,2,'Bùi Thanh Hà','Chuyên viên Quản trị Hợp đồng'),
('DM-CON-02',92,2,'Nguyễn Đức Thịnh','Điều phối viên Hợp đồng'),
('DM-FIN-01',95,16,'Cao Thị Ngọc','Kế toán Hợp đồng'),
('DM-IT-01',98,19,'Nguyễn Bảo Châu','Chuyên viên Hệ thống'),
('DM-LEG-01',87,1,'Phạm Thùy Dương','Chuyên viên Pháp chế Cấp cao'),
('DM-LEG-02',88,1,'Đỗ Minh Khôi','Chuyên viên Pháp chế'),
('DM-LOG-01',93,3,'Trương Mỹ Linh','Chuyên viên Điều phối Vận tải'),
('DM-LOG-02',94,3,'Hồ Văn Kiên','Chuyên viên Kho vận'),
('DM-MGR-01',86,2,'Trần Quốc Bảo','Trưởng phòng Quản trị Hợp đồng'),
('DM-MKT-01',96,17,'Đặng Quỳnh Trang','Chuyên viên Marketing'),
('DM-PRC-01',89,2,'Lê Ngọc Hân','Chuyên viên Thu mua'),
('DM-PRC-02',90,2,'Võ Anh Tuấn','Chuyên viên Thu mua Nguyên liệu'),
('DM-QA-01',97,18,'Phan Văn Lộc','Chuyên viên Đảm bảo Chất lượng'),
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
) ENGINE=InnoDB AUTO_INCREMENT=1251 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(958,272,89,NULL,'Draft','[DEMO-SEED C001 SH-1] Demo status transition recorded by the seeder.','2026-11-25 10:13:00'),
(959,272,89,'Draft','PendingReview','[DEMO-SEED C001 SH-2] Demo status transition recorded by the seeder.','2026-11-28 11:26:00'),
(960,272,89,'PendingReview','PendingApproval','[DEMO-SEED C001 SH-3] Demo status transition recorded by the seeder.','2026-12-01 12:39:00'),
(961,272,85,'PendingApproval','Approved','[DEMO-SEED C001 SH-4] Demo status transition recorded by the seeder.','2026-12-04 13:52:00'),
(962,272,85,'Approved','Active','[DEMO-SEED C001 SH-5] Demo status transition recorded by the seeder.','2026-12-07 14:05:00'),
(963,273,90,NULL,'Draft','[DEMO-SEED C002 SH-1] Demo status transition recorded by the seeder.','2026-11-20 10:13:00'),
(964,273,90,'Draft','PendingReview','[DEMO-SEED C002 SH-2] Demo status transition recorded by the seeder.','2026-11-23 11:26:00'),
(965,273,90,'PendingReview','PendingApproval','[DEMO-SEED C002 SH-3] Demo status transition recorded by the seeder.','2026-11-26 12:39:00'),
(966,273,85,'PendingApproval','Approved','[DEMO-SEED C002 SH-4] Demo status transition recorded by the seeder.','2026-11-29 13:52:00'),
(967,273,85,'Approved','Active','[DEMO-SEED C002 SH-5] Demo status transition recorded by the seeder.','2026-12-02 14:05:00'),
(968,274,91,NULL,'Draft','[DEMO-SEED C003 SH-1] Demo status transition recorded by the seeder.','2026-11-15 10:13:00'),
(969,274,91,'Draft','PendingReview','[DEMO-SEED C003 SH-2] Demo status transition recorded by the seeder.','2026-11-18 11:26:00'),
(970,274,91,'PendingReview','PendingApproval','[DEMO-SEED C003 SH-3] Demo status transition recorded by the seeder.','2026-11-21 12:39:00'),
(971,274,85,'PendingApproval','Approved','[DEMO-SEED C003 SH-4] Demo status transition recorded by the seeder.','2026-11-24 13:52:00'),
(972,274,85,'Approved','Active','[DEMO-SEED C003 SH-5] Demo status transition recorded by the seeder.','2026-11-27 14:05:00'),
(973,275,92,NULL,'Draft','[DEMO-SEED C004 SH-1] Demo status transition recorded by the seeder.','2026-11-10 10:13:00'),
(974,275,92,'Draft','PendingReview','[DEMO-SEED C004 SH-2] Demo status transition recorded by the seeder.','2026-11-13 11:26:00'),
(975,275,92,'PendingReview','PendingApproval','[DEMO-SEED C004 SH-3] Demo status transition recorded by the seeder.','2026-11-16 12:39:00'),
(976,275,85,'PendingApproval','Approved','[DEMO-SEED C004 SH-4] Demo status transition recorded by the seeder.','2026-11-19 13:52:00'),
(977,275,85,'Approved','Active','[DEMO-SEED C004 SH-5] Demo status transition recorded by the seeder.','2026-11-22 14:05:00'),
(978,276,89,NULL,'Draft','[DEMO-SEED C005 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(979,276,89,'Draft','PendingReview','[DEMO-SEED C005 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(980,276,89,'PendingReview','PendingApproval','[DEMO-SEED C005 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(981,276,85,'PendingApproval','Approved','[DEMO-SEED C005 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(982,276,85,'Approved','Active','[DEMO-SEED C005 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(983,277,90,NULL,'Draft','[DEMO-SEED C006 SH-1] Demo status transition recorded by the seeder.','2026-10-26 10:13:00'),
(984,277,90,'Draft','PendingReview','[DEMO-SEED C006 SH-2] Demo status transition recorded by the seeder.','2026-10-29 11:26:00'),
(985,277,90,'PendingReview','PendingApproval','[DEMO-SEED C006 SH-3] Demo status transition recorded by the seeder.','2026-11-01 12:39:00'),
(986,277,85,'PendingApproval','Approved','[DEMO-SEED C006 SH-4] Demo status transition recorded by the seeder.','2026-11-04 13:52:00'),
(987,277,85,'Approved','Active','[DEMO-SEED C006 SH-5] Demo status transition recorded by the seeder.','2026-11-07 14:05:00'),
(988,278,93,NULL,'Draft','[DEMO-SEED C007 SH-1] Demo status transition recorded by the seeder.','2026-10-15 10:13:00'),
(989,278,93,'Draft','PendingReview','[DEMO-SEED C007 SH-2] Demo status transition recorded by the seeder.','2026-10-18 11:26:00'),
(990,278,93,'PendingReview','PendingApproval','[DEMO-SEED C007 SH-3] Demo status transition recorded by the seeder.','2026-10-21 12:39:00'),
(991,278,85,'PendingApproval','Approved','[DEMO-SEED C007 SH-4] Demo status transition recorded by the seeder.','2026-10-24 13:52:00'),
(992,279,94,NULL,'Draft','[DEMO-SEED C008 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(993,279,94,'Draft','PendingReview','[DEMO-SEED C008 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(994,279,94,'PendingReview','PendingApproval','[DEMO-SEED C008 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(995,279,85,'PendingApproval','Approved','[DEMO-SEED C008 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(996,280,89,NULL,'Draft','[DEMO-SEED C009 SH-1] Demo status transition recorded by the seeder.','2026-10-05 10:13:00'),
(997,280,89,'Draft','PendingReview','[DEMO-SEED C009 SH-2] Demo status transition recorded by the seeder.','2026-10-08 11:26:00'),
(998,280,89,'PendingReview','PendingApproval','[DEMO-SEED C009 SH-3] Demo status transition recorded by the seeder.','2026-10-11 12:39:00'),
(999,280,85,'PendingApproval','Approved','[DEMO-SEED C009 SH-4] Demo status transition recorded by the seeder.','2026-10-14 13:52:00'),
(1000,281,90,NULL,'Draft','[DEMO-SEED C010 SH-1] Demo status transition recorded by the seeder.','2026-09-30 10:13:00'),
(1001,281,90,'Draft','PendingReview','[DEMO-SEED C010 SH-2] Demo status transition recorded by the seeder.','2026-10-03 11:26:00'),
(1002,281,90,'PendingReview','PendingApproval','[DEMO-SEED C010 SH-3] Demo status transition recorded by the seeder.','2026-10-06 12:39:00'),
(1003,281,85,'PendingApproval','Approved','[DEMO-SEED C010 SH-4] Demo status transition recorded by the seeder.','2026-10-09 13:52:00'),
(1004,282,91,NULL,'Draft','[DEMO-SEED C011 SH-1] Demo status transition recorded by the seeder.','2026-09-20 10:13:00'),
(1005,282,91,'Draft','PendingReview','[DEMO-SEED C011 SH-2] Demo status transition recorded by the seeder.','2026-09-23 11:26:00'),
(1006,282,91,'PendingReview','PendingApproval','[DEMO-SEED C011 SH-3] Demo status transition recorded by the seeder.','2026-09-26 12:39:00'),
(1007,282,85,'PendingApproval','Approved','[DEMO-SEED C011 SH-4] Demo status transition recorded by the seeder.','2026-09-29 13:52:00'),
(1008,283,90,NULL,'Draft','[DEMO-SEED C012 SH-1] Demo status transition recorded by the seeder.','2026-06-20 10:13:00'),
(1009,283,90,'Draft','PendingReview','[DEMO-SEED C012 SH-2] Demo status transition recorded by the seeder.','2026-06-23 11:26:00'),
(1010,283,90,'PendingReview','PendingApproval','[DEMO-SEED C012 SH-3] Demo status transition recorded by the seeder.','2026-06-26 12:39:00'),
(1011,283,85,'PendingApproval','Approved','[DEMO-SEED C012 SH-4] Demo status transition recorded by the seeder.','2026-06-29 13:52:00'),
(1012,283,85,'Approved','Active','[DEMO-SEED C012 SH-5] Demo status transition recorded by the seeder.','2026-07-02 14:05:00'),
(1013,284,91,NULL,'Draft','[DEMO-SEED C013 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(1014,284,91,'Draft','PendingReview','[DEMO-SEED C013 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(1015,284,91,'PendingReview','PendingApproval','[DEMO-SEED C013 SH-3] Demo status transition recorded by the seeder.','2026-06-17 12:39:00'),
(1016,284,85,'PendingApproval','Approved','[DEMO-SEED C013 SH-4] Demo status transition recorded by the seeder.','2026-06-20 13:52:00'),
(1017,284,85,'Approved','Active','[DEMO-SEED C013 SH-5] Demo status transition recorded by the seeder.','2026-06-23 14:05:00'),
(1018,285,92,NULL,'Draft','[DEMO-SEED C014 SH-1] Demo status transition recorded by the seeder.','2026-06-02 10:13:00'),
(1019,285,92,'Draft','PendingReview','[DEMO-SEED C014 SH-2] Demo status transition recorded by the seeder.','2026-06-05 11:26:00'),
(1020,285,92,'PendingReview','PendingApproval','[DEMO-SEED C014 SH-3] Demo status transition recorded by the seeder.','2026-06-08 12:39:00'),
(1021,285,85,'PendingApproval','Approved','[DEMO-SEED C014 SH-4] Demo status transition recorded by the seeder.','2026-06-11 13:52:00'),
(1022,285,85,'Approved','Active','[DEMO-SEED C014 SH-5] Demo status transition recorded by the seeder.','2026-06-14 14:05:00'),
(1023,286,89,NULL,'Draft','[DEMO-SEED C015 SH-1] Demo status transition recorded by the seeder.','2026-05-24 10:13:00'),
(1024,286,89,'Draft','PendingReview','[DEMO-SEED C015 SH-2] Demo status transition recorded by the seeder.','2026-05-27 11:26:00'),
(1025,286,89,'PendingReview','PendingApproval','[DEMO-SEED C015 SH-3] Demo status transition recorded by the seeder.','2026-05-30 12:39:00'),
(1026,286,85,'PendingApproval','Approved','[DEMO-SEED C015 SH-4] Demo status transition recorded by the seeder.','2026-06-02 13:52:00'),
(1027,286,85,'Approved','Active','[DEMO-SEED C015 SH-5] Demo status transition recorded by the seeder.','2026-06-05 14:05:00'),
(1028,287,90,NULL,'Draft','[DEMO-SEED C016 SH-1] Demo status transition recorded by the seeder.','2026-05-15 10:13:00'),
(1029,287,90,'Draft','PendingReview','[DEMO-SEED C016 SH-2] Demo status transition recorded by the seeder.','2026-05-18 11:26:00'),
(1030,287,90,'PendingReview','PendingApproval','[DEMO-SEED C016 SH-3] Demo status transition recorded by the seeder.','2026-05-21 12:39:00'),
(1031,287,85,'PendingApproval','Approved','[DEMO-SEED C016 SH-4] Demo status transition recorded by the seeder.','2026-05-24 13:52:00'),
(1032,287,85,'Approved','Active','[DEMO-SEED C016 SH-5] Demo status transition recorded by the seeder.','2026-05-27 14:05:00'),
(1033,288,91,NULL,'Draft','[DEMO-SEED C017 SH-1] Demo status transition recorded by the seeder.','2026-05-06 10:13:00'),
(1034,288,91,'Draft','PendingReview','[DEMO-SEED C017 SH-2] Demo status transition recorded by the seeder.','2026-05-09 11:26:00'),
(1035,288,91,'PendingReview','PendingApproval','[DEMO-SEED C017 SH-3] Demo status transition recorded by the seeder.','2026-05-12 12:39:00'),
(1036,288,85,'PendingApproval','Approved','[DEMO-SEED C017 SH-4] Demo status transition recorded by the seeder.','2026-05-15 13:52:00'),
(1037,288,85,'Approved','Active','[DEMO-SEED C017 SH-5] Demo status transition recorded by the seeder.','2026-05-18 14:05:00'),
(1038,289,94,NULL,'Draft','[DEMO-SEED C018 SH-1] Demo status transition recorded by the seeder.','2026-04-27 10:13:00'),
(1039,289,94,'Draft','PendingReview','[DEMO-SEED C018 SH-2] Demo status transition recorded by the seeder.','2026-04-30 11:26:00'),
(1040,289,94,'PendingReview','PendingApproval','[DEMO-SEED C018 SH-3] Demo status transition recorded by the seeder.','2026-05-03 12:39:00'),
(1041,289,85,'PendingApproval','Approved','[DEMO-SEED C018 SH-4] Demo status transition recorded by the seeder.','2026-05-06 13:52:00'),
(1042,289,85,'Approved','Active','[DEMO-SEED C018 SH-5] Demo status transition recorded by the seeder.','2026-05-09 14:05:00'),
(1043,290,93,NULL,'Draft','[DEMO-SEED C019 SH-1] Demo status transition recorded by the seeder.','2026-04-18 10:13:00'),
(1044,290,93,'Draft','PendingReview','[DEMO-SEED C019 SH-2] Demo status transition recorded by the seeder.','2026-04-21 11:26:00'),
(1045,290,93,'PendingReview','PendingApproval','[DEMO-SEED C019 SH-3] Demo status transition recorded by the seeder.','2026-04-24 12:39:00'),
(1046,290,85,'PendingApproval','Approved','[DEMO-SEED C019 SH-4] Demo status transition recorded by the seeder.','2026-04-27 13:52:00'),
(1047,290,85,'Approved','Active','[DEMO-SEED C019 SH-5] Demo status transition recorded by the seeder.','2026-04-30 14:05:00'),
(1048,291,89,NULL,'Draft','[DEMO-SEED C020 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1049,291,89,'Draft','PendingReview','[DEMO-SEED C020 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1050,291,89,'PendingReview','PendingApproval','[DEMO-SEED C020 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1051,291,85,'PendingApproval','Approved','[DEMO-SEED C020 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1052,292,90,NULL,'Draft','[DEMO-SEED C021 SH-1] Demo status transition recorded by the seeder.','2026-09-25 10:13:00'),
(1053,292,90,'Draft','PendingReview','[DEMO-SEED C021 SH-2] Demo status transition recorded by the seeder.','2026-09-28 11:26:00'),
(1054,292,90,'PendingReview','PendingApproval','[DEMO-SEED C021 SH-3] Demo status transition recorded by the seeder.','2026-10-01 12:39:00'),
(1055,292,85,'PendingApproval','Approved','[DEMO-SEED C021 SH-4] Demo status transition recorded by the seeder.','2026-10-04 13:52:00'),
(1056,293,91,NULL,'Draft','[DEMO-SEED C022 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1057,293,91,'Draft','PendingReview','[DEMO-SEED C022 SH-2] Demo status transition recorded by the seeder.','2026-09-26 11:26:00'),
(1058,293,91,'PendingReview','PendingApproval','[DEMO-SEED C022 SH-3] Demo status transition recorded by the seeder.','2026-09-29 12:39:00'),
(1059,293,85,'PendingApproval','Approved','[DEMO-SEED C022 SH-4] Demo status transition recorded by the seeder.','2026-10-02 13:52:00'),
(1060,294,92,NULL,'Draft','[DEMO-SEED C023 SH-1] Demo status transition recorded by the seeder.','2026-09-21 10:13:00'),
(1061,294,92,'Draft','PendingReview','[DEMO-SEED C023 SH-2] Demo status transition recorded by the seeder.','2026-09-24 11:26:00'),
(1062,294,92,'PendingReview','PendingApproval','[DEMO-SEED C023 SH-3] Demo status transition recorded by the seeder.','2026-09-27 12:39:00'),
(1063,294,85,'PendingApproval','Approved','[DEMO-SEED C023 SH-4] Demo status transition recorded by the seeder.','2026-09-30 13:52:00'),
(1064,295,89,NULL,'Draft','[DEMO-SEED C024 SH-1] Demo status transition recorded by the seeder.','2026-09-19 10:13:00'),
(1065,295,89,'Draft','PendingReview','[DEMO-SEED C024 SH-2] Demo status transition recorded by the seeder.','2026-09-22 11:26:00'),
(1066,295,89,'PendingReview','PendingApproval','[DEMO-SEED C024 SH-3] Demo status transition recorded by the seeder.','2026-09-25 12:39:00'),
(1067,295,85,'PendingApproval','Approved','[DEMO-SEED C024 SH-4] Demo status transition recorded by the seeder.','2026-09-28 13:52:00'),
(1068,295,85,'Approved','Active','[DEMO-SEED C024 SH-5] Demo status transition recorded by the seeder.','2026-10-01 14:05:00'),
(1069,296,90,NULL,'Draft','[DEMO-SEED C025 SH-1] Demo status transition recorded by the seeder.','2026-09-17 10:13:00'),
(1070,296,90,'Draft','PendingReview','[DEMO-SEED C025 SH-2] Demo status transition recorded by the seeder.','2026-09-20 11:26:00'),
(1071,296,90,'PendingReview','PendingApproval','[DEMO-SEED C025 SH-3] Demo status transition recorded by the seeder.','2026-09-23 12:39:00'),
(1072,296,85,'PendingApproval','Approved','[DEMO-SEED C025 SH-4] Demo status transition recorded by the seeder.','2026-09-26 13:52:00'),
(1073,296,85,'Approved','Active','[DEMO-SEED C025 SH-5] Demo status transition recorded by the seeder.','2026-09-29 14:05:00'),
(1074,297,93,NULL,'Draft','[DEMO-SEED C026 SH-1] Demo status transition recorded by the seeder.','2026-09-15 10:13:00'),
(1075,297,93,'Draft','PendingReview','[DEMO-SEED C026 SH-2] Demo status transition recorded by the seeder.','2026-09-18 11:26:00'),
(1076,297,93,'PendingReview','PendingApproval','[DEMO-SEED C026 SH-3] Demo status transition recorded by the seeder.','2026-09-21 12:39:00'),
(1077,297,85,'PendingApproval','Approved','[DEMO-SEED C026 SH-4] Demo status transition recorded by the seeder.','2026-09-24 13:52:00'),
(1078,297,85,'Approved','Active','[DEMO-SEED C026 SH-5] Demo status transition recorded by the seeder.','2026-09-27 14:05:00'),
(1079,298,94,NULL,'Draft','[DEMO-SEED C027 SH-1] Demo status transition recorded by the seeder.','2026-09-13 10:13:00'),
(1080,298,94,'Draft','PendingReview','[DEMO-SEED C027 SH-2] Demo status transition recorded by the seeder.','2026-09-16 11:26:00'),
(1081,298,94,'PendingReview','PendingApproval','[DEMO-SEED C027 SH-3] Demo status transition recorded by the seeder.','2026-09-19 12:39:00'),
(1082,298,85,'PendingApproval','Approved','[DEMO-SEED C027 SH-4] Demo status transition recorded by the seeder.','2026-09-22 13:52:00'),
(1083,298,85,'Approved','Active','[DEMO-SEED C027 SH-5] Demo status transition recorded by the seeder.','2026-09-25 14:05:00'),
(1084,299,89,NULL,'Draft','[DEMO-SEED C028 SH-1] Demo status transition recorded by the seeder.','2026-09-11 10:13:00'),
(1085,299,89,'Draft','PendingReview','[DEMO-SEED C028 SH-2] Demo status transition recorded by the seeder.','2026-09-14 11:26:00'),
(1086,299,89,'PendingReview','PendingApproval','[DEMO-SEED C028 SH-3] Demo status transition recorded by the seeder.','2026-09-17 12:39:00'),
(1087,299,85,'PendingApproval','Approved','[DEMO-SEED C028 SH-4] Demo status transition recorded by the seeder.','2026-09-20 13:52:00'),
(1088,300,90,NULL,'Draft','[DEMO-SEED C029 SH-1] Demo status transition recorded by the seeder.','2026-09-09 10:13:00'),
(1089,300,90,'Draft','PendingReview','[DEMO-SEED C029 SH-2] Demo status transition recorded by the seeder.','2026-09-12 11:26:00'),
(1090,300,90,'PendingReview','PendingApproval','[DEMO-SEED C029 SH-3] Demo status transition recorded by the seeder.','2026-09-15 12:39:00'),
(1091,300,85,'PendingApproval','Approved','[DEMO-SEED C029 SH-4] Demo status transition recorded by the seeder.','2026-09-18 13:52:00'),
(1092,300,85,'Approved','Active','[DEMO-SEED C029 SH-5] Demo status transition recorded by the seeder.','2026-09-21 14:05:00'),
(1093,301,93,NULL,'Draft','[DEMO-SEED C030 SH-1] Demo status transition recorded by the seeder.','2025-11-11 10:13:00'),
(1094,302,92,NULL,'Draft','[DEMO-SEED C031 SH-1] Demo status transition recorded by the seeder.','2025-10-29 10:13:00'),
(1095,303,96,NULL,'Draft','[DEMO-SEED C032 SH-1] Demo status transition recorded by the seeder.','2025-10-16 10:13:00'),
(1096,304,97,NULL,'Draft','[DEMO-SEED C033 SH-1] Demo status transition recorded by the seeder.','2026-11-27 10:13:00'),
(1097,305,91,NULL,'Draft','[DEMO-SEED C034 SH-1] Demo status transition recorded by the seeder.','2026-11-14 10:13:00'),
(1098,306,94,NULL,'Draft','[DEMO-SEED C035 SH-1] Demo status transition recorded by the seeder.','2026-11-01 10:13:00'),
(1099,307,89,NULL,'Draft','[DEMO-SEED C036 SH-1] Demo status transition recorded by the seeder.','2026-10-19 10:13:00'),
(1100,308,96,NULL,'Draft','[DEMO-SEED C037 SH-1] Demo status transition recorded by the seeder.','2026-10-06 10:13:00'),
(1101,309,97,NULL,'Draft','[DEMO-SEED C038 SH-1] Demo status transition recorded by the seeder.','2026-09-23 10:13:00'),
(1102,310,92,NULL,'Draft','[DEMO-SEED C039 SH-1] Demo status transition recorded by the seeder.','2026-09-10 10:13:00'),
(1103,311,93,NULL,'Draft','[DEMO-SEED C040 SH-1] Demo status transition recorded by the seeder.','2026-08-28 10:13:00'),
(1104,312,90,NULL,'Draft','[DEMO-SEED C041 SH-1] Demo status transition recorded by the seeder.','2026-08-15 10:13:00'),
(1105,313,96,NULL,'Draft','[DEMO-SEED C042 SH-1] Demo status transition recorded by the seeder.','2026-08-02 10:13:00'),
(1106,314,95,NULL,'Draft','[DEMO-SEED C043 SH-1] Demo status transition recorded by the seeder.','2026-07-20 10:13:00'),
(1107,315,89,NULL,'Draft','[DEMO-SEED C044 SH-1] Demo status transition recorded by the seeder.','2026-07-07 10:13:00'),
(1108,316,94,NULL,'Draft','[DEMO-SEED C045 SH-1] Demo status transition recorded by the seeder.','2026-06-24 10:13:00'),
(1109,316,94,'Draft','PendingReview','[DEMO-SEED C045 SH-2] Demo status transition recorded by the seeder.','2026-06-27 11:26:00'),
(1110,317,98,NULL,'Draft','[DEMO-SEED C046 SH-1] Demo status transition recorded by the seeder.','2026-06-11 10:13:00'),
(1111,317,98,'Draft','PendingReview','[DEMO-SEED C046 SH-2] Demo status transition recorded by the seeder.','2026-06-14 11:26:00'),
(1112,318,94,NULL,'Draft','[DEMO-SEED C047 SH-1] Demo status transition recorded by the seeder.','2026-05-29 10:13:00'),
(1113,318,94,'Draft','PendingReview','[DEMO-SEED C047 SH-2] Demo status transition recorded by the seeder.','2026-06-01 11:26:00'),
(1114,319,95,NULL,'Draft','[DEMO-SEED C048 SH-1] Demo status transition recorded by the seeder.','2026-05-16 10:13:00'),
(1115,319,95,'Draft','PendingReview','[DEMO-SEED C048 SH-2] Demo status transition recorded by the seeder.','2026-05-19 11:26:00'),
(1116,319,95,'PendingReview','PendingApproval','[DEMO-SEED C048 SH-3] Demo status transition recorded by the seeder.','2026-05-22 12:39:00'),
(1117,320,90,NULL,'Draft','[DEMO-SEED C049 SH-1] Demo status transition recorded by the seeder.','2026-05-03 10:13:00'),
(1118,320,90,'Draft','PendingReview','[DEMO-SEED C049 SH-2] Demo status transition recorded by the seeder.','2026-05-06 11:26:00'),
(1119,320,90,'PendingReview','PendingApproval','[DEMO-SEED C049 SH-3] Demo status transition recorded by the seeder.','2026-05-09 12:39:00'),
(1120,321,91,NULL,'Draft','[DEMO-SEED C050 SH-1] Demo status transition recorded by the seeder.','2026-04-20 10:13:00'),
(1121,321,91,'Draft','PendingReview','[DEMO-SEED C050 SH-2] Demo status transition recorded by the seeder.','2026-04-23 11:26:00'),
(1122,321,91,'PendingReview','PendingApproval','[DEMO-SEED C050 SH-3] Demo status transition recorded by the seeder.','2026-04-26 12:39:00'),
(1123,322,98,NULL,'Draft','[DEMO-SEED C051 SH-1] Demo status transition recorded by the seeder.','2026-04-07 10:13:00'),
(1124,322,98,'Draft','PendingReview','[DEMO-SEED C051 SH-2] Demo status transition recorded by the seeder.','2026-04-10 11:26:00'),
(1125,322,98,'PendingReview','PendingApproval','[DEMO-SEED C051 SH-3] Demo status transition recorded by the seeder.','2026-04-13 12:39:00'),
(1126,323,93,NULL,'Draft','[DEMO-SEED C052 SH-1] Demo status transition recorded by the seeder.','2026-03-25 10:13:00'),
(1127,323,93,'Draft','PendingReview','[DEMO-SEED C052 SH-2] Demo status transition recorded by the seeder.','2026-03-28 11:26:00'),
(1128,323,93,'PendingReview','PendingApproval','[DEMO-SEED C052 SH-3] Demo status transition recorded by the seeder.','2026-03-31 12:39:00'),
(1129,324,94,NULL,'Draft','[DEMO-SEED C053 SH-1] Demo status transition recorded by the seeder.','2026-03-12 10:13:00'),
(1130,324,94,'Draft','PendingReview','[DEMO-SEED C053 SH-2] Demo status transition recorded by the seeder.','2026-03-15 11:26:00'),
(1131,324,94,'PendingReview','PendingApproval','[DEMO-SEED C053 SH-3] Demo status transition recorded by the seeder.','2026-03-18 12:39:00'),
(1132,325,91,NULL,'Draft','[DEMO-SEED C054 SH-1] Demo status transition recorded by the seeder.','2026-02-27 10:13:00'),
(1133,325,91,'Draft','PendingReview','[DEMO-SEED C054 SH-2] Demo status transition recorded by the seeder.','2026-03-02 11:26:00'),
(1134,325,91,'PendingReview','PendingApproval','[DEMO-SEED C054 SH-3] Demo status transition recorded by the seeder.','2026-03-05 12:39:00'),
(1135,326,92,NULL,'Draft','[DEMO-SEED C055 SH-1] Demo status transition recorded by the seeder.','2026-02-14 10:13:00'),
(1136,326,92,'Draft','PendingReview','[DEMO-SEED C055 SH-2] Demo status transition recorded by the seeder.','2026-02-17 11:26:00'),
(1137,326,92,'PendingReview','PendingApproval','[DEMO-SEED C055 SH-3] Demo status transition recorded by the seeder.','2026-02-20 12:39:00'),
(1138,327,98,NULL,'Draft','[DEMO-SEED C056 SH-1] Demo status transition recorded by the seeder.','2026-02-01 10:13:00'),
(1139,327,98,'Draft','PendingReview','[DEMO-SEED C056 SH-2] Demo status transition recorded by the seeder.','2026-02-04 11:26:00'),
(1140,327,98,'PendingReview','PendingApproval','[DEMO-SEED C056 SH-3] Demo status transition recorded by the seeder.','2026-02-07 12:39:00'),
(1141,328,94,NULL,'Draft','[DEMO-SEED C057 SH-1] Demo status transition recorded by the seeder.','2026-01-19 10:13:00'),
(1142,328,94,'Draft','PendingReview','[DEMO-SEED C057 SH-2] Demo status transition recorded by the seeder.','2026-01-22 11:26:00'),
(1143,328,94,'PendingReview','PendingApproval','[DEMO-SEED C057 SH-3] Demo status transition recorded by the seeder.','2026-01-25 12:39:00'),
(1144,328,94,'PendingApproval','RevisionRequested','[DEMO-SEED C057 SH-4] Demo status transition recorded by the seeder.','2026-01-28 13:52:00'),
(1145,329,93,NULL,'Draft','[DEMO-SEED C058 SH-1] Demo status transition recorded by the seeder.','2026-01-06 10:13:00'),
(1146,329,93,'Draft','PendingReview','[DEMO-SEED C058 SH-2] Demo status transition recorded by the seeder.','2026-01-09 11:26:00'),
(1147,329,93,'PendingReview','PendingApproval','[DEMO-SEED C058 SH-3] Demo status transition recorded by the seeder.','2026-01-12 12:39:00'),
(1148,329,93,'PendingApproval','RevisionRequested','[DEMO-SEED C058 SH-4] Demo status transition recorded by the seeder.','2026-01-15 13:52:00'),
(1149,330,92,NULL,'Draft','[DEMO-SEED C059 SH-1] Demo status transition recorded by the seeder.','2025-12-24 10:13:00'),
(1150,330,92,'Draft','PendingReview','[DEMO-SEED C059 SH-2] Demo status transition recorded by the seeder.','2025-12-27 11:26:00'),
(1151,330,92,'PendingReview','PendingApproval','[DEMO-SEED C059 SH-3] Demo status transition recorded by the seeder.','2025-12-30 12:39:00'),
(1152,330,92,'PendingApproval','RevisionRequested','[DEMO-SEED C059 SH-4] Demo status transition recorded by the seeder.','2026-01-02 13:52:00'),
(1153,331,89,NULL,'Draft','[DEMO-SEED C060 SH-1] Demo status transition recorded by the seeder.','2025-12-11 10:13:00'),
(1154,331,89,'Draft','PendingReview','[DEMO-SEED C060 SH-2] Demo status transition recorded by the seeder.','2025-12-14 11:26:00'),
(1155,331,89,'PendingReview','PendingApproval','[DEMO-SEED C060 SH-3] Demo status transition recorded by the seeder.','2025-12-17 12:39:00'),
(1156,331,89,'PendingApproval','RevisionRequested','[DEMO-SEED C060 SH-4] Demo status transition recorded by the seeder.','2025-12-20 13:52:00'),
(1157,332,98,NULL,'Draft','[DEMO-SEED C061 SH-1] Demo status transition recorded by the seeder.','2025-11-28 10:13:00'),
(1158,332,98,'Draft','PendingReview','[DEMO-SEED C061 SH-2] Demo status transition recorded by the seeder.','2025-12-01 11:26:00'),
(1159,332,98,'PendingReview','PendingApproval','[DEMO-SEED C061 SH-3] Demo status transition recorded by the seeder.','2025-12-04 12:39:00'),
(1160,332,98,'PendingApproval','RevisionRequested','[DEMO-SEED C061 SH-4] Demo status transition recorded by the seeder.','2025-12-07 13:52:00'),
(1161,333,97,NULL,'Draft','[DEMO-SEED C062 SH-1] Demo status transition recorded by the seeder.','2025-11-15 10:13:00'),
(1162,333,97,'Draft','PendingReview','[DEMO-SEED C062 SH-2] Demo status transition recorded by the seeder.','2025-11-18 11:26:00'),
(1163,333,97,'PendingReview','PendingApproval','[DEMO-SEED C062 SH-3] Demo status transition recorded by the seeder.','2025-11-21 12:39:00'),
(1164,333,97,'PendingApproval','RevisionRequested','[DEMO-SEED C062 SH-4] Demo status transition recorded by the seeder.','2025-11-24 13:52:00'),
(1165,334,94,NULL,'Draft','[DEMO-SEED C063 SH-1] Demo status transition recorded by the seeder.','2025-11-02 10:13:00'),
(1166,334,94,'Draft','PendingReview','[DEMO-SEED C063 SH-2] Demo status transition recorded by the seeder.','2025-11-05 11:26:00'),
(1167,334,94,'PendingReview','PendingApproval','[DEMO-SEED C063 SH-3] Demo status transition recorded by the seeder.','2025-11-08 12:39:00'),
(1168,334,85,'PendingApproval','Approved','[DEMO-SEED C063 SH-4] Demo status transition recorded by the seeder.','2025-11-11 13:52:00'),
(1169,335,93,NULL,'Draft','[DEMO-SEED C064 SH-1] Demo status transition recorded by the seeder.','2025-10-20 10:13:00'),
(1170,335,93,'Draft','PendingReview','[DEMO-SEED C064 SH-2] Demo status transition recorded by the seeder.','2025-10-23 11:26:00'),
(1171,335,93,'PendingReview','PendingApproval','[DEMO-SEED C064 SH-3] Demo status transition recorded by the seeder.','2025-10-26 12:39:00'),
(1172,335,85,'PendingApproval','Approved','[DEMO-SEED C064 SH-4] Demo status transition recorded by the seeder.','2025-10-29 13:52:00'),
(1173,336,90,NULL,'Draft','[DEMO-SEED C065 SH-1] Demo status transition recorded by the seeder.','2026-12-01 10:13:00'),
(1174,336,90,'Draft','PendingReview','[DEMO-SEED C065 SH-2] Demo status transition recorded by the seeder.','2026-12-04 11:26:00'),
(1175,336,90,'PendingReview','PendingApproval','[DEMO-SEED C065 SH-3] Demo status transition recorded by the seeder.','2026-12-07 12:39:00'),
(1176,336,85,'PendingApproval','Approved','[DEMO-SEED C065 SH-4] Demo status transition recorded by the seeder.','2026-12-10 13:52:00'),
(1177,337,96,NULL,'Draft','[DEMO-SEED C066 SH-1] Demo status transition recorded by the seeder.','2026-11-18 10:13:00'),
(1178,337,96,'Draft','PendingReview','[DEMO-SEED C066 SH-2] Demo status transition recorded by the seeder.','2026-11-21 11:26:00'),
(1179,337,96,'PendingReview','PendingApproval','[DEMO-SEED C066 SH-3] Demo status transition recorded by the seeder.','2026-11-24 12:39:00'),
(1180,337,85,'PendingApproval','Approved','[DEMO-SEED C066 SH-4] Demo status transition recorded by the seeder.','2026-11-27 13:52:00'),
(1181,338,97,NULL,'Draft','[DEMO-SEED C067 SH-1] Demo status transition recorded by the seeder.','2026-11-05 10:13:00'),
(1182,338,97,'Draft','PendingReview','[DEMO-SEED C067 SH-2] Demo status transition recorded by the seeder.','2026-11-08 11:26:00'),
(1183,338,97,'PendingReview','PendingApproval','[DEMO-SEED C067 SH-3] Demo status transition recorded by the seeder.','2026-11-11 12:39:00'),
(1184,338,85,'PendingApproval','Approved','[DEMO-SEED C067 SH-4] Demo status transition recorded by the seeder.','2026-11-14 13:52:00'),
(1185,338,85,'Approved','Active','[DEMO-SEED C067 SH-5] Demo status transition recorded by the seeder.','2026-11-17 14:05:00'),
(1186,339,89,NULL,'Draft','[DEMO-SEED C068 SH-1] Demo status transition recorded by the seeder.','2026-10-23 10:13:00'),
(1187,339,89,'Draft','PendingReview','[DEMO-SEED C068 SH-2] Demo status transition recorded by the seeder.','2026-10-26 11:26:00'),
(1188,339,89,'PendingReview','PendingApproval','[DEMO-SEED C068 SH-3] Demo status transition recorded by the seeder.','2026-10-29 12:39:00'),
(1189,339,85,'PendingApproval','Approved','[DEMO-SEED C068 SH-4] Demo status transition recorded by the seeder.','2026-11-01 13:52:00'),
(1190,339,85,'Approved','Active','[DEMO-SEED C068 SH-5] Demo status transition recorded by the seeder.','2026-11-04 14:05:00'),
(1191,340,94,NULL,'Draft','[DEMO-SEED C069 SH-1] Demo status transition recorded by the seeder.','2026-10-10 10:13:00'),
(1192,340,94,'Draft','PendingReview','[DEMO-SEED C069 SH-2] Demo status transition recorded by the seeder.','2026-10-13 11:26:00'),
(1193,340,94,'PendingReview','PendingApproval','[DEMO-SEED C069 SH-3] Demo status transition recorded by the seeder.','2026-10-16 12:39:00'),
(1194,340,85,'PendingApproval','Approved','[DEMO-SEED C069 SH-4] Demo status transition recorded by the seeder.','2026-10-19 13:52:00'),
(1195,340,85,'Approved','Active','[DEMO-SEED C069 SH-5] Demo status transition recorded by the seeder.','2026-10-22 14:05:00'),
(1196,341,91,NULL,'Draft','[DEMO-SEED C070 SH-1] Demo status transition recorded by the seeder.','2026-09-27 10:13:00'),
(1197,341,91,'Draft','PendingReview','[DEMO-SEED C070 SH-2] Demo status transition recorded by the seeder.','2026-09-30 11:26:00'),
(1198,341,91,'PendingReview','PendingApproval','[DEMO-SEED C070 SH-3] Demo status transition recorded by the seeder.','2026-10-03 12:39:00'),
(1199,341,85,'PendingApproval','Approved','[DEMO-SEED C070 SH-4] Demo status transition recorded by the seeder.','2026-10-06 13:52:00'),
(1200,341,85,'Approved','Active','[DEMO-SEED C070 SH-5] Demo status transition recorded by the seeder.','2026-10-09 14:05:00'),
(1201,342,96,NULL,'Draft','[DEMO-SEED C071 SH-1] Demo status transition recorded by the seeder.','2026-09-14 10:13:00'),
(1202,342,96,'Draft','PendingReview','[DEMO-SEED C071 SH-2] Demo status transition recorded by the seeder.','2026-09-17 11:26:00'),
(1203,342,96,'PendingReview','PendingApproval','[DEMO-SEED C071 SH-3] Demo status transition recorded by the seeder.','2026-09-20 12:39:00'),
(1204,342,85,'PendingApproval','Approved','[DEMO-SEED C071 SH-4] Demo status transition recorded by the seeder.','2026-09-23 13:52:00'),
(1205,342,85,'Approved','Active','[DEMO-SEED C071 SH-5] Demo status transition recorded by the seeder.','2026-09-26 14:05:00'),
(1206,343,97,NULL,'Draft','[DEMO-SEED C072 SH-1] Demo status transition recorded by the seeder.','2026-09-01 10:13:00'),
(1207,343,97,'Draft','PendingReview','[DEMO-SEED C072 SH-2] Demo status transition recorded by the seeder.','2026-09-04 11:26:00'),
(1208,343,97,'PendingReview','PendingApproval','[DEMO-SEED C072 SH-3] Demo status transition recorded by the seeder.','2026-09-07 12:39:00'),
(1209,343,85,'PendingApproval','Approved','[DEMO-SEED C072 SH-4] Demo status transition recorded by the seeder.','2026-09-10 13:52:00'),
(1210,343,85,'Approved','Active','[DEMO-SEED C072 SH-5] Demo status transition recorded by the seeder.','2026-09-13 14:05:00'),
(1211,344,90,NULL,'Draft','[DEMO-SEED C073 SH-1] Demo status transition recorded by the seeder.','2026-08-19 10:13:00'),
(1212,344,90,'Draft','PendingReview','[DEMO-SEED C073 SH-2] Demo status transition recorded by the seeder.','2026-08-22 11:26:00'),
(1213,344,90,'PendingReview','PendingApproval','[DEMO-SEED C073 SH-3] Demo status transition recorded by the seeder.','2026-08-25 12:39:00'),
(1214,344,85,'PendingApproval','Approved','[DEMO-SEED C073 SH-4] Demo status transition recorded by the seeder.','2026-08-28 13:52:00'),
(1215,344,85,'Approved','Active','[DEMO-SEED C073 SH-5] Demo status transition recorded by the seeder.','2026-08-31 14:05:00'),
(1216,345,93,NULL,'Draft','[DEMO-SEED C074 SH-1] Demo status transition recorded by the seeder.','2026-08-06 10:13:00'),
(1217,345,93,'Draft','PendingReview','[DEMO-SEED C074 SH-2] Demo status transition recorded by the seeder.','2026-08-09 11:26:00'),
(1218,345,93,'PendingReview','PendingApproval','[DEMO-SEED C074 SH-3] Demo status transition recorded by the seeder.','2026-08-12 12:39:00'),
(1219,345,85,'PendingApproval','Approved','[DEMO-SEED C074 SH-4] Demo status transition recorded by the seeder.','2026-08-15 13:52:00'),
(1220,345,85,'Approved','Active','[DEMO-SEED C074 SH-5] Demo status transition recorded by the seeder.','2026-08-18 14:05:00'),
(1221,346,92,NULL,'Draft','[DEMO-SEED C075 SH-1] Demo status transition recorded by the seeder.','2026-07-24 10:13:00'),
(1222,346,92,'Draft','PendingReview','[DEMO-SEED C075 SH-2] Demo status transition recorded by the seeder.','2026-07-27 11:26:00'),
(1223,346,92,'PendingReview','PendingApproval','[DEMO-SEED C075 SH-3] Demo status transition recorded by the seeder.','2026-07-30 12:39:00'),
(1224,346,85,'PendingApproval','Approved','[DEMO-SEED C075 SH-4] Demo status transition recorded by the seeder.','2026-08-02 13:52:00'),
(1225,346,85,'Approved','Active','[DEMO-SEED C075 SH-5] Demo status transition recorded by the seeder.','2026-08-05 14:05:00'),
(1226,347,96,NULL,'Draft','[DEMO-SEED C076 SH-1] Demo status transition recorded by the seeder.','2026-07-11 10:13:00'),
(1227,347,96,'Draft','PendingReview','[DEMO-SEED C076 SH-2] Demo status transition recorded by the seeder.','2026-07-14 11:26:00'),
(1228,347,96,'PendingReview','PendingApproval','[DEMO-SEED C076 SH-3] Demo status transition recorded by the seeder.','2026-07-17 12:39:00'),
(1229,347,85,'PendingApproval','Approved','[DEMO-SEED C076 SH-4] Demo status transition recorded by the seeder.','2026-07-20 13:52:00'),
(1230,347,85,'Approved','Active','[DEMO-SEED C076 SH-5] Demo status transition recorded by the seeder.','2026-07-23 14:05:00'),
(1231,348,95,NULL,'Draft','[DEMO-SEED C077 SH-1] Demo status transition recorded by the seeder.','2025-04-28 10:13:00'),
(1232,348,95,'Draft','PendingReview','[DEMO-SEED C077 SH-2] Demo status transition recorded by the seeder.','2025-05-01 11:26:00'),
(1233,348,95,'PendingReview','PendingApproval','[DEMO-SEED C077 SH-3] Demo status transition recorded by the seeder.','2025-05-04 12:39:00'),
(1234,348,85,'PendingApproval','Approved','[DEMO-SEED C077 SH-4] Demo status transition recorded by the seeder.','2025-05-07 13:52:00'),
(1235,348,85,'Approved','Active','[DEMO-SEED C077 SH-5] Demo status transition recorded by the seeder.','2025-05-10 14:05:00'),
(1236,348,85,'Active','Closed','[DEMO-SEED C077 SH-6] Demo status transition recorded by the seeder.','2025-05-13 15:18:00'),
(1237,349,91,NULL,'Draft','[DEMO-SEED C078 SH-1] Demo status transition recorded by the seeder.','2025-04-27 10:13:00'),
(1238,349,91,'Draft','PendingReview','[DEMO-SEED C078 SH-2] Demo status transition recorded by the seeder.','2025-04-30 11:26:00'),
(1239,349,91,'PendingReview','PendingApproval','[DEMO-SEED C078 SH-3] Demo status transition recorded by the seeder.','2025-05-03 12:39:00'),
(1240,349,85,'PendingApproval','Approved','[DEMO-SEED C078 SH-4] Demo status transition recorded by the seeder.','2025-05-06 13:52:00'),
(1241,349,85,'Approved','Active','[DEMO-SEED C078 SH-5] Demo status transition recorded by the seeder.','2025-05-09 14:05:00'),
(1242,349,85,'Active','Closed','[DEMO-SEED C078 SH-6] Demo status transition recorded by the seeder.','2025-05-12 15:18:00'),
(1243,283,85,'Active','Signed','[DEMO-SEED C012 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-11-03 14:30:00'),
(1244,284,85,'Active','Signed','[DEMO-SEED C013 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-10-07 14:30:00'),
(1245,285,85,'Active','Signed','[DEMO-SEED C014 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-09-10 14:30:00'),
(1246,286,85,'Active','Signed','[DEMO-SEED C015 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-08-14 14:30:00'),
(1247,287,85,'Active','Signed','[DEMO-SEED C016 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-27 14:30:00'),
(1248,288,85,'Active','Signed','[DEMO-SEED C017 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-07-09 14:30:00'),
(1249,289,85,'Active','Signed','[DEMO-SEED C018 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-30 14:30:00'),
(1250,290,85,'Active','Signed','[DEMO-SEED C019 SH-SIGNED] Demo signing workflow completed (not legally valid).','2026-06-21 14:30:00');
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

-- Dump completed on 2026-12-11 21:32:32

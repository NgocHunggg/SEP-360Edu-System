CREATE DATABASE  IF NOT EXISTS `edu360_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `edu360_system`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: edu360_system
-- ------------------------------------------------------
-- Server version	9.2.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `attendances`
--

DROP TABLE IF EXISTS `attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendances` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `note` text,
  `status` enum('ABSENT','LATE','PRESENT','UNMARKED') NOT NULL,
  `session_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKc8ku2g1lrpdxqk1icj91sp9is` (`session_id`,`student_id`),
  KEY `FK7bm4q4wptspkenhrsjgatdmk0` (`student_id`),
  CONSTRAINT `FK3a2tcexm2i91hhlum0bwhymb8` FOREIGN KEY (`session_id`) REFERENCES `class_sessions` (`id`),
  CONSTRAINT `FK7bm4q4wptspkenhrsjgatdmk0` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendances`
--

LOCK TABLES `attendances` WRITE;
/*!40000 ALTER TABLE `attendances` DISABLE KEYS */;
INSERT INTO `attendances` VALUES (20,'Hùng anh học tốt','PRESENT',1341,13),(21,'Hùng em học hơi đuối','PRESENT',1341,14),(22,'đi muộn','LATE',1451,8),(23,'tốt','PRESENT',1451,15),(24,NULL,'PRESENT',1183,6),(25,NULL,'PRESENT',1184,6),(26,NULL,'PRESENT',1185,6),(27,NULL,'PRESENT',1345,13),(28,NULL,'PRESENT',1345,14),(30,'thangwf hung toot','ABSENT',24046,6);
/*!40000 ALTER TABLE `attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_enrollments`
--

DROP TABLE IF EXISTS `class_enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_enrollments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKtbsl0kmnxm5sv6tgv5elnfnnx` (`class_id`,`student_id`),
  KEY `FKmlij77rqmb1lkh5gu1ke7d5j3` (`student_id`),
  CONSTRAINT `FKh0j9fw62n3qo32qbfsq2wmcpc` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`),
  CONSTRAINT `FKmlij77rqmb1lkh5gu1ke7d5j3` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_enrollments`
--

LOCK TABLES `class_enrollments` WRITE;
/*!40000 ALTER TABLE `class_enrollments` DISABLE KEYS */;
INSERT INTO `class_enrollments` VALUES (39,53,6),(46,58,8),(41,59,13),(40,59,14),(42,62,6),(43,63,15),(45,65,8),(47,65,13),(44,65,15),(54,66,6),(48,77,8),(53,77,13),(52,88,6),(51,91,6),(55,92,6);
/*!40000 ALTER TABLE `class_enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_schedules`
--

DROP TABLE IF EXISTS `class_schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_schedules` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `day_of_week` int NOT NULL,
  `class_id` bigint NOT NULL,
  `timeslot_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKd4fidccuckfhabn3u91coqo6g` (`class_id`),
  KEY `FKiyxthk4gliy5kr6ythubrrun6` (`timeslot_id`),
  CONSTRAINT `FKd4fidccuckfhabn3u91coqo6g` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`),
  CONSTRAINT `FKiyxthk4gliy5kr6ythubrrun6` FOREIGN KEY (`timeslot_id`) REFERENCES `time_slots` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=362 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_schedules`
--

LOCK TABLES `class_schedules` WRITE;
/*!40000 ALTER TABLE `class_schedules` DISABLE KEYS */;
INSERT INTO `class_schedules` VALUES (242,4,52,3),(243,6,52,3),(244,3,53,3),(245,5,53,3),(246,7,53,3),(247,1,54,3),(248,3,54,3),(249,7,55,3),(250,5,55,3),(251,1,56,3),(252,6,56,3),(253,4,56,3),(254,1,57,3),(255,3,57,3),(256,5,57,3),(257,6,58,3),(258,7,58,3),(259,4,59,2),(260,6,59,2),(261,2,59,2),(264,5,61,2),(265,7,61,2),(266,5,62,2),(267,7,62,2),(268,2,63,3),(269,4,63,2),(270,2,64,3),(271,4,64,3),(272,1,65,2),(273,3,65,2),(274,5,65,2),(275,6,66,2),(276,3,66,2),(314,2,77,1),(315,4,77,1),(316,7,77,1),(317,1,77,1),(339,6,88,1),(340,7,88,1),(348,6,91,3),(349,3,92,1),(350,5,92,1);
/*!40000 ALTER TABLE `class_schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_sessions`
--

DROP TABLE IF EXISTS `class_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `day_of_week` int NOT NULL,
  `lesson_content` text,
  `status` enum('CANCELLED','DONE','PLANNED') NOT NULL,
  `class_id` bigint NOT NULL,
  `room_id` bigint DEFAULT NULL,
  `timeslot_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_class_session_class_date` (`class_id`,`date`),
  KEY `FKidkmiki30thsiio6sp2bidgim` (`room_id`),
  KEY `FKq1ukbbjlhxqb1kmdh08iupqwo` (`timeslot_id`),
  CONSTRAINT `FK1w2pxpii8b2dhn7pcylfpiygh` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`),
  CONSTRAINT `FKidkmiki30thsiio6sp2bidgim` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`),
  CONSTRAINT `FKq1ukbbjlhxqb1kmdh08iupqwo` FOREIGN KEY (`timeslot_id`) REFERENCES `time_slots` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24058 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_sessions`
--

LOCK TABLES `class_sessions` WRITE;
/*!40000 ALTER TABLE `class_sessions` DISABLE KEYS */;
INSERT INTO `class_sessions` VALUES (1166,'2025-12-13',6,NULL,'PLANNED',52,1,3),(1167,'2025-12-18',4,NULL,'PLANNED',52,1,3),(1168,'2025-12-20',6,NULL,'PLANNED',52,1,3),(1169,'2025-12-25',4,NULL,'PLANNED',52,1,3),(1170,'2025-12-27',6,NULL,'PLANNED',52,1,3),(1171,'2026-01-01',4,NULL,'PLANNED',52,1,3),(1172,'2026-01-03',6,NULL,'PLANNED',52,1,3),(1173,'2026-01-08',4,NULL,'PLANNED',52,1,3),(1174,'2026-01-10',6,NULL,'PLANNED',52,1,3),(1175,'2026-01-15',4,NULL,'PLANNED',52,1,3),(1176,'2026-01-17',6,NULL,'PLANNED',52,1,3),(1177,'2026-01-22',4,NULL,'PLANNED',52,1,3),(1178,'2026-01-24',6,NULL,'PLANNED',52,1,3),(1179,'2026-01-29',4,NULL,'PLANNED',52,1,3),(1180,'2026-01-31',6,NULL,'PLANNED',52,1,3),(1181,'2025-12-10',3,NULL,'PLANNED',53,2,3),(1182,'2025-12-12',5,NULL,'PLANNED',53,2,3),(1183,'2025-12-14',7,'tốt','PLANNED',53,2,3),(1184,'2025-12-17',3,'test2','PLANNED',53,2,3),(1185,'2025-12-19',5,NULL,'PLANNED',53,2,3),(1186,'2025-12-21',7,NULL,'PLANNED',53,2,3),(1187,'2025-12-24',3,NULL,'PLANNED',53,2,3),(1188,'2025-12-26',5,NULL,'PLANNED',53,2,3),(1189,'2025-12-28',7,NULL,'PLANNED',53,2,3),(1190,'2025-12-31',3,NULL,'PLANNED',53,2,3),(1191,'2026-01-02',5,NULL,'PLANNED',53,2,3),(1192,'2026-01-04',7,NULL,'PLANNED',53,2,3),(1193,'2026-01-07',3,NULL,'PLANNED',53,2,3),(1194,'2026-01-09',5,NULL,'PLANNED',53,2,3),(1195,'2026-01-11',7,NULL,'PLANNED',53,2,3),(1196,'2026-01-14',3,NULL,'PLANNED',53,2,3),(1197,'2026-01-16',5,NULL,'PLANNED',53,2,3),(1198,'2026-01-18',7,NULL,'PLANNED',53,2,3),(1199,'2026-01-21',3,NULL,'PLANNED',53,2,3),(1200,'2026-01-23',5,NULL,'PLANNED',53,2,3),(1201,'2025-12-22',1,NULL,'PLANNED',54,1,3),(1202,'2025-12-24',3,NULL,'PLANNED',54,1,3),(1203,'2025-12-29',1,NULL,'PLANNED',54,1,3),(1204,'2025-12-31',3,NULL,'PLANNED',54,1,3),(1205,'2026-01-05',1,NULL,'PLANNED',54,1,3),(1206,'2026-01-07',3,NULL,'PLANNED',54,1,3),(1207,'2026-01-12',1,NULL,'PLANNED',54,1,3),(1208,'2026-01-14',3,NULL,'PLANNED',54,1,3),(1209,'2026-01-19',1,NULL,'PLANNED',54,1,3),(1210,'2026-01-21',3,NULL,'PLANNED',54,1,3),(1211,'2026-01-26',1,NULL,'PLANNED',54,1,3),(1212,'2026-01-28',3,NULL,'PLANNED',54,1,3),(1213,'2026-02-02',1,NULL,'PLANNED',54,1,3),(1214,'2026-02-04',3,NULL,'PLANNED',54,1,3),(1215,'2026-02-09',1,NULL,'PLANNED',54,1,3),(1216,'2026-02-11',3,NULL,'PLANNED',54,1,3),(1217,'2026-02-16',1,NULL,'PLANNED',54,1,3),(1218,'2026-02-18',3,NULL,'PLANNED',54,1,3),(1219,'2026-02-23',1,NULL,'PLANNED',54,1,3),(1220,'2026-02-25',3,NULL,'PLANNED',54,1,3),(1221,'2026-03-02',1,NULL,'PLANNED',54,1,3),(1222,'2026-03-04',3,NULL,'PLANNED',54,1,3),(1223,'2026-03-09',1,NULL,'PLANNED',54,1,3),(1224,'2026-03-11',3,NULL,'PLANNED',54,1,3),(1225,'2026-03-16',1,NULL,'PLANNED',54,1,3),(1226,'2025-12-14',7,NULL,'PLANNED',55,NULL,3),(1227,'2025-12-19',5,NULL,'PLANNED',55,NULL,3),(1228,'2025-12-21',7,NULL,'PLANNED',55,NULL,3),(1229,'2025-12-26',5,NULL,'PLANNED',55,NULL,3),(1230,'2025-12-28',7,NULL,'PLANNED',55,NULL,3),(1231,'2026-01-02',5,NULL,'PLANNED',55,NULL,3),(1232,'2026-01-04',7,NULL,'PLANNED',55,NULL,3),(1233,'2026-01-09',5,NULL,'PLANNED',55,NULL,3),(1234,'2026-01-11',7,NULL,'PLANNED',55,NULL,3),(1235,'2026-01-16',5,NULL,'PLANNED',55,NULL,3),(1236,'2026-01-18',7,NULL,'PLANNED',55,NULL,3),(1237,'2026-01-23',5,NULL,'PLANNED',55,NULL,3),(1238,'2026-01-25',7,NULL,'PLANNED',55,NULL,3),(1239,'2026-01-30',5,NULL,'PLANNED',55,NULL,3),(1240,'2026-02-01',7,NULL,'PLANNED',55,NULL,3),(1241,'2026-02-06',5,NULL,'PLANNED',55,NULL,3),(1242,'2026-02-08',7,NULL,'PLANNED',55,NULL,3),(1243,'2026-02-13',5,NULL,'PLANNED',55,NULL,3),(1244,'2026-02-15',7,NULL,'PLANNED',55,NULL,3),(1245,'2026-02-20',5,NULL,'PLANNED',55,NULL,3),(1246,'2026-02-22',7,NULL,'PLANNED',55,NULL,3),(1247,'2026-02-27',5,NULL,'PLANNED',55,NULL,3),(1248,'2026-03-01',7,NULL,'PLANNED',55,NULL,3),(1249,'2026-03-06',5,NULL,'PLANNED',55,NULL,3),(1250,'2026-03-08',7,NULL,'PLANNED',55,NULL,3),(1251,'2026-03-13',5,NULL,'PLANNED',55,NULL,3),(1252,'2026-03-15',7,NULL,'PLANNED',55,NULL,3),(1253,'2026-03-20',5,NULL,'PLANNED',55,NULL,3),(1254,'2026-03-22',7,NULL,'PLANNED',55,NULL,3),(1255,'2026-03-27',5,NULL,'PLANNED',55,NULL,3),(1256,'2026-03-29',7,NULL,'PLANNED',55,NULL,3),(1257,'2026-04-03',5,NULL,'PLANNED',55,NULL,3),(1258,'2026-04-05',7,NULL,'PLANNED',55,NULL,3),(1259,'2026-04-10',5,NULL,'PLANNED',55,NULL,3),(1260,'2026-04-12',7,NULL,'PLANNED',55,NULL,3),(1261,'2025-12-11',4,NULL,'PLANNED',56,2,3),(1262,'2025-12-13',6,NULL,'PLANNED',56,2,3),(1263,'2025-12-15',1,NULL,'PLANNED',56,2,3),(1264,'2025-12-18',4,NULL,'PLANNED',56,2,3),(1265,'2025-12-20',6,NULL,'PLANNED',56,2,3),(1266,'2025-12-22',1,NULL,'PLANNED',56,2,3),(1267,'2025-12-25',4,NULL,'PLANNED',56,2,3),(1268,'2025-12-27',6,NULL,'PLANNED',56,2,3),(1269,'2025-12-29',1,NULL,'PLANNED',56,2,3),(1270,'2026-01-01',4,NULL,'PLANNED',56,2,3),(1271,'2026-01-03',6,NULL,'PLANNED',56,2,3),(1272,'2026-01-05',1,NULL,'PLANNED',56,2,3),(1273,'2026-01-08',4,NULL,'PLANNED',56,2,3),(1274,'2026-01-10',6,NULL,'PLANNED',56,2,3),(1275,'2026-01-12',1,NULL,'PLANNED',56,2,3),(1276,'2026-01-15',4,NULL,'PLANNED',56,2,3),(1277,'2026-01-17',6,NULL,'PLANNED',56,2,3),(1278,'2026-01-19',1,NULL,'PLANNED',56,2,3),(1279,'2026-01-22',4,NULL,'PLANNED',56,2,3),(1280,'2026-01-24',6,NULL,'PLANNED',56,2,3),(1281,'2025-12-12',5,NULL,'PLANNED',57,5,3),(1282,'2025-12-15',1,NULL,'PLANNED',57,5,3),(1283,'2025-12-17',3,NULL,'PLANNED',57,5,3),(1284,'2025-12-19',5,NULL,'PLANNED',57,5,3),(1285,'2025-12-22',1,NULL,'PLANNED',57,5,3),(1286,'2025-12-24',3,NULL,'PLANNED',57,5,3),(1287,'2025-12-26',5,NULL,'PLANNED',57,5,3),(1288,'2025-12-29',1,NULL,'PLANNED',57,5,3),(1289,'2025-12-31',3,NULL,'PLANNED',57,5,3),(1290,'2026-01-02',5,NULL,'PLANNED',57,5,3),(1291,'2026-01-05',1,NULL,'PLANNED',57,5,3),(1292,'2026-01-07',3,NULL,'PLANNED',57,5,3),(1293,'2026-01-09',5,NULL,'PLANNED',57,5,3),(1294,'2026-01-12',1,NULL,'PLANNED',57,5,3),(1295,'2026-01-14',3,NULL,'PLANNED',57,5,3),(1296,'2026-01-16',5,NULL,'PLANNED',57,5,3),(1297,'2026-01-19',1,NULL,'PLANNED',57,5,3),(1298,'2026-01-21',3,NULL,'PLANNED',57,5,3),(1299,'2026-01-23',5,NULL,'PLANNED',57,5,3),(1300,'2026-01-26',1,NULL,'PLANNED',57,5,3),(1301,'2026-01-28',3,NULL,'PLANNED',57,5,3),(1302,'2026-01-30',5,NULL,'PLANNED',57,5,3),(1303,'2026-02-02',1,NULL,'PLANNED',57,5,3),(1304,'2026-02-04',3,NULL,'PLANNED',57,5,3),(1305,'2026-02-06',5,NULL,'PLANNED',57,5,3),(1306,'2026-02-09',1,NULL,'PLANNED',57,5,3),(1307,'2026-02-11',3,NULL,'PLANNED',57,5,3),(1308,'2026-02-13',5,NULL,'PLANNED',57,5,3),(1309,'2026-02-16',1,NULL,'PLANNED',57,5,3),(1310,'2026-02-18',3,NULL,'PLANNED',57,5,3),(1311,'2026-02-20',5,NULL,'PLANNED',57,5,3),(1312,'2026-02-23',1,NULL,'PLANNED',57,5,3),(1313,'2026-02-25',3,NULL,'PLANNED',57,5,3),(1314,'2026-02-27',5,NULL,'PLANNED',57,5,3),(1315,'2026-03-02',1,NULL,'PLANNED',57,5,3),(1316,'2026-03-04',3,NULL,'PLANNED',57,5,3),(1317,'2026-03-06',5,NULL,'PLANNED',57,5,3),(1318,'2026-03-09',1,NULL,'PLANNED',57,5,3),(1319,'2026-03-11',3,NULL,'PLANNED',57,5,3),(1320,'2026-03-13',5,NULL,'PLANNED',57,5,3),(1321,'2025-12-13',6,NULL,'PLANNED',58,NULL,3),(1322,'2025-12-14',7,NULL,'PLANNED',58,NULL,3),(1323,'2025-12-20',6,NULL,'PLANNED',58,NULL,3),(1324,'2025-12-21',7,NULL,'PLANNED',58,NULL,3),(1325,'2025-12-27',6,NULL,'PLANNED',58,NULL,3),(1326,'2025-12-28',7,NULL,'PLANNED',58,NULL,3),(1327,'2026-01-03',6,NULL,'PLANNED',58,NULL,3),(1328,'2026-01-04',7,NULL,'PLANNED',58,NULL,3),(1329,'2026-01-10',6,NULL,'PLANNED',58,NULL,3),(1330,'2026-01-11',7,NULL,'PLANNED',58,NULL,3),(1331,'2026-01-17',6,NULL,'PLANNED',58,NULL,3),(1332,'2026-01-18',7,NULL,'PLANNED',58,NULL,3),(1333,'2026-01-24',6,NULL,'PLANNED',58,NULL,3),(1334,'2026-01-25',7,NULL,'PLANNED',58,NULL,3),(1335,'2026-01-31',6,NULL,'PLANNED',58,NULL,3),(1336,'2026-02-01',7,NULL,'PLANNED',58,NULL,3),(1337,'2026-02-07',6,NULL,'PLANNED',58,NULL,3),(1338,'2026-02-08',7,NULL,'PLANNED',58,NULL,3),(1339,'2026-02-14',6,NULL,'PLANNED',58,NULL,3),(1340,'2026-02-15',7,NULL,'PLANNED',58,NULL,3),(1341,'2025-12-11',4,'- Cả lớp học tốt','PLANNED',59,5,2),(1342,'2025-12-13',6,NULL,'PLANNED',59,5,2),(1343,'2025-12-16',2,NULL,'PLANNED',59,5,2),(1344,'2025-12-18',4,NULL,'PLANNED',59,5,2),(1345,'2025-12-20',6,NULL,'PLANNED',59,5,2),(1346,'2025-12-23',2,NULL,'PLANNED',59,5,2),(1347,'2025-12-25',4,NULL,'PLANNED',59,5,2),(1348,'2025-12-27',6,NULL,'PLANNED',59,5,2),(1349,'2025-12-30',2,NULL,'PLANNED',59,5,2),(1350,'2026-01-01',4,NULL,'PLANNED',59,5,2),(1371,'2025-12-14',7,NULL,'PLANNED',61,NULL,2),(1372,'2025-12-19',5,NULL,'PLANNED',61,NULL,2),(1373,'2025-12-21',7,NULL,'PLANNED',61,NULL,2),(1374,'2025-12-26',5,NULL,'PLANNED',61,NULL,2),(1375,'2025-12-28',7,NULL,'PLANNED',61,NULL,2),(1376,'2026-01-02',5,NULL,'PLANNED',61,NULL,2),(1377,'2026-01-04',7,NULL,'PLANNED',61,NULL,2),(1378,'2026-01-09',5,NULL,'PLANNED',61,NULL,2),(1379,'2026-01-11',7,NULL,'PLANNED',61,NULL,2),(1380,'2026-01-16',5,NULL,'PLANNED',61,NULL,2),(1381,'2026-01-18',7,NULL,'PLANNED',61,NULL,2),(1382,'2026-01-23',5,NULL,'PLANNED',61,NULL,2),(1383,'2026-01-25',7,NULL,'PLANNED',61,NULL,2),(1384,'2026-01-30',5,NULL,'PLANNED',61,NULL,2),(1385,'2026-02-01',7,NULL,'PLANNED',61,NULL,2),(1386,'2026-02-06',5,NULL,'PLANNED',61,NULL,2),(1387,'2026-02-08',7,NULL,'PLANNED',61,NULL,2),(1388,'2026-02-13',5,NULL,'PLANNED',61,NULL,2),(1389,'2026-02-15',7,NULL,'PLANNED',61,NULL,2),(1390,'2026-02-20',5,NULL,'PLANNED',61,NULL,2),(1391,'2025-12-12',5,NULL,'PLANNED',62,NULL,2),(1392,'2025-12-14',7,NULL,'PLANNED',62,NULL,2),(1393,'2025-12-19',5,NULL,'PLANNED',62,NULL,2),(1394,'2025-12-21',7,NULL,'PLANNED',62,NULL,2),(1395,'2025-12-26',5,NULL,'PLANNED',62,NULL,2),(1396,'2025-12-28',7,NULL,'PLANNED',62,NULL,2),(1397,'2026-01-02',5,NULL,'PLANNED',62,NULL,2),(1398,'2026-01-04',7,NULL,'PLANNED',62,NULL,2),(1399,'2026-01-09',5,NULL,'PLANNED',62,NULL,2),(1400,'2026-01-11',7,NULL,'PLANNED',62,NULL,2),(1401,'2026-01-16',5,NULL,'PLANNED',62,NULL,2),(1402,'2026-01-18',7,NULL,'PLANNED',62,NULL,2),(1403,'2026-01-23',5,NULL,'PLANNED',62,NULL,2),(1404,'2026-01-25',7,NULL,'PLANNED',62,NULL,2),(1405,'2026-01-30',5,NULL,'PLANNED',62,NULL,2),(1406,'2026-02-01',7,NULL,'PLANNED',62,NULL,2),(1407,'2026-02-06',5,NULL,'PLANNED',62,NULL,2),(1408,'2026-02-08',7,NULL,'PLANNED',62,NULL,2),(1409,'2026-02-13',5,NULL,'PLANNED',62,NULL,2),(1410,'2026-02-15',7,NULL,'PLANNED',62,NULL,2),(1411,'2025-12-16',2,NULL,'PLANNED',63,1,3),(1412,'2025-12-18',4,NULL,'PLANNED',63,1,2),(1413,'2025-12-23',2,NULL,'PLANNED',63,1,3),(1414,'2025-12-25',4,NULL,'PLANNED',63,1,2),(1415,'2025-12-30',2,NULL,'PLANNED',63,1,3),(1416,'2026-01-01',4,NULL,'PLANNED',63,1,2),(1417,'2026-01-06',2,NULL,'PLANNED',63,1,3),(1418,'2026-01-08',4,NULL,'PLANNED',63,1,2),(1419,'2026-01-13',2,NULL,'PLANNED',63,1,3),(1420,'2026-01-15',4,NULL,'PLANNED',63,1,2),(1421,'2026-01-20',2,NULL,'PLANNED',63,1,3),(1422,'2026-01-22',4,NULL,'PLANNED',63,1,2),(1423,'2026-01-27',2,NULL,'PLANNED',63,1,3),(1424,'2026-01-29',4,NULL,'PLANNED',63,1,2),(1425,'2026-02-03',2,NULL,'PLANNED',63,1,3),(1426,'2026-02-05',4,NULL,'PLANNED',63,1,2),(1427,'2026-02-10',2,NULL,'PLANNED',63,1,3),(1428,'2026-02-12',4,NULL,'PLANNED',63,1,2),(1429,'2026-02-17',2,NULL,'PLANNED',63,1,3),(1430,'2026-02-19',4,NULL,'PLANNED',63,1,2),(1431,'2025-12-16',2,NULL,'PLANNED',64,NULL,3),(1432,'2025-12-18',4,NULL,'PLANNED',64,NULL,3),(1433,'2025-12-23',2,NULL,'PLANNED',64,NULL,3),(1434,'2025-12-25',4,NULL,'PLANNED',64,NULL,3),(1435,'2025-12-30',2,NULL,'PLANNED',64,NULL,3),(1436,'2026-01-01',4,NULL,'PLANNED',64,NULL,3),(1437,'2026-01-06',2,NULL,'PLANNED',64,NULL,3),(1438,'2026-01-08',4,NULL,'PLANNED',64,NULL,3),(1439,'2026-01-13',2,NULL,'PLANNED',64,NULL,3),(1440,'2026-01-15',4,NULL,'PLANNED',64,NULL,3),(1441,'2026-01-20',2,NULL,'PLANNED',64,NULL,3),(1442,'2026-01-22',4,NULL,'PLANNED',64,NULL,3),(1443,'2026-01-27',2,NULL,'PLANNED',64,NULL,3),(1444,'2026-01-29',4,NULL,'PLANNED',64,NULL,3),(1445,'2026-02-03',2,NULL,'PLANNED',64,NULL,3),(1446,'2026-02-05',4,NULL,'PLANNED',64,NULL,3),(1447,'2026-02-10',2,NULL,'PLANNED',64,NULL,3),(1448,'2026-02-12',4,NULL,'PLANNED',64,NULL,3),(1449,'2026-02-17',2,NULL,'PLANNED',64,NULL,3),(1450,'2026-02-19',4,NULL,'PLANNED',64,NULL,3),(1451,'2025-12-15',1,'Học bài 1','PLANNED',65,NULL,2),(1452,'2025-12-17',3,NULL,'PLANNED',65,NULL,2),(1453,'2025-12-19',5,NULL,'PLANNED',65,NULL,2),(1454,'2025-12-22',1,NULL,'PLANNED',65,NULL,2),(1455,'2025-12-24',3,NULL,'PLANNED',65,NULL,2),(1456,'2025-12-26',5,NULL,'PLANNED',65,NULL,2),(1457,'2025-12-29',1,NULL,'PLANNED',65,NULL,2),(1458,'2025-12-31',3,NULL,'PLANNED',65,NULL,2),(1459,'2026-01-02',5,NULL,'PLANNED',65,NULL,2),(1460,'2026-01-05',1,NULL,'PLANNED',65,NULL,2),(1461,'2025-12-17',3,NULL,'PLANNED',66,1,2),(1462,'2025-12-20',6,NULL,'PLANNED',66,1,2),(1463,'2025-12-24',3,NULL,'PLANNED',66,1,2),(1464,'2025-12-27',6,NULL,'PLANNED',66,1,2),(1465,'2025-12-31',3,NULL,'PLANNED',66,1,2),(1466,'2026-01-03',6,NULL,'PLANNED',66,1,2),(1467,'2026-01-07',3,NULL,'PLANNED',66,1,2),(1468,'2026-01-10',6,NULL,'PLANNED',66,1,2),(1469,'2026-01-14',3,NULL,'PLANNED',66,1,2),(1470,'2026-01-17',6,NULL,'PLANNED',66,1,2),(1591,'2025-12-30',2,NULL,'PLANNED',77,NULL,1),(1592,'2026-01-01',4,NULL,'PLANNED',77,NULL,1),(1593,'2026-01-04',7,NULL,'PLANNED',77,NULL,1),(1594,'2026-01-05',1,NULL,'PLANNED',77,NULL,1),(1595,'2026-01-06',2,NULL,'PLANNED',77,NULL,1),(1596,'2026-01-08',4,NULL,'PLANNED',77,NULL,1),(1597,'2026-01-11',7,NULL,'PLANNED',77,NULL,1),(1598,'2026-01-12',1,NULL,'PLANNED',77,NULL,1),(1599,'2026-01-13',2,NULL,'PLANNED',77,NULL,1),(1600,'2026-01-15',4,NULL,'PLANNED',77,NULL,1),(1601,'2026-01-18',7,NULL,'PLANNED',77,NULL,1),(1602,'2026-01-19',1,NULL,'PLANNED',77,NULL,1),(1603,'2026-01-20',2,NULL,'PLANNED',77,NULL,1),(1604,'2026-01-22',4,NULL,'PLANNED',77,NULL,1),(1605,'2026-01-25',7,NULL,'PLANNED',77,NULL,1),(1606,'2026-01-26',1,NULL,'PLANNED',77,NULL,1),(1607,'2026-01-27',2,NULL,'PLANNED',77,NULL,1),(1608,'2026-01-29',4,NULL,'PLANNED',77,NULL,1),(1609,'2026-02-01',7,NULL,'PLANNED',77,NULL,1),(1610,'2026-02-02',1,NULL,'PLANNED',77,NULL,1),(1782,'2025-12-20',6,NULL,'PLANNED',88,1,1),(1783,'2025-12-21',7,NULL,'PLANNED',88,1,1),(1784,'2025-12-27',6,NULL,'PLANNED',88,1,1),(1785,'2025-12-28',7,NULL,'PLANNED',88,1,1),(1786,'2026-01-03',6,NULL,'PLANNED',88,1,1),(1787,'2026-01-04',7,NULL,'PLANNED',88,1,1),(1788,'2026-01-10',6,NULL,'PLANNED',88,1,1),(1789,'2026-01-11',7,NULL,'PLANNED',88,1,1),(1790,'2026-01-17',6,NULL,'PLANNED',88,1,1),(1791,'2026-01-18',7,NULL,'PLANNED',88,1,1),(1792,'2026-01-24',6,NULL,'PLANNED',88,1,1),(1793,'2026-01-25',7,NULL,'PLANNED',88,1,1),(1794,'2026-01-31',6,NULL,'PLANNED',88,1,1),(1795,'2026-02-01',7,NULL,'PLANNED',88,1,1),(1796,'2026-02-07',6,NULL,'PLANNED',88,1,1),(1797,'2026-02-08',7,NULL,'PLANNED',88,1,1),(1798,'2026-02-14',6,NULL,'PLANNED',88,1,1),(1799,'2026-02-15',7,NULL,'PLANNED',88,1,1),(1800,'2026-02-21',6,NULL,'PLANNED',88,1,1),(1801,'2026-02-22',7,NULL,'PLANNED',88,1,1),(24046,'2025-12-20',6,'hhhahahahah','PLANNED',91,5,3),(24047,'2025-12-24',3,NULL,'PLANNED',92,4,1),(24048,'2025-12-26',5,NULL,'PLANNED',92,4,1),(24049,'2025-12-31',3,NULL,'PLANNED',92,4,1),(24050,'2026-01-02',5,NULL,'PLANNED',92,4,1),(24051,'2026-01-07',3,NULL,'PLANNED',92,4,1);
/*!40000 ALTER TABLE `class_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` text,
  `end_date` date NOT NULL,
  `max_students` int NOT NULL,
  `meeting_link` varchar(500) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `price_per_session` bigint NOT NULL,
  `start_date` date NOT NULL,
  `status` enum('ARCHIVED','DRAFT','PUBLIC') NOT NULL,
  `course_id` bigint DEFAULT NULL,
  `room_id` bigint DEFAULT NULL,
  `semester_id` bigint DEFAULT NULL,
  `subject_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  `hidden` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9v6ijeybapa0ontdtd4o4rycs` (`course_id`),
  KEY `FKrs15kq5uo0v2a7olcmbtuidaw` (`room_id`),
  KEY `FK8menn4iwjhqtjd5gq4bklkrj5` (`semester_id`),
  KEY `FKcaops3x4cgf4peavqc3gh87k1` (`subject_id`),
  KEY `FK8td8h5k21lq8jax2h6oobm9l0` (`teacher_id`),
  CONSTRAINT `FK8menn4iwjhqtjd5gq4bklkrj5` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`),
  CONSTRAINT `FK8td8h5k21lq8jax2h6oobm9l0` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`),
  CONSTRAINT `FK9v6ijeybapa0ontdtd4o4rycs` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `FKcaops3x4cgf4peavqc3gh87k1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`),
  CONSTRAINT `FKrs15kq5uo0v2a7olcmbtuidaw` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES (52,'<p><strong>Kỹ Năng Sống – Rèn luyện tâm lý trước khó khăn</strong> là khóa học giúp học sinh rèn luyện bản lĩnh, phát triển tư duy tích cực và biết cách đối mặt với áp lực học tập – cuộc sống một cách thông minh và mạnh mẽ.</p><p>? <strong>Mục tiêu khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nhận diện và kiểm soát cảm xúc hiệu quả</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết cách tìm kiếm sự hỗ trợ khi gặp khó khăn</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Xây dựng tư duy tích cực &amp; tinh thần kiên trì</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Trang bị kỹ năng tự bảo vệ bản thân và an toàn tâm lý</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nuôi dưỡng thói quen sống lành mạnh – cân bằng</li></ol><p>? <strong>Phương pháp học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tương tác nhóm – hoạt động trải nghiệm thực tế</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tình huống mô phỏng từ đời sống học đường</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Bài tập thay đổi hành vi – tư duy theo từng buổi</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Đồng hành cùng giáo viên tâm lý giàu kinh nghiệm</li></ol><p>? <strong>Đối tượng</strong></p><p> Học sinh THCS (11 – 15 tuổi) đang gặp áp lực trong học tập, tự ti, dễ căng thẳng hoặc muốn tăng sự tự tin, giao tiếp và khả năng ứng phó.</p><p>? <strong>Kết quả sau khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tự tin hơn trong giao tiếp và trình bày cảm xúc</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Suy nghĩ lạc quan, giảm lo âu khi gặp thất bại</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Chủ động bảo vệ bản thân trước các nguy cơ</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết cân bằng thời gian học – giải trí</li></ol><p>? <strong>“Vững tâm lý – Bứt phá thành công!”</strong></p><p> Khóa học không chỉ giúp con vượt khó hôm nay mà còn tạo nền tảng để trưởng thành vững vàng trong tương lai.</p>','2026-01-31',20,NULL,'Kỹ Năng Sống - GVTuan - S3',200000,'2025-12-12','PUBLIC',81,1,NULL,13,12,_binary '\0'),(53,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Lớp học giúp học sinh phát triển kỹ năng giao tiếp tích cực, biết lắng nghe – thấu cảm – hợp tác với người khác, từ đó xây dựng các mối quan hệ hòa thuận trong gia đình và trường học.</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Học sinh được rèn luyện tư duy tôn trọng bản thân, tôn trọng sự khác biệt, đồng thời biết cách giải quyết xung đột một cách văn minh.</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Lớp học kết hợp hoạt động nhóm, thảo luận tình huống thực tế và trò chơi trải nghiệm, giúp các em tự tin áp dụng ngay trong cuộc sống hàng ngày.</em></li></ol><p><em>? Kết thúc khóa học, học sinh sẽ:</em></p><p><em> • Biết lắng nghe và bày tỏ cảm xúc rõ ràng</em></p><p><em> • Hợp tác hiệu quả trong học tập và sinh hoạt</em></p><p><em> • Giải quyết mâu thuẫn mà không làm tổn thương nhau</em></p><p><em> • Sống chủ động, tích cực và tràn đầy sự yêu thương</em></p>','2026-01-23',30,NULL,'Kỹ Năng Sống - GVTuan - C1',50000,'2025-12-10','PUBLIC',83,2,NULL,13,12,_binary '\0'),(54,'<h3>? MÔ TẢ LỚP HỌC (BẢN ĐẸP &amp; THUYẾT PHỤC)</h3><p>? <strong>Mục tiêu khóa học</strong></p><p>• Nâng cao năng lực đọc hiểu và cảm thụ văn học</p><p>• Luyện tư duy phân tích, kỹ năng lập luận và viết văn sáng tạo</p><p>• Chuẩn bị kiến thức chuyên sâu cho đội tuyển học sinh giỏi cấp trường</p><p>?‍? <strong>Phương pháp giảng dạy</strong></p><p>• Học qua ví dụ dễ hiểu, bám sát đề thi thực tế</p><p>• Tương tác cao: hỏi – đáp – phản biện – trình bày miệng</p><p>• Giao bài tập nâng cao mỗi buổi + chấm chữa chi tiết</p><p>? <strong>Kết quả đạt được</strong></p><p>✔ Tự tin làm bài nghị luận &amp; cảm thụ văn bản</p><p>✔ Kỹ năng viết tăng rõ rệt chỉ sau vài buổi luyện tập</p><p>✔ Định hướng đúng cách học để thi học sinh giỏi dài hạn</p><p>? <strong>Đối tượng phù hợp</strong></p><p>Học sinh lớp 6 có học lực khá giỏi, yêu thích môn Ngữ Văn &amp; mong muốn bứt phá điểm số.</p>','2026-03-16',20,NULL,'Ngữ Văn 6 - GVGiang - E5',100000,'2025-12-20','PUBLIC',90,1,NULL,5,13,_binary '\0'),(55,'<p>? <strong>Lớp học Online – Chủ động học mọi nơi</strong></p><p> • Học qua Google Meet với tương tác trực tiếp cùng giáo viên</p><p> • Giao bài tập &amp; chữa chi tiết sau mỗi buổi học</p><p>? <strong>Mục tiêu khóa học</strong></p><p> • Ôn tập toàn bộ trọng tâm Ngữ Văn 9</p><p> • Thành thạo kỹ năng <strong>NLXH + NLVH + Đọc hiểu</strong></p><p> • Tối ưu hoá điểm số thi vào lớp 10 ?</p><p>? <strong>Phương pháp học tập</strong></p><p> • Phân tích đề thi thật nhiều năm</p><p> • Cầm tay chỉ việc trong kỹ năng viết ?</p><p> • Ghi nhớ nhanh bằng sơ đồ tư duy &amp; ví dụ minh họa</p><p>? <strong>Kết quả cuối khóa</strong></p><p> ✔ Tăng 1 – 3 điểm môn Ngữ Văn sau 1 lộ trình</p><p> ✔ Tự tin bước vào kỳ thi tuyển sinh lớp 10</p><p> ✔ Ghi điểm với bài viết <em>có chiều sâu – đúng trọng tâm chấm thi</em></p><p>?‍? <strong>Đồng hành cùng giáo viên:</strong></p><p> Giảng viên nhiệt huyết – nhiều kinh nghiệm luyện thi HSG &amp; thi 10</p><p>✨ <em>Cam kết theo sát – cải thiện rõ ràng qua từng buổi học</em></p>','2026-04-12',20,'https://meet.google.com/jjz-mzgp-yit?authuser=2','Ngữ Văn 9 - GVGiang - H9',60000,'2025-12-14','PUBLIC',91,NULL,NULL,8,13,_binary '\0'),(56,'<p><strong>Tiếng Anh 6 – Giao tiếp cơ bản dành cho người mới bắt đầu</strong></p><p>? <strong>Mục tiêu khóa học</strong></p><p> • Tự tin giao tiếp trong các tình huống quen thuộc</p><p> • Thành thạo các mẫu câu cơ bản: giới thiệu, gia đình, trường học…</p><p> • Mở rộng vốn từ + cải thiện phát âm ngay từ nền tảng</p><p>?‍? <strong>Phương pháp học</strong></p><p> • Học qua trò chơi – hình ảnh – mẫu hội thoại thực tế ?️</p><p> • Giáo viên chỉnh sửa phát âm trực tiếp từng học sinh</p><p> • Luyện nghe &amp; nói ngay trên lớp theo nhóm và cặp đôi ?</p><p>? <strong>Kết quả cuối khóa</strong></p><p> ✔ Tự giới thiệu bản thân bằng tiếng Anh lưu loát</p><p> ✔ Giao tiếp tự nhiên trong lớp học &amp; đời sống</p><p> ✔ Hứng thú với Tiếng Anh – sẵn sàng bước sang trình độ cao hơn ?</p><p>✨ <strong>Cam kết</strong></p><p> • Theo sát từng học viên</p><p> • Nhận xét định kỳ về sự tiến bộ của học sinh</p>','2026-01-24',30,NULL,'Tiếng Anh 6 - GVVi - H1',50000,'2025-12-11','PUBLIC',92,2,NULL,9,14,_binary '\0'),(57,'<p>? <strong>Mục tiêu khóa học</strong></p><p> • Tổng ôn toàn bộ kiến thức Toán 9 theo đúng trọng tâm thi vào lớp 10</p><p> • Thành thạo giải nhanh: Đại số – Hình học – Bài toán thực tiễn</p><p> • Rèn kỹ năng phân tích đề thi thật, sửa lỗi sai cá nhân</p><p>?‍? <strong>Phương pháp học</strong></p><p> • GV hướng dẫn tư duy từng bước, dễ hiểu – dễ áp dụng</p><p> • Chấm chữa chi tiết bài tập mỗi buổi ?</p><p> • Luyện đề định kỳ → theo dõi tiến độ → cải thiện liên tục</p><p>? <strong>Kết quả học sinh đạt được</strong></p><p> ✔ Nâng điểm nhanh từ 6️⃣ → 8️⃣ → 9️⃣+</p><p> ✔ Tự tin xử lý câu khó, câu nâng cao trong đề thi chuyển cấp</p><p> ✔ Chiến thuật làm bài tối ưu thời gian &amp; điểm số</p><p>? <strong>Cam kết lớp học</strong></p><p> • Kèm sát theo nhóm &amp; từng học sinh</p><p> • Chia dạng bài – công thức – mẹo Casio tối ưu</p>','2026-03-13',25,NULL,'Toán 9 - GVHien - L2',500000,'2025-12-11','PUBLIC',94,5,NULL,4,15,_binary '\0'),(58,'<p>? <strong>Phát triển tư duy vượt trội từ lớp 6</strong></p><p> • Bám sát cấu trúc đề thi Toán Tuổi Thơ mới nhất</p><p> • Cách tiếp cận bài toán nâng cao <strong>tư duy – logic – sáng tạo</strong></p><p>? <strong>Kết quả hướng đến</strong></p><p> ✔ Nắm chắc nền tảng số học &amp; hình học nâng cao</p><p> ✔ Giải được các bài toán tư duy phân tích, tổ hợp, suy luận</p><p> ✔ Tự tin tham gia kỳ thi Toán Tuổi Thơ 2025 cấp Quận/Huyện</p><p>? <strong>Học Online tương tác trực tiếp</strong></p><p> • Học qua Google Meet: hỏi đáp nhanh – chữa bài chi tiết</p><p> • Giao bài tập định kỳ + theo dõi tiến độ từng học sinh</p><p> • Dùng tài liệu riêng do GV biên soạn ?</p><p>?‍? <strong>Giáo viên giảng dạy</strong></p><p> • Kinh nghiệm luyện thi học sinh giỏi &amp; Toán Tuổi Thơ</p><p> • Luôn theo sát năng lực từng bạn — hỗ trợ 1:1 khi cần</p><p>✨ <em>Không chỉ học Toán — mà học cách suy nghĩ như một nhà Toán học nhí!</em> ✨</p>','2026-02-15',10,'https://meet.google.com/ixe-zhtw-tpw?pli=1&authuser=7','Toán 6 - GVHien - N9',500000,'2025-12-10','PUBLIC',96,NULL,NULL,1,15,_binary '\0'),(59,'<p>?‍? <strong>Giáo viên phụ trách:</strong> Nguyễn Ngọc Vi</p><p> ? <strong>Hình thức:</strong> Học trực tiếp tại trung tâm</p><p> ? <strong>Mục tiêu khóa học</strong></p><p> • Giúp học sinh lớp 6 làm quen lại nền tảng tiếng Anh một cách tự nhiên</p><p> • Tăng phản xạ Nghe – Nói thông qua các chủ đề gần gũi</p><p> • Phát âm chuẩn, tự tin giao tiếp các câu đơn – đoạn hội thoại ngắn</p><p> • Nắm vững từ vựng &amp; cấu trúc ngữ pháp cơ bản để theo kịp chương trình THCS</p><p>? <strong>Phương pháp giảng dạy</strong></p><p> • Học qua tình huống thực tế – hoạt động cặp/nhóm</p><p> • Trò chơi từ vựng, luyện hội thoại theo chủ đề</p><p> • Chữa bài – góp ý 1:1 cho từng học sinh</p><p> • Môi trường thân thiện, khuyến khích học sinh nói nhiều – sai để sửa</p><p>? <strong>Kết quả sau khóa học</strong></p><p> ✔ Tự giới thiệu bản thân, gia đình, trường lớp bằng câu đơn/đoạn ngắn</p><p> ✔ Tăng vốn từ vựng nền tảng (300–500 từ chủ đề quen thuộc)</p><p> ✔ Phát âm chuẩn hơn, biết ngắt nghỉ đúng khi nói</p><p> ✔ Tự tin hơn trong giao tiếp tiếng Anh ở mức độ cơ bản</p><p>? <strong>Cam kết từ giáo viên</strong></p><p> • Theo sát từng học sinh, hỗ trợ ngoài giờ khi cần</p><p> • Tạo môi trường học vui – dễ hiểu – tiến bộ đều</p><p> • Báo cáo tình hình học tập đến phụ huynh theo từng giai đoạn</p><p>✨ <em>Lớp học dành cho học sinh muốn khởi động lại tiếng Anh một cách nhẹ nhàng nhưng hiệu quả!</em></p>','2026-01-01',20,NULL,'Tiếng Anh 6 - GVVi - Y6',50000,'2025-12-11','PUBLIC',97,5,NULL,9,14,_binary '\0'),(61,'<p>? <strong>Ngữ Văn 6 – Ôn luyện học sinh giỏi cấp trường (Online)</strong></p><p>? <strong>Mục tiêu lớp học</strong></p><p> • Bồi dưỡng kiến thức Ngữ Văn 6 ở mức <strong>nâng cao – chuyên sâu</strong></p><p> • Phát triển kỹ năng <strong>đọc hiểu, cảm thụ văn học và nghị luận</strong></p><p> • Chuẩn bị vững vàng cho các kỳ <strong>thi học sinh giỏi cấp trường</strong></p><p>?‍? <strong>Giáo viên giảng dạy</strong></p><p> • <strong>Cô Đặng Thị Thu Giang – Thạc sĩ Sư phạm Ngữ Văn</strong></p><p> • Hơn <strong>30 năm kinh nghiệm</strong> giảng dạy &amp; bồi dưỡng HSG</p><p> • Phong cách giảng dạy chặt chẽ, truyền cảm hứng, dễ hiểu</p><p>? <strong>Hình thức học Online hiệu quả</strong></p><p> • Học trực tiếp qua <strong>Google Meet</strong>, tương tác 2 chiều</p><p> • Giáo viên giảng – học sinh trình bày – sửa bài ngay trên lớp</p><p> • Giao bài tập nâng cao sau mỗi buổi, chấm chữa chi tiết</p><p>? <strong>Phương pháp học tập</strong></p><p> • Phân tích tác phẩm theo hệ thống – đúng trọng tâm ra đề</p><p> • Rèn tư duy lập luận, cách diễn đạt rõ ràng – mạch lạc</p><p> • Cá nhân hóa góp ý bài viết cho từng học sinh</p><p>? <strong>Kết quả sau khóa học</strong></p><p> ✔ Học sinh nắm chắc kiến thức Văn 6 nâng cao</p><p> ✔ Viết bài cảm thụ, nghị luận có chiều sâu</p><p> ✔ Tự tin tham gia và đạt kết quả tốt trong kỳ thi HSG</p><p>✨ <em>Lớp học phù hợp cho học sinh yêu thích môn Văn, có định hướng phát triển năng lực nổi trội và thi học sinh giỏi.</em></p>','2026-02-20',20,'https://meet.google.com/npo-kxbc-yff?pli=1&authuser=2','Ngữ Văn 6 - GVGiang - T8',50000,'2025-12-14','PUBLIC',99,NULL,NULL,5,13,_binary '\0'),(62,'<p>? <strong>Tiếng Anh 7 – Luyện thi IELTS cơ bản cho học sinh mới bắt đầu</strong></p><p>? <strong>Mục tiêu khóa học</strong></p><p> • Giúp học sinh lớp 7 <strong>làm quen với IELTS từ sớm</strong>, đúng hướng – không quá nặng</p><p> • Xây dựng nền tảng <strong>từ vựng, ngữ pháp và phát âm chuẩn</strong></p><p> • Hình thành phản xạ <strong>Nghe – Nói – Đọc – Viết</strong> ở mức độ cơ bản</p><p> • Tạo tiền đề vững chắc để tiếp tục học IELTS nâng cao trong các năm sau</p><p>?‍? <strong>Giáo viên giảng dạy</strong></p><p> • <strong>Cô Nguyễn Ngọc Vi</strong> – giáo viên Tiếng Anh THCS</p><p> • Kinh nghiệm giảng dạy học sinh từ <strong>mất gốc → căn bản → nâng cao</strong></p><p> • Phong cách giảng dạy nhẹ nhàng, dễ hiểu, sát trình độ học sinh</p><p>? <strong>Hình thức học Online hiệu quả</strong></p><p> • Học trực tiếp qua <strong>Google Meet</strong>, tương tác 2 chiều</p><p> • Giáo viên sửa phát âm, ngữ pháp <strong>ngay trong giờ học</strong></p><p> • Bài tập thực hành ngắn, phù hợp học sinh mới làm quen IELTS</p><p>? <strong>Phương pháp học tập</strong></p><p> • Học từ dễ → khó, không gây áp lực</p><p> • Luyện nghe – nói qua tình huống quen thuộc</p><p> • Làm quen dần với dạng bài IELTS (Listening – Reading – Writing)</p><p> • Theo sát tiến độ từng học sinh, điều chỉnh phù hợp năng lực</p><p>? <strong>Kết quả đạt được sau khóa học</strong></p><p> ✔ Học sinh nắm được cấu trúc bài thi IELTS cơ bản</p><p> ✔ Tăng vốn từ vựng và khả năng phát âm chuẩn</p><p> ✔ Tự tin giao tiếp tiếng Anh ở mức độ đơn giản</p><p> ✔ Không còn “sợ IELTS”, có định hướng học rõ ràng</p><p>✨ <em>Lớp học phù hợp cho học sinh lớp 7 muốn tiếp cận IELTS sớm, đúng cách và hiệu quả.</em></p>','2026-02-15',20,'https://meet.google.com/nvh-ixad-wxw?pli=1&authuser=2','Tiếng Anh 7 - GVVi - P9',60000,'2025-12-12','PUBLIC',100,NULL,NULL,10,14,_binary '\0'),(63,'<p>Lớp ngữ văn 7 - Cô GIang</p>','2026-02-19',20,NULL,'Ngữ Văn 7 - GVGiang - R0',50000,'2025-12-15','PUBLIC',101,3,NULL,6,13,_binary '\0'),(64,'<p>Lớp toàn cô Hiền</p>','2026-02-19',30,'https://meet.google.com/uba-pjgz-mww?authuser=0&pli=1','Toán 6 - GVHien - K3',100000,'2025-12-16','PUBLIC',102,NULL,NULL,1,15,_binary '\0'),(65,'<p>Lớp cô Hiền kiểm tra</p>','2026-01-05',4,'https://meet.google.com/uba-pjgz-mww?authuser=0&pli=1','Toán 6 - GVHien - W0',100000,'2025-12-15','PUBLIC',103,NULL,NULL,1,15,_binary '\0'),(66,'<p>test</p>','2026-01-17',1,NULL,'Ngữ Văn 6 - GVGiang - Y6',888888,'2025-12-17','PUBLIC',104,1,NULL,5,13,_binary '\0'),(77,'<p>? <strong>Tiếng Anh 6 – Tập làm quen, giao tiếp cơ bản (Online)</strong></p><p>? <strong>Mục tiêu lớp học</strong></p><p> • Giúp học sinh lớp 6 <strong>làm quen với tiếng Anh một cách bài bản ngay từ đầu</strong></p><p> • Củng cố nền tảng <strong>từ vựng – ngữ pháp – phát âm chuẩn</strong></p><p> • Hình thành phản xạ <strong>nghe – nói</strong> thông qua giao tiếp đơn giản</p><p> • Giúp học sinh <strong>theo kịp chương trình THCS</strong>, không bị hổng kiến thức</p><p>?‍? <strong>Giáo viên giảng dạy</strong></p><p> • <strong>Cô Nguyễn Ngọc Vi</strong> – giáo viên Tiếng Anh THCS</p><p> • Kinh nghiệm giảng dạy học sinh mới bắt đầu, mất gốc</p><p> • Phong cách giảng dạy nhẹ nhàng, kiên nhẫn, dễ hiểu</p><p>? <strong>Hình thức học Online hiệu quả</strong></p><p> • Học trực tiếp qua <strong>Google Meet</strong>, tương tác 2 chiều</p><p> • Giáo viên theo sát từng học sinh trong suốt buổi học</p><p> • Sửa phát âm, ngữ pháp và cách dùng câu ngay trên lớp</p><p>? <strong>Phương pháp học tập</strong></p><p> • Học từ <strong>dễ → khó</strong>, phù hợp học sinh lớp 6</p><p> • Luyện giao tiếp qua tình huống quen thuộc (chào hỏi, giới thiệu, trường lớp…)</p><p> • Bài tập ngắn gọn, vừa sức – giúp học sinh không áp lực</p><p> • Cá nhân hóa mức độ bài tập theo năng lực từng em</p><p>? <strong>Kết quả đạt được sau khóa học</strong></p><p> ✔ Học sinh tự tin nghe – nói tiếng Anh cơ bản</p><p> ✔ Nắm chắc kiến thức nền tảng để học tốt các lớp tiếp theo</p><p> ✔ Phát âm chuẩn hơn, phản xạ giao tiếp tốt hơn</p><p> ✔ Không còn tâm lý sợ môn tiếng Anh</p><p>✨ <em>Lớp học phù hợp cho học sinh lớp 6 mới bắt đầu hoặc cần củng cố nền tảng tiếng Anh một cách nhẹ nhàng nhưng hiệu quả.</em></p>','2026-02-02',10,'https://meet.google.com/uoz-brtb-xoy?authuser=1','Tiếng Anh 6 - GVVi - L2',100000,'2025-12-30','PUBLIC',115,NULL,NULL,9,14,_binary '\0'),(88,'<p>12312132132</p>','2026-02-22',1,NULL,'Test - GVKiet - I0',200123,'2025-12-20','PUBLIC',129,1,NULL,14,16,_binary '\0'),(91,'<p>22213</p>','2025-12-20',10,NULL,'Test2 - GVKiet - F9',33333,'2025-12-20','PUBLIC',133,5,NULL,15,16,_binary ''),(92,'<p>? <strong>Âm Nhạc Năng Khiếu – Sáo Trúc (Offline)</strong></p><p>? <strong>Mục tiêu lớp học</strong></p><p> • Phát hiện và bồi dưỡng <strong>năng khiếu âm nhạc</strong> cho học viên yêu thích sáo trúc</p><p> • Hướng dẫn học đúng kỹ thuật từ nền tảng đến thực hành</p><p> • Giúp học viên chơi sáo <strong>đúng cao độ – nhịp điệu – có biểu cảm</strong></p><p> • Xây dựng nền móng để phát triển lên <strong>trình độ biểu diễn</strong></p><p>?‍? <strong>Giáo viên giảng dạy</strong></p><p> • <strong>Thầy Nguyễn Nam Anh Tuấn</strong> – giáo viên Âm nhạc năng khiếu</p><p> • Có kinh nghiệm đào tạo học viên theo hình thức <strong>kèm sát – cá nhân hóa</strong></p><p> • Chú trọng kỹ thuật, cảm âm và phong thái biểu diễn</p><p>? <strong>Hình thức học Offline – chuyên sâu</strong></p><p> • Học trực tiếp tại trung tâm, <strong>không gian yên tĩnh – đúng chuẩn âm nhạc</strong></p><p> • <strong>Sĩ số rất nhỏ (chỉ 2 học viên/lớp)</strong> giúp giáo viên theo sát từng em</p><p> • Giáo viên chỉnh sửa tư thế, hơi thở và bấm nốt trực tiếp</p><p>? <strong>Phương pháp giảng dạy</strong></p><p> • Hướng dẫn từ cơ bản: cầm sáo – thổi hơi – bấm nốt</p><p> • Luyện tai nghe, cảm âm và giữ nhịp</p><p> • Thực hành từng đoạn ngắn → ghép thành bài hoàn chỉnh</p><p> • Điều chỉnh nội dung học theo năng lực từng học viên</p><p>? <strong>Kết quả đạt được sau khóa học</strong></p><p> ✔ Học viên nắm chắc kỹ thuật sáo trúc cơ bản</p><p> ✔ Thổi được các bài sáo đơn giản đến hoàn chỉnh</p><p> ✔ Tự tin biểu diễn trước lớp, gia đình hoặc sự kiện nhỏ</p><p> ✔ Phát triển khả năng cảm thụ âm nhạc và sự tập trung</p>','2026-01-07',2,NULL,'Âm Nhạc Năng Khiếu - GVTuan - I5',100000,'2025-12-24','PUBLIC',135,4,NULL,16,12,_binary '\0');
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_chapters`
--

DROP TABLE IF EXISTS `course_chapters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_chapters` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` text,
  `order_index` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `course_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6e01epq13kxyl8na3qg9i48er` (`course_id`),
  CONSTRAINT `FK6e01epq13kxyl8na3qg9i48er` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=581 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_chapters`
--

LOCK TABLES `course_chapters` WRITE;
/*!40000 ALTER TABLE `course_chapters` DISABLE KEYS */;
INSERT INTO `course_chapters` VALUES (339,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Khám phá cảm xúc bản thân &amp; cơ chế hoạt động của cảm xúc</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nhận diện điểm mạnh – điểm yếu</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Xây dựng cái nhìn tích cực về bản thân</li></ol>',0,'Hiểu về cảm xúc & nội lực bên trong',80),(340,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hiểu vai trò của giao tiếp trong quan hệ học đường</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Kỹ năng thể hiện cảm xúc đúng cách</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết tìm kiếm sự giúp đỡ khi gặp khó khăn</li></ol>',1,'Kỹ năng giao tiếp & tìm kiếm sự hỗ trợ',80),(341,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Thay đổi suy nghĩ về thất bại</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Học cách phục hồi sau sai lầm</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tăng cường sức mạnh tinh thần</li></ol>',2,'Đối mặt thất bại & rèn luyện kiên trì',80),(342,'<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nhận diện nguy cơ ảnh hưởng đến sức khỏe tinh thần</li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Kỹ năng phòng tránh bạo lực học đường</li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Ứng xử an toàn trên mạng xã hội</li></ol>',3,'An toàn tâm lý & tự bảo vệ bản thân',80),(343,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Khám phá cảm xúc bản thân &amp; cơ chế hoạt động của cảm xúc</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nhận diện điểm mạnh – điểm yếu</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Xây dựng cái nhìn tích cực về bản thân</li></ol>',0,'Hiểu về cảm xúc & nội lực bên trong',81),(344,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hiểu vai trò của giao tiếp trong quan hệ học đường</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Kỹ năng thể hiện cảm xúc đúng cách</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết tìm kiếm sự giúp đỡ khi gặp khó khăn</li></ol>',1,'Kỹ năng giao tiếp & tìm kiếm sự hỗ trợ',81),(345,'<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Thay đổi suy nghĩ về thất bại</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Học cách phục hồi sau sai lầm</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tăng cường sức mạnh tinh thần</li></ol>',2,'Đối mặt thất bại & rèn luyện kiên trì',81),(346,'<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nhận diện nguy cơ ảnh hưởng đến sức khỏe tinh thần</li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Kỹ năng phòng tránh bạo lực học đường</li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Ứng xử an toàn trên mạng xã hội</li></ol>',3,'An toàn tâm lý & tự bảo vệ bản thân',81),(347,'<p><br></p><p><strong>Cách tập trung, phản hồi và tiếp nhận thông tin tích cực</strong></p>',0,'Lắng nghe chủ động',82),(348,'<p><strong>Tăng cường khả năng làm việc nhóm, chia sẻ trách nhiệm và phát huy thế mạnh cá nhân.</strong></p><p><br></p>',1,'Hợp tác trong học tập và cuộc sống',82),(349,'<p><strong>Học sinh biết cách kiềm chế cảm xúc và giải quyết mâu thuẫn bằng phương pháp văn minh.</strong></p><p><br></p>',2,'Giải quyết xung đột tích cực',82),(350,'<p><strong>Phát triển tư duy tích cực, yêu bản thân đúng cách và bảo vệ quyền lợi cá nhân.</strong></p><p><br></p>',3,'Tôn trọng bản thân – Tôn trọng người khác',82),(351,'<p><br></p><p><strong>Cách tập trung, phản hồi và tiếp nhận thông tin tích cực</strong></p>',0,'Lắng nghe chủ động',83),(352,'<p><strong>Tăng cường khả năng làm việc nhóm, chia sẻ trách nhiệm và phát huy thế mạnh cá nhân.</strong></p><p><br></p>',1,'Hợp tác trong học tập và cuộc sống',83),(353,'<p><strong>Học sinh biết cách kiềm chế cảm xúc và giải quyết mâu thuẫn bằng phương pháp văn minh.</strong></p><p><br></p>',2,'Giải quyết xung đột tích cực',83),(354,'<p><strong>Phát triển tư duy tích cực, yêu bản thân đúng cách và bảo vệ quyền lợi cá nhân.</strong></p><p><br></p>',3,'Tôn trọng bản thân – Tôn trọng người khác',83),(355,'<p><strong>Chuyên đề tập trung rèn kỹ năng phân tích nhân vật, cốt truyện và chi tiết nghệ thuật trong văn bản truyện.</strong></p>',0,'Văn bản truyện',84),(356,'<p><strong>Rèn năng lực cảm thụ thơ, phân tích biện pháp tu từ và xây dựng lập luận trong bài nghị luận về thơ.</strong></p>',1,'Văn bản thơ',84),(357,'<p><strong>Giúp học sinh hình thành kỹ năng lập luận logic, diễn đạt mạch lạc và tư duy phản biện.</strong></p>',2,'Chương 3: Văn bản nghị luận – Tư duy lập luận',84),(358,'<p><strong>Phát triển năng lực đọc hiểu thông tin và xử lý đa dạng dữ liệu trong văn bản.</strong></p>',3,'Văn bản thông tin – Kỹ năng đọc hiểu',84),(359,'<p><strong>Nâng cao kỹ năng diễn đạt, tạo phong cách viết cá nhân, hướng tới chất lượng bài thi tốt nhất.</strong></p>',4,'Kỹ năng viết – Sáng tạo ngôn từ',84),(360,'<p><strong>Giới thiệu chân dung tác giả, bối cảnh lịch sử và cảm hứng nghệ thuật trong sáng tác.</strong></p><p><br></p>',0,'Cuộc đời và sự nghiệp Nguyễn Du',85),(361,'<p><strong>Tập trung phân tích nội dung chính trong Truyện Kiều theo định hướng thi học sinh giỏi.</strong></p><p><br></p>',1,'Truyện Kiều – Giá trị nội dung',85),(362,'<p><strong>Phân tích bút pháp và nghệ thuật ngôn từ của Nguyễn Du trong kiệt tác Truyện Kiều.</strong></p><p><br></p>',2,'Truyện Kiều – Giá trị nghệ thuật',85),(363,'<p><strong>Giới thiệu và cảm thụ thơ chữ Hán của đại thi hào.</strong></p><p><strong><span class=\"ql-cursor\">﻿</span></strong></p>',3,'Thơ chữ Hán của Nguyễn Du',85),(364,'<p><strong>Đánh giá và củng cố toàn bộ kiến thức trọng tâm.</strong></p><p><br></p>',4,'Tổng ôn và luyện đề',85),(365,'<p><strong>Ôn tập các văn bản truyện hiện đại tiêu biểu, rèn kỹ năng phân tích nhân vật và chủ đề tác phẩm.</strong></p><p><br></p>',0,'Văn bản truyện hiện đại',86),(366,'<p><strong>Phân tích biện pháp nghệ thuật và cảm xúc trong thơ mới và thơ hiện đại.</strong></p><p><br></p>',1,'Văn bản thơ ca Việt Nam',86),(367,'<p><strong>Củng cố kiến thức về cấu trúc, luận điểm và phép lập luận trong văn nghị luận.</strong></p><p><br></p>',2,'Văn bản nghị luận – Kỹ năng lập luận',86),(368,'<p><strong>Rèn kỹ năng viết bài văn nghị luận về tác phẩm văn học, đạt chuẩn mạch lạc và logic.</strong></p><p><br></p>',3,'Tập làm văn – Nghị luận văn học',86),(369,'<p><strong>Ôn tập các kiến thức trọng tâm tiếng Việt và tổng hợp toàn bộ nội dung khóa học.</strong></p><p><br></p>',4,'Tiếng Việt & Tổng ôn cuối khóa',86),(370,'<p><strong>Hệ thống các văn bản truyện và thơ hiện đại trọng tâm trong ôn thi vào 10.</strong></p>',0,'Ôn tập văn bản hiện đại',87),(371,'<p><strong>Ôn tập kiến thức trọng tâm, dạng bài thường gặp trong kỳ thi.</strong></p>',1,'Ôn tập Truyện Kiều & Nguyễn Du',87),(372,'<p>Chiến lược viết bài văn đạt chuẩn chấm thi lớp 10.</p><p><br></p>',2,'Nghị luận văn học – Kỹ năng đạt điểm cao',87),(373,'<p><strong>Rèn kỹ năng viết đoạn văn nghị luận xã hội và xử lý đề đọc hiểu nhanh – chính xác.</strong></p><p><br></p>',3,'Nghị luận xã hội & Đọc hiểu',87),(374,'<p><strong>Ôn tập kiến thức tiếng Việt quan trọng và luyện tập đề tổng hợp.</strong></p><p><br></p>',4,'Tiếng Việt & Tổng ôn chiến lược',87),(375,'<p><strong>Làm quen cách chào hỏi và giới thiệu bản thân bằng tiếng Anh cơ bản.</strong></p><p><br></p>',0,'Greetings & Self-introduction',88),(376,'<p><strong>Từ vựng và mẫu câu về trường học và lớp học hằng ngày.</strong></p><p><br></p>',1,'My School & Classroom',88),(377,'<p><strong>Giới thiệu về gia đình, bạn bè và các mối quan hệ.</strong></p><p><br></p>',2,'My Family & Friends',88),(378,'<p><strong>Luyện tập từ vựng và mẫu câu về ngôi nhà và sinh hoạt thường ngày.</strong></p><p><br></p>',3,'My House & Daily Life',88),(379,'<p><strong>Chủ đề vui nhộn và quen thuộc, tăng khả năng giao tiếp thực tế.</strong></p>',4,'Hobbies, Weather & Free Time',88),(380,'<p><strong>Giới thiệu tổng quan bài thi IELTS và nền tảng kỹ năng cơ bản.</strong></p>',0,'Getting Started with IELTS',89),(381,'<p><strong>Trang bị từ vựng và ngữ pháp căn bản phục vụ bài thi.</strong></p><p><br></p>',1,'Vocabulary & Grammar Foundation',89),(382,'<p><strong>Làm quen dạng bài đọc hiểu trong IELTS.</strong></p><p><br></p>',2,'Reading Skills for Beginners',89),(383,'<p><strong>Rèn kỹ năng nghe căn bản qua chủ đề quen thuộc.</strong></p><p><br></p>',3,'Listening Skills for Beginners',89),(384,'<p><strong>Giúp học sinh giao tiếp và viết câu/đoạn đơn giản đúng chuẩn.</strong></p><p><br></p>',4,'Speaking & Writing Basics',89),(385,'<p><strong>Chuyên đề tập trung rèn kỹ năng phân tích nhân vật, cốt truyện và chi tiết nghệ thuật trong văn bản truyện.</strong></p>',0,'Văn bản truyện',90),(386,'<p><strong>Rèn năng lực cảm thụ thơ, phân tích biện pháp tu từ và xây dựng lập luận trong bài nghị luận về thơ.</strong></p>',1,'Văn bản thơ',90),(387,'<p><strong>Giúp học sinh hình thành kỹ năng lập luận logic, diễn đạt mạch lạc và tư duy phản biện.</strong></p>',2,'Chương 3: Văn bản nghị luận – Tư duy lập luận',90),(388,'<p><strong>Phát triển năng lực đọc hiểu thông tin và xử lý đa dạng dữ liệu trong văn bản.</strong></p>',3,'Văn bản thông tin – Kỹ năng đọc hiểu',90),(389,'<p><strong>Nâng cao kỹ năng diễn đạt, tạo phong cách viết cá nhân, hướng tới chất lượng bài thi tốt nhất.</strong></p>',4,'Kỹ năng viết – Sáng tạo ngôn từ',90),(390,'<p><strong>Hệ thống các văn bản truyện và thơ hiện đại trọng tâm trong ôn thi vào 10.</strong></p>',0,'Ôn tập văn bản hiện đại',91),(391,'<p><strong>Ôn tập kiến thức trọng tâm, dạng bài thường gặp trong kỳ thi.</strong></p>',1,'Ôn tập Truyện Kiều & Nguyễn Du',91),(392,'<p>Chiến lược viết bài văn đạt chuẩn chấm thi lớp 10.</p><p><br></p>',2,'Nghị luận văn học – Kỹ năng đạt điểm cao',91),(393,'<p><strong>Rèn kỹ năng viết đoạn văn nghị luận xã hội và xử lý đề đọc hiểu nhanh – chính xác.</strong></p><p><br></p>',3,'Nghị luận xã hội & Đọc hiểu',91),(394,'<p><strong>Ôn tập kiến thức tiếng Việt quan trọng và luyện tập đề tổng hợp.</strong></p><p><br></p>',4,'Tiếng Việt & Tổng ôn chiến lược',91),(395,'<p><strong>Làm quen cách chào hỏi và giới thiệu bản thân bằng tiếng Anh cơ bản.</strong></p><p><br></p>',0,'Greetings & Self-introduction',92),(396,'<p><strong>Từ vựng và mẫu câu về trường học và lớp học hằng ngày.</strong></p><p><br></p>',1,'My School & Classroom',92),(397,'<p><strong>Giới thiệu về gia đình, bạn bè và các mối quan hệ.</strong></p><p><br></p>',2,'My Family & Friends',92),(398,'<p><strong>Luyện tập từ vựng và mẫu câu về ngôi nhà và sinh hoạt thường ngày.</strong></p><p><br></p>',3,'My House & Daily Life',92),(399,'<p><strong>Chủ đề vui nhộn và quen thuộc, tăng khả năng giao tiếp thực tế.</strong></p>',4,'Hobbies, Weather & Free Time',92),(400,'<p><strong>Củng cố nền tảng biến đổi biểu thức và phương trình – phần chiếm nhiều điểm nhất.</strong></p>',0,'Đại số – Biến đổi & Phương trình',93),(401,'<p><strong>Ôn tập lý thuyết + kỹ năng vẽ – nhận dạng – bài toán liên quan đồ thị.</strong></p>',1,'Hàm số & Đồ thị',93),(402,'<p><strong>Toàn bộ dạng bài hình học trong đề thi tuyển sinh.</strong></p>',2,'Hình học – Góc & Đường tròn',93),(403,'<p><strong>WOW phần ghi điểm nâng cao dành cho học sinh khá giỏi.</strong></p>',3,'Bất đẳng thức & Bài toán thực tiễn',93),(404,'<p><strong>Rèn chiến thuật phòng thi &amp; tăng sự tự tin.</strong></p>',4,'Thi thử – Phân tích đề thật',93),(405,'<p><strong>Củng cố nền tảng biến đổi biểu thức và phương trình – phần chiếm nhiều điểm nhất.</strong></p>',0,'Đại số – Biến đổi & Phương trình',94),(406,'<p><strong>Ôn tập lý thuyết + kỹ năng vẽ – nhận dạng – bài toán liên quan đồ thị.</strong></p>',1,'Hàm số & Đồ thị',94),(407,'<p><strong>Toàn bộ dạng bài hình học trong đề thi tuyển sinh.</strong></p>',2,'Hình học – Góc & Đường tròn',94),(408,'<p><strong>WOW phần ghi điểm nâng cao dành cho học sinh khá giỏi.</strong></p>',3,'Bất đẳng thức & Bài toán thực tiễn',94),(409,'<p><strong>Rèn chiến thuật phòng thi &amp; tăng sự tự tin.</strong></p>',4,'Thi thử – Phân tích đề thật',94),(410,'<p><strong>Rèn kỹ năng phân tích số, phát hiện quy luật và suy luận số học chuyên sâu.</strong></p><p><br></p>',0,'SỐ HỌC NÂNG CAO',95),(411,'<p><strong>Củng cố kỹ thuật biến đổi phân số &amp; biểu thức – nền tảng cho bài khó.</strong></p><p><br></p>',1,'PHÂN SỐ & BIẾN ĐỔI BIỂU THỨC',95),(412,'<p><strong>Phát triển khả năng hình dung không gian &amp; chứng minh hình học.</strong></p><p><br></p>',2,'HÌNH HỌC SÁNG TẠO',95),(413,'<p><strong>Trang bị tư duy logic &amp; chiến lược giải bài tổ hợp thường xuất hiện trong đề thi.</strong></p><p><br></p>',3,'TỔ HỢP – ĐẾM – LOGIC',95),(414,'<p><strong>Đánh giá năng lực thực tế thông qua đề thi chuẩn hóa và phân tích chuyên sâu.</strong></p><p><br></p>',4,'ÔN TẬP – ĐỀ THI THỬ',95),(415,'<p><strong>Rèn kỹ năng phân tích số, phát hiện quy luật và suy luận số học chuyên sâu.</strong></p><p><br></p>',0,'SỐ HỌC NÂNG CAO',96),(416,'<p><strong>Củng cố kỹ thuật biến đổi phân số &amp; biểu thức – nền tảng cho bài khó.</strong></p><p><br></p>',1,'PHÂN SỐ & BIẾN ĐỔI BIỂU THỨC',96),(417,'<p><strong>Phát triển khả năng hình dung không gian &amp; chứng minh hình học.</strong></p><p><br></p>',2,'HÌNH HỌC SÁNG TẠO',96),(418,'<p><strong>Trang bị tư duy logic &amp; chiến lược giải bài tổ hợp thường xuất hiện trong đề thi.</strong></p><p><br></p>',3,'TỔ HỢP – ĐẾM – LOGIC',96),(419,'<p><strong>Đánh giá năng lực thực tế thông qua đề thi chuẩn hóa và phân tích chuyên sâu.</strong></p><p><br></p>',4,'ÔN TẬP – ĐỀ THI THỬ',96),(420,'<p><strong>Làm quen cách chào hỏi và giới thiệu bản thân bằng tiếng Anh cơ bản.</strong></p><p><br></p>',0,'Greetings & Self-introduction',97),(421,'<p><strong>Từ vựng và mẫu câu về trường học và lớp học hằng ngày.</strong></p><p><br></p>',1,'My School & Classroom',97),(422,'<p><strong>Giới thiệu về gia đình, bạn bè và các mối quan hệ.</strong></p><p><br></p>',2,'My Family & Friends',97),(423,'<p><strong>Luyện tập từ vựng và mẫu câu về ngôi nhà và sinh hoạt thường ngày.</strong></p><p><br></p>',3,'My House & Daily Life',97),(424,'<p><strong>Chủ đề vui nhộn và quen thuộc, tăng khả năng giao tiếp thực tế.</strong></p>',4,'Hobbies, Weather & Free Time',97),(430,'<p><strong>Chuyên đề tập trung rèn kỹ năng phân tích nhân vật, cốt truyện và chi tiết nghệ thuật trong văn bản truyện.</strong></p>',0,'Văn bản truyện',99),(431,'<p><strong>Rèn năng lực cảm thụ thơ, phân tích biện pháp tu từ và xây dựng lập luận trong bài nghị luận về thơ.</strong></p>',1,'Văn bản thơ',99),(432,'<p><strong>Giúp học sinh hình thành kỹ năng lập luận logic, diễn đạt mạch lạc và tư duy phản biện.</strong></p>',2,'Chương 3: Văn bản nghị luận – Tư duy lập luận',99),(433,'<p><strong>Phát triển năng lực đọc hiểu thông tin và xử lý đa dạng dữ liệu trong văn bản.</strong></p>',3,'Văn bản thông tin – Kỹ năng đọc hiểu',99),(434,'<p><strong>Nâng cao kỹ năng diễn đạt, tạo phong cách viết cá nhân, hướng tới chất lượng bài thi tốt nhất.</strong></p>',4,'Kỹ năng viết – Sáng tạo ngôn từ',99),(435,'<p><strong>Giới thiệu tổng quan bài thi IELTS và nền tảng kỹ năng cơ bản.</strong></p>',0,'Getting Started with IELTS',100),(436,'<p><strong>Trang bị từ vựng và ngữ pháp căn bản phục vụ bài thi.</strong></p><p><br></p>',1,'Vocabulary & Grammar Foundation',100),(437,'<p><strong>Làm quen dạng bài đọc hiểu trong IELTS.</strong></p><p><br></p>',2,'Reading Skills for Beginners',100),(438,'<p><strong>Rèn kỹ năng nghe căn bản qua chủ đề quen thuộc.</strong></p><p><br></p>',3,'Listening Skills for Beginners',100),(439,'<p><strong>Giúp học sinh giao tiếp và viết câu/đoạn đơn giản đúng chuẩn.</strong></p><p><br></p>',4,'Speaking & Writing Basics',100),(440,'<p><strong>Giới thiệu chân dung tác giả, bối cảnh lịch sử và cảm hứng nghệ thuật trong sáng tác.</strong></p><p><br></p>',0,'Cuộc đời và sự nghiệp Nguyễn Du',101),(441,'<p><strong>Tập trung phân tích nội dung chính trong Truyện Kiều theo định hướng thi học sinh giỏi.</strong></p><p><br></p>',1,'Truyện Kiều – Giá trị nội dung',101),(442,'<p><strong>Phân tích bút pháp và nghệ thuật ngôn từ của Nguyễn Du trong kiệt tác Truyện Kiều.</strong></p><p><br></p>',2,'Truyện Kiều – Giá trị nghệ thuật',101),(443,'<p><strong>Giới thiệu và cảm thụ thơ chữ Hán của đại thi hào.</strong></p><p><strong><span class=\"ql-cursor\">﻿</span></strong></p>',3,'Thơ chữ Hán của Nguyễn Du',101),(444,'<p><strong>Đánh giá và củng cố toàn bộ kiến thức trọng tâm.</strong></p><p><br></p>',4,'Tổng ôn và luyện đề',101),(445,'<p><strong>Rèn kỹ năng phân tích số, phát hiện quy luật và suy luận số học chuyên sâu.</strong></p><p><br></p>',0,'SỐ HỌC NÂNG CAO',102),(446,'<p><strong>Củng cố kỹ thuật biến đổi phân số &amp; biểu thức – nền tảng cho bài khó.</strong></p><p><br></p>',1,'PHÂN SỐ & BIẾN ĐỔI BIỂU THỨC',102),(447,'<p><strong>Phát triển khả năng hình dung không gian &amp; chứng minh hình học.</strong></p><p><br></p>',2,'HÌNH HỌC SÁNG TẠO',102),(448,'<p><strong>Trang bị tư duy logic &amp; chiến lược giải bài tổ hợp thường xuất hiện trong đề thi.</strong></p><p><br></p>',3,'TỔ HỢP – ĐẾM – LOGIC',102),(449,'<p><strong>Đánh giá năng lực thực tế thông qua đề thi chuẩn hóa và phân tích chuyên sâu.</strong></p><p><br></p>',4,'ÔN TẬP – ĐỀ THI THỬ',102),(450,'<p><strong>Rèn kỹ năng phân tích số, phát hiện quy luật và suy luận số học chuyên sâu.</strong></p><p><br></p>',0,'SỐ HỌC NÂNG CAO',103),(451,'<p><strong>Củng cố kỹ thuật biến đổi phân số &amp; biểu thức – nền tảng cho bài khó.</strong></p><p><br></p>',1,'PHÂN SỐ & BIẾN ĐỔI BIỂU THỨC',103),(452,'<p><strong>Phát triển khả năng hình dung không gian &amp; chứng minh hình học.</strong></p><p><br></p>',2,'HÌNH HỌC SÁNG TẠO',103),(453,'<p><strong>Trang bị tư duy logic &amp; chiến lược giải bài tổ hợp thường xuất hiện trong đề thi.</strong></p><p><br></p>',3,'TỔ HỢP – ĐẾM – LOGIC',103),(454,'<p><strong>Đánh giá năng lực thực tế thông qua đề thi chuẩn hóa và phân tích chuyên sâu.</strong></p><p><br></p>',4,'ÔN TẬP – ĐỀ THI THỬ',103),(455,'<p><strong>Chuyên đề tập trung rèn kỹ năng phân tích nhân vật, cốt truyện và chi tiết nghệ thuật trong văn bản truyện.</strong></p>',0,'Văn bản truyện',104),(456,'<p><strong>Rèn năng lực cảm thụ thơ, phân tích biện pháp tu từ và xây dựng lập luận trong bài nghị luận về thơ.</strong></p>',1,'Văn bản thơ',104),(457,'<p><strong>Giúp học sinh hình thành kỹ năng lập luận logic, diễn đạt mạch lạc và tư duy phản biện.</strong></p>',2,'Chương 3: Văn bản nghị luận – Tư duy lập luận',104),(458,'<p><strong>Phát triển năng lực đọc hiểu thông tin và xử lý đa dạng dữ liệu trong văn bản.</strong></p>',3,'Văn bản thông tin – Kỹ năng đọc hiểu',104),(459,'<p><strong>Nâng cao kỹ năng diễn đạt, tạo phong cách viết cá nhân, hướng tới chất lượng bài thi tốt nhất.</strong></p>',4,'Kỹ năng viết – Sáng tạo ngôn từ',104),(508,'<p><strong>Làm quen cách chào hỏi và giới thiệu bản thân bằng tiếng Anh cơ bản.</strong></p><p><br></p>',0,'Greetings & Self-introduction',115),(509,'<p><strong>Từ vựng và mẫu câu về trường học và lớp học hằng ngày.</strong></p><p><br></p>',1,'My School & Classroom',115),(510,'<p><strong>Giới thiệu về gia đình, bạn bè và các mối quan hệ.</strong></p><p><br></p>',2,'My Family & Friends',115),(511,'<p><strong>Luyện tập từ vựng và mẫu câu về ngôi nhà và sinh hoạt thường ngày.</strong></p><p><br></p>',3,'My House & Daily Life',115),(512,'<p><strong>Chủ đề vui nhộn và quen thuộc, tăng khả năng giao tiếp thực tế.</strong></p>',4,'Hobbies, Weather & Free Time',115),(555,'1231231233',0,'Chương 123123123',127),(562,'<p>test2</p>',0,'test2',132),(563,'<p>test2</p>',1,'test2',132),(564,'<p>test2</p>',0,'test2',133),(565,'<p>test2</p>',1,'test2',133),(566,'<p>Chương học giúp học viên làm quen với sáo trúc từ những kiến thức nền tảng nhất.</p><p>Học viên sẽ được hướng dẫn chi tiết về cấu tạo sáo, tư thế cầm sáo, kỹ thuật thổi hơi và bắt đầu thực hành các nốt nhạc cơ bản, tạo nền móng vững chắc cho việc học các bài sáo sau này.</p>',0,'LÀM QUEN VỚI SÁO TRÚC',134),(567,'<p>Rèn luyện kỹ thuật bấm nốt chính xác, hơi thở ổn định và khả năng giữ âm đều khi chơi sáo.</p>',1,'KỸ THUẬT BẤM NỐT & LUYỆN HƠI',134),(568,'<p>Giúp học viên hiểu và cảm nhận nhịp điệu, biết giữ nhịp và chơi sáo đúng tiết tấu của bài nhạc.</p>',2,'NHỊP ĐIỆU & TIẾT TẤU',134),(569,'<p>Nâng cao khả năng thể hiện cảm xúc khi chơi sáo, giúp tiếng sáo có hồn và truyền cảm hơn.</p><h3><br></h3><p><br></p>',3,'BIỂU CẢM & XỬ LÝ GIAI ĐIỆU',134),(570,'<p>Chương học giúp học viên làm quen với sáo trúc từ những kiến thức nền tảng nhất.</p><p>Học viên sẽ được hướng dẫn chi tiết về cấu tạo sáo, tư thế cầm sáo, kỹ thuật thổi hơi và bắt đầu thực hành các nốt nhạc cơ bản, tạo nền móng vững chắc cho việc học các bài sáo sau này.</p>',0,'LÀM QUEN VỚI SÁO TRÚC',135),(571,'<p>Rèn luyện kỹ thuật bấm nốt chính xác, hơi thở ổn định và khả năng giữ âm đều khi chơi sáo.</p>',1,'KỸ THUẬT BẤM NỐT & LUYỆN HƠI',135),(572,'<p>Giúp học viên hiểu và cảm nhận nhịp điệu, biết giữ nhịp và chơi sáo đúng tiết tấu của bài nhạc.</p>',2,'NHỊP ĐIỆU & TIẾT TẤU',135),(573,'<p>Nâng cao khả năng thể hiện cảm xúc khi chơi sáo, giúp tiếng sáo có hồn và truyền cảm hơn.</p><h3><br></h3><p><br></p>',3,'BIỂU CẢM & XỬ LÝ GIAI ĐIỆU',135);
/*!40000 ALTER TABLE `course_chapters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_lessons`
--

DROP TABLE IF EXISTS `course_lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_lessons` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` text,
  `order_index` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `chapter_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKj9348iexqy0mt72i70uhgr64x` (`chapter_id`),
  CONSTRAINT `FKj9348iexqy0mt72i70uhgr64x` FOREIGN KEY (`chapter_id`) REFERENCES `course_chapters` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_lessons`
--

LOCK TABLES `course_lessons` WRITE;
/*!40000 ALTER TABLE `course_lessons` DISABLE KEYS */;
INSERT INTO `course_lessons` VALUES (1133,'',0,'Bài 1: Nhận diện cảm xúc – Tôi là ai trong thế giới cảm xúc?',339),(1134,'',1,'Bài 2: Quản lý cảm xúc – Giữ bình tĩnh trước áp lực',339),(1135,'',2,'Bài 3: Tư duy tích cực – Học cách nói chuyện với chính mình',339),(1136,'',0,'Bài 1: Giao tiếp hiệu quả – Nói sao để người khác hiểu?',340),(1137,'',1,'Bài 2: Lắng nghe chủ động – Chìa khóa để kết nối',340),(1138,'',2,'Bài 3: Tìm kiếm sự giúp đỡ – Khi nào nên chia sẻ và chia sẻ với ai?',340),(1139,'',0,'Bài 1: Thất bại là một phần của thành công',341),(1140,'',1,'Bài 2: Chiến lược vượt qua khó khăn & quay lại mạnh mẽ hơn',341),(1141,'',2,'Bài 3: Kiên trì theo đuổi mục tiêu dài hạn',341),(1142,'',0,'Bài 1: Nhận biết stress & tín hiệu báo động tâm lý',342),(1143,'',1,'Bài 2: Tránh xa bạo lực học đường – Bảo vệ bản thân & bạn bè',342),(1144,'',2,'Bài 3: An toàn trên mạng – Cẩn trọng, không sập bẫy',342),(1145,'',0,'Bài 1: Nhận diện cảm xúc – Tôi là ai trong thế giới cảm xúc?',343),(1146,'',1,'Bài 2: Quản lý cảm xúc – Giữ bình tĩnh trước áp lực',343),(1147,'',2,'Bài 3: Tư duy tích cực – Học cách nói chuyện với chính mình',343),(1148,'',0,'Bài 1: Giao tiếp hiệu quả – Nói sao để người khác hiểu?',344),(1149,'',1,'Bài 2: Lắng nghe chủ động – Chìa khóa để kết nối',344),(1150,'',2,'Bài 3: Tìm kiếm sự giúp đỡ – Khi nào nên chia sẻ và chia sẻ với ai?',344),(1151,'',0,'Bài 1: Thất bại là một phần của thành công',345),(1152,'',1,'Bài 2: Chiến lược vượt qua khó khăn & quay lại mạnh mẽ hơn',345),(1153,'',2,'Bài 3: Kiên trì theo đuổi mục tiêu dài hạn',345),(1154,'',0,'Bài 1: Nhận biết stress & tín hiệu báo động tâm lý',346),(1155,'',1,'Bài 2: Tránh xa bạo lực học đường – Bảo vệ bản thân & bạn bè',346),(1156,'',2,'Bài 3: An toàn trên mạng – Cẩn trọng, không sập bẫy',346),(1157,'',0,'Lắng nghe chủ động',347),(1158,'',1,'Thấu cảm là gì?',347),(1159,'',2,'Lời nói & ngôn ngữ cơ thể',347),(1160,'',0,'Sức mạnh của làm việc nhóm',348),(1161,'',1,'Vai trò & trách nhiệm trong nhóm',348),(1162,'',2,'Tôn trọng sự khác biệt',348),(1163,'',0,'Nhận diện xung đột',349),(1164,'',1,'Kỹ năng thương lượng',349),(1165,'',2,'Kiểm soát cảm xúc',349),(1166,'',0,'Hiểu giá trị của bản thân',350),(1167,'',1,'Ranh giới cá nhân',350),(1168,'',2,'Văn hóa xin lỗi & cảm ơn',350),(1169,'',0,'Lắng nghe chủ động',351),(1170,'',1,'Thấu cảm là gì?',351),(1171,'',2,'Lời nói & ngôn ngữ cơ thể',351),(1172,'',0,'Sức mạnh của làm việc nhóm',352),(1173,'',1,'Vai trò & trách nhiệm trong nhóm',352),(1174,'',2,'Tôn trọng sự khác biệt',352),(1175,'',0,'Nhận diện xung đột',353),(1176,'',1,'Kỹ năng thương lượng',353),(1177,'',2,'Kiểm soát cảm xúc',353),(1178,'',0,'Hiểu giá trị của bản thân',354),(1179,'',1,'Ranh giới cá nhân',354),(1180,'',2,'Văn hóa xin lỗi & cảm ơn',354),(1181,'',0,'Bài 1: Đặc điểm của văn bản truyện',355),(1182,'',1,'Bài 2: Nhân vật trong truyện – Phân tích và cảm nhận',355),(1183,'',2,'Bài 3: Cốt truyện và tình huống truyện',355),(1184,'',3,'Bài 4: Luyện tập đọc hiểu một văn bản truyện hiện đại',355),(1185,'',4,'Bài 5: Đề luyện thi: Phân tích nhân vật trong truyện',355),(1186,'',0,'Bài 1: Nhận diện thể thơ và biện pháp nghệ thuật',356),(1187,'',1,'Bài 2: Hình ảnh thơ và cảm xúc thơ',356),(1188,'',2,'Bài 3: Luyện đọc hiểu thơ hiện đại',356),(1189,'',3,'Bài 4: So sánh hai đoạn thơ cùng đề tài',356),(1190,'',4,'Bài 5: Đề luyện thi: Cảm nhận một khổ thơ',356),(1191,'',0,'Bài 1: Cấu trúc bài văn nghị luận cơ bản',357),(1192,'',1,'Bài 2: Luận điểm – Luận cứ – Lập luận',357),(1193,'',2,'Bài 3: Cách dẫn chứng và phân tích dẫn chứng',357),(1194,'',3,'Bài 4: Viết đoạn văn nghị luận (dạng mở)',357),(1195,'',4,'Bài 5: Đề luyện thi: Nghị luận về một vấn đề đời sống',357),(1196,'',0,'Bài 1: Đặc điểm văn bản thông tin',358),(1197,'',1,'Bài 2: Tìm ý chính và chi tiết quan trọng',358),(1198,'',2,'Bài 3: Đọc biểu đồ – hình ảnh minh họa',358),(1199,'',3,'Bài 4: Tóm tắt văn bản thông tin',358),(1200,'',4,'Bài 5: Bài tập tổng hợp luyện thi',358),(1201,'',0,'Bài 1: Viết đoạn văn miêu tả sáng tạo',359),(1202,'',1,'Bài 2: Viết đoạn văn biểu cảm',359),(1203,'',2,'Bài 3: Liên kết câu và đoạn văn',359),(1204,'',3,'Bài 4: Sửa lỗi diễn đạt và dùng từ',359),(1205,'',4,'Bài 5: Bài kiểm tra thử cuối khóa',359),(1206,'',0,'Tiểu sử và con đường sáng tác của Nguyễn Du',360),(1207,'',1,'Bối cảnh lịch sử và những ảnh hưởng đến văn nghiệp',360),(1208,'',2,'Các tác phẩm tiêu biểu của Nguyễn Du',360),(1209,'',3,'Giá trị nhân đạo trong sáng tác Nguyễn Du',360),(1210,'',4,'Bài tập luyện thi: Phân tích nét đặc sắc của Nguyễn Du',360),(1211,'',0,'Tóm tắt tác phẩm và hệ thống nhân vật',361),(1212,'',1,'Bi kịch cuộc đời Thúy Kiều',361),(1213,'',2,'Hình tượng Thúy Vân – đối sánh nghệ thuật',361),(1214,'',3,'Tư tưởng nhân đạo trong Truyện Kiều',361),(1215,'',4,'Bài tập luyện thi: Phân tích nhân vật Thúy Kiều',361),(1216,'',0,'Nghệ thuật tả người qua “Chị em Thúy Kiều”',362),(1217,'',1,'Nghệ thuật tả cảnh qua đoạn “Cảnh ngày xuân”',362),(1218,'',2,'Sử dụng điển tích – điển cố trong thơ',362),(1219,'',3,'Đặc sắc trong ngôn ngữ và thể thơ lục bát',362),(1220,'',4,'Bài tập luyện thi: Phân tích nghệ thuật miêu tả trong Truyện Kiều',362),(1221,'',0,'Khái quát về thơ chữ Hán Nguyễn Du',363),(1222,'',1,'Đọc hiểu bài thơ “Độc Tiểu Thanh ký”',363),(1223,'',2,'Tư tưởng nhân sinh và cảm hoài trong thơ',363),(1224,'',3,'Phân tích một đoạn thơ chữ Hán tiêu biểu',363),(1225,'',4,'Bài kiểm tra ngắn: Thơ chữ Hán Nguyễn Du',363),(1226,'',0,'Tổng hợp kiến thức trọng tâm về tác giả Nguyễn Du',364),(1227,'',1,'Ôn tập nhân vật và phân tích nghệ thuật Truyện Kiều',364),(1228,'',2,'Kỹ năng viết bài nghị luận văn học về Nguyễn Du',364),(1229,'',3,'Luyện đề theo cấu trúc thi học sinh giỏi',364),(1230,'',4,'Kiểm tra thử cuối khóa',364),(1231,'',0,'Đặc điểm truyện hiện đại và nhân vật trong truyện',365),(1232,'',1,'“Tôi đi học” – Hoài Thanh (phân tích tâm lí nhân vật)',365),(1233,'',2,'“Trong lòng mẹ” – Nguyên Hồng (giá trị nhân đạo)',365),(1234,'',3,'“Lão Hạc” – Nam Cao (bi kịch nhân sinh)',365),(1235,'',4,'Bài tập luyện thi: Phân tích nhân vật trong truyện hiện đại',365),(1236,'',0,'Hình tượng thiên nhiên trong thơ',366),(1237,'',1,'“Ông đồ” – nỗi tiếc nuối quá khứ vang bóng',366),(1238,'',2,'“Quê hương” – dòng cảm xúc dạt dào và hình ảnh thơ đẹp',366),(1239,'',3,'“Nhớ rừng” – nghệ thuật ẩn dụ và biểu tượng',366),(1240,'',4,'Luyện đề: Cảm nhận một đoạn thơ trong chương trình',366),(1241,'',0,'Luận điểm – Luận cứ – Lập luận',367),(1242,'',1,'Phân tích và liên hệ trong bài nghị luận văn học',367),(1243,'',2,'Nghị luận về một vấn đề tư tưởng, đạo lý',367),(1244,'',3,'Nghị luận về hiện tượng đời sống',367),(1245,'',4,'Kiểm tra nhanh: Viết đoạn nghị luận 200 chữ',367),(1246,'',0,'Phân tích đề và lập dàn ý nghị luận văn học',368),(1247,'',1,'Kỹ năng dẫn chứng và bình giảng',368),(1248,'',2,'Mở bài – Thân bài – Kết bài đúng chuẩn',368),(1249,'',3,'Luyện viết bài văn nghị luận về nhân vật',368),(1250,'',4,'Luyện viết bài văn nghị luận về thơ',368),(1251,'',0,'Trường từ vựng – Nghĩa của từ và biện pháp tu từ',369),(1252,'',1,'Câu ghép và liên kết câu trong đoạn văn',369),(1253,'',2,'Lỗi dùng từ, viết câu và cách sửa lỗi',369),(1254,'',3,'Đề ôn tập tổng hợp (Văn + Tiếng Việt)',369),(1255,'',4,'Kiểm tra thử cuối khóa',369),(1256,'',0,'Tôi và chúng ta – Chủ đề tư tưởng và nhân vật tiêu biểu',370),(1257,'',1,'Làng – Hình tượng ông Hai và tình yêu quê hương',370),(1258,'',2,'Lặng lẽ Sa Pa – Vẻ đẹp của con người lao động mới',370),(1259,'',3,'Bài thơ về tiểu đội xe không kính – Chất lính và cảm hứng lãng mạn',370),(1260,'',4,'Luyện đề: Phân tích nhân vật trong văn bản hiện đại',370),(1261,'',0,'Tác giả Nguyễn Du – Cuộc đời và sự nghiệp',371),(1262,'',1,'Nghệ thuật tả người “Chị em Thúy Kiều”',371),(1263,'',2,'Bi kịch và số phận Thúy Kiều',371),(1264,'',3,'Tư tưởng nhân đạo trong Truyện Kiều',371),(1265,'',4,'Luyện đề: Phân tích đoạn trích trong Truyện Kiều',371),(1266,'',0,'Cấu trúc bài NL văn học chuẩn',372),(1267,'',1,'Cách trích dẫn và bình giảng hiệu quả',372),(1268,'',2,'Phân tích nhân vật – kỹ thuật nâng điểm',372),(1269,'',3,'Nghệ thuật lập luận và liên hệ mở rộng',372),(1270,'',4,'Luyện viết: Bài văn NL văn học hoàn chỉnh',372),(1271,'',0,'Cách viết đoạn văn 200 chữ – Dễ hiểu, dễ đạt điểm',373),(1272,'',1,'Các vấn đề đạo đức, lối sống thường gặp trong đề thi',373),(1273,'',2,'Kỹ năng phân tích câu hỏi đọc hiểu',373),(1274,'',3,'Các dạng biện pháp tu từ trong bài đọc hiểu',373),(1275,'',4,'Luyện đề Đọc hiểu + Nghị luận xã hội',373),(1276,'',0,'Biện pháp tu từ & hàm ý trong giao tiếp',374),(1277,'',1,'Từ vựng – câu – phong cách ngôn ngữ',374),(1278,'',2,'Lỗi diễn đạt và cách chỉnh sửa',374),(1279,'',3,'Đề tổng hợp luyện thi vào 10 (đợt 1)',374),(1280,'',4,'Đề tổng hợp luyện thi vào 10 (đợt 2)',374),(1281,'',0,'Basic Greetings (Hello / Hi / Goodbye)',375),(1282,'',1,'Introducing Yourself (Tên, tuổi, lớp học)',375),(1283,'',2,'Asking Personal Information (What’s your name?)',375),(1284,'',3,'Numbers & Spelling (A–Z, số 0–100)',375),(1285,'',4,'Practice: Short Speaking Dialogues',375),(1286,'',0,'Classroom Objects (School things)',376),(1287,'',1,'Subjects & School Timetable',376),(1288,'',2,'Imperatives: Sit down, Stand up…',376),(1289,'',3,'Present Simple with “I/You/We/They”',376),(1290,'',4,'Listening Practice: At School',376),(1291,'',0,'Family Members (Dad, Mom, Brother…)',377),(1292,'',1,'Describing People (tính từ chỉ đặc điểm)',377),(1293,'',2,'Present Simple – 3rd Person (He/She)',377),(1294,'',3,'Talking About Daily Routines',377),(1295,'',4,'Pair-work: Talk About Your Family',377),(1296,'',0,'Rooms & Furniture Vocabulary',378),(1297,'',1,'Prepositions of Place (in / on / under…)',378),(1298,'',2,'There is / There are',378),(1299,'',3,'Adverbs of Frequency (always / usually / sometimes…)',378),(1300,'',4,'Speaking: Describe Your House',378),(1301,'',0,'Hobbies & Leisure Activities',379),(1302,'',1,'Talking About Likes & Dislikes',379),(1303,'',2,'Weather Vocabulary & Seasons',379),(1304,'',3,'What Do You Do in Free Time?',379),(1305,'',4,'Review Test – Full Skills Check',379),(1306,'',0,'What is IELTS? – Structure & Basic Scoring',380),(1307,'',1,'Greetings & Daily Communication in English',380),(1308,'',2,'Pronunciation Practice: Common Sounds',380),(1309,'',3,'Everyday Vocabulary: School – Home – Friends',380),(1310,'',4,'Mini Test: Listening & Speaking Basics',380),(1311,'',0,'Present Simple vs Present Continuous',381),(1312,'',1,'Adjectives & Comparatives',381),(1313,'',2,'Questions & Answers – Wh-Questions',381),(1314,'',3,'Vocabulary for People & Places',381),(1315,'',4,'Practice: describing simple pictures',381),(1316,'',0,'Finding Main Ideas & Keywords',382),(1317,'',1,'Matching & True/False Practice',382),(1318,'',2,'Short Paragraph Reading',382),(1319,'',3,'Reading: School Life Topic',382),(1320,'',4,'Mini Reading Test – Easy Level',382),(1321,'',0,'Numbers, Time & Date Listening',383),(1322,'',1,'Listening for Specific Information',383),(1323,'',2,'Spelling & Dictation Practice',383),(1324,'',3,'Listening in Daily Situations (at school / shopping)',383),(1325,'',4,'Mini Listening Test – Easy Level',383),(1326,'',0,'Introducing Yourself – Speaking Part 1',384),(1327,'',1,'Talking About Family and Hobbies',384),(1328,'',2,'Writing Simple Sentences (Subject + Verb + Object)',384),(1329,'',3,'Writing a Short Paragraph (My Best Friend)',384),(1330,'',4,'Review Test – Four Skills Practice',384),(1331,'',0,'Bài 1: Đặc điểm của văn bản truyện',385),(1332,'',1,'Bài 2: Nhân vật trong truyện – Phân tích và cảm nhận',385),(1333,'',2,'Bài 3: Cốt truyện và tình huống truyện',385),(1334,'',3,'Bài 4: Luyện tập đọc hiểu một văn bản truyện hiện đại',385),(1335,'',4,'Bài 5: Đề luyện thi: Phân tích nhân vật trong truyện',385),(1336,'',0,'Bài 1: Nhận diện thể thơ và biện pháp nghệ thuật',386),(1337,'',1,'Bài 2: Hình ảnh thơ và cảm xúc thơ',386),(1338,'',2,'Bài 3: Luyện đọc hiểu thơ hiện đại',386),(1339,'',3,'Bài 4: So sánh hai đoạn thơ cùng đề tài',386),(1340,'',4,'Bài 5: Đề luyện thi: Cảm nhận một khổ thơ',386),(1341,'',0,'Bài 1: Cấu trúc bài văn nghị luận cơ bản',387),(1342,'',1,'Bài 2: Luận điểm – Luận cứ – Lập luận',387),(1343,'',2,'Bài 3: Cách dẫn chứng và phân tích dẫn chứng',387),(1344,'',3,'Bài 4: Viết đoạn văn nghị luận (dạng mở)',387),(1345,'',4,'Bài 5: Đề luyện thi: Nghị luận về một vấn đề đời sống',387),(1346,'',0,'Bài 1: Đặc điểm văn bản thông tin',388),(1347,'',1,'Bài 2: Tìm ý chính và chi tiết quan trọng',388),(1348,'',2,'Bài 3: Đọc biểu đồ – hình ảnh minh họa',388),(1349,'',3,'Bài 4: Tóm tắt văn bản thông tin',388),(1350,'',4,'Bài 5: Bài tập tổng hợp luyện thi',388),(1351,'',0,'Bài 1: Viết đoạn văn miêu tả sáng tạo',389),(1352,'',1,'Bài 2: Viết đoạn văn biểu cảm',389),(1353,'',2,'Bài 3: Liên kết câu và đoạn văn',389),(1354,'',3,'Bài 4: Sửa lỗi diễn đạt và dùng từ',389),(1355,'',4,'Bài 5: Bài kiểm tra thử cuối khóa',389),(1356,'',0,'Tôi và chúng ta – Chủ đề tư tưởng và nhân vật tiêu biểu',390),(1357,'',1,'Làng – Hình tượng ông Hai và tình yêu quê hương',390),(1358,'',2,'Lặng lẽ Sa Pa – Vẻ đẹp của con người lao động mới',390),(1359,'',3,'Bài thơ về tiểu đội xe không kính – Chất lính và cảm hứng lãng mạn',390),(1360,'',4,'Luyện đề: Phân tích nhân vật trong văn bản hiện đại',390),(1361,'',0,'Tác giả Nguyễn Du – Cuộc đời và sự nghiệp',391),(1362,'',1,'Nghệ thuật tả người “Chị em Thúy Kiều”',391),(1363,'',2,'Bi kịch và số phận Thúy Kiều',391),(1364,'',3,'Tư tưởng nhân đạo trong Truyện Kiều',391),(1365,'',4,'Luyện đề: Phân tích đoạn trích trong Truyện Kiều',391),(1366,'',0,'Cấu trúc bài NL văn học chuẩn',392),(1367,'',1,'Cách trích dẫn và bình giảng hiệu quả',392),(1368,'',2,'Phân tích nhân vật – kỹ thuật nâng điểm',392),(1369,'',3,'Nghệ thuật lập luận và liên hệ mở rộng',392),(1370,'',4,'Luyện viết: Bài văn NL văn học hoàn chỉnh',392),(1371,'',0,'Cách viết đoạn văn 200 chữ – Dễ hiểu, dễ đạt điểm',393),(1372,'',1,'Các vấn đề đạo đức, lối sống thường gặp trong đề thi',393),(1373,'',2,'Kỹ năng phân tích câu hỏi đọc hiểu',393),(1374,'',3,'Các dạng biện pháp tu từ trong bài đọc hiểu',393),(1375,'',4,'Luyện đề Đọc hiểu + Nghị luận xã hội',393),(1376,'',0,'Biện pháp tu từ & hàm ý trong giao tiếp',394),(1377,'',1,'Từ vựng – câu – phong cách ngôn ngữ',394),(1378,'',2,'Lỗi diễn đạt và cách chỉnh sửa',394),(1379,'',3,'Đề tổng hợp luyện thi vào 10 (đợt 1)',394),(1380,'',4,'Đề tổng hợp luyện thi vào 10 (đợt 2)',394),(1381,'',0,'Basic Greetings (Hello / Hi / Goodbye)',395),(1382,'',1,'Introducing Yourself (Tên, tuổi, lớp học)',395),(1383,'',2,'Asking Personal Information (What’s your name?)',395),(1384,'',3,'Numbers & Spelling (A–Z, số 0–100)',395),(1385,'',4,'Practice: Short Speaking Dialogues',395),(1386,'',0,'Classroom Objects (School things)',396),(1387,'',1,'Subjects & School Timetable',396),(1388,'',2,'Imperatives: Sit down, Stand up…',396),(1389,'',3,'Present Simple with “I/You/We/They”',396),(1390,'',4,'Listening Practice: At School',396),(1391,'',0,'Family Members (Dad, Mom, Brother…)',397),(1392,'',1,'Describing People (tính từ chỉ đặc điểm)',397),(1393,'',2,'Present Simple – 3rd Person (He/She)',397),(1394,'',3,'Talking About Daily Routines',397),(1395,'',4,'Pair-work: Talk About Your Family',397),(1396,'',0,'Rooms & Furniture Vocabulary',398),(1397,'',1,'Prepositions of Place (in / on / under…)',398),(1398,'',2,'There is / There are',398),(1399,'',3,'Adverbs of Frequency (always / usually / sometimes…)',398),(1400,'',4,'Speaking: Describe Your House',398),(1401,'',0,'Hobbies & Leisure Activities',399),(1402,'',1,'Talking About Likes & Dislikes',399),(1403,'',2,'Weather Vocabulary & Seasons',399),(1404,'',3,'What Do You Do in Free Time?',399),(1405,'',4,'Review Test – Full Skills Check',399),(1406,'',0,'Hằng đẳng thức đáng nhớ & phân tích đa thức',400),(1407,'',1,'Biến đổi căn thức & bài toán vô tỉ',400),(1408,'',2,'Phương trình bậc nhất – giải và biện luận',400),(1409,'',3,'Hệ phương trình & các dạng đặc biệt',400),(1410,'',4,'Luyện đề tổng hợp phần Đại số cơ bản',400),(1411,'',0,'Hàm số bậc nhất – tính chất & nhận xét nhanh',401),(1412,'',1,'Đồ thị hàm số và bài toán điểm thuộc đồ thị',401),(1413,'',2,'Tìm giao điểm của hai đồ thị',401),(1414,'',3,'Bài toán thực tế liên quan đến hàm số',401),(1415,'',4,'Trắc nghiệm rèn tốc độ xử lý',401),(1416,'',0,'Tứ giác nội tiếp – dấu hiệu & chứng minh',402),(1417,'',1,'Tính chất tiếp tuyến & bài toán kết hợp',402),(1418,'',2,'Góc nội tiếp – góc tạo bởi tiếp tuyến & dây',402),(1419,'',3,'Quan hệ vuông góc – hình học tọa độ 2D cơ bản',402),(1420,'',4,'Luyện đề hình học tổng hợp',402),(1421,'',0,'Bất đẳng thức AM-GM cơ bản trong Toán 9',403),(1422,'',1,'Tối ưu hóa biểu thức – mẹo trình bày',403),(1423,'',2,'Bài toán chuyển động – năng suất – hình học ứng dụng',403),(1424,'',3,'Các câu nâng cao trong đề thi thật',403),(1425,'',4,'Luyện đề tốc độ – 100% bám format chấm thi',403),(1426,'',0,'Đề thi thử số 1 – Sửa lỗi sai theo cá nhân',404),(1427,'',1,'Đề thi thử số 2 – Nâng thời gian xử lý',404),(1428,'',2,'Đề thi thật năm gần nhất – phân tích chuyên sâu',404),(1429,'',3,'Đề luyện tổng hợp + bốc thăm nhận đề',404),(1430,'',4,'Kiểm tra cuối khóa – Đánh giá mức độ sẵn sàng',404),(1431,'',0,'Hằng đẳng thức đáng nhớ & phân tích đa thức',405),(1432,'',1,'Biến đổi căn thức & bài toán vô tỉ',405),(1433,'',2,'Phương trình bậc nhất – giải và biện luận',405),(1434,'',3,'Hệ phương trình & các dạng đặc biệt',405),(1435,'',4,'Luyện đề tổng hợp phần Đại số cơ bản',405),(1436,'',0,'Hàm số bậc nhất – tính chất & nhận xét nhanh',406),(1437,'',1,'Đồ thị hàm số và bài toán điểm thuộc đồ thị',406),(1438,'',2,'Tìm giao điểm của hai đồ thị',406),(1439,'',3,'Bài toán thực tế liên quan đến hàm số',406),(1440,'',4,'Trắc nghiệm rèn tốc độ xử lý',406),(1441,'',0,'Tứ giác nội tiếp – dấu hiệu & chứng minh',407),(1442,'',1,'Tính chất tiếp tuyến & bài toán kết hợp',407),(1443,'',2,'Góc nội tiếp – góc tạo bởi tiếp tuyến & dây',407),(1444,'',3,'Quan hệ vuông góc – hình học tọa độ 2D cơ bản',407),(1445,'',4,'Luyện đề hình học tổng hợp',407),(1446,'',0,'Bất đẳng thức AM-GM cơ bản trong Toán 9',408),(1447,'',1,'Tối ưu hóa biểu thức – mẹo trình bày',408),(1448,'',2,'Bài toán chuyển động – năng suất – hình học ứng dụng',408),(1449,'',3,'Các câu nâng cao trong đề thi thật',408),(1450,'',4,'Luyện đề tốc độ – 100% bám format chấm thi',408),(1451,'',0,'Đề thi thử số 1 – Sửa lỗi sai theo cá nhân',409),(1452,'',1,'Đề thi thử số 2 – Nâng thời gian xử lý',409),(1453,'',2,'Đề thi thật năm gần nhất – phân tích chuyên sâu',409),(1454,'',3,'Đề luyện tổng hợp + bốc thăm nhận đề',409),(1455,'',4,'Kiểm tra cuối khóa – Đánh giá mức độ sẵn sàng',409),(1456,'',0,'Phân tích số & tìm ước – bội',410),(1457,'',1,'Tính chia hết & dấu hiệu nâng cao',410),(1458,'',2,'Bài toán chữ số – lũy thừa',410),(1459,'',3,'Dãy số và quy luật nâng cao',410),(1460,'',4,'Luyện đề tổng hợp chương 1',410),(1461,'',0,'Quy đồng & rút gọn nâng cao',411),(1462,'',1,'Biểu thức phân số phức tạp',411),(1463,'',2,'Bài toán tỉ số & tìm hai số',411),(1464,'',3,'Các mẹo biến đổi nhanh chuyên đề phân số',411),(1465,'',4,'Đề luyện chương 2',411),(1466,'',0,'Tam giác & các trường hợp đặc biệt',412),(1467,'',1,'Tứ giác – tính chất & nhận diện',412),(1468,'',2,'Góc trong các hình đặc biệt',412),(1469,'',3,'Hình học ứng dụng vào thực tế',412),(1470,'',4,'Luyện đề hình học chương 3',412),(1471,'',0,'Quy tắc cộng – quy tắc nhân',413),(1472,'',1,'Liệt kê & loại trừ trường hợp',413),(1473,'',2,'Bài toán suy luận & chiến lược chọn',413),(1474,'',3,'Trò chơi toán học tư duy',413),(1475,'',4,'Luyện đề tổng hợp chương 4',413),(1476,'',0,'Đề thi thử số 1 – sửa lỗi cá nhân',414),(1477,'',1,'Đề thi thử số 2 – quản lý thời gian',414),(1478,'',2,'Đề thật các năm – phân tích chiến thuật',414),(1479,'',3,'Mini test tốc độ – tổng hợp toàn kiến thức',414),(1480,'',4,'Kiểm tra cuối khóa – đánh giá sẵn sàng đi thi',414),(1481,'',0,'Phân tích số & tìm ước – bội',415),(1482,'',1,'Tính chia hết & dấu hiệu nâng cao',415),(1483,'',2,'Bài toán chữ số – lũy thừa',415),(1484,'',3,'Dãy số và quy luật nâng cao',415),(1485,'',4,'Luyện đề tổng hợp chương 1',415),(1486,'',0,'Quy đồng & rút gọn nâng cao',416),(1487,'',1,'Biểu thức phân số phức tạp',416),(1488,'',2,'Bài toán tỉ số & tìm hai số',416),(1489,'',3,'Các mẹo biến đổi nhanh chuyên đề phân số',416),(1490,'',4,'Đề luyện chương 2',416),(1491,'',0,'Tam giác & các trường hợp đặc biệt',417),(1492,'',1,'Tứ giác – tính chất & nhận diện',417),(1493,'',2,'Góc trong các hình đặc biệt',417),(1494,'',3,'Hình học ứng dụng vào thực tế',417),(1495,'',4,'Luyện đề hình học chương 3',417),(1496,'',0,'Quy tắc cộng – quy tắc nhân',418),(1497,'',1,'Liệt kê & loại trừ trường hợp',418),(1498,'',2,'Bài toán suy luận & chiến lược chọn',418),(1499,'',3,'Trò chơi toán học tư duy',418),(1500,'',4,'Luyện đề tổng hợp chương 4',418),(1501,'',0,'Đề thi thử số 1 – sửa lỗi cá nhân',419),(1502,'',1,'Đề thi thử số 2 – quản lý thời gian',419),(1503,'',2,'Đề thật các năm – phân tích chiến thuật',419),(1504,'',3,'Mini test tốc độ – tổng hợp toàn kiến thức',419),(1505,'',4,'Kiểm tra cuối khóa – đánh giá sẵn sàng đi thi',419),(1506,'',0,'Basic Greetings (Hello / Hi / Goodbye)',420),(1507,'',1,'Introducing Yourself (Tên, tuổi, lớp học)',420),(1508,'',2,'Asking Personal Information (What’s your name?)',420),(1509,'',3,'Numbers & Spelling (A–Z, số 0–100)',420),(1510,'',4,'Practice: Short Speaking Dialogues',420),(1511,'',0,'Classroom Objects (School things)',421),(1512,'',1,'Subjects & School Timetable',421),(1513,'',2,'Imperatives: Sit down, Stand up…',421),(1514,'',3,'Present Simple with “I/You/We/They”',421),(1515,'',4,'Listening Practice: At School',421),(1516,'',0,'Family Members (Dad, Mom, Brother…)',422),(1517,'',1,'Describing People (tính từ chỉ đặc điểm)',422),(1518,'',2,'Present Simple – 3rd Person (He/She)',422),(1519,'',3,'Talking About Daily Routines',422),(1520,'',4,'Pair-work: Talk About Your Family',422),(1521,'',0,'Rooms & Furniture Vocabulary',423),(1522,'',1,'Prepositions of Place (in / on / under…)',423),(1523,'',2,'There is / There are',423),(1524,'',3,'Adverbs of Frequency (always / usually / sometimes…)',423),(1525,'',4,'Speaking: Describe Your House',423),(1526,'',0,'Hobbies & Leisure Activities',424),(1527,'',1,'Talking About Likes & Dislikes',424),(1528,'',2,'Weather Vocabulary & Seasons',424),(1529,'',3,'What Do You Do in Free Time?',424),(1530,'',4,'Review Test – Full Skills Check',424),(1556,'',0,'Bài 1: Đặc điểm của văn bản truyện',430),(1557,'',1,'Bài 2: Nhân vật trong truyện – Phân tích và cảm nhận',430),(1558,'',2,'Bài 3: Cốt truyện và tình huống truyện',430),(1559,'',3,'Bài 4: Luyện tập đọc hiểu một văn bản truyện hiện đại',430),(1560,'',4,'Bài 5: Đề luyện thi: Phân tích nhân vật trong truyện',430),(1561,'',0,'Bài 1: Nhận diện thể thơ và biện pháp nghệ thuật',431),(1562,'',1,'Bài 2: Hình ảnh thơ và cảm xúc thơ',431),(1563,'',2,'Bài 3: Luyện đọc hiểu thơ hiện đại',431),(1564,'',3,'Bài 4: So sánh hai đoạn thơ cùng đề tài',431),(1565,'',4,'Bài 5: Đề luyện thi: Cảm nhận một khổ thơ',431),(1566,'',0,'Bài 1: Cấu trúc bài văn nghị luận cơ bản',432),(1567,'',1,'Bài 2: Luận điểm – Luận cứ – Lập luận',432),(1568,'',2,'Bài 3: Cách dẫn chứng và phân tích dẫn chứng',432),(1569,'',3,'Bài 4: Viết đoạn văn nghị luận (dạng mở)',432),(1570,'',4,'Bài 5: Đề luyện thi: Nghị luận về một vấn đề đời sống',432),(1571,'',0,'Bài 1: Đặc điểm văn bản thông tin',433),(1572,'',1,'Bài 2: Tìm ý chính và chi tiết quan trọng',433),(1573,'',2,'Bài 3: Đọc biểu đồ – hình ảnh minh họa',433),(1574,'',3,'Bài 4: Tóm tắt văn bản thông tin',433),(1575,'',4,'Bài 5: Bài tập tổng hợp luyện thi',433),(1576,'',0,'Bài 1: Viết đoạn văn miêu tả sáng tạo',434),(1577,'',1,'Bài 2: Viết đoạn văn biểu cảm',434),(1578,'',2,'Bài 3: Liên kết câu và đoạn văn',434),(1579,'',3,'Bài 4: Sửa lỗi diễn đạt và dùng từ',434),(1580,'',4,'Bài 5: Bài kiểm tra thử cuối khóa',434),(1581,'',0,'What is IELTS? – Structure & Basic Scoring',435),(1582,'',1,'Greetings & Daily Communication in English',435),(1583,'',2,'Pronunciation Practice: Common Sounds',435),(1584,'',3,'Everyday Vocabulary: School – Home – Friends',435),(1585,'',4,'Mini Test: Listening & Speaking Basics',435),(1586,'',0,'Present Simple vs Present Continuous',436),(1587,'',1,'Adjectives & Comparatives',436),(1588,'',2,'Questions & Answers – Wh-Questions',436),(1589,'',3,'Vocabulary for People & Places',436),(1590,'',4,'Practice: describing simple pictures',436),(1591,'',0,'Finding Main Ideas & Keywords',437),(1592,'',1,'Matching & True/False Practice',437),(1593,'',2,'Short Paragraph Reading',437),(1594,'',3,'Reading: School Life Topic',437),(1595,'',4,'Mini Reading Test – Easy Level',437),(1596,'',0,'Numbers, Time & Date Listening',438),(1597,'',1,'Listening for Specific Information',438),(1598,'',2,'Spelling & Dictation Practice',438),(1599,'',3,'Listening in Daily Situations (at school / shopping)',438),(1600,'',4,'Mini Listening Test – Easy Level',438),(1601,'',0,'Introducing Yourself – Speaking Part 1',439),(1602,'',1,'Talking About Family and Hobbies',439),(1603,'',2,'Writing Simple Sentences (Subject + Verb + Object)',439),(1604,'',3,'Writing a Short Paragraph (My Best Friend)',439),(1605,'',4,'Review Test – Four Skills Practice',439),(1606,'',0,'Tiểu sử và con đường sáng tác của Nguyễn Du',440),(1607,'',1,'Bối cảnh lịch sử và những ảnh hưởng đến văn nghiệp',440),(1608,'',2,'Các tác phẩm tiêu biểu của Nguyễn Du',440),(1609,'',3,'Giá trị nhân đạo trong sáng tác Nguyễn Du',440),(1610,'',4,'Bài tập luyện thi: Phân tích nét đặc sắc của Nguyễn Du',440),(1611,'',0,'Tóm tắt tác phẩm và hệ thống nhân vật',441),(1612,'',1,'Bi kịch cuộc đời Thúy Kiều',441),(1613,'',2,'Hình tượng Thúy Vân – đối sánh nghệ thuật',441),(1614,'',3,'Tư tưởng nhân đạo trong Truyện Kiều',441),(1615,'',4,'Bài tập luyện thi: Phân tích nhân vật Thúy Kiều',441),(1616,'',0,'Nghệ thuật tả người qua “Chị em Thúy Kiều”',442),(1617,'',1,'Nghệ thuật tả cảnh qua đoạn “Cảnh ngày xuân”',442),(1618,'',2,'Sử dụng điển tích – điển cố trong thơ',442),(1619,'',3,'Đặc sắc trong ngôn ngữ và thể thơ lục bát',442),(1620,'',4,'Bài tập luyện thi: Phân tích nghệ thuật miêu tả trong Truyện Kiều',442),(1621,'',0,'Khái quát về thơ chữ Hán Nguyễn Du',443),(1622,'',1,'Đọc hiểu bài thơ “Độc Tiểu Thanh ký”',443),(1623,'',2,'Tư tưởng nhân sinh và cảm hoài trong thơ',443),(1624,'',3,'Phân tích một đoạn thơ chữ Hán tiêu biểu',443),(1625,'',4,'Bài kiểm tra ngắn: Thơ chữ Hán Nguyễn Du',443),(1626,'',0,'Tổng hợp kiến thức trọng tâm về tác giả Nguyễn Du',444),(1627,'',1,'Ôn tập nhân vật và phân tích nghệ thuật Truyện Kiều',444),(1628,'',2,'Kỹ năng viết bài nghị luận văn học về Nguyễn Du',444),(1629,'',3,'Luyện đề theo cấu trúc thi học sinh giỏi',444),(1630,'',4,'Kiểm tra thử cuối khóa',444),(1631,'',0,'Phân tích số & tìm ước – bội',445),(1632,'',1,'Tính chia hết & dấu hiệu nâng cao',445),(1633,'',2,'Bài toán chữ số – lũy thừa',445),(1634,'',3,'Dãy số và quy luật nâng cao',445),(1635,'',4,'Luyện đề tổng hợp chương 1',445),(1636,'',0,'Quy đồng & rút gọn nâng cao',446),(1637,'',1,'Biểu thức phân số phức tạp',446),(1638,'',2,'Bài toán tỉ số & tìm hai số',446),(1639,'',3,'Các mẹo biến đổi nhanh chuyên đề phân số',446),(1640,'',4,'Đề luyện chương 2',446),(1641,'',0,'Tam giác & các trường hợp đặc biệt',447),(1642,'',1,'Tứ giác – tính chất & nhận diện',447),(1643,'',2,'Góc trong các hình đặc biệt',447),(1644,'',3,'Hình học ứng dụng vào thực tế',447),(1645,'',4,'Luyện đề hình học chương 3',447),(1646,'',0,'Quy tắc cộng – quy tắc nhân',448),(1647,'',1,'Liệt kê & loại trừ trường hợp',448),(1648,'',2,'Bài toán suy luận & chiến lược chọn',448),(1649,'',3,'Trò chơi toán học tư duy',448),(1650,'',4,'Luyện đề tổng hợp chương 4',448),(1651,'',0,'Đề thi thử số 1 – sửa lỗi cá nhân',449),(1652,'',1,'Đề thi thử số 2 – quản lý thời gian',449),(1653,'',2,'Đề thật các năm – phân tích chiến thuật',449),(1654,'',3,'Mini test tốc độ – tổng hợp toàn kiến thức',449),(1655,'',4,'Kiểm tra cuối khóa – đánh giá sẵn sàng đi thi',449),(1656,'',0,'Phân tích số & tìm ước – bội',450),(1657,'',1,'Tính chia hết & dấu hiệu nâng cao',450),(1658,'',2,'Bài toán chữ số – lũy thừa',450),(1659,'',3,'Dãy số và quy luật nâng cao',450),(1660,'',4,'Luyện đề tổng hợp chương 1',450),(1661,'',0,'Quy đồng & rút gọn nâng cao',451),(1662,'',1,'Biểu thức phân số phức tạp',451),(1663,'',2,'Bài toán tỉ số & tìm hai số',451),(1664,'',3,'Các mẹo biến đổi nhanh chuyên đề phân số',451),(1665,'',4,'Đề luyện chương 2',451),(1666,'',0,'Tam giác & các trường hợp đặc biệt',452),(1667,'',1,'Tứ giác – tính chất & nhận diện',452),(1668,'',2,'Góc trong các hình đặc biệt',452),(1669,'',3,'Hình học ứng dụng vào thực tế',452),(1670,'',4,'Luyện đề hình học chương 3',452),(1671,'',0,'Quy tắc cộng – quy tắc nhân',453),(1672,'',1,'Liệt kê & loại trừ trường hợp',453),(1673,'',2,'Bài toán suy luận & chiến lược chọn',453),(1674,'',3,'Trò chơi toán học tư duy',453),(1675,'',4,'Luyện đề tổng hợp chương 4',453),(1676,'',0,'Đề thi thử số 1 – sửa lỗi cá nhân',454),(1677,'',1,'Đề thi thử số 2 – quản lý thời gian',454),(1678,'',2,'Đề thật các năm – phân tích chiến thuật',454),(1679,'',3,'Mini test tốc độ – tổng hợp toàn kiến thức',454),(1680,'',4,'Kiểm tra cuối khóa – đánh giá sẵn sàng đi thi',454),(1681,'',0,'Bài 1: Đặc điểm của văn bản truyện',455),(1682,'',1,'Bài 2: Nhân vật trong truyện – Phân tích và cảm nhận',455),(1683,'',2,'Bài 3: Cốt truyện và tình huống truyện',455),(1684,'',3,'Bài 4: Luyện tập đọc hiểu một văn bản truyện hiện đại',455),(1685,'',4,'Bài 5: Đề luyện thi: Phân tích nhân vật trong truyện',455),(1686,'',0,'Bài 1: Nhận diện thể thơ và biện pháp nghệ thuật',456),(1687,'',1,'Bài 2: Hình ảnh thơ và cảm xúc thơ',456),(1688,'',2,'Bài 3: Luyện đọc hiểu thơ hiện đại',456),(1689,'',3,'Bài 4: So sánh hai đoạn thơ cùng đề tài',456),(1690,'',4,'Bài 5: Đề luyện thi: Cảm nhận một khổ thơ',456),(1691,'',0,'Bài 1: Cấu trúc bài văn nghị luận cơ bản',457),(1692,'',1,'Bài 2: Luận điểm – Luận cứ – Lập luận',457),(1693,'',2,'Bài 3: Cách dẫn chứng và phân tích dẫn chứng',457),(1694,'',3,'Bài 4: Viết đoạn văn nghị luận (dạng mở)',457),(1695,'',4,'Bài 5: Đề luyện thi: Nghị luận về một vấn đề đời sống',457),(1696,'',0,'Bài 1: Đặc điểm văn bản thông tin',458),(1697,'',1,'Bài 2: Tìm ý chính và chi tiết quan trọng',458),(1698,'',2,'Bài 3: Đọc biểu đồ – hình ảnh minh họa',458),(1699,'',3,'Bài 4: Tóm tắt văn bản thông tin',458),(1700,'',4,'Bài 5: Bài tập tổng hợp luyện thi',458),(1701,'',0,'Bài 1: Viết đoạn văn miêu tả sáng tạo',459),(1702,'',1,'Bài 2: Viết đoạn văn biểu cảm',459),(1703,'',2,'Bài 3: Liên kết câu và đoạn văn',459),(1704,'',3,'Bài 4: Sửa lỗi diễn đạt và dùng từ',459),(1705,'',4,'Bài 5: Bài kiểm tra thử cuối khóa',459),(1930,'',0,'Basic Greetings (Hello / Hi / Goodbye)',508),(1931,'',1,'Introducing Yourself (Tên, tuổi, lớp học)',508),(1932,'',2,'Asking Personal Information (What’s your name?)',508),(1933,'',3,'Numbers & Spelling (A–Z, số 0–100)',508),(1934,'',4,'Practice: Short Speaking Dialogues',508),(1935,'',0,'Classroom Objects (School things)',509),(1936,'',1,'Subjects & School Timetable',509),(1937,'',2,'Imperatives: Sit down, Stand up…',509),(1938,'',3,'Present Simple with “I/You/We/They”',509),(1939,'',4,'Listening Practice: At School',509),(1940,'',0,'Family Members (Dad, Mom, Brother…)',510),(1941,'',1,'Describing People (tính từ chỉ đặc điểm)',510),(1942,'',2,'Present Simple – 3rd Person (He/She)',510),(1943,'',3,'Talking About Daily Routines',510),(1944,'',4,'Pair-work: Talk About Your Family',510),(1945,'',0,'Rooms & Furniture Vocabulary',511),(1946,'',1,'Prepositions of Place (in / on / under…)',511),(1947,'',2,'There is / There are',511),(1948,'',3,'Adverbs of Frequency (always / usually / sometimes…)',511),(1949,'',4,'Speaking: Describe Your House',511),(1950,'',0,'Hobbies & Leisure Activities',512),(1951,'',1,'Talking About Likes & Dislikes',512),(1952,'',2,'Weather Vocabulary & Seasons',512),(1953,'',3,'What Do You Do in Free Time?',512),(1954,'',4,'Review Test – Full Skills Check',512),(2079,'',0,'Bài mới12312332',555),(2106,'',0,'test2',562),(2107,'',0,'test2',563),(2108,'',1,'test2',563),(2109,'',0,'test2',564),(2110,'',0,'test2',565),(2111,'',1,'test2',565),(2112,'',0,'Giới thiệu về sáo trúc',566),(2113,'',1,'Tư thế cầm sáo và đặt môi',566),(2114,'',2,'Kỹ thuật thổi hơi cơ bản',566),(2115,'',3,'Làm quen với các nốt nhạc cơ bản',566),(2116,'',4,'Thực hành bài sáo đơn giản',566),(2117,'',0,'Ôn tập kỹ thuật thổi hơi',567),(2118,'',1,'Kỹ thuật bấm nốt liền mạch',567),(2119,'',2,'Luyện hơi dài – giữ âm ổn định',567),(2120,'',3,'Chuyển nốt chậm và đúng cao độ',567),(2121,'',4,'Thực hành bài sáo luyện kỹ thuật',567),(2122,'',0,'Làm quen với nhịp và phách',568),(2123,'',1,'Luyện giữ nhịp khi thổi sáo',568),(2124,'',2,'Kết hợp bấm nốt và nhịp điệu',568),(2125,'',3,'Chơi bài sáo theo nhịp đều',568),(2126,'',4,'Thực hành bài sáo có tiết tấu rõ ràng',568),(2127,'',0,'Điều chỉnh hơi thở theo giai điệu',569),(2128,'',1,'Kỹ thuật luyến – nhấn cơ bản',569),(2129,'',2,'Xử lý đoạn cao – đoạn trầm',569),(2130,'',3,'Biểu cảm trong bài sáo',569),(2131,'',4,'Thực hành bài sáo biểu cảm',569),(2132,'',0,'Giới thiệu về sáo trúc',570),(2133,'',1,'Tư thế cầm sáo và đặt môi',570),(2134,'',2,'Kỹ thuật thổi hơi cơ bản',570),(2135,'',3,'Làm quen với các nốt nhạc cơ bản',570),(2136,'',4,'Thực hành bài sáo đơn giản',570),(2137,'',0,'Ôn tập kỹ thuật thổi hơi',571),(2138,'',1,'Kỹ thuật bấm nốt liền mạch',571),(2139,'',2,'Luyện hơi dài – giữ âm ổn định',571),(2140,'',3,'Chuyển nốt chậm và đúng cao độ',571),(2141,'',4,'Thực hành bài sáo luyện kỹ thuật',571),(2142,'',0,'Làm quen với nhịp và phách',572),(2143,'',1,'Luyện giữ nhịp khi thổi sáo',572),(2144,'',2,'Kết hợp bấm nốt và nhịp điệu',572),(2145,'',3,'Chơi bài sáo theo nhịp đều',572),(2146,'',4,'Thực hành bài sáo có tiết tấu rõ ràng',572),(2147,'',0,'Điều chỉnh hơi thở theo giai điệu',573),(2148,'',1,'Kỹ thuật luyến – nhấn cơ bản',573),(2149,'',2,'Xử lý đoạn cao – đoạn trầm',573),(2150,'',3,'Biểu cảm trong bài sáo',573),(2151,'',4,'Thực hành bài sáo biểu cảm',573);
/*!40000 ALTER TABLE `course_lessons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `description` text,
  `status` enum('APPROVED','ARCHIVED','DRAFT','PENDING','REJECTED') NOT NULL,
  `title` varchar(255) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `created_by_user_id` bigint NOT NULL,
  `teacher_id` bigint DEFAULT NULL,
  `subject_id` bigint NOT NULL,
  `hidden` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKabpqukrjpy93jgv6v376v1mif` (`created_by_user_id`),
  KEY `FK468oyt88pgk2a0cxrvxygadqg` (`teacher_id`),
  KEY `FK5tckdihu5akp5nkxiacx1gfhi` (`subject_id`),
  CONSTRAINT `FK468oyt88pgk2a0cxrvxygadqg` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`),
  CONSTRAINT `FK5tckdihu5akp5nkxiacx1gfhi` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`),
  CONSTRAINT `FKabpqukrjpy93jgv6v376v1mif` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=138 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (80,'2025-12-10 17:32:18.799383','<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong><em>Khóa học được thiết kế nhằm giúp học sinh phát triển khả năng ứng phó tâm lý, quản lý cảm xúc và tư duy tích cực trước những khó khăn trong học tập và cuộc sống.</em></strong></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong><em> Thông qua các hoạt động trải nghiệm, trò chơi tương tác và mô phỏng tình huống thực tế, học sinh sẽ hình thành sự tự tin, khả năng kiên trì, và kỹ năng giải quyết vấn đề một cách hiệu quả.</em></strong></li></ol><p><br></p><p><strong><u>? </u><em><u>Mục tiêu khóa học:</u></em></strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Rèn luyện bản lĩnh và tinh thần vượt khó</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Giao tiếp hiệu quả và xây dựng mối quan hệ tích cực</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Quản lý stress – giữ bình tĩnh trong mọi tình huống</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Phát triển tư duy lạc quan và kỹ năng thích nghi</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Tự bảo vệ bản thân trước áp lực học đường</em></li></ol><p><br></p>','APPROVED','Kỹ Năng Sống - Rèn luyện tâm lý trước khó khăn','2025-12-10 17:32:18.799383',2,NULL,13,NULL),(81,'2025-12-10 17:33:33.097423','<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong><em>Khóa học được thiết kế nhằm giúp học sinh phát triển khả năng ứng phó tâm lý, quản lý cảm xúc và tư duy tích cực trước những khó khăn trong học tập và cuộc sống.</em></strong></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong><em> Thông qua các hoạt động trải nghiệm, trò chơi tương tác và mô phỏng tình huống thực tế, học sinh sẽ hình thành sự tự tin, khả năng kiên trì, và kỹ năng giải quyết vấn đề một cách hiệu quả.</em></strong></li></ol><p><br></p><p><strong><u>? </u><em><u>Mục tiêu khóa học:</u></em></strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Rèn luyện bản lĩnh và tinh thần vượt khó</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Giao tiếp hiệu quả và xây dựng mối quan hệ tích cực</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Quản lý stress – giữ bình tĩnh trong mọi tình huống</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Phát triển tư duy lạc quan và kỹ năng thích nghi</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Tự bảo vệ bản thân trước áp lực học đường</em></li></ol><p><br></p>\n[[SOURCE:80]]','APPROVED','Kỹ Năng Sống - Rèn luyện tâm lý trước khó khăn - Kỹ Năng Sống - GVTuan - S3','2025-12-10 17:33:33.097423',22,12,13,NULL),(82,'2025-12-10 21:49:25.947727','<p><strong>Kỹ năng sống – Tôn tại trong hòa hợp</strong> là khóa học giúp học sinh phát triển khả năng giao tiếp tích cực, thấu hiểu và hòa hợp với bạn bè, gia đình và môi trường xung quanh — từ đó xây dựng nhân cách biết yêu thương, tôn trọng và trách nhiệm với cộng đồng.</p><p>? <strong>Mục tiêu khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Rèn luyện khả năng lắng nghe – thấu cảm</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Ứng xử văn minh trong mọi tình huống</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết giải quyết xung đột nhẹ nhàng – có nguyên tắc</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tôn trọng sự khác biệt và phát triển tư duy đa chiều</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tăng khả năng hợp tác trong học tập và hoạt động nhóm</li></ol><p>? <strong>Phương pháp đào tạo</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Trò chơi mô phỏng tình huống đời thực</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hoạt động teamwork sáng tạo</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Phản hồi – đánh giá hành vi qua từng buổi</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Thảo luận mở, khuyến khích học sinh chia sẻ</li></ol><p>? <strong>Đối tượng tham gia</strong></p><p> Học sinh từ 10 – 15 tuổi, đặc biệt phù hợp với trẻ còn rụt rè, hay tranh cãi hoặc dễ căng thẳng khi làm việc nhóm.</p><p>? <strong>Kết quả mong đợi sau khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Giao tiếp tự tin – tử tế – rõ ràng</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Bình tĩnh khi xảy ra bất đồng và biết tìm hướng giải quyết</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Khả năng hợp tác cao hơn trong học tập và cuộc sống</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hiểu được giá trị của sự tôn trọng và yêu thương</li></ol><p>? <strong>“Sống hòa hợp hôm nay – Vững vàng mai sau”</strong></p><p> Khóa học sẽ giúp học sinh từng bước hoàn thiện nhân cách và xây dựng môi trường sống tốt đẹp hơn cho bản thân và cộng đồng.</p>','APPROVED','Kỹ năng sống - Tồn tại trong hỏa họa','2025-12-10 21:49:25.947727',2,NULL,13,NULL),(83,'2025-12-10 21:50:43.155104','<p><strong>Kỹ năng sống – Tôn tại trong hòa hợp</strong> là khóa học giúp học sinh phát triển khả năng giao tiếp tích cực, thấu hiểu và hòa hợp với bạn bè, gia đình và môi trường xung quanh — từ đó xây dựng nhân cách biết yêu thương, tôn trọng và trách nhiệm với cộng đồng.</p><p>? <strong>Mục tiêu khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Rèn luyện khả năng lắng nghe – thấu cảm</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Ứng xử văn minh trong mọi tình huống</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Biết giải quyết xung đột nhẹ nhàng – có nguyên tắc</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tôn trọng sự khác biệt và phát triển tư duy đa chiều</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Tăng khả năng hợp tác trong học tập và hoạt động nhóm</li></ol><p>? <strong>Phương pháp đào tạo</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Trò chơi mô phỏng tình huống đời thực</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hoạt động teamwork sáng tạo</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Phản hồi – đánh giá hành vi qua từng buổi</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Thảo luận mở, khuyến khích học sinh chia sẻ</li></ol><p>? <strong>Đối tượng tham gia</strong></p><p> Học sinh từ 10 – 15 tuổi, đặc biệt phù hợp với trẻ còn rụt rè, hay tranh cãi hoặc dễ căng thẳng khi làm việc nhóm.</p><p>? <strong>Kết quả mong đợi sau khóa học</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Giao tiếp tự tin – tử tế – rõ ràng</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Bình tĩnh khi xảy ra bất đồng và biết tìm hướng giải quyết</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Khả năng hợp tác cao hơn trong học tập và cuộc sống</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Hiểu được giá trị của sự tôn trọng và yêu thương</li></ol><p>? <strong>“Sống hòa hợp hôm nay – Vững vàng mai sau”</strong></p><p> Khóa học sẽ giúp học sinh từng bước hoàn thiện nhân cách và xây dựng môi trường sống tốt đẹp hơn cho bản thân và cộng đồng.</p>\n[[SOURCE:82]]','APPROVED','Kỹ năng sống - Tồn tại trong hỏa họa - Kỹ Năng Sống - GVTuan - C1','2025-12-10 21:50:43.155104',22,12,13,NULL),(84,'2025-12-10 22:28:30.638698','<p><em>Khóa học giúp học sinh lớp 6 ôn luyện và nâng cao kỹ năng Ngữ Văn theo định hướng học sinh giỏi. Nội dung bám sát chương trình mới: phát triển kỹ năng đọc hiểu, cảm thụ văn bản, tư duy phân tích, sáng tạo trong viết văn. Học sinh sẽ luyện tập qua hệ thống bài tập đa dạng, đề thi tham khảo và các chuyên đề trọng tâm thường gặp trong các kỳ thi học sinh giỏi cấp trường.</em></p>','APPROVED','Ngữ Văn 6 - Ôn luyện học sinh giỏi cấp trường','2025-12-10 22:28:30.638698',2,NULL,5,NULL),(85,'2025-12-10 22:31:49.885322','<p><em>Khóa học tập trung hệ thống hóa kiến thức về cuộc đời và sự nghiệp của đại thi hào Nguyễn Du; phân tích các tác phẩm tiêu biểu trong chương trình Ngữ Văn 7 như “Truyện Kiều”, thơ chữ Hán và những giá trị nhân văn sâu sắc trong sáng tác của ông. Học sinh sẽ được rèn kỹ năng đọc hiểu, cảm thụ, phân tích nhân vật và nghệ thuật miêu tả đặc sắc của Nguyễn Du – phục vụ hiệu quả cho các bài kiểm tra và kỳ thi học sinh giỏi cấp trường.</em></p>','APPROVED','Ngữ Văn 7 - Ôn tập văn học của Nguyễn Du','2025-12-10 22:31:49.885322',2,NULL,6,NULL),(86,'2025-12-10 22:35:23.950695','<p><em>Khóa học hệ thống toàn bộ kiến thức Ngữ Văn lớp 8 theo chương trình mới: bao gồm Văn bản truyện, Thơ ca, Văn bản nghị luận, Tập làm văn và Tiếng Việt. Học sinh được củng cố kỹ năng đọc hiểu, phân tích tác phẩm và viết bài nghị luận – chuẩn bị tốt cho các bài kiểm tra định kỳ và thi học kỳ. Nội dung được chia theo từng chủ điểm rõ ràng, có bài luyện tập, đề ôn và kiểm tra đánh giá cuối khóa.</em></p>','APPROVED','Ngữ Văn 8 - Ôn tập kiến thức toàn bộ sách giáo khoa','2025-12-10 22:35:23.950695',2,NULL,7,NULL),(87,'2025-12-10 22:38:40.293230','<p>Khóa học tổng ôn toàn bộ kiến thức Ngữ Văn 9 theo định hướng luyện thi vào lớp 10: ôn tập văn bản trọng tâm, nghệ thuật và giá trị nội dung; rèn kỹ năng làm văn nghị luận xã hội – nghị luận văn học; luyện tập tiếng Việt và các dạng đề thường gặp. Hệ thống bài học giúp học sinh tăng tốc, củng cố kỹ năng đọc hiểu và viết bài đạt điểm cao trong kỳ thi tuyển sinh vào lớp 10.</p>','APPROVED','Ngữ Văn 9 - Tổng ôn, luyện thi vào cấp 3','2025-12-10 22:38:40.293230',2,NULL,8,NULL),(88,'2025-12-10 22:41:42.797667','<p>Khóa học giúp học sinh lớp 6 làm quen với tiếng Anh ở mức độ cơ bản: phát âm, từ vựng chủ đề gần gũi, mẫu câu giao tiếp thường dùng trong cuộc sống hằng ngày và môi trường học tập. Bài học được thiết kế ngắn gọn, sinh động, giúp học sinh tự tin nghe – nói – đọc – viết tiếng Anh ở trình độ cơ bản, phù hợp với các kỳ kiểm tra định kỳ và nền tảng vững chắc cho trình độ cao hơn.</p>','APPROVED','Tiếng Anh 6 - Tập làm quen, giao tiếp cơ bản','2025-12-10 22:41:42.797667',2,NULL,9,NULL),(89,'2025-12-10 22:45:01.458972','<p><em>Khóa học được thiết kế cho học sinh lớp 7 mới bắt đầu làm quen với IELTS. Nội dung tập trung vào nền tảng từ vựng, phát âm, ngữ pháp cơ bản và làm quen cấu trúc bài thi IELTS ở mức độ dễ. Học sinh sẽ thực hành kỹ năng Nghe – Nói – Đọc – Viết qua dạng bài đơn giản, tình huống giao tiếp quen thuộc cùng bài tập luyện thi theo từng mức độ giúp tự tin chinh phục IELTS trong tương lai.</em></p>','APPROVED','Tiếng Anh 7 - Luyện thi IELTS cơ bản cho học sinh mới bắt đầu','2025-12-10 22:45:01.458972',2,NULL,10,NULL),(90,'2025-12-10 22:48:34.314736','<p><em>Khóa học giúp học sinh lớp 6 ôn luyện và nâng cao kỹ năng Ngữ Văn theo định hướng học sinh giỏi. Nội dung bám sát chương trình mới: phát triển kỹ năng đọc hiểu, cảm thụ văn bản, tư duy phân tích, sáng tạo trong viết văn. Học sinh sẽ luyện tập qua hệ thống bài tập đa dạng, đề thi tham khảo và các chuyên đề trọng tâm thường gặp trong các kỳ thi học sinh giỏi cấp trường.</em></p>\n[[SOURCE:84]]','APPROVED','Ngữ Văn 6 - Ôn luyện học sinh giỏi cấp trường - Ngữ Văn 6 - GVGiang - E5','2025-12-10 22:48:34.314736',29,13,5,NULL),(91,'2025-12-10 22:50:55.001937','<p>Khóa học tổng ôn toàn bộ kiến thức Ngữ Văn 9 theo định hướng luyện thi vào lớp 10: ôn tập văn bản trọng tâm, nghệ thuật và giá trị nội dung; rèn kỹ năng làm văn nghị luận xã hội – nghị luận văn học; luyện tập tiếng Việt và các dạng đề thường gặp. Hệ thống bài học giúp học sinh tăng tốc, củng cố kỹ năng đọc hiểu và viết bài đạt điểm cao trong kỳ thi tuyển sinh vào lớp 10.</p>\n[[SOURCE:87]]','APPROVED','Ngữ Văn 9 - Tổng ôn, luyện thi vào cấp 3 - Ngữ Văn 9 - GVGiang - H9','2025-12-10 22:50:55.001937',29,13,8,NULL),(92,'2025-12-10 22:53:04.702924','<p>Khóa học giúp học sinh lớp 6 làm quen với tiếng Anh ở mức độ cơ bản: phát âm, từ vựng chủ đề gần gũi, mẫu câu giao tiếp thường dùng trong cuộc sống hằng ngày và môi trường học tập. Bài học được thiết kế ngắn gọn, sinh động, giúp học sinh tự tin nghe – nói – đọc – viết tiếng Anh ở trình độ cơ bản, phù hợp với các kỳ kiểm tra định kỳ và nền tảng vững chắc cho trình độ cao hơn.</p>\n[[SOURCE:88]]','APPROVED','Tiếng Anh 6 - Tập làm quen, giao tiếp cơ bản - Tiếng Anh 6 - GVVi - H1','2025-12-10 22:53:04.702924',30,14,9,NULL),(93,'2025-12-10 22:58:44.631988','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Tổng ôn toàn bộ kiến thức trọng tâm Toán 9</p><p> • Rèn kỹ năng giải nhanh và phân tích đề thi các năm</p><p> • Chuẩn bị vững chắc cho kỳ thi chuyển cấp vào lớp 10</p><p>? <strong>Nội dung học</strong></p><p> • Đại số + Hình học trọng tâm + Dạng bài thi thực tiễn</p><p> • Luyện đề định kỳ → phân tích lỗi sai → tối ưu điểm số</p><p> • Chia nhóm theo năng lực để kèm sát từng học sinh</p><p>? <strong>Kết quả đạt được</strong></p><p> ✔ Tự tin xử lý mọi dạng bài trong đề thi tuyển sinh lớp 10</p><p> ✔ Tăng tốc tư duy, nâng điểm rõ rệt sau từng giai đoạn</p><p> ✔ Thành thạo kỹ thuật Casio, mẹo giải nhanh &amp; logic trình bày</p><p>✨ <em>Giúp học sinh bứt phá từ khá → giỏi → xuất sắc trong kỳ thi quan trọng nhất cấp THCS!</em></p>','APPROVED','Toán 9 - Ôn luyện tốt nghiệp và phân tích đề thì các năm','2025-12-10 22:58:44.631988',2,NULL,4,NULL),(94,'2025-12-10 23:01:10.625468','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Tổng ôn toàn bộ kiến thức trọng tâm Toán 9</p><p> • Rèn kỹ năng giải nhanh và phân tích đề thi các năm</p><p> • Chuẩn bị vững chắc cho kỳ thi chuyển cấp vào lớp 10</p><p>? <strong>Nội dung học</strong></p><p> • Đại số + Hình học trọng tâm + Dạng bài thi thực tiễn</p><p> • Luyện đề định kỳ → phân tích lỗi sai → tối ưu điểm số</p><p> • Chia nhóm theo năng lực để kèm sát từng học sinh</p><p>? <strong>Kết quả đạt được</strong></p><p> ✔ Tự tin xử lý mọi dạng bài trong đề thi tuyển sinh lớp 10</p><p> ✔ Tăng tốc tư duy, nâng điểm rõ rệt sau từng giai đoạn</p><p> ✔ Thành thạo kỹ thuật Casio, mẹo giải nhanh &amp; logic trình bày</p><p>✨ <em>Giúp học sinh bứt phá từ khá → giỏi → xuất sắc trong kỳ thi quan trọng nhất cấp THCS!</em></p>\n[[SOURCE:93]]','APPROVED','Toán 9 - Ôn luyện tốt nghiệp và phân tích đề thì các năm - Toán 9 - GVHien - L2','2025-12-10 23:01:10.625468',31,15,4,NULL),(95,'2025-12-10 23:06:23.701908','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Bồi dưỡng tư duy toán học vượt trội cho học sinh lớp 6</p><p> • Làm quen cấu trúc &amp; dạng bài thi Toán Tuổi Thơ cấp Quận/Huyện</p><p> • Rèn kỹ năng lập luận logic – tư duy hình học – khả năng sáng tạo</p><p>? <strong>Nội dung giảng dạy</strong></p><p> • Đại số tư duy – Bài toán số học hay &amp; khó</p><p> • Hình học cơ bản mở rộng (tứ giác, tam giác đặc biệt)</p><p> • Các bài toán tổ hợp – suy luận, đếm nhanh</p><p> • Hệ thống bài tập nâng cao bám sát đề thi thực tế</p><p>? <strong>Kết quả mang lại</strong></p><p> ✔ Khả năng phân tích bài toán nâng cao tốt hơn rõ rệt</p><p> ✔ Gia tăng tốc độ xử lý và tính chính xác đến từng bước</p><p> ✔ Tự tin tham gia các kỳ thi Toán Tiểu học &amp; THCS uy tín</p><p>?‍? <strong>Phương pháp học</strong></p><p> • Hướng dẫn chiến lược từng dạng bài</p><p> • Thảo luận nhóm – Kích thích sáng tạo ?</p><p> • Chấm chữa chi tiết – Cá nhân hóa năng lực học sinh</p><p>✨ <em>Đồng hành cùng học sinh trên hành trình chinh phục Toán Tuổi Thơ 2025!</em> ✨</p>','APPROVED','Toán 6 - Bồi dưỡng cho học sinh tham gia Toán Tuổi Thơ 2025','2025-12-22 13:12:11.093675',2,NULL,1,_binary '\0'),(96,'2025-12-10 23:10:04.473767','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Bồi dưỡng tư duy toán học vượt trội cho học sinh lớp 6</p><p> • Làm quen cấu trúc &amp; dạng bài thi Toán Tuổi Thơ cấp Quận/Huyện</p><p> • Rèn kỹ năng lập luận logic – tư duy hình học – khả năng sáng tạo</p><p>? <strong>Nội dung giảng dạy</strong></p><p> • Đại số tư duy – Bài toán số học hay &amp; khó</p><p> • Hình học cơ bản mở rộng (tứ giác, tam giác đặc biệt)</p><p> • Các bài toán tổ hợp – suy luận, đếm nhanh</p><p> • Hệ thống bài tập nâng cao bám sát đề thi thực tế</p><p>? <strong>Kết quả mang lại</strong></p><p> ✔ Khả năng phân tích bài toán nâng cao tốt hơn rõ rệt</p><p> ✔ Gia tăng tốc độ xử lý và tính chính xác đến từng bước</p><p> ✔ Tự tin tham gia các kỳ thi Toán Tiểu học &amp; THCS uy tín</p><p>?‍? <strong>Phương pháp học</strong></p><p> • Hướng dẫn chiến lược từng dạng bài</p><p> • Thảo luận nhóm – Kích thích sáng tạo ?</p><p> • Chấm chữa chi tiết – Cá nhân hóa năng lực học sinh</p><p>✨ <em>Đồng hành cùng học sinh trên hành trình chinh phục Toán Tuổi Thơ 2025!</em> ✨</p>\n[[SOURCE:95]]','APPROVED','Toán 6 - Bồi dưỡng cho học sinh tham gia Toán Tuổi Thơ 2025 - Toán 6 - GVHien - N9','2025-12-10 23:10:04.473767',31,15,1,NULL),(97,'2025-12-11 22:39:20.321190','<p>Khóa học giúp học sinh lớp 6 làm quen với tiếng Anh ở mức độ cơ bản: phát âm, từ vựng chủ đề gần gũi, mẫu câu giao tiếp thường dùng trong cuộc sống hằng ngày và môi trường học tập. Bài học được thiết kế ngắn gọn, sinh động, giúp học sinh tự tin nghe – nói – đọc – viết tiếng Anh ở trình độ cơ bản, phù hợp với các kỳ kiểm tra định kỳ và nền tảng vững chắc cho trình độ cao hơn.</p>\n[[SOURCE:88]]','APPROVED','Tiếng Anh 6 - Tập làm quen, giao tiếp cơ bản - Tiếng Anh 6 - GVVi - Y6','2025-12-11 22:39:20.321190',30,14,9,NULL),(99,'2025-12-12 10:36:47.754451','<p><em>Khóa học giúp học sinh lớp 6 ôn luyện và nâng cao kỹ năng Ngữ Văn theo định hướng học sinh giỏi. Nội dung bám sát chương trình mới: phát triển kỹ năng đọc hiểu, cảm thụ văn bản, tư duy phân tích, sáng tạo trong viết văn. Học sinh sẽ luyện tập qua hệ thống bài tập đa dạng, đề thi tham khảo và các chuyên đề trọng tâm thường gặp trong các kỳ thi học sinh giỏi cấp trường.</em></p>\n[[SOURCE:84]]','APPROVED','Ngữ Văn 6 - Ôn luyện học sinh giỏi cấp trường - Ngữ Văn 6 - GVGiang - T8','2025-12-12 10:36:47.754451',29,13,5,NULL),(100,'2025-12-12 10:40:13.562507','<p><em>Khóa học được thiết kế cho học sinh lớp 7 mới bắt đầu làm quen với IELTS. Nội dung tập trung vào nền tảng từ vựng, phát âm, ngữ pháp cơ bản và làm quen cấu trúc bài thi IELTS ở mức độ dễ. Học sinh sẽ thực hành kỹ năng Nghe – Nói – Đọc – Viết qua dạng bài đơn giản, tình huống giao tiếp quen thuộc cùng bài tập luyện thi theo từng mức độ giúp tự tin chinh phục IELTS trong tương lai.</em></p>\n[[SOURCE:89]]','APPROVED','Tiếng Anh 7 - Luyện thi IELTS cơ bản cho học sinh mới bắt đầu - Tiếng Anh 7 - GVVi - P9','2025-12-12 10:40:13.562507',30,14,10,NULL),(101,'2025-12-15 09:14:20.473219','<p><em>Khóa học tập trung hệ thống hóa kiến thức về cuộc đời và sự nghiệp của đại thi hào Nguyễn Du; phân tích các tác phẩm tiêu biểu trong chương trình Ngữ Văn 7 như “Truyện Kiều”, thơ chữ Hán và những giá trị nhân văn sâu sắc trong sáng tác của ông. Học sinh sẽ được rèn kỹ năng đọc hiểu, cảm thụ, phân tích nhân vật và nghệ thuật miêu tả đặc sắc của Nguyễn Du – phục vụ hiệu quả cho các bài kiểm tra và kỳ thi học sinh giỏi cấp trường.</em></p>\n[[SOURCE:85]]','APPROVED','Ngữ Văn 7 - Ôn tập văn học của Nguyễn Du - Ngữ Văn 7 - GVGiang - R0','2025-12-15 09:14:20.473219',29,13,6,NULL),(102,'2025-12-15 09:24:26.145962','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Bồi dưỡng tư duy toán học vượt trội cho học sinh lớp 6</p><p> • Làm quen cấu trúc &amp; dạng bài thi Toán Tuổi Thơ cấp Quận/Huyện</p><p> • Rèn kỹ năng lập luận logic – tư duy hình học – khả năng sáng tạo</p><p>? <strong>Nội dung giảng dạy</strong></p><p> • Đại số tư duy – Bài toán số học hay &amp; khó</p><p> • Hình học cơ bản mở rộng (tứ giác, tam giác đặc biệt)</p><p> • Các bài toán tổ hợp – suy luận, đếm nhanh</p><p> • Hệ thống bài tập nâng cao bám sát đề thi thực tế</p><p>? <strong>Kết quả mang lại</strong></p><p> ✔ Khả năng phân tích bài toán nâng cao tốt hơn rõ rệt</p><p> ✔ Gia tăng tốc độ xử lý và tính chính xác đến từng bước</p><p> ✔ Tự tin tham gia các kỳ thi Toán Tiểu học &amp; THCS uy tín</p><p>?‍? <strong>Phương pháp học</strong></p><p> • Hướng dẫn chiến lược từng dạng bài</p><p> • Thảo luận nhóm – Kích thích sáng tạo ?</p><p> • Chấm chữa chi tiết – Cá nhân hóa năng lực học sinh</p><p>✨ <em>Đồng hành cùng học sinh trên hành trình chinh phục Toán Tuổi Thơ 2025!</em> ✨</p>\n[[SOURCE:95]]','APPROVED','Toán 6 - Bồi dưỡng cho học sinh tham gia Toán Tuổi Thơ 2025 - Toán 6 - GVHien - K3','2025-12-15 09:24:26.145962',31,15,1,NULL),(103,'2025-12-15 09:27:21.826639','<p>? <strong>Mục tiêu khóa học</strong></p><p> • Bồi dưỡng tư duy toán học vượt trội cho học sinh lớp 6</p><p> • Làm quen cấu trúc &amp; dạng bài thi Toán Tuổi Thơ cấp Quận/Huyện</p><p> • Rèn kỹ năng lập luận logic – tư duy hình học – khả năng sáng tạo</p><p>? <strong>Nội dung giảng dạy</strong></p><p> • Đại số tư duy – Bài toán số học hay &amp; khó</p><p> • Hình học cơ bản mở rộng (tứ giác, tam giác đặc biệt)</p><p> • Các bài toán tổ hợp – suy luận, đếm nhanh</p><p> • Hệ thống bài tập nâng cao bám sát đề thi thực tế</p><p>? <strong>Kết quả mang lại</strong></p><p> ✔ Khả năng phân tích bài toán nâng cao tốt hơn rõ rệt</p><p> ✔ Gia tăng tốc độ xử lý và tính chính xác đến từng bước</p><p> ✔ Tự tin tham gia các kỳ thi Toán Tiểu học &amp; THCS uy tín</p><p>?‍? <strong>Phương pháp học</strong></p><p> • Hướng dẫn chiến lược từng dạng bài</p><p> • Thảo luận nhóm – Kích thích sáng tạo ?</p><p> • Chấm chữa chi tiết – Cá nhân hóa năng lực học sinh</p><p>✨ <em>Đồng hành cùng học sinh trên hành trình chinh phục Toán Tuổi Thơ 2025!</em> ✨</p>\n[[SOURCE:95]]','APPROVED','Toán 6 - Bồi dưỡng cho học sinh tham gia Toán Tuổi Thơ 2025 - Toán 6 - GVHien - W0','2025-12-15 09:27:21.826639',31,15,1,NULL),(104,'2025-12-17 14:25:26.765654','<p><em>Khóa học giúp học sinh lớp 6 ôn luyện và nâng cao kỹ năng Ngữ Văn theo định hướng học sinh giỏi. Nội dung bám sát chương trình mới: phát triển kỹ năng đọc hiểu, cảm thụ văn bản, tư duy phân tích, sáng tạo trong viết văn. Học sinh sẽ luyện tập qua hệ thống bài tập đa dạng, đề thi tham khảo và các chuyên đề trọng tâm thường gặp trong các kỳ thi học sinh giỏi cấp trường.</em></p>\n[[SOURCE:84]]','APPROVED','Ngữ Văn 6 - Ôn luyện học sinh giỏi cấp trường - Ngữ Văn 6 - GVGiang - Y6','2025-12-17 14:25:26.765654',29,13,5,NULL),(115,'2025-12-19 12:17:42.474618','<p>Khóa học giúp học sinh lớp 6 làm quen với tiếng Anh ở mức độ cơ bản: phát âm, từ vựng chủ đề gần gũi, mẫu câu giao tiếp thường dùng trong cuộc sống hằng ngày và môi trường học tập. Bài học được thiết kế ngắn gọn, sinh động, giúp học sinh tự tin nghe – nói – đọc – viết tiếng Anh ở trình độ cơ bản, phù hợp với các kỳ kiểm tra định kỳ và nền tảng vững chắc cho trình độ cao hơn.</p>\n[[SOURCE:88]]','APPROVED','Tiếng Anh 6 - Tập làm quen, giao tiếp cơ bản - Tiếng Anh 6 - GVVi - L2','2025-12-19 12:17:42.474618',30,14,9,NULL),(127,'2025-12-20 11:46:08.186091','<p>1123123</p>','APPROVED','Test','2025-12-20 11:46:08.186091',2,NULL,14,NULL),(129,'2025-12-20 11:53:41.175929','<p>1123123</p>\n[[SOURCE:127]]','APPROVED','Test - Test - GVKiet - I0','2025-12-20 11:53:41.175929',53,16,14,NULL),(132,'2025-12-20 16:48:19.069357','<p>test2</p>','APPROVED','test2','2025-12-20 16:48:19.069357',2,NULL,15,NULL),(133,'2025-12-20 16:49:33.075866','<p>test2</p>\n[[SOURCE:132]]','APPROVED','test2 - Test2 - GVKiet - F9','2025-12-20 16:49:33.075866',53,16,15,NULL),(134,'2025-12-22 11:34:54.863991','<h2><strong>Khóa học Âm Nhạc – Sáo Trúc</strong> giúp học viên làm quen và từng bước thành thạo bộ môn sáo trúc truyền thống Việt Nam.</h2><p> Thông qua chương trình học bài bản từ cơ bản đến nâng cao, học viên sẽ nắm vững kỹ thuật cầm sáo, thổi sáo, đọc nốt nhạc và thể hiện các giai điệu quen thuộc một cách tự tin.</p><p>? <strong>Mục tiêu khóa học</strong></p><p> • Hiểu cấu tạo và cách sử dụng sáo trúc đúng kỹ thuật</p><p> • Thổi đúng cao độ, trường độ, nhịp điệu</p><p> • Đọc – thực hành nốt nhạc cơ bản</p><p> • Chơi được các bài sáo đơn giản, quen thuộc</p><p>✨ <em>Khóa học phù hợp cho người mới bắt đầu, học sinh yêu thích âm nhạc dân tộc.</em></p>','APPROVED','Sáo Trúc','2025-12-22 13:14:29.956161',2,NULL,16,_binary '\0'),(135,'2025-12-22 11:36:44.670970','<h2><strong>Khóa học Âm Nhạc – Sáo Trúc</strong> giúp học viên làm quen và từng bước thành thạo bộ môn sáo trúc truyền thống Việt Nam.</h2><p> Thông qua chương trình học bài bản từ cơ bản đến nâng cao, học viên sẽ nắm vững kỹ thuật cầm sáo, thổi sáo, đọc nốt nhạc và thể hiện các giai điệu quen thuộc một cách tự tin.</p><p>? <strong>Mục tiêu khóa học</strong></p><p> • Hiểu cấu tạo và cách sử dụng sáo trúc đúng kỹ thuật</p><p> • Thổi đúng cao độ, trường độ, nhịp điệu</p><p> • Đọc – thực hành nốt nhạc cơ bản</p><p> • Chơi được các bài sáo đơn giản, quen thuộc</p><p>✨ <em>Khóa học phù hợp cho người mới bắt đầu, học sinh yêu thích âm nhạc dân tộc.</em></p>\n[[SOURCE:134]]','APPROVED','Sáo Trúc - Âm Nhạc Năng Khiếu - GVTuan - I5','2025-12-22 11:36:44.670970',22,12,16,_binary '\0');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_verifications`
--

DROP TABLE IF EXISTS `email_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_verifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `attempts` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(100) NOT NULL,
  `expiry_date` datetime(6) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `used` bit(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_verifications`
--

LOCK TABLES `email_verifications` WRITE;
/*!40000 ALTER TABLE `email_verifications` DISABLE KEYS */;
INSERT INTO `email_verifications` VALUES (2,0,'2025-12-22 23:44:59.742558','astridmehuric144@gmail.com','2025-12-22 23:49:59.742558','855100',_binary '\0');
/*!40000 ALTER TABLE `email_verifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment_requests`
--

DROP TABLE IF EXISTS `enrollment_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment_requests` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `note` varchar(500) DEFAULT NULL,
  `processed_at` datetime(6) DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `requested_at` datetime(6) NOT NULL,
  `status` enum('APPROVED','PENDING','REJECTED') NOT NULL,
  `class_id` bigint NOT NULL,
  `processed_by` bigint DEFAULT NULL,
  `student_id` bigint NOT NULL,
  `admin_note` text,
  `created_at` datetime(6) DEFAULT NULL,
  `student_note` text,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKa14ua4h73w7hego5f1v8mgbe4` (`student_id`,`class_id`),
  KEY `FKomdqffyyqrfsckry1t70rxoo9` (`class_id`),
  KEY `FKdxblpa6tq0t3ioep274hayu0i` (`processed_by`),
  CONSTRAINT `FKdxblpa6tq0t3ioep274hayu0i` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKljarwh7fvmfdwll7iqsc99g94` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  CONSTRAINT `FKomdqffyyqrfsckry1t70rxoo9` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment_requests`
--

LOCK TABLES `enrollment_requests` WRITE;
/*!40000 ALTER TABLE `enrollment_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `enrollment_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lesson_materials`
--

DROP TABLE IF EXISTS `lesson_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lesson_materials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(500) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_size` bigint DEFAULT NULL,
  `file_type` varchar(100) DEFAULT NULL,
  `file_url` varchar(1000) NOT NULL,
  `uploaded_at` datetime(6) NOT NULL,
  `lesson_id` bigint NOT NULL,
  `uploaded_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_lesson_material_lesson` (`lesson_id`),
  KEY `FKa3kmb7ku2ui2k0lnfr1e1y689` (`uploaded_by`),
  CONSTRAINT `FKa3kmb7ku2ui2k0lnfr1e1y689` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKmdbeuu5vjwny92do4vh317tqq` FOREIGN KEY (`lesson_id`) REFERENCES `course_lessons` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lesson_materials`
--

LOCK TABLES `lesson_materials` WRITE;
/*!40000 ALTER TABLE `lesson_materials` DISABLE KEYS */;
/*!40000 ALTER TABLE `lesson_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `author` varchar(100) DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `excerpt` text,
  `image_url` longtext,
  `published_at` datetime(6) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `tags` varchar(500) DEFAULT NULL,
  `title` varchar(500) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `views` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (6,'Admin','<p>? <strong>THÔNG BÁO LỊCH NGHỈ TẾT NGUYÊN ĐÁN 2026</strong> ?</p><p>Kính gửi Quý phụ huynh và học sinh thân mến!</p><p>Nhằm giúp các em học sinh và gia đình có thời gian nghỉ ngơi, sum họp, Trung tâm Chuyên Education xin thông báo lịch nghỉ Tết Nguyên Đán năm 2026 như sau:</p><p>? <strong>Thời gian nghỉ lễ</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Bắt đầu: <strong>Thứ Tư, ngày 04/02/2026</strong> <em>(26 tháng Chạp)</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Kết thúc: <strong>Thứ Ba, ngày 17/02/2026</strong> <em>(Mùng 8 Tết)</em></li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong>Đi học trở lại</strong>: Thứ Tư, <strong>18/02/2026</strong></li></ol><p>✨ Trong thời gian nghỉ, tất cả các lớp học tại trung tâm sẽ tạm dừng hoạt động (bao gồm lớp Online &amp; Offline).</p><p>? <strong>Lưu ý quan trọng</strong></p><ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Phụ huynh vui lòng theo dõi thông báo và giúp các em quay trở lại học đúng lịch.</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Nếu có thay đổi do chỉ đạo mới từ Sở Giáo dục, trung tâm sẽ cập nhật ngay trên hệ thống.</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Mọi hỗ trợ khẩn cấp vui lòng liên hệ:</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span> ☎ Hotline: 0862540041</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span> ✉ Email: tuan.makingjob@gmail.com</li></ol><p>? <strong>Chúc Quý phụ huynh và học sinh</strong></p><p>? Một năm mới <strong>An Khang – Thịnh Vượng – Vạn Sự Như Ý</strong></p><p>? Luôn giữ sức khỏe, tràn đầy năng lượng để trở lại học tập thật xuất sắc! ?</p><p><strong>Trân trọng,</strong></p><p><strong> Trung Tâm Chuyên Education</strong></p>','2025-12-10 23:55:57.393446','<p>Trung tâm thông báo lịch nghỉ Tết Nguyên Đán 2026 dành cho toàn bộ học sinh. Kính chúc quý phụ huynh và các em học sinh năm mới bình an – thịnh vượng – học tập rực rỡ thành công!</p>','https://res.cloudinary.com/ddoliazhn/image/upload/v1765468744/360edu_system/news-images/file_gmdncj.jpg','2025-12-19 14:03:37.862234','PUBLISHED','','? Thông báo Lịch Nghỉ Tết Nguyên Đán 2026 cho Học sinh & Phụ huynh','2025-12-22 12:28:27.291435',37);
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `is_read` bit(1) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `message` text,
  `read_at` datetime(6) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9y21adhxn0ayjhfocscqox7bh` (`user_id`),
  CONSTRAINT `FK9y21adhxn0ayjhfocscqox7bh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (67,'2025-12-10 21:51:26.521098',_binary '','/home/my-classes','Bạn đã thanh toán 1.000.000đ cho lớp Kỹ Năng Sống - GVTuan - C1','2025-12-10 21:52:12.774968','Thanh toán thành công','PAYMENT_SUCCESS',28),(68,'2025-12-10 21:51:26.528598',_binary '','/home/my-classes/53','Bạn đã được thêm vào lớp: Kỹ Năng Sống - GVTuan - C1','2025-12-10 21:52:12.774968','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(69,'2025-12-11 22:39:56.218531',_binary '\0','/home/my-classes','Bạn đã thanh toán 500.000đ cho lớp Tiếng Anh 6 - GVVi - Y6',NULL,'Thanh toán thành công','PAYMENT_SUCCESS',50),(70,'2025-12-11 22:39:56.232487',_binary '\0','/home/my-classes/59','Bạn đã được thêm vào lớp: Tiếng Anh 6 - GVVi - Y6',NULL,'Đăng ký lớp thành công','ENROLLED_NEW_CLASS',50),(71,'2025-12-11 22:40:18.807497',_binary '','/home/my-classes','Bạn đã thanh toán 500.000đ cho lớp Tiếng Anh 6 - GVVi - Y6','2025-12-19 16:24:13.152170','Thanh toán thành công','PAYMENT_SUCCESS',49),(72,'2025-12-11 22:40:18.811597',_binary '','/home/my-classes/59','Bạn đã được thêm vào lớp: Tiếng Anh 6 - GVVi - Y6','2025-12-19 16:24:13.152170','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',49),(73,'2025-12-11 22:41:36.935135',_binary '','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 11/12/2025.\n Ghi chú từ giáo viên: Hùng anh học tốt','2025-12-19 16:24:13.152170','Điểm danh: Có mặt','CLASS_REMINDER',49),(74,'2025-12-11 22:41:36.941014',_binary '','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 11/12/2025.\n Ghi chú từ giáo viên: Hùng em học hơi đuối','2025-12-19 16:21:23.483252','Điểm danh: Có mặt','CLASS_REMINDER',50),(75,'2025-12-12 10:40:39.138049',_binary '','/home/my-classes','Bạn đã thanh toán 1.200.000đ cho lớp Tiếng Anh 7 - GVVi - P9','2025-12-20 17:21:49.267985','Thanh toán thành công','PAYMENT_SUCCESS',28),(76,'2025-12-12 10:40:39.146761',_binary '','/home/my-classes/62','Bạn đã được thêm vào lớp: Tiếng Anh 7 - GVVi - P9','2025-12-20 17:21:49.267985','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(77,'2025-12-15 09:21:16.689207',_binary '\0','/home/my-classes','Bạn đã thanh toán 1.000.000đ cho lớp Ngữ Văn 7 - GVGiang - R0',NULL,'Thanh toán thành công','PAYMENT_SUCCESS',52),(78,'2025-12-15 09:21:16.698680',_binary '\0','/home/my-classes/63','Bạn đã được thêm vào lớp: Ngữ Văn 7 - GVGiang - R0',NULL,'Đăng ký lớp thành công','ENROLLED_NEW_CLASS',52),(79,'2025-12-15 09:27:37.531508',_binary '\0','/home/my-classes','Bạn đã thanh toán 1.000.000đ cho lớp Toán 6 - GVHien - W0',NULL,'Thanh toán thành công','PAYMENT_SUCCESS',52),(80,'2025-12-15 09:27:37.536186',_binary '\0','/home/my-classes/65','Bạn đã được thêm vào lớp: Toán 6 - GVHien - W0',NULL,'Đăng ký lớp thành công','ENROLLED_NEW_CLASS',52),(81,'2025-12-15 09:30:54.948084',_binary '','/home/my-classes','Bạn đã thanh toán 1.000.000đ cho lớp Toán 6 - GVHien - W0','2025-12-19 16:11:36.112034','Thanh toán thành công','PAYMENT_SUCCESS',35),(82,'2025-12-15 09:30:54.953277',_binary '','/home/my-classes/65','Bạn đã được thêm vào lớp: Toán 6 - GVHien - W0','2025-12-19 16:11:36.346358','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',35),(83,'2025-12-15 09:33:12.956599',_binary '','/home/student/schedule','Bạn được điểm danh ĐI MUỘN tại lớp Toán 6 - GVHien - W0, Tiết 2 (18:00:00 - 20:00:00) ngày 15/12/2025.\n Ghi chú từ giáo viên: đi muộn','2025-12-19 16:11:36.795439','Điểm danh: Đi muộn','CLASS_REMINDER',35),(84,'2025-12-15 09:33:12.960404',_binary '\0','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Toán 6 - GVHien - W0, Tiết 2 (18:00:00 - 20:00:00) ngày 15/12/2025.\n Ghi chú từ giáo viên: tốt',NULL,'Điểm danh: Có mặt','CLASS_REMINDER',52),(85,'2025-12-15 09:35:48.909567',_binary '','/home/student/schedule','Giáo viên Lê Thị Hiền đã đăng tài liệu cho lớp Toán 6 - GVHien - W0, Tiết 2 (18:00:00 - 20:00:00) ngày 15/12/2025.\n tuan.jpg','2025-12-19 16:11:33.640594','Tài liệu mới','NEW_LESSON_AVAILABLE',35),(86,'2025-12-15 09:35:48.914795',_binary '\0','/home/student/schedule','Giáo viên Lê Thị Hiền đã đăng tài liệu cho lớp Toán 6 - GVHien - W0, Tiết 2 (18:00:00 - 20:00:00) ngày 15/12/2025.\n tuan.jpg',NULL,'Tài liệu mới','NEW_LESSON_AVAILABLE',52),(87,'2025-12-15 16:39:36.419728',_binary '','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Kỹ Năng Sống - GVTuan - C1, Tiết 3 (20:00:00 - 22:00:00) ngày 14/12/2025.','2025-12-20 17:21:49.267985','Điểm danh: Có mặt','CLASS_REMINDER',28),(88,'2025-12-15 16:39:45.061957',_binary '','/home/student/schedule','Giáo viên Nguyễn Nam Anh Tuấn đã đăng tài liệu cho lớp Kỹ Năng Sống - GVTuan - C1, Tiết 3 (20:00:00 - 22:00:00) ngày 14/12/2025.\n TuanIC.jpg','2025-12-20 17:21:49.267985','Tài liệu mới','NEW_LESSON_AVAILABLE',28),(89,'2025-12-18 22:51:31.551607',_binary '','/home/my-classes','Bạn đã thanh toán 10.000.000đ cho lớp Toán 6 - GVHien - N9','2025-12-19 16:11:35.441287','Thanh toán thành công','PAYMENT_SUCCESS',35),(90,'2025-12-18 22:51:31.586016',_binary '','/home/my-classes/58','Bạn đã được thêm vào lớp: Toán 6 - GVHien - N9','2025-12-19 16:11:35.100554','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',35),(91,'2025-12-18 23:13:42.908778',_binary '','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Kỹ Năng Sống - GVTuan - C1, Tiết 3 (20:00:00 - 22:00:00) ngày 17/12/2025.','2025-12-20 17:21:49.267985','Điểm danh: Có mặt','CLASS_REMINDER',28),(92,'2025-12-18 23:46:22.104921',_binary '','/home/my-classes','Bạn đã thanh toán 1.000.000đ cho lớp Toán 6 - GVHien - W0','2025-12-19 16:24:13.152170','Thanh toán thành công','PAYMENT_SUCCESS',49),(93,'2025-12-18 23:46:22.114580',_binary '','/home/my-classes/65','Bạn đã được thêm vào lớp: Toán 6 - GVHien - W0','2025-12-19 16:24:13.152170','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',49),(94,'2025-12-19 12:21:51.614493',_binary '','/home/my-classes','Bạn đã thanh toán 2.000.000đ cho lớp Tiếng Anh 6 - GVVi - L2','2025-12-19 16:11:34.408965','Thanh toán thành công','PAYMENT_SUCCESS',35),(95,'2025-12-19 12:21:51.625514',_binary '','/home/my-classes/77','Bạn đã được thêm vào lớp: Tiếng Anh 6 - GVVi - L2','2025-12-19 16:11:34.675639','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',35),(96,'2025-12-19 14:57:27.733086',_binary '','/home/student/schedule','Bạn được điểm danh CÓ MẶT tại lớp Kỹ Năng Sống - GVTuan - C1, Tiết 3 (20:00:00 - 22:00:00) ngày 19/12/2025.','2025-12-20 17:21:49.267985','Điểm danh: Có mặt','CLASS_REMINDER',28),(97,'2025-12-20 10:49:17.328902',_binary '\0','/home/my-classes/59','Bạn được điểm danh VẮNG MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Vắng mặt','CLASS_REMINDER',49),(98,'2025-12-20 10:49:17.336827',_binary '\0','/home/my-classes/59','Bạn được điểm danh VẮNG MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Vắng mặt','CLASS_REMINDER',50),(99,'2025-12-20 10:49:32.465047',_binary '\0','/home/my-classes/59','Bạn được điểm danh ĐI MUỘN tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Đi muộn','CLASS_REMINDER',49),(100,'2025-12-20 10:49:32.480775',_binary '\0','/home/my-classes/59','Bạn được điểm danh ĐI MUỘN tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Đi muộn','CLASS_REMINDER',50),(101,'2025-12-20 10:50:08.535699',_binary '\0','/home/my-classes/59','Bạn được điểm danh CÓ MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Có mặt','CLASS_REMINDER',49),(102,'2025-12-20 10:50:08.541267',_binary '\0','/home/my-classes/59','Bạn được điểm danh CÓ MẶT tại lớp Tiếng Anh 6 - GVVi - Y6, Tiết 2 (18:00:00 - 20:00:00) ngày 20/12/2025.',NULL,'Điểm danh: Có mặt','CLASS_REMINDER',50),(103,'2025-12-20 11:08:36.069221',_binary '','/home/my-classes','Bạn đã thanh toán 222.220đ cho lớp Test - GVKiet - D2','2025-12-20 17:21:49.267985','Thanh toán thành công','PAYMENT_SUCCESS',28),(104,'2025-12-20 11:08:36.077148',_binary '','/home/my-classes/85','Bạn đã được thêm vào lớp: Test - GVKiet - D2','2025-12-20 17:21:49.267985','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(105,'2025-12-20 11:11:50.465221',_binary '','/home/my-classes/85','Bạn được điểm danh CÓ MẶT tại lớp Test - GVKiet - D2, Tiết 1 (16:00:00 - 18:00:00) ngày 20/12/2025.','2025-12-20 17:21:49.267985','Điểm danh: Có mặt','CLASS_REMINDER',28),(106,'2025-12-20 11:28:42.321601',_binary '','/home/my-classes','Bạn đã thanh toán 222.220đ cho lớp Test - GVKiet - A3','2025-12-20 17:21:49.267985','Thanh toán thành công','PAYMENT_SUCCESS',28),(107,'2025-12-20 11:28:42.329824',_binary '','/home/my-classes/86','Bạn đã được thêm vào lớp: Test - GVKiet - A3','2025-12-20 17:21:49.267985','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(108,'2025-12-20 16:50:03.313892',_binary '','/home/my-classes','Bạn đã thanh toán 33.333đ cho lớp Test2 - GVKiet - F9','2025-12-20 17:21:49.267985','Thanh toán thành công','PAYMENT_SUCCESS',28),(109,'2025-12-20 16:50:03.324690',_binary '','/home/my-classes/91','Bạn đã được thêm vào lớp: Test2 - GVKiet - F9','2025-12-20 17:21:49.267985','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(110,'2025-12-20 16:50:41.680255',_binary '','/home/my-classes/91','Bạn được điểm danh CÓ MẶT tại lớp Test2 - GVKiet - F9, Tiết 3 (20:00:00 - 22:00:00) ngày 20/12/2025.','2025-12-20 17:21:49.267985','Điểm danh: Có mặt','CLASS_REMINDER',28),(111,'2025-12-20 16:54:36.400611',_binary '','/home/my-classes/91','Bạn được điểm danh VẮNG MẶT tại lớp Test2 - GVKiet - F9, Tiết 3 (20:00:00 - 22:00:00) ngày 20/12/2025.\n Ghi chú từ giáo viên: thangwf hung toot','2025-12-20 17:21:49.267985','Điểm danh: Vắng mặt','CLASS_REMINDER',28),(112,'2025-12-20 16:54:39.867650',_binary '','/home/my-classes/91','Bạn được điểm danh ĐI MUỘN tại lớp Test2 - GVKiet - F9, Tiết 3 (20:00:00 - 22:00:00) ngày 20/12/2025.\n Ghi chú từ giáo viên: thangwf hung toot','2025-12-20 17:21:49.267985','Điểm danh: Đi muộn','CLASS_REMINDER',28),(113,'2025-12-20 16:55:25.734902',_binary '','/home/my-classes/91','Bạn được điểm danh VẮNG MẶT tại lớp Test2 - GVKiet - F9, Tiết 3 (20:00:00 - 22:00:00) ngày 20/12/2025.\n Ghi chú từ giáo viên: thangwf hung toot','2025-12-20 17:21:49.267985','Điểm danh: Vắng mặt','CLASS_REMINDER',28),(114,'2025-12-20 17:20:25.396937',_binary '','/home/my-classes','Bạn đã thanh toán 4.002.460đ cho lớp Test - GVKiet - I0','2025-12-20 17:21:49.267985','Thanh toán thành công','PAYMENT_SUCCESS',28),(115,'2025-12-20 17:20:25.436993',_binary '','/home/my-classes/88','Bạn đã được thêm vào lớp: Test - GVKiet - I0','2025-12-20 17:21:49.267985','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(116,'2025-12-20 17:20:25.444504',_binary '','/home/admin/classes/88/students','Học sinh \"Vũ Thị Thảo\" vừa đăng ký vào lớp \"Test - GVKiet - I0\". Vui lòng kiểm tra và xác nhận.','2025-12-20 17:22:34.027013','? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',2),(117,'2025-12-20 17:20:25.446654',_binary '\0','/home/admin/classes/88/students','Học sinh \"Vũ Thị Thảo\" vừa đăng ký vào lớp \"Test - GVKiet - I0\". Vui lòng kiểm tra và xác nhận.',NULL,'? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',47),(118,'2025-12-20 17:36:14.633983',_binary '\0','/home/my-classes','Bạn đã thanh toán 2.000.000đ cho lớp Tiếng Anh 6 - GVVi - L2',NULL,'Thanh toán thành công','PAYMENT_SUCCESS',49),(119,'2025-12-20 17:36:14.672311',_binary '\0','/home/my-classes/77','Bạn đã được thêm vào lớp: Tiếng Anh 6 - GVVi - L2',NULL,'Đăng ký lớp thành công','ENROLLED_NEW_CLASS',49),(120,'2025-12-20 17:36:14.680680',_binary '','/home/admin/classes/77/students','Học sinh \"Nguyễn Ngọc Hùng\" vừa đăng ký vào lớp \"Tiếng Anh 6 - GVVi - L2\". Vui lòng kiểm tra và xác nhận.','2025-12-20 17:50:03.391059','? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',2),(121,'2025-12-20 17:36:14.681687',_binary '\0','/home/admin/classes/77/students','Học sinh \"Nguyễn Ngọc Hùng\" vừa đăng ký vào lớp \"Tiếng Anh 6 - GVVi - L2\". Vui lòng kiểm tra và xác nhận.',NULL,'? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',47),(122,'2025-12-20 17:36:16.825000',_binary '\0','/home/my-classes','Bạn đã thanh toán 8.888.880đ cho lớp Ngữ Văn 6 - GVGiang - Y6',NULL,'Thanh toán thành công','PAYMENT_SUCCESS',28),(123,'2025-12-20 17:36:16.833366',_binary '','/home/my-classes/66','Bạn đã được thêm vào lớp: Ngữ Văn 6 - GVGiang - Y6','2025-12-22 13:34:56.465569','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(124,'2025-12-20 17:36:16.836417',_binary '','/home/admin/classes/66/students','Học sinh \"Vũ Thị Thảo\" vừa đăng ký vào lớp \"Ngữ Văn 6 - GVGiang - Y6\". Vui lòng kiểm tra và xác nhận.','2025-12-20 17:50:03.391059','? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',2),(125,'2025-12-20 17:36:16.838694',_binary '\0','/home/admin/classes/66/students','Học sinh \"Vũ Thị Thảo\" vừa đăng ký vào lớp \"Ngữ Văn 6 - GVGiang - Y6\". Vui lòng kiểm tra và xác nhận.',NULL,'? Học sinh mới đăng ký lớp','STUDENT_ENROLLMENT_ALERT',47),(126,'2025-12-20 18:46:19.133350',_binary '','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(127,'2025-12-20 18:46:19.134754',_binary '\0','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(128,'2025-12-20 18:57:34.915625',_binary '','/admin/payments?highlight=44','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 9 - GVHien - L2 với học phí 20.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(129,'2025-12-20 18:57:34.941839',_binary '\0','/admin/payments?highlight=44','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 9 - GVHien - L2 với học phí 20.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(130,'2025-12-20 18:57:46.968893',_binary '','/admin/payments?highlight=46','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Ngữ Văn 7 - GVGiang - R0 với học phí 1.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(131,'2025-12-20 18:57:46.969903',_binary '\0','/admin/payments?highlight=46','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Ngữ Văn 7 - GVGiang - R0 với học phí 1.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(132,'2025-12-20 18:58:18.989910',_binary '','/admin/payments?highlight=46','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Ngữ Văn 7 - GVGiang - R0 với học phí 1.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(133,'2025-12-20 18:58:18.990993',_binary '\0','/admin/payments?highlight=46','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Ngữ Văn 7 - GVGiang - R0 với học phí 1.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(134,'2025-12-20 18:59:46.375300',_binary '','/admin/payments?highlight=47','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Test2 - GVKiet - F9 với học phí 33.333đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(135,'2025-12-20 18:59:46.377512',_binary '\0','/admin/payments?highlight=47','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Test2 - GVKiet - F9 với học phí 33.333đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(136,'2025-12-20 19:03:21.327451',_binary '','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:24:52.407526','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(137,'2025-12-20 19:03:21.328454',_binary '\0','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(138,'2025-12-20 19:04:17.527257',_binary '','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:27:07.211950','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(139,'2025-12-20 19:04:17.528284',_binary '\0','/admin/payments?highlight=45','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Toán 6 - GVHien - K3 với học phí 2.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(140,'2025-12-20 19:04:53.695090',_binary '','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(141,'2025-12-20 19:04:53.698004',_binary '\0','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(142,'2025-12-20 19:05:05.414731',_binary '','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:19:38.775404','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(143,'2025-12-20 19:05:05.415784',_binary '\0','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(144,'2025-12-20 19:11:47.023579',_binary '','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(145,'2025-12-20 19:11:47.026669',_binary '\0','/admin/payments?highlight=48','Học sinh Nguyễn Ngọc Vũ đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(146,'2025-12-22 11:41:37.080051',_binary '','/admin/payments?highlight=49','Học sinh Vũ Thị Thảo đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(147,'2025-12-22 11:41:37.081058',_binary '\0','/admin/payments?highlight=49','Học sinh Vũ Thị Thảo đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(148,'2025-12-22 11:42:32.114379',_binary '','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:28:19.173586','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(149,'2025-12-22 11:42:32.114379',_binary '\0','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(150,'2025-12-22 12:55:46.119055',_binary '','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:19:25.183280','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(151,'2025-12-22 12:55:46.147527',_binary '\0','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(152,'2025-12-22 13:13:23.709239',_binary '','/admin/payments?highlight=49','Học sinh Vũ Thị Thảo đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.','2025-12-22 13:19:08.855754','? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(153,'2025-12-22 13:13:23.710236',_binary '\0','/admin/payments?highlight=49','Học sinh Vũ Thị Thảo đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(154,'2025-12-22 13:13:31.674844',_binary '','/home/my-classes','Bạn đã thanh toán 500.000đ cho lớp Âm Nhạc Năng Khiếu - GVTuan - I5','2025-12-22 13:34:54.924075','Thanh toán thành công','PAYMENT_SUCCESS',28),(155,'2025-12-22 13:13:31.681146',_binary '','/home/my-classes/92','Bạn đã được thêm vào lớp: Âm Nhạc Năng Khiếu - GVTuan - I5','2025-12-22 13:33:18.177417','Đăng ký lớp thành công','ENROLLED_NEW_CLASS',28),(156,'2025-12-22 13:13:31.687874',_binary '','/admin/class/92','Học sinh Vũ Thị Thảo đã đăng ký thành công vào lớp Âm Nhạc Năng Khiếu - GVTuan - I5.','2025-12-22 13:19:43.760929','? Có học sinh mới đăng ký lớp','NEW_ENROLLMENT',2),(157,'2025-12-22 13:13:31.689154',_binary '\0','/admin/class/92','Học sinh Vũ Thị Thảo đã đăng ký thành công vào lớp Âm Nhạc Năng Khiếu - GVTuan - I5.',NULL,'? Có học sinh mới đăng ký lớp','NEW_ENROLLMENT',47),(158,'2025-12-22 21:28:02.177825',_binary '\0','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(159,'2025-12-22 21:28:02.213147',_binary '\0','/admin/payments?highlight=50','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Âm Nhạc Năng Khiếu - GVTuan - I5 với học phí 500.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(160,'2025-12-22 21:29:34.070145',_binary '\0','/admin/payments?highlight=51','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(161,'2025-12-22 21:29:34.071586',_binary '\0','/admin/payments?highlight=51','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Kỹ Năng Sống - GVTuan - S3 với học phí 3.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47),(162,'2025-12-22 21:30:00.319398',_binary '\0','/admin/payments?highlight=52','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Toán 6 - GVHien - N9 với học phí 10.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',2),(163,'2025-12-22 21:30:00.320937',_binary '\0','/admin/payments?highlight=52','Học sinh Nguyễn Ngọc Hùng đã đăng ký lớp Toán 6 - GVHien - N9 với học phí 10.000.000đ. Vui lòng kiểm tra khi nhận được chuyển khoản.',NULL,'? Có đăng ký lớp mới chờ thanh toán','NEW_PAYMENT_PENDING',47);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parent_email_notifications`
--

DROP TABLE IF EXISTS `parent_email_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parent_email_notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email_content` text,
  `notification_date` date NOT NULL,
  `parent_email` varchar(255) NOT NULL,
  `sent_at` datetime(6) NOT NULL,
  `session_count` int DEFAULT NULL,
  `student_id` bigint NOT NULL,
  `body` text,
  `created_at` datetime(6) NOT NULL,
  `is_read` bit(1) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `parent_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3tw7hfeyw1saw1u68otl3wp5x` (`student_id`,`notification_date`),
  KEY `idx_pen_student_date` (`student_id`,`notification_date`),
  KEY `idx_pen_sent_at` (`sent_at`),
  KEY `FKn5a7gps90vrpi3tecxixkjj0u` (`parent_id`),
  CONSTRAINT `FKbg1it2eiyy2cyl4o61v7q0cs6` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  CONSTRAINT `FKn5a7gps90vrpi3tecxixkjj0u` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parent_email_notifications`
--

LOCK TABLES `parent_email_notifications` WRITE;
/*!40000 ALTER TABLE `parent_email_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `parent_email_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parents`
--

DROP TABLE IF EXISTS `parents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parents` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `occupation` varchar(255) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKc1t2v6wf187l8w0yew9sph3l4` (`user_id`),
  UNIQUE KEY `UKbhxegvuj6dvaqgcvt1hxhxv4w` (`phone`),
  CONSTRAINT `FKchh8tf8w072tapgqoijrahojk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parents`
--

LOCK TABLES `parents` WRITE;
/*!40000 ALTER TABLE `parents` DISABLE KEYS */;
INSERT INTO `parents` VALUES (8,'MHHH',NULL,27,'0971799233'),(9,NULL,NULL,32,NULL),(10,NULL,NULL,34,NULL),(11,NULL,NULL,36,NULL),(12,NULL,NULL,38,NULL),(13,NULL,NULL,40,NULL),(14,NULL,NULL,42,NULL),(15,NULL,NULL,48,'0963398714'),(16,NULL,NULL,51,'0377369245'),(17,NULL,NULL,55,'0862540041');
/*!40000 ALTER TABLE `parents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `expiry_date` datetime(6) NOT NULL,
  `token` varchar(64) NOT NULL,
  `used` bit(1) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK71lqwbwtklmljk3qlsugr1mig` (`token`),
  KEY `FKk3ndxg5xp6v7wd4gjyusp15gq` (`user_id`),
  CONSTRAINT `FKk3ndxg5xp6v7wd4gjyusp15gq` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES (1,'2025-12-20 10:07:23.470836','2025-12-20 10:22:23.470836','97af425c-cb04-4283-91a9-fbaa12b133e2',_binary '',22),(2,'2025-12-20 10:12:28.076063','2025-12-20 10:27:28.076063','0611457a-5bd8-48ef-8cb0-70dc79969abf',_binary '',22),(3,'2025-12-20 10:16:30.202366','2025-12-20 10:31:30.202366','a0696ed6-3a57-4745-8a75-955de35e2ebc',_binary '',22),(4,'2025-12-20 10:26:56.752131','2025-12-20 10:41:56.752131','4514ae6a-fe7a-42ad-88ca-f1463de8909b',_binary '',22),(5,'2025-12-20 10:31:07.357458','2025-12-20 10:46:07.357458','31ce2680-aa35-4767-b617-e13b6fd67082',_binary '',22),(6,'2025-12-20 11:09:41.852822','2025-12-20 11:24:41.852822','68c9a723-d53c-483a-885d-b0d6218057f6',_binary '',51),(7,'2025-12-20 11:10:54.677097','2025-12-20 11:25:54.677097','b87631d5-60e8-42cc-9ab5-d15f09c3f118',_binary '',53);
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` bigint NOT NULL,
  `bank_transaction_id` varchar(255) DEFAULT NULL,
  `content` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `order_code` varchar(100) NOT NULL,
  `paid_at` datetime(6) DEFAULT NULL,
  `status` enum('CANCELLED','FAILED','PAID','PENDING') NOT NULL,
  `class_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKovxlogodb89gevtemunxvm7qt` (`class_id`,`student_id`),
  UNIQUE KEY `UKkmphhe7v8xfunkcpcylydx0xy` (`order_code`),
  KEY `FK6ooq278k2bs5xi8t5o6oort1v` (`student_id`),
  CONSTRAINT `FK6ooq278k2bs5xi8t5o6oort1v` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  CONSTRAINT `FKl5ql5neuwo4yaweyppsmj14ll` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (24,1000000,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-53-6-1765378270074','2025-12-10 21:51:10.076014','PAY-53-6-1765378270074','2025-12-10 21:51:26.516826','PAID',53,6),(25,10000000,NULL,'Đỗ Đại Lộc thanh toan hoc phi #PAY-58-8-1765464339918','2025-12-11 21:45:39.921014','PAY-58-8-1765464339918','2025-12-18 22:51:31.541626','PAID',58,8),(26,500000,NULL,'Nguyễn Ngọc Hùng Em thanh toan hoc phi #PAY-59-14-1765467584208','2025-12-11 22:39:44.210795','PAY-59-14-1765467584208','2025-12-11 22:39:56.213998','PAID',59,14),(27,500000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-59-13-1765467608971','2025-12-11 22:40:08.971303','PAY-59-13-1765467608971','2025-12-11 22:40:18.806498','PAID',59,13),(28,1200000,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-62-6-1765510834170','2025-12-12 10:40:34.172337','PAY-62-6-1765510834170','2025-12-12 10:40:39.136006','PAID',62,6),(29,1000000,NULL,'Đậu Nhân Em thanh toan hoc phi #PAY-63-15-1765765191422','2025-12-15 09:19:51.424653','PAY-63-15-1765765191422','2025-12-15 09:21:16.685073','PAID',63,15),(30,1000000,NULL,'Đậu Nhân Em thanh toan hoc phi #PAY-65-15-1765765651683','2025-12-15 09:27:31.683725','PAY-65-15-1765765651683','2025-12-15 09:27:37.531508','PAID',65,15),(31,1000000,NULL,'Đỗ Đại Lộc thanh toan hoc phi #PAY-65-8-1765765842906','2025-12-15 09:30:42.906771','PAY-65-8-1765765842906','2025-12-15 09:30:54.947074','PAID',65,8),(32,1000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-65-13-1766076362129','2025-12-18 23:46:02.133263','PAY-65-13-1766076362129','2025-12-18 23:46:22.102384','PAID',65,13),(33,2000000,NULL,'Đỗ Đại Lộc thanh toan hoc phi #PAY-77-8-1766121686093','2025-12-19 12:21:26.098603','PAY-77-8-1766121686093','2025-12-19 12:21:51.610448','PAID',77,8),(34,500000,NULL,'Đỗ Đại Lộc thanh toan hoc phi #PAY-59-8-1766131763608','2025-12-19 15:09:23.613119','PAY-59-8-1766131763608',NULL,'CANCELLED',59,8),(37,33333,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-91-6-1766224197267','2025-12-20 16:49:57.269162','PAY-91-6-1766224197267','2025-12-20 16:50:03.309158','PAID',91,6),(38,4002460,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-88-6-1766225855699','2025-12-20 17:17:35.701294','PAY-88-6-1766225855699','2025-12-20 17:20:25.382567','PAID',88,6),(39,8888880,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-66-6-1766226033451','2025-12-20 17:20:33.453483','PAY-66-6-1766226033451','2025-12-20 17:36:16.824003','PAID',66,6),(40,2000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-77-13-1766226136714','2025-12-20 17:22:16.714811','PAY-77-13-1766226136714','2025-12-20 17:36:14.622518','PAID',77,13),(41,2000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-64-13-1766226987163','2025-12-20 17:36:27.166591','PAY-64-13-1766226987163',NULL,'CANCELLED',64,13),(42,20000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-57-13-1766227059424','2025-12-20 17:37:39.424659','PAY-57-13-1766227059424',NULL,'CANCELLED',57,13),(43,2000000,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-77-7-1766227925854','2025-12-20 17:52:05.857262','PAY-77-7-1766227925854',NULL,'CANCELLED',77,7),(44,20000000,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-57-7-1766227952193','2025-12-20 17:52:32.193897','PAY-57-7-1766227952193',NULL,'CANCELLED',57,7),(45,2000000,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-64-7-1766231179081','2025-12-20 18:46:19.084210','PAY-64-7-1766231179081',NULL,'CANCELLED',64,7),(46,1000000,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-63-7-1766231866956','2025-12-20 18:57:46.959499','PAY-63-7-1766231866956',NULL,'CANCELLED',63,7),(47,33333,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-91-7-1766231986367','2025-12-20 18:59:46.367524','PAY-91-7-1766231986367',NULL,'CANCELLED',91,7),(48,3000000,NULL,'Nguyễn Ngọc Vũ thanh toan hoc phi #PAY-52-7-1766232293690','2025-12-20 19:04:53.690459','PAY-52-7-1766232293690',NULL,'CANCELLED',52,7),(49,500000,NULL,'Vũ Thị Thảo thanh toan hoc phi #PAY-92-6-1766378497063','2025-12-22 11:41:37.066160','PAY-92-6-1766378497063','2025-12-22 13:13:31.671564','PAID',92,6),(50,500000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-92-13-1766378552111','2025-12-22 11:42:32.111011','PAY-92-13-1766378552111',NULL,'CANCELLED',92,13),(51,3000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-52-13-1766413774061','2025-12-22 21:29:34.064878','PAY-52-13-1766413774061',NULL,'CANCELLED',52,13),(52,10000000,NULL,'Nguyễn Ngọc Hùng thanh toan hoc phi #PAY-58-13-1766413800312','2025-12-22 21:30:00.312549','PAY-58-13-1766413800312',NULL,'CANCELLED',58,13);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` enum('ROLE_ADMIN','ROLE_PARENT','ROLE_STUDENT','ROLE_TEACHER') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ROLE_ADMIN'),(2,'ROLE_TEACHER'),(3,'ROLE_STUDENT'),(4,'ROLE_PARENT');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `capacity` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` enum('AVAILABLE','UNAVAILABLE') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK1kuqhbfxed2e8t571uo82n545` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,40,'A','AVAILABLE'),(2,50,'B','AVAILABLE'),(3,30,'C','AVAILABLE'),(4,45,'D','AVAILABLE'),(5,40,'A_1','AVAILABLE'),(6,40,'B_1','AVAILABLE'),(7,30,'E','AVAILABLE');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semesters`
--

DROP TABLE IF EXISTS `semesters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semesters` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `end_date` date NOT NULL,
  `name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `status` enum('CLOSED','OPEN') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKci1s5s8npb7j044md3s0wdhsh` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semesters`
--

LOCK TABLES `semesters` WRITE;
/*!40000 ALTER TABLE `semesters` DISABLE KEYS */;
/*!40000 ALTER TABLE `semesters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session_chapters`
--

DROP TABLE IF EXISTS `session_chapters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_chapters` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chapter_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKc4p6o1ad0tvt897xyjjyfqijw` (`session_id`,`chapter_id`),
  KEY `FK1asd0v0kemmgcew1hqolrglgy` (`chapter_id`),
  CONSTRAINT `FK1asd0v0kemmgcew1hqolrglgy` FOREIGN KEY (`chapter_id`) REFERENCES `course_chapters` (`id`),
  CONSTRAINT `FK81rtb86fwncojtux5bsgynkn1` FOREIGN KEY (`session_id`) REFERENCES `class_sessions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_chapters`
--

LOCK TABLES `session_chapters` WRITE;
/*!40000 ALTER TABLE `session_chapters` DISABLE KEYS */;
INSERT INTO `session_chapters` VALUES (25,351,1183),(30,347,1184),(23,420,1341),(24,450,1451),(28,562,24046);
/*!40000 ALTER TABLE `session_chapters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session_content_configs`
--

DROP TABLE IF EXISTS `session_content_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_content_configs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `base_course_id` bigint DEFAULT NULL,
  `chapter_id` bigint DEFAULT NULL,
  `lesson_id` bigint DEFAULT NULL,
  `source_type` varchar(16) NOT NULL,
  `teacher_course_id` bigint DEFAULT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_scc_session` (`session_id`),
  CONSTRAINT `FKsdrssrnogin5etbdw6q1190yo` FOREIGN KEY (`session_id`) REFERENCES `class_sessions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_content_configs`
--

LOCK TABLES `session_content_configs` WRITE;
/*!40000 ALTER TABLE `session_content_configs` DISABLE KEYS */;
INSERT INTO `session_content_configs` VALUES (10,97,420,1506,'CLASS_PERSONAL',97,1341),(11,103,450,1656,'CLASS_PERSONAL',103,1451),(12,83,351,1169,'CLASS_PERSONAL',83,1183),(13,133,562,2106,'ADMIN',NULL,24046),(14,83,347,1157,'ADMIN',NULL,1184);
/*!40000 ALTER TABLE `session_content_configs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session_lessons`
--

DROP TABLE IF EXISTS `session_lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_lessons` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `lesson_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjlrjtc34wpwyrraq61gvu5act` (`session_id`,`lesson_id`),
  KEY `FK248g9unncaaoohx9jcsebp1ld` (`lesson_id`),
  CONSTRAINT `FK248g9unncaaoohx9jcsebp1ld` FOREIGN KEY (`lesson_id`) REFERENCES `course_lessons` (`id`),
  CONSTRAINT `FKio0vthnqh1q3mi31kngh4w3w0` FOREIGN KEY (`session_id`) REFERENCES `class_sessions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_lessons`
--

LOCK TABLES `session_lessons` WRITE;
/*!40000 ALTER TABLE `session_lessons` DISABLE KEYS */;
INSERT INTO `session_lessons` VALUES (25,1169,1183),(30,1157,1184),(23,1506,1341),(24,1656,1451),(28,2106,24046);
/*!40000 ALTER TABLE `session_lessons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session_materials`
--

DROP TABLE IF EXISTS `session_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_materials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(500) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_size` bigint DEFAULT NULL,
  `file_type` varchar(100) DEFAULT NULL,
  `file_url` varchar(500) NOT NULL,
  `uploaded_at` datetime(6) NOT NULL,
  `session_id` bigint NOT NULL,
  `uploaded_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_session_material_session` (`session_id`),
  KEY `FKfhqc2c2n06p00ai7raa2gojpu` (`uploaded_by`),
  CONSTRAINT `FKfhqc2c2n06p00ai7raa2gojpu` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`),
  CONSTRAINT `FKruxmdouk2y82xprkd6geuodp0` FOREIGN KEY (`session_id`) REFERENCES `class_sessions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_materials`
--

LOCK TABLES `session_materials` WRITE;
/*!40000 ALTER TABLE `session_materials` DISABLE KEYS */;
INSERT INTO `session_materials` VALUES (14,NULL,'tuan.jpg',97493,'image/jpeg','https://res.cloudinary.com/ddoliazhn/image/upload/v1765766148/360edu_system/materials/session-1451/file_vjhehn.jpg','2025-12-15 09:35:48.891312',1451,31),(15,NULL,'TuanIC.jpg',3339,'image/jpeg','https://res.cloudinary.com/ddoliazhn/image/upload/v1765791584/360edu_system/materials/session-1183/file_lj2cpv.jpg','2025-12-15 16:39:45.056307',1183,22);
/*!40000 ALTER TABLE `session_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dob` date DEFAULT NULL,
  `grade` varchar(255) DEFAULT NULL,
  `school` varchar(255) DEFAULT NULL,
  `parent_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKg4fwvutq09fjdlb4bb0byp7t` (`user_id`),
  KEY `FK7bbpphkk8f0aoav3iiih3mh4e` (`parent_id`),
  CONSTRAINT `FK7bbpphkk8f0aoav3iiih3mh4e` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`id`),
  CONSTRAINT `FKdt1cjx5ve5bdabmuuf3ibrwaq` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (6,NULL,NULL,NULL,8,28,NULL),(7,NULL,NULL,NULL,9,33,NULL),(8,NULL,NULL,NULL,10,35,NULL),(9,NULL,NULL,NULL,11,37,NULL),(10,NULL,NULL,NULL,12,39,NULL),(11,NULL,NULL,NULL,13,41,NULL),(12,NULL,NULL,NULL,14,43,NULL),(13,NULL,NULL,NULL,15,49,NULL),(14,NULL,NULL,NULL,15,50,NULL),(15,NULL,NULL,NULL,16,52,NULL),(16,NULL,NULL,NULL,17,56,NULL);
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `status` enum('AVAILABLE','UNAVAILABLE') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKaodt3utnw0lsov4k9ta88dbpr` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES (1,'Toán 6','AVAILABLE'),(2,'Toán 7','AVAILABLE'),(3,'Toán 8','AVAILABLE'),(4,'Toán 9','AVAILABLE'),(5,'Ngữ Văn 6','AVAILABLE'),(6,'Ngữ Văn 7','AVAILABLE'),(7,'Ngữ Văn 8','AVAILABLE'),(8,'Ngữ Văn 9','AVAILABLE'),(9,'Tiếng Anh 6','AVAILABLE'),(10,'Tiếng Anh 7','AVAILABLE'),(11,'Tiếng Anh 8','AVAILABLE'),(12,'Tiếng Anh 9','AVAILABLE'),(13,'Kỹ Năng Sống','AVAILABLE'),(14,'Test','AVAILABLE'),(15,'Test2','AVAILABLE'),(16,'Âm Nhạc Năng Khiếu','AVAILABLE');
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_certificates`
--

DROP TABLE IF EXISTS `teacher_certificates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_certificates` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` text,
  `organization` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `year` int DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK32o8s6u2x803ycr4a5hkjwhau` (`teacher_id`),
  CONSTRAINT `FK32o8s6u2x803ycr4a5hkjwhau` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_certificates`
--

LOCK TABLES `teacher_certificates` WRITE;
/*!40000 ALTER TABLE `teacher_certificates` DISABLE KEYS */;
INSERT INTO `teacher_certificates` VALUES (24,'<p><em>Đạt điểm Speaking xuất sắc với khả năng giao tiếp tự nhiên và mạch lạc.</em></p>','IDP Vietnam','IELTS Academic – 8.0',2021,14),(25,'<p><em>Ghi nhận thành tích &amp; đóng góp trong giảng dạy</em></p>','Sở GD&ĐT','Chứng nhận Giáo viên giỏi cấp Thành phố',2015,13),(26,'<p><em>Ghi nhận thành tích trong công tác bồi dưỡng học sinh giỏi</em></p>','Sở GD&ĐT','Chứng nhận Giáo viên xuất sắc chuyên môn Toán',2013,15),(27,'<p><strong><em>Hoàn thành chương trình bồi dưỡng phương pháp giảng dạy và đánh giá học sinh theo định hướng phát triển năng lực và phẩm chất.</em></strong></p>','Bộ Giáo dục & Đào tạo','Chứng chỉ Bồi dưỡng Nghiệp vụ Sư phạm',2018,12),(28,'<p><strong>Được đào tạo chuyên sâu về kỹ năng hỗ trợ tâm lý, tham vấn và xử lý các vấn đề cảm xúc – hành vi ở học sinh THCS.</strong></p>','Viện Tâm lý & Giáo dục học Việt Nam','Chứng chỉ Chuyên gia Tham vấn tâm lý học đường',2024,12);
/*!40000 ALTER TABLE `teacher_certificates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_course_versions`
--

DROP TABLE IF EXISTS `teacher_course_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_course_versions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `base_course_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  `teacher_course_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKhq7544rd99jtlj1juq37lmg3q` (`base_course_id`,`teacher_course_id`,`teacher_id`),
  KEY `idx_tcv_base_teacher` (`base_course_id`,`teacher_id`),
  KEY `idx_tcv_teacher_course` (`teacher_course_id`,`teacher_id`),
  KEY `FK9yu0md3jxg8ktt4pdmnq3ramv` (`teacher_id`),
  CONSTRAINT `FK9yu0md3jxg8ktt4pdmnq3ramv` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`),
  CONSTRAINT `FKfx65807iddl3ai14esmg7pygp` FOREIGN KEY (`base_course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `FKrb1girej86gfc07ggl6miiqw6` FOREIGN KEY (`teacher_course_id`) REFERENCES `courses` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_course_versions`
--

LOCK TABLES `teacher_course_versions` WRITE;
/*!40000 ALTER TABLE `teacher_course_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `teacher_course_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_education`
--

DROP TABLE IF EXISTS `teacher_education`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_education` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `degree` varchar(255) NOT NULL,
  `description` text,
  `school` varchar(255) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKgljj7h83vlueadgygup1uxii1` (`teacher_id`),
  CONSTRAINT `FKgljj7h83vlueadgygup1uxii1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_education`
--

LOCK TABLES `teacher_education` WRITE;
/*!40000 ALTER TABLE `teacher_education` DISABLE KEYS */;
INSERT INTO `teacher_education` VALUES (24,'Cử nhân Sư phạm Tiếng Anh','<p><br></p>','Đại học Sư phạm TP.HCM',2022,14),(25,'Thạc sĩ Sư phạm Ngữ Văn','<p><em>Tập trung nghiên cứu phương pháp dạy học tích cực</em></p>','Đại học Sư phạm TP.Vinh',2009,13),(26,'Tiến sĩ Toán học','<p><em>Nghiên cứu sâu về phương pháp dạy học Toán THCS</em></p>','Đại học Sư phạm TP.HN',2015,15),(27,'Tiến sĩ Tâm lý học Giáo dục','<p><strong><em>Nghiên cứu các mô hình phát triển kỹ năng sống và can thiệp tâm lý học đường cho học sinh lứa tuổi thiếu niên.</em></strong></p>','Đại học Giáo dục – Đại học Quốc gia Hà Nội',2020,12),(28,'Thạc sĩ Khoa học Giáo dục','<p><strong><em>Chuyên sâu về đổi mới phương pháp giảng dạy và giáo dục kỹ năng mềm trong trường học.</em></strong></p>','Đại học Sư phạm TP. Hồ Chí Minh',2022,12);
/*!40000 ALTER TABLE `teacher_education` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_experience`
--

DROP TABLE IF EXISTS `teacher_experience`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_experience` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `company` varchar(255) DEFAULT NULL,
  `description` text,
  `end_year` int DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `start_year` int DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKrne9sxuo028krmvwcsv6gfcp0` (`teacher_id`),
  CONSTRAINT `FKrne9sxuo028krmvwcsv6gfcp0` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_experience`
--

LOCK TABLES `teacher_experience` WRITE;
/*!40000 ALTER TABLE `teacher_experience` DISABLE KEYS */;
INSERT INTO `teacher_experience` VALUES (22,'Trung Tâm Ngoại Ngữ Chuyên Education','<p><em>• Giảng dạy Tiếng Anh 6–7–8–9 cho hơn 350 học sinh</em></p><p><em> • Xây dựng chương trình học linh hoạt theo từng nhóm trình độ</em></p><p><em> • Coaching cá nhân cho học sinh mất gốc – nâng phản xạ giao tiếp</em></p>',2025,'Giáo viên Tiếng Anh – Luyện giao tiếp & cơ bản IELTS',2023,14),(23,'Trường THCS Minh Hợp','<p><em>• Giảng dạy Ngữ Văn 6 – 9</em></p><p><em> • Phụ trách bồi dưỡng đội tuyển học sinh giỏi</em></p><p><em> • Biên soạn ngân hàng đề thi và chuyên đề bồi dưỡng</em></p><p><em> • Cố vấn CLB Văn học, truyền cảm hứng cho thế hệ trẻ</em></p>',2025,'Giáo viên Ngữ Văn – Chủ nhiệm tổ chuyên môn',2016,13),(24,'Trường THCS Minh Hợp','<p><em>• Giảng dạy Toán 6–9 theo từng nhóm năng lực</em></p><p><em> • Huấn luyện đội tuyển Toán dự thi các cấp</em></p><p><em> • Biên soạn tài liệu chuyên đề – ngân hàng đề thi</em></p><p><em> • Khơi dậy đam mê Toán học cho nhiều thế hệ học sinh</em></p>',2025,'Giáo viên Toán – Tổ trưởng chuyên môn',2005,15),(25,'Trường THCS Minh Hợp','<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong>Thiết kế và giảng dạy chương trình kỹ năng sống cho hơn 1.500 học sinh mỗi năm</strong></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong>Tổ chức hoạt động trải nghiệm – tham vấn tâm lý học đường</strong></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><strong>Diễn giả tại nhiều hội thảo về giáo dục và kỹ năng thiếu niên</strong></li></ol>',2025,'Chuyên gia đào tạo Kỹ năng sống',2021,12);
/*!40000 ALTER TABLE `teacher_experience` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_subjects`
--

DROP TABLE IF EXISTS `teacher_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_subjects` (
  `teacher_id` bigint NOT NULL,
  `subject_id` bigint NOT NULL,
  PRIMARY KEY (`teacher_id`,`subject_id`),
  KEY `FKdweqkwxroox2u7pbmksehx04i` (`subject_id`),
  CONSTRAINT `FK6dcl3ihufp4v0j1fuxlw4ksoj` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`),
  CONSTRAINT `FKdweqkwxroox2u7pbmksehx04i` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_subjects`
--

LOCK TABLES `teacher_subjects` WRITE;
/*!40000 ALTER TABLE `teacher_subjects` DISABLE KEYS */;
INSERT INTO `teacher_subjects` VALUES (15,1),(16,1),(15,2),(16,2),(15,3),(16,3),(17,3),(15,4),(16,4),(13,5),(16,5),(13,6),(16,6),(17,6),(13,7),(16,7),(13,8),(16,8),(14,9),(16,9),(17,9),(14,10),(16,10),(14,11),(16,11),(14,12),(16,12),(12,13),(16,13),(16,14),(16,15),(12,16);
/*!40000 ALTER TABLE `teacher_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `achievements` text,
  `avatar_url` longtext,
  `bio` text,
  `degree` varchar(50) DEFAULT NULL,
  `facebook_url` varchar(500) DEFAULT NULL,
  `linkedin_url` varchar(500) DEFAULT NULL,
  `note` text,
  `rating` double DEFAULT NULL,
  `specialization` text,
  `workplace` varchar(255) DEFAULT NULL,
  `years_of_experience` int DEFAULT NULL,
  `subject_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKcd1k6xwg9jqtiwx9ybnxpmoh9` (`user_id`),
  KEY `FKsahkj7ew9hfs6byrpl75br5lx` (`subject_id`),
  CONSTRAINT `FKb8dct7w2j1vl1r2bpstw5isc0` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKsahkj7ew9hfs6byrpl75br5lx` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES (12,'<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Tiến sĩ Tâm lý học Giáo dục – Đại học Giáo dục</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Diễn giả chính tại hơn </em><strong><em>100+</em></strong><em> chương trình kỹ năng sống cho học sinh trên toàn quốc</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Tác giả giáo trình “Kỹ năng sống cho học sinh THCS – Bước Khởi Đầu Tương Lai”</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Giảng viên Kỹ năng đạt danh hiệu </em><strong><em>“Nhà giáo đổi mới sáng tạo”</em></strong><em> năm 2023</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Huấn luyện hơn </em><strong><em>10.000 học sinh</em></strong><em> trở nên tự tin – chủ động hơn trong học tập và cuộc sống</em></li></ol>','https://res.cloudinary.com/ddoliazhn/image/upload/v1765384596/360edu_system/avatars/file_f16tcz.jpg','<p><strong><em>Tiến sĩ Nguyễn Nam Anh Tuấn </em></strong><em>hiện là chuyên gia đào tạo Kỹ Năng Sống với hơn 10 năm kinh nghiệm giảng dạy và huấn luyện tại các trường THCS. Với triết lý giáo dục “Giáo dục cảm hứng – Kiến tạo tương lai”, thầy luôn đồng hành cùng học sinh trong việc rèn luyện tư duy tích cực, phát triển năng lực tự chủ và kỹ năng giao tiếp ứng xử văn minh.</em></p><p><em>-Phương pháp giảng dạy nổi bật: Trải nghiệm thực tế – Trò chơi tương tác – Thực hành tình huống – Coaching 1:1 giúp học sinh hình thành kỹ năng thật, ứng dụng ngay trong cuộc sống hằng ngày.</em></p><p><em>-Sứ mệnh của thầy là giúp học sinh trở nên tự tin, bản lĩnh, biết yêu thương và có trách nhiệm với bản thân – gia đình – xã hội.</em></p>','Tiến sĩ','https://www.facebook.com/tuangoodboy09/','','',0,'<ol><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Kỹ năng giao tiếp – ứng xử</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Quản lý cảm xúc và tư duy tích cực</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Kỹ năng hợp tác – làm việc nhóm</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Phòng chống bạo lực học đường</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Định hướng bản thân và mục tiêu cuộc sống</em></li><li data-list=\"ordered\"><span class=\"ql-ui\" contenteditable=\"false\"></span><em>Phát triển kỹ năng mềm toàn diện cho lứa tuổi THCS</em><strong> </strong></li></ol>','Trường THCS Minh Hợp',10,13,22),(13,'<p>? Giáo viên giỏi chuyên môn cấp Thành phố</p><p> ? Hơn <strong>500+ học sinh</strong> đỗ vào các trường THPT top đầu</p><p> ? Bồi dưỡng <strong>80+ học sinh giỏi cấp tỉnh/thành phố</strong></p><p> ? Diễn giả chuyên đề “Đổi mới phương pháp dạy học Ngữ Văn”</p><p> ? Cố vấn chuyên môn cho nhiều CLB Văn học học sinh</p>','https://res.cloudinary.com/ddoliazhn/image/upload/v1765384090/360edu_system/avatars/file_elca6u.jpg','<p>Xin chào quý phụ huynh và các em học sinh!</p><p> Tôi là <strong>Đặng Thị Thu Giang</strong>, Thạc sĩ Sư phạm Ngữ Văn với hơn <strong>30 năm kinh nghiệm giảng dạy</strong> và bồi dưỡng học sinh giỏi.</p><p>Tôi luôn tin rằng:</p><p> ? <em>“Mỗi học sinh là một hạt giống tài năng, chỉ cần được gieo trồng đúng cách sẽ nở hoa.”</em></p><p>Phương pháp giảng dạy của tôi hướng đến:</p><p> • Khơi dậy <strong>tư duy cảm thụ văn học</strong></p><p> • Rèn luyện <strong>kỹ năng nghị luận sắc bén – lập luận thuyết phục</strong></p><p> • Xây dựng <strong>tình yêu với Văn học</strong> thông qua phân tích và trải nghiệm thực tế</p>','Thạc sĩ','https://www.facebook.com/giang.ang.thi.thu.2025','','<p>✨ Luôn đồng hành cùng học sinh trong từng bài viết</p><p> ✨ Chấm – chữa chi tiết từng lỗi lập luận và diễn đạt</p><p> ✨ Định hướng lộ trình học phù hợp với mục tiêu thi cử</p>',0,'<p>• Luyện thi vào lớp THCS môn Ngữ Văn</p><p> • Bồi dưỡng học sinh giỏi Văn cấp Quận/Huyện/Thành phố</p><p> • Nghị luận văn học – nghị luận xã hội nâng cao</p><p> • Phân tích chuyên sâu các tác phẩm Văn học Việt Nam</p>','Trường THCS Minh Hợp',30,5,29),(14,'<p>? Đạt chứng chỉ <strong>IELTS 8.0</strong></p><p> ? Giáo viên tiêu biểu tại Trung tâm năm <strong>2024</strong></p><p> ? Hơn <strong>350+ học viên</strong> tiến bộ rõ rệt chỉ sau 8–12 tuần</p><p> ? 90% học sinh cải thiện ít nhất <strong>1–2 band Speaking</strong> sau khóa học</p><p> ? Tổ chức thành công <strong>15+ buổi Workshop</strong> kích hoạt nói tiếng Anh tự tin</p>','https://res.cloudinary.com/ddoliazhn/image/upload/v1765383642/360edu_system/avatars/file_u4uxdz.jpg','<p>Xin chào quý phụ huynh và các em học sinh!</p><p> Tôi là <strong>Nguyễn Ngọc Vi</strong>, giáo viên Tiếng Anh chuyên luyện giao tiếp và định hướng IELTS cho học sinh THCS &amp; THPT.</p><p> Với phương châm: <strong>“Học thật – Dùng được thật trong đời sống”</strong>, tôi luôn hướng học sinh phát triển <strong>phát âm chuẩn, tự tin giao tiếp và tư duy tiếng Anh tự nhiên</strong>, chứ không học vẹt.</p><p><em>? Không khí lớp học vui – dễ hiểu – tăng phản xạ nhanh</em></p><p><em> ? Cá nhân hóa lộ trình theo từng học sinh</em></p><p><em> ? Ưu tiên kỹ năng nghe – nói ngay từ căn bản</em></p>','Thạc sĩ','https://www.facebook.com/nguyenthihavi.37','','<p><em>• Luôn hỗ trợ bài tập và sửa lỗi 1:1 ngoài giờ học</em></p><p><em> • Tư vấn định hướng học tập dài hạn cho từng học sinh</em></p><p><em> • Đảm bảo tiến bộ trong quá trình học</em></p>',0,'<p>• Giao tiếp tiếng Anh trẻ em &amp; thiếu niên</p><p> • Luyện nền tảng IELTS (Speaking – Listening – Reading – Writing cơ bản)</p><p> • Phát âm chuẩn giọng Anh – Mỹ</p><p> • Xây dựng phản xạ giao tiếp và vốn từ theo chủ đề</p>','THCS Minh Hợp',4,9,30),(15,'<p>? Tiến sĩ Toán học – chuyên ngành Giải tích</p><p> ? Bồi dưỡng <strong>120+ học sinh giỏi</strong> cấp tỉnh/thành phố</p><p> ? 95% học sinh đỗ vào các trường THPT tốp đầu mỗi năm</p><p> ? Tác giả nhiều chuyên đề bồi dưỡng học sinh giỏi lớp 9</p><p> ? Diễn giả hội thảo đổi mới phương pháp dạy học Toán</p>','https://res.cloudinary.com/ddoliazhn/image/upload/v1765384376/360edu_system/avatars/file_m9uusk.jpg','<p>Xin chào quý phụ huynh và các em học sinh!</p><p> Tôi là <strong>Tiến sĩ Lê Thị Hiền</strong>, giáo viên Toán với hơn <strong>30 năm kinh nghiệm</strong> giảng dạy và bồi dưỡng học sinh giỏi các cấp.</p><p>Tôi luôn hướng đến việc <strong>phát triển tư duy toán học cốt lõi</strong>, giúp học sinh biết <em>tự mình phân tích – suy luận – chứng minh</em> thay vì học thuộc công thức.</p><p>? <em>“Học Toán để tư duy mạnh mẽ hơn mỗi ngày.”</em></p>','Tiến sĩ','https://www.facebook.com/hien.le.770310','','<p><em>• Kiểm tra – đánh giá tiến bộ </em><strong><em>hàng tuần</em></strong></p><p><em> • Chấm chữa chi tiết từng bước trình bày bài toán</em></p><p><em> • Tư vấn chiến thuật thi cử theo từng đối tượng học sinh</em></p><p><em> • Có tài liệu chuyên sâu tự biên soạn</em></p>',0,'<p>• Toán nâng cao &amp; luyện thi vào lớp 10</p><p> • Các kỳ thi HSG Toán cấp Quận/Huyện/Tỉnh</p><p> • Giải toán tư duy – toán ứng dụng – toán thực tiễn</p><p> • Dạy kèm học sinh mất gốc lấy lại căn bản nhanh</p>','Trường THCS Minh Hợp',30,1,31),(16,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,1,53),(17,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,0,3,54);
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `time_slots`
--

DROP TABLE IF EXISTS `time_slots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `time_slots` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `end_time` time(6) NOT NULL,
  `start_time` time(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `time_slots`
--

LOCK TABLES `time_slots` WRITE;
/*!40000 ALTER TABLE `time_slots` DISABLE KEYS */;
INSERT INTO `time_slots` VALUES (1,'18:00:00.000000','16:00:00.000000'),(2,'20:00:00.000000','18:00:00.000000'),(3,'22:00:00.000000','20:00:00.000000');
/*!40000 ALTER TABLE `time_slots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` bigint NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (2,1),(47,1),(22,2),(29,2),(30,2),(31,2),(53,2),(54,2),(28,3),(33,3),(35,3),(37,3),(39,3),(41,3),(43,3),(49,3),(50,3),(52,3),(56,3),(27,4),(32,4),(34,4),(36,4),(38,4),(40,4),(42,4),(48,4),(51,4),(55,4);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `email` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `password` varchar(120) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `username` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr43af9ap4edm43mmtq01oddj6` (`username`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (2,_binary '','mikiigamera33@gmail.com','admin','$2a$10$1qPVDwMzPBK48EZQEwHyvuyX64NB.4r7KTfDAc7Yu/9JoCREdiK6i','0963398715','admin'),(22,_binary '','tuan.makingjob@gmail.com','Nguyễn Nam Anh Tuấn','$2a$10$spiYVzeWrXwEwdVZ7FrwOuekOii3sjZiPc.FzEQx208AFXWxEzt9O','0862540041','tuannna'),(27,_binary '','tuanjklmnb@gmail.com','Vũ Thị Hà','$2a$10$cBF78re2QOC0ePeVVvr5Xeal5zErGIzUZqkfsvjHN4YKqVQNQUTq2','0971799233','havt'),(28,_binary '','tuan@gmail.com','Vũ Thị Thảo','$2a$10$Pd33/f0n84uTfVhVQQCrgetwbkqvJ5e4fRgvpG6ev7cckYIP33cYG','0862540041','oaht123'),(29,_binary '','namtungfpt@gmail.com','Đặng Thị Thu Giang','$2a$10$5pJczGanz8edYyjYKkx0m.tPN6m6rPncHtekg0L/tPLPkvRukP3N6','08625404451','giangdtt'),(30,_binary '','tuannnahe176267@fpt.edu.vn','Nguyễn Ngọc Vi','$2a$10$eEMSxV02vVjubPWCjF0ki.wubu8bBgvSIrvV66euqrKFGHXr3nWqu','0987659821','vinn'),(31,_binary '','tuanthaideptrai102@gmail.com','Lê Thị Hiền','$2a$10$SvCdPhWFfdZIS1yhe4rkueQDfebit25mb45RQkn76AudIcQTjLRs2','0986578122','hienlt'),(32,_binary '','ngna@gmail.com','Nguyễn Ngọc Ngạn','$2a$10$S6TG3qtbfppNdHO41IEw..XoFyJ9I/TPWZdIxtkuBVrdOnXPJIiMu','0987678121','ngannn'),(33,_binary '','vu@gmail.com','Nguyễn Ngọc Vũ','$2a$10$xnipz2LyoJ1aXwGDSYRGEOzOaa9pVmG8DMG0Y5yJAq.jDpoyA8SpK','0862540011','vuStudent'),(34,_binary '','phuc@gmail.com','Đỗ Đại Phúc','$2a$10$NNDjRNFd7JEwIglUFp3/FethwxwKzKEBMcnj4U8pB0Nb/DLHuJjsK','0971223444','phucdd'),(35,_binary '\0','loc@gmail.com','Đỗ Đại Lộc','$2a$10$wcsML2MkmjD.CPo4H4w5muvifEiT/a2QPHlxNQIK8B1MuYEs3R/r2','0988981234','locStudent'),(36,_binary '','datcha@gmail.com','Khiếu Anh Đạt','$2a$10$TvkgTfWhIKcmyssVgkUdQ.8W6P3k8oaG7W2YloPlnXAcYFrEKyqRy','0976578213','datka'),(37,_binary '','tuankStudent@gmail.com','Khiếu Anh Tuấn','$2a$10$v/9U74vMc/x4YmpBSHRsresHfo5r8KcMv2SXUXt0dTR1mR2mheXs2','0987678421','tuankStudent'),(38,_binary '','tucha@gmail.com','Trương Tuấn Tú','$2a$10$Bpvk8BwMDT5q2zzD0A20o.9CLITN9rlJUJ8aocq7.M1IzuUpsNK/y','0862540090','tutt'),(39,_binary '','tuanaStudent@gmail.com','Trương Tuấn Anh','$2a$10$dyd48lkLxvw8Ml76zJqx1e6QE2sfRtr6Ndvtzt3gpTgmE1sFKTcW.','0987675421','tuanaStudent'),(40,_binary '','do@gmail.com','Nguyễn Đức Độ','$2a$10$KbEqIEoencAISYsCnVSO9uzDkI.nMZYW4MVEiuGHNRsULmd5pJFJW','0862540451','dond'),(41,_binary '','trungS@gmail.com','Nguyễn Đức Trung','$2a$10$5P/FdONA81tXB76rSZqpUOpkMNhkD5Qggl9p1Ls9HgOXUDeHYtw7K','0981231245','trungS'),(42,_binary '','phu@gmail.com','Vũ Quý Phú','$2a$10$rJbpNl7f/7H9c2dXBSPzPOrNOWabU6htoZMd.Q/LpvNMTTwiiqrNG','0978612355','phuvq'),(43,_binary '','dont@gmail.com','Vũ Quý Đôn','$2a$10$VM7J6pxblL3Iv8pmr5jd9OLsLPNjmd6csi0vCbVO1uQTeZgTVumDO','0987812341','dont'),(47,_binary '','newadmin@example.com','Admin Mới','$2a$10$1qPVDwMzPBK48EZQEwHyvuyX64NB.4r7KTfDAc7Yu/9JoCREdiK6i','0123456789','newadmin'),(48,_binary '','zzakonlovez@gmail.com','Nguyễn Ngọc Hùng Cha','$2a$10$lhk0ANeG/dCdhd7NfrKu1OLyOPPp73U7XAHNb8AGRurKyt7fDZ0Rq','0963398714','channh'),(49,_binary '','ighoorbeos@gmail.com','Nguyễn Ngọc Hùng','$2a$10$7nuYv2K0mU0cughQ8RhYRucobEmh2JG9ABp2ZsVNZMrHt1hxCtAg2','0812354124','hungmeo123'),(50,_binary '','hung@gmail.com','Nguyễn Ngọc Hùng Em','$2a$10$DRQdaaMu4bwodKhiC2E9r..FMQwGKrWe8QexBkeerVxLKdjm3DBSK','0812345542','hungem123'),(51,_binary '','wellsavavalenzu43@gmail.com','Đậu Nhân Kiệt','$2a$10$S/.t5fejVrA1mvmAG.J/6ubt/owQ8bt.Xds33lByYCx/cVapixmdC','0377369245','kietdn'),(52,_binary '','naokahara98@gmail.com','Đậu Nhân Em','$2a$10$tD26WnOK7iZKpdboPKd1BuH5/0xsA7DDjLBYnNjdkDR6Po4nKr7.m','0987654213','emkiet'),(53,_binary '','kietdnhe180282@fpt.edu.vn','Đậu Đình Kiệt','$2a$10$el2/lgTaPht6BmL3hPSwHuV1end2nkt.Ok9WAJStOSUAxoCNsyueu','0377369245','kietdd'),(54,_binary '','autash@gmail.com','Trần Quang Việt Anh','$2a$10$MKwFqJjFuo/KDMwzw7iWtuYDeI6SQJQJIWbkXoaiK.nTwM/iI2y4u','098767651','anhtqv'),(55,_binary '','namtungfpfffft@gmail.com','nguyễn Văn B','$2a$10$SzS8DbArKeAMV33XM9BLL.IeHxrJuvm4Cdfakvai/3KyauIFY15Ye','0862540041','bnv'),(56,_binary '','namtungfpt22@gmail.com','Nguyễn Văn C','$2a$10$v80bjREd6JJ/jkatV72cxu/61oaEFvEoOW1f9UbgSyRJeQKT.QVZ2','0987656731','tuanthai');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-22 23:48:42

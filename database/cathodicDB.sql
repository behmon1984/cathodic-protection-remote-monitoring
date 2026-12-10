-- --------------------------------------------------------
-- Server version:               10.2.13-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             9.4.0.5125
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


-- Dumping database structure for cathodicdb
CREATE DATABASE IF NOT EXISTS `cathodicdb` /*!40100 DEFAULT CHARACTER SET utf8 */;
USE `cathodicdb`;

-- Dumping structure for table cathodicdb.ac
DROP TABLE IF EXISTS `ac`;
CREATE TABLE IF NOT EXISTS `ac` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `cpID` int(11) NOT NULL DEFAULT 0,
  `mtime` datetime DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `Current` float DEFAULT NULL,
  `Active` float DEFAULT NULL,
  `Apparent` float DEFAULT NULL,
  `Reactive` float DEFAULT NULL,
  `Frequency` float DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.ac: ~108 rows (approximately)
/*!40000 ALTER TABLE `ac` DISABLE KEYS */;
/*!40000 ALTER TABLE `ac` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.alarms
DROP TABLE IF EXISTS `alarms`;
CREATE TABLE IF NOT EXISTS `alarms` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `mtime` datetime DEFAULT NULL,
  `Source` varchar(50) DEFAULT NULL,
  `Value` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.alarms: ~0 rows (approximately)
/*!40000 ALTER TABLE `alarms` DISABLE KEYS */;
/*!40000 ALTER TABLE `alarms` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.cpstations
DROP TABLE IF EXISTS `cpstations`;
CREATE TABLE IF NOT EXISTS `cpstations` (
  `cpID` int(10) unsigned NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Caption` blob NOT NULL,
  `IP` varchar(15) DEFAULT NULL,
  `Pos_Top` int(11) DEFAULT NULL,
  `Pos_Left` int(11) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `ChangeTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.cpstations: ~6 rows (approximately)
/*!40000 ALTER TABLE `cpstations` DISABLE KEYS */;
/*!40000 ALTER TABLE `cpstations` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.rectifier
DROP TABLE IF EXISTS `rectifier`;
CREATE TABLE IF NOT EXISTS `rectifier` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `cpID` int(11) NOT NULL DEFAULT 0,
  `mtime` datetime DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `Current` float DEFAULT NULL,
  `Ripple` float DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.rectifier: ~75 rows (approximately)
/*!40000 ALTER TABLE `rectifier` DISABLE KEYS */;
/*!40000 ALTER TABLE `rectifier` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.signals
DROP TABLE IF EXISTS `signals`;
CREATE TABLE IF NOT EXISTS `signals` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `cpID` int(11) NOT NULL DEFAULT 0,
  `mtime` datetime DEFAULT NULL,
  `Name` varchar(15) DEFAULT NULL,
  `Value` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=146 DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.signals: ~32 rows (approximately)
/*!40000 ALTER TABLE `signals` DISABLE KEYS */;
/*!40000 ALTER TABLE `signals` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.temp
DROP TABLE IF EXISTS `temp`;
CREATE TABLE IF NOT EXISTS `temp` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `cpID` int(11) NOT NULL DEFAULT 0,
  `mtime` datetime DEFAULT NULL,
  `Env` float DEFAULT NULL,
  `Oil` float DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=175 DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.temp: ~75 rows (approximately)
/*!40000 ALTER TABLE `temp` DISABLE KEYS */;
/*!40000 ALTER TABLE `temp` ENABLE KEYS */;

-- Dumping structure for table cathodicdb.tp
DROP TABLE IF EXISTS `tp`;
CREATE TABLE IF NOT EXISTS `tp` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `cpID` int(11) NOT NULL DEFAULT 0,
  `mtime` datetime DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `Ripple` float DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8;

-- Dumping data for table cathodicdb.tp: ~75 rows (approximately)
/*!40000 ALTER TABLE `tp` DISABLE KEYS */;
/*!40000 ALTER TABLE `tp` ENABLE KEYS */;


-- Demo stations (synthetic). Pos_Top/Pos_Left are pixel positions on the main panel.
INSERT INTO `cpstations` (`cpID`, `Name`, `Caption`, `IP`, `Pos_Top`, `Pos_Left`, `Status`, `ChangeTime`) VALUES
	(0, 'MainPanel', '', '0.0.0.0', 0, 0, 0, NULL),
	(1, 'Station1', 'Station 1', '192.168.2.1', 200, 150, 0, NULL),
	(2, 'Station2', 'Station 2', '192.168.2.2', 260, 420, 0, NULL),
	(3, 'Station3', 'Station 3', '192.168.2.3', 380, 300, 0, NULL),
	(4, 'Station4', 'Station 4', '192.168.2.4', 450, 610, 0, NULL),
	(5, 'Station5', 'Station 5', '192.168.2.5', 520, 220, 0, NULL);

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;

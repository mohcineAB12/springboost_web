-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
-- Host: localhost    Database: springboot45y5d
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springboot45y5d`
--

/*!40000 DROP DATABASE IF EXISTS `springboot45y5d`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboot45y5d` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboot45y5d`;

--
-- Table structure for table `bozhu`
--

DROP TABLE IF EXISTS `bozhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bozhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `bozhuhao` varchar(200) NOT NULL COMMENT '博主号',
  `bozhuming` varchar(200) NOT NULL COMMENT '博主名',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `dianziyouxiang` varchar(200) DEFAULT NULL COMMENT '电子邮箱',
  `touxiang` varchar(200) DEFAULT NULL COMMENT '头像',
  `jianjie` longtext COMMENT '简介',
  PRIMARY KEY (`id`),
  UNIQUE KEY `bozhuhao` (`bozhuhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516176560 DEFAULT CHARSET=utf8 COMMENT='博主';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bozhu`
--

LOCK TABLES `bozhu` WRITE;
/*!40000 ALTER TABLE `bozhu` DISABLE KEYS */;
INSERT INTO `bozhu` VALUES (21,'2024-11-28 17:14:13','博主号1','博主名1','123456','男',1,'13823888881','773890001@qq.com','upload/bozhu_touxiang1.jpg','简介1'),(22,'2024-11-28 17:14:13','博主号2','博主名2','123456','男',2,'13823888882','773890002@qq.com','upload/bozhu_touxiang2.jpg','简介2'),(23,'2024-11-28 17:14:13','博主号3','博主名3','123456','男',3,'13823888883','773890003@qq.com','upload/bozhu_touxiang3.jpg','简介3'),(24,'2024-11-28 17:14:13','博主号4','博主名4','123456','男',4,'13823888884','773890004@qq.com','upload/bozhu_touxiang4.jpg','简介4'),(25,'2024-11-28 17:14:13','博主号5','博主名5','123456','男',5,'13823888885','773890005@qq.com','upload/bozhu_touxiang5.jpg','简介5'),(26,'2024-11-28 17:14:13','博主号6','博主名6','123456','男',6,'13823888886','773890006@qq.com','upload/bozhu_touxiang6.jpg','简介6'),(1648516176559,'2024-11-0201:09:36','222','胡吉进','222','男',36,'13612512514','65656@qq.com','upload/1648516199708.jpg','<p><strong style=\"background-color: rgb(244, 238, 238);\">进修者CS/AI学习社区博客系统</strong></p>');
/*!40000 ALTER TABLE `bozhu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bozhuwenzhang`
--

DROP TABLE IF EXISTS `bozhuwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bozhuwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wenzhangbiaoti` varchar(200) NOT NULL COMMENT '文章标题',
  `wenzhangfenlei` varchar(200) NOT NULL COMMENT '文章分类',
  `tupian` varchar(200) DEFAULT NULL COMMENT '图片',
  `bozhuhao` varchar(200) DEFAULT NULL COMMENT '博主号',
  `bozhuming` varchar(200) DEFAULT NULL COMMENT '博主名',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `jianshu` longtext COMMENT '简述',
  `wenzhangneirong` longtext COMMENT '文章内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516330630 DEFAULT CHARSET=utf8 COMMENT='博主文章';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bozhuwenzhang`
--

LOCK TABLES `bozhuwenzhang` WRITE;
/*!40000 ALTER TABLE `bozhuwenzhang` DISABLE KEYS */;
INSERT INTO `bozhuwenzhang` VALUES (41,'2024-11-28 17:14:13','文章标题1','文章分类1','upload/bozhuwenzhang_tupian1.jpg','博主号1','博主名1','2024-11-0201:14:13','简述1','文章内容1',1,1,'2024-11-0201:14:13',1),(42,'2024-11-28 17:14:13','文章标题2','文章分类2','upload/bozhuwenzhang_tupian2.jpg','博主号2','博主名2','2024-11-0201:14:13','简述2','文章内容2',2,2,'2024-11-0209:10:12',4),(43,'2024-11-28 17:14:13','文章标题3','文章分类3','upload/bozhuwenzhang_tupian3.jpg','博主号3','博主名3','2024-11-0201:14:13','简述3','文章内容3',3,3,'2024-11-0209:09:45',5),(44,'2024-11-28 17:14:13','文章标题4','文章分类4','upload/bozhuwenzhang_tupian4.jpg','博主号4','博主名4','2024-11-0201:14:13','简述4','文章内容4',4,4,'2024-11-0201:14:13',4),(45,'2024-11-28 17:14:13','文章标题5','文章分类5','upload/bozhuwenzhang_tupian5.jpg','博主号5','博主名5','2024-11-0201:14:13','简述5','文章内容5',5,5,'2024-11-0201:14:13',5),(46,'2024-11-28 17:14:13','文章标题6','文章分类6','upload/bozhuwenzhang_tupian6.jpg','博主号6','博主名6','2024-11-0201:14:13','简述6','文章内容6',6,6,'2024-11-0201:14:13',6),(1648516330629,'2024-11-0201:12:10','深圳欢乐谷','旅游','upload/1648516318059.jpg','222','胡吉进','2024-11-0209:11:44','进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学','<p><strong style=\"background-color: rgb(244, 238, 238);\">进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学</strong><img src=\"http://localhost:8080/springboot45y5d/upload/1648516323227.jpg\"><img src=\"http://localhost:8080/springboot45y5d/upload/1648516325825.jpg\"><img src=\"http://localhost:8080/springboot45y5d/upload/1648516328706.jpg\"><strong style=\"background-color: rgb(244, 238, 238);\">进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学</strong></p>',1,0,'2024-11-0209:14:00',7);
/*!40000 ALTER TABLE `bozhuwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/1648516279249.jpg'),(2,'picture2','upload/picture2.jpg'),(3,'picture3','upload/picture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussbozhuwenzhang`
--

DROP TABLE IF EXISTS `discussbozhuwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussbozhuwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516349870 DEFAULT CHARSET=utf8 COMMENT='博主文章评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussbozhuwenzhang`
--

LOCK TABLES `discussbozhuwenzhang` WRITE;
/*!40000 ALTER TABLE `discussbozhuwenzhang` DISABLE KEYS */;
INSERT INTO `discussbozhuwenzhang` VALUES (71,'2024-11-28 17:14:13',1,1,'用户名1','评论内容1','回复内容1'),(72,'2024-11-28 17:14:13',2,2,'用户名2','评论内容2','回复内容2'),(73,'2024-11-28 17:14:13',3,3,'用户名3','评论内容3','回复内容3'),(74,'2024-11-28 17:14:13',4,4,'用户名4','评论内容4','回复内容4'),(75,'2024-11-28 17:14:13',5,5,'用户名5','评论内容5','回复内容5'),(76,'2024-11-28 17:14:13',6,6,'用户名6','评论内容6','回复内容6'),(1648516349869,'2024-11-0201:12:29',1648516330629,1648516147126,'111','22','3333');
/*!40000 ALTER TABLE `discussbozhuwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` varchar(200) NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516270328 DEFAULT CHARSET=utf8 COMMENT='系统公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES 
(61,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture1.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(62,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture2.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(63,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture3.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(64,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture4.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(65,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture5.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(66,'2024-11-21 17:14:13','CCF会议截稿deadine','CCF会议截稿deadine','upload/news_picture6.jpg','<p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p><p>2024年CCF会议截稿信息</p>'),
(1648516270327,'2024-11-02 11:51:09','进修者CS/AI学习社区博客系统 06/11/2024 东北大学','进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学','upload/1648516260253.jpg','<p>进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学<img src=\"http://localhost:8080/springboot45y5d/upload/1648516267215.jpg\">进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学进修者CS/AI学习社区博客系统 06/11/2024 东北大学</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) NOT NULL COMMENT '收藏图片',
  `type` varchar(200) DEFAULT '1' COMMENT '类型(1:收藏,21:赞,22:踩)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516355070 DEFAULT CHARSET=utf8 COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1648516211464,'2024-11-0201:10:10',1648516176559,42,'bozhuwenzhang','文章标题2','upload/bozhuwenzhang_tupian2.jpg','1',NULL),(1648516345412,'2024-11-0201:12:25',1648516147126,1648516330629,'bozhuwenzhang','深圳欢乐谷','upload/1648516318059.jpg','21',NULL),(1648516355069,'2024-11-0201:12:34',1648516147126,1648516330629,'bozhuwenzhang','深圳欢乐谷','upload/1648516318059.jpg','1',NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1648516176559,'222','bozhu','博主','php4yxi2ey25s6tkpczx6hdde4vc0nxx','2024-11-0201:09:44','2024-11-0202:13:39'),(2,1,'abo','users','管理员','oxbnw1i2t0zjan00ha1wsbpno8o62hgy','2024-11-0201:10:27','2024-11-0202:10:28'),(3,1648516147126,'111','yonghu','用户','5bfk258ix8cnvkbsiw3cg5lpkcz35dvk','2024-11-0201:12:17','2024-11-0202:13:59');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'abo','abo','管理员','2024-11-28 17:14:13');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wenzhangfenlei`
--

DROP TABLE IF EXISTS `wenzhangfenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wenzhangfenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wenzhangfenlei` varchar(200) NOT NULL COMMENT '文章分类',
  PRIMARY KEY (`id`),
  UNIQUE KEY `wenzhangfenlei` (`wenzhangfenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516245925 DEFAULT CHARSET=utf8 COMMENT='文章分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wenzhangfenlei`
--

LOCK TABLES `wenzhangfenlei` WRITE;
/*!40000 ALTER TABLE `wenzhangfenlei` DISABLE KEYS */;
INSERT INTO `wenzhangfenlei` VALUES (31,'2024-11-28 17:14:13','文章分类1'),(32,'2024-11-28 17:14:13','文章分类2'),(33,'2024-11-28 17:14:13','文章分类3'),(34,'2024-11-28 17:14:13','文章分类4'),(35,'2024-11-28 17:14:13','文章分类5'),(36,'2024-11-28 17:14:13','文章分类6'),(1648516245924,'2024-11-0201:10:45','旅游');
/*!40000 ALTER TABLE `wenzhangfenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(200) NOT NULL COMMENT '用户名',
  `xingming` varchar(200) NOT NULL COMMENT '姓名',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `shoujihao` varchar(200) DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuming` (`yonghuming`)
) ENGINE=InnoDB AUTO_INCREMENT=1648516147127 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2024-11-28 17:14:12','用户名1','姓名1','123456','男',1,'13823888881'),(12,'2024-11-28 17:14:12','用户名2','姓名2','123456','男',2,'13823888882'),(13,'2024-11-28 17:14:12','用户名3','姓名3','123456','男',3,'13823888883'),(14,'2024-11-28 17:14:12','用户名4','姓名4','123456','男',4,'13823888884'),(15,'2024-11-28 17:14:12','用户名5','姓名5','123456','男',5,'13823888885'),(16,'2024-11-28 17:14:12','用户名6','姓名6','123456','男',6,'13823888886'),(1648516147126,'2024-11-0201:09:07','111','胡月','111','女',36,'13612512514');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-11 17:11:33

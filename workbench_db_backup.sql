-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: workbench_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.4

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ai_messages`
--

DROP TABLE IF EXISTS `ai_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_id` int NOT NULL,
  `role` varchar(20) DEFAULT NULL,
  `content` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_messages`
--

LOCK TABLES `ai_messages` WRITE;
/*!40000 ALTER TABLE `ai_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `ai_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_sessions`
--

DROP TABLE IF EXISTS `ai_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_sessions`
--

LOCK TABLES `ai_sessions` WRITE;
/*!40000 ALTER TABLE `ai_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `ai_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_issues`
--

DROP TABLE IF EXISTS `customer_issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_issues` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int NOT NULL COMMENT '所属用户id',
  `customer_name` varchar(128) NOT NULL COMMENT '客户/项目名称',
  `issue_title` varchar(256) NOT NULL COMMENT '问题简短标题',
  `issue_content` text COMMENT '问题详细描述、客户原话、故障现象',
  `handle_solution` text COMMENT '处理方案、临时规避、已经做的操作',
  `remark` text COMMENT '补充备注，比如现场环境、版本信息',
  `status` varchar(32) DEFAULT 'pending' COMMENT 'pending待处理｜processing处理中｜solved已解决｜closed已关闭',
  `priority` varchar(16) DEFAULT '中' COMMENT '优先级：高/中/低',
  `related_task_id` int DEFAULT NULL COMMENT '关联任务id',
  `is_deleted` tinyint DEFAULT '0' COMMENT '软删除 0正常 1删除(回收站)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客户实施问题反馈记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_issues`
--

LOCK TABLES `customer_issues` WRITE;
/*!40000 ALTER TABLE `customer_issues` DISABLE KEYS */;
INSERT INTO `customer_issues` VALUES (3,1,'江苏仁欣环保科技有限公司破产清算案/债权人会议','直播声音杂乱','现场大法庭，声音嘈杂','obs排查设置，查看除了小蜜蜂收音以外的其他声音通道是否禁用（禁用）。排查设置里小蜜蜂收音量，将收音调整至90%则解决问题','现场为大法庭，回音太长','solved','高',NULL,0,'2026-08-21 10:40:08','2026-08-21 10:45:08');
/*!40000 ALTER TABLE `customer_issues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notes`
--

DROP TABLE IF EXISTS `notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT '0' COMMENT '所属用户',
  `title` varchar(200) NOT NULL COMMENT '笔记标题',
  `content` longtext COMMENT '笔记详细内容',
  `category` varchar(50) DEFAULT '工作模板' COMMENT '笔记分类',
  `is_deleted` tinyint DEFAULT '0' COMMENT '软删除：0正常 1回收站',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes`
--

LOCK TABLES `notes` WRITE;
/*!40000 ALTER TABLE `notes` DISABLE KEYS */;
INSERT INTO `notes` VALUES (4,1,'会议配置','1.会议名称 【答：          】\n2.签到时间（开启时间--结束时间）【答：          】#请精确到xx时xx分\n3.表决时间（开启时间--结束时间）【答：          】#请精确到xx时xx分\n4.异议和提问通道是否需要开启（开启时间--结束时间及提交次数）【答：        】\n5.签到未表决是否视为同意【答：    】\n6.签到、表决页面是否显示债权金额【答：    】\n7.债权人投票“同意”或者“反对”，是否设置“弃权”选项【答：     】\n8.会议投票表决事项（投票方案）名称：【答：          】\n9.计票方式（哪些分组哪些确认状态可以投票）：【答：          】\n10.会议资料是否让债权人下载 【答：          】\n11.直播回放是否让债权人观看 【答：          】\n备注：如上面的功能并不能满足本次会议需求，咱们可以再沟通，我给出来的是基础常见配置','工作模板',1,'2026-08-17 15:17:49','2026-10-09 10:50:34'),(5,1,'案件信息','客户信息反馈：\n需要开通的案件：XXX有限公司破产清算案；\n主审法院：XXX人民法院；\n主审法官：\n案件案号：（2021）XX号\n破产管理人所在机构名称：会计师事务所名称或律所名称\n破产管理人联系人：您的姓名\n破产管理人联系电话：\n开会时间：XX年XX月XX日XX午XX时XX分\n预计参会的债权人数：XX人\n第几次债权人会议：\n是否需要工程师到现场支持会议：','工作模板',1,'2026-08-17 15:18:22','2026-10-09 10:50:38'),(6,1,'短信模板-入会通知','尊敬的债权人: 阿里破产管理平台受管理人委托向各债权人发送会议通知，张家界宝峰大酒店有限公司破产清算转重整案第一次债权人会议预将于2026年8月14日下午15：00以网络直播形式召开。请各债权人及时点击链接提前进行签到、投票和查看会议资料，并在 2026年8月14日下午15：00再次点击链接收看直播。会议链接： https://pmbankruptcy.taobao.com/u/0TY2QLb1iS \n参会公告：https://pmbankruptcy.taobao.com/s/Hnpxb7wiL2\n参会指引:https://pmbankruptcy.taobao.com/s/mAnTTv4i5p','工作模板',1,'2026-08-17 15:19:54','2026-10-09 10:50:48'),(7,1,'短信模板-通用','XXX有限公司破产清算案第X次债权人会议将于2026年0X月0X日0X点X0分开始，债权人可于0X点X0分开始进行签到。请点击会议链接参会，按时完成签到、查阅会议资料、观看直播、投票。 \n会议链接：https://pmbankru\n参会指引:  https://huodong.taobao.com/wow/pm/default/nchannel/feada8','工作模板',1,'2026-08-17 15:20:22','2026-10-09 10:50:52'),(8,1,'短信模板-债权变更通知','郓城东星新能源有限公司第一次债权人会议将于2026年8月24日上午9时30分召开。线上平台：阿里破产管理平台。债权人拟委托代理人或拟变更先前委托的代理人的，请于8月9日前向管理人提交书面授权委托书。 入会链接将在会前以短信形式发至债权人手机上，请各位债权人及时查收。参会指引：https://pmbankruptcy.taobao.com/s/FnPiI3Wfm4','工作模板',1,'2026-08-17 15:20:57','2026-10-09 10:50:13'),(9,1,'新版阿里破产管理平台登入地址-管理人端','新版阿里破产管理平台登录地址：\nhttps://pmsaas.taobao.com/bankruptcy/law#/case-management/all-case\n麻烦您登陆破产管理平台，确认系统管理人权限已经生效。使用电脑浏览器打开此地址，通过申请的手机号校验验证码登陆。后续会议的直播、签到和投票详情都可以在平台内查看下载','工作模板',1,'2026-08-21 10:12:38','2026-10-09 10:50:28'),(10,1,'会议通知','尊敬的债权人：阿里破产管理平台受管理人委托向各债权人发送会议通知，XX公司破产案第X次债权人会议将于202X年XX月XX日X午X点召开。在本次会议召开前，平台还将另行发送会议链接，届时请各债权人及时点击链接进行签到和查看会议资料，并在会议时间通过再次点击链接收看会议直播。参会指引:  https://huodong.taobao.com/wow/pm/default/nchannel/feada8','工作模板',1,'2026-09-17 13:35:06','2026-10-09 10:50:24'),(11,1,'关于回复改票话术','债权人是不能自行改票，改票只有两种途径1、管理人授权系统直接进行改单票结果，有改票说明回存系统留存证。2、管理人确定可以给重新更新状态让债权人重新签到投票。','常用话术',1,'2026-09-18 14:08:22','2026-10-09 10:50:18');
/*!40000 ALTER TABLE `notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT '0' COMMENT '所属用户',
  `title` varchar(200) NOT NULL COMMENT '任务标题',
  `content` text COMMENT '任务详细描述',
  `task_date` date DEFAULT NULL COMMENT '计划日期（每日计划）',
  `end_date` date DEFAULT NULL COMMENT '任务结束日期（项目制）',
  `start_time` time DEFAULT NULL COMMENT '日程开始时间',
  `end_time` time DEFAULT NULL COMMENT '日程结束时间',
  `category` varchar(50) DEFAULT '其他' COMMENT '任务分类：工作/学习/生活/其他',
  `priority` varchar(20) DEFAULT '中' COMMENT '优先级：高/中/低',
  `status` varchar(20) DEFAULT '待办' COMMENT '状态：待办/进行中/已完成/已取消',
  `is_finished` tinyint DEFAULT '0' COMMENT '兼容旧版：0未完成 1已完成',
  `is_deleted` tinyint DEFAULT '0' COMMENT '软删除：0正常 1回收站',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (1,1,'中医附一项目每日巡检','（本设备识别码：156100410   长期验证码：839owl）、月度巡检（每月8号）','2026-08-17',NULL,'00:00:00',NULL,'工作','高','已完成',1,1,'2026-08-17 14:57:51'),(2,1,'张家界宝峰大酒店有限公司破产清算转重整案','收回合同',NULL,NULL,NULL,NULL,'工作','高','已完成',1,1,'2026-08-17 15:04:20'),(3,1,'湖北德荃绿谷产业园开发有限公司第四次债权人会议','（8月21日上午10：30开会）','2026-08-17','2026-08-21','10:30:00','12:00:00','工作','中','已完成',1,1,'2026-08-17 15:22:21'),(4,1,'天门双赢置业投资有限公司第六次债权人会议','8月21日上午10：00开会','2026-08-17','2026-08-21','10:00:00','12:00:00','工作','中','已完成',1,1,'2026-08-17 15:43:55'),(5,1,'郓城东星新能源有限公司破产清算案','（8月24日上午9点30开会）','2026-08-17','2026-08-24','09:30:00','12:00:00','工作','高','已完成',1,1,'2026-08-17 15:45:00'),(6,1,'江苏仁欣环保科技有限公司破产清算案','现场技术支持','2026-08-20','2026-08-21','16:00:00','12:00:00','工作','高','已完成',1,1,'2026-08-17 15:46:12'),(7,1,'内蒙古宁城首鑫源','刻盘快递','2026-08-17','2026-08-17','13:08:00','16:08:00','工作','中','已完成',1,1,'2026-08-17 16:08:29'),(8,2,'26.8.19log','1、山西华隆昌实业集团有限公司破产清算案\n2、中医附一日巡检；\n3、VPN使用注意事项、clash小蓝猫、codex；\n4、','2026-08-19','2026-08-19','08:38:00','17:39:00','工作','中','待办',0,0,'2026-08-19 09:10:30'),(9,1,'安全生产系统产品培训视频','观看培训视频','2026-08-24','2026-08-24',NULL,NULL,'工作','中','已完成',1,1,'2026-08-21 09:44:59'),(10,1,'德轮橡胶股份有限公司破产清算案：现场技术支持','出发定远县人民法院现场直播','2026-08-25','2026-08-26','12:51:00','17:51:00','工作','中','已完成',1,1,'2026-08-21 09:51:59'),(11,1,'沈阳和美妇产医院有限公司第三次债权人会议 ','债权人数据导入、会议配置','2026-09-01','2026-09-01','13:30:00','17:00:00','工作','高','已完成',1,1,'2026-08-21 12:08:10'),(12,1,'安生4a配置培训视频','学习并产出笔记','2026-08-28','2026-08-28',NULL,NULL,'学习','高','已完成',1,1,'2026-08-28 11:59:16'),(13,1,'安生两票管理培训视频','观看并产出笔记','2026-08-31','2026-08-31',NULL,NULL,'学习','中','已取消',0,1,'2026-08-28 12:00:03'),(14,1,'安生缺陷、工单、日计划、设备定期工作培训视频','观看并产出笔记','2026-09-03','2026-09-04',NULL,NULL,'学习','中','已完成',1,1,'2026-08-28 12:01:46'),(15,1,'安生运行管理培训视频','观看并产出笔记','2026-09-07','2026-09-11',NULL,NULL,'学习','中','进行中',0,1,'2026-08-28 12:02:25'),(16,1,'找翔哥借安生账号','',NULL,NULL,NULL,NULL,'其他','中','已取消',0,1,'2026-08-28 12:03:38'),(17,1,'万合胶业公司破产财产分配方案二次表决','在8月31日星期一8点55的时候提醒所有债权人进行表决项表决（已提醒），9月4号下午5点结束前发截图','2026-08-31','2026-09-04','08:55:00','08:00:00','工作','高','已完成',1,1,'2026-08-28 13:43:36'),(18,1,'昊正公司及润盈公司第一次债权人会议','会前短信通知、会议配置、入会通知、直播视频素材','2026-08-31','2026-09-17',NULL,NULL,'工作','中','已完成',1,1,'2026-09-01 11:27:33'),(19,1,'内蒙古航天能源有限公司破产重整案','数据导入，会议配置，短信发送','2026-09-01','2026-09-16','16:40:00','15:00:00','工作','中','已完成',1,1,'2026-09-01 16:40:46'),(20,1,'学习组态项目','组态设计器的使用，js代码，html文本语言等','2026-09-14','2026-09-30',NULL,NULL,'工作','中','进行中',0,1,'2026-09-03 16:57:41'),(21,1,'山东恒星股份有限公司破产清算案','短信、债权人数据、会议配置','2026-09-04','2026-09-21',NULL,NULL,'工作','中','进行中',0,1,'2026-09-04 10:43:27'),(22,1,'内蒙古秋实生物有限公司破产重整案','开通权限、债权人数据、会议配置、入会短信、会议资料','2026-09-07','2026-09-14',NULL,NULL,'工作','高','已完成',1,1,'2026-09-07 10:24:02'),(23,1,'延边春雷生物药业有限公司破产清算案','第七次债权人会议，债权人数据旧表转新表，会议配置','2026-09-09','2026-09-10',NULL,NULL,'工作','高','已完成',1,1,'2026-09-09 17:35:46'),(26,1,'债权会议出差注意事项','1、跟法院确认是否会开法院自带音响\n2、确认是否可以拉网线\n3、确认充电口位置\n4、确认法庭是否有WiFi',NULL,NULL,NULL,NULL,'工作','高','进行中',0,1,'2026-09-17 15:48:32'),(27,1,'建德大梁实业有限公司破产重整案','短信发送、债权人数据、会议配置','2026-09-18','2026-09-23',NULL,'14:30:00','工作','中','进行中',0,1,'2026-09-18 09:16:58'),(28,5,'shai','来了','2026-09-20','2026-09-20','17:59:00','17:59:00','工作','中','待办',0,0,'2026-09-20 17:59:19');
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(255) NOT NULL COMMENT '加密密码',
  `nickname` varchar(50) DEFAULT '用户' COMMENT '昵称',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'zhongjian','scrypt:32768:8:1$f16I1sv41H9Fn589$424ab90e5b511bcebaa5fdf491c1cdbfbfef68398e15bac10eebaf9767a66495c90393f2476e42f5d185be11bf9d6ef17c012201671fdd1966e7027aa8538be9','钟健','2026-08-17 16:02:07'),(2,'ningzuowu','scrypt:32768:8:1$cMeFdZ4dNgwX2QA7$457c1b0cec6cac3c66fb670c78c630f6ce1dae3db1b54604928787c436bfca4cba3dab81fec07c5f4e1c71d009c7988406c7182329222daa9659ce6a371a1cb6','宁作吾','2026-08-19 09:07:27'),(3,'宁作吾','scrypt:32768:8:1$PjZKg5tFzaAgk183$b9ed685441185181ac724e59a075df44a09f8d5a9377437730032ff258ebcaf7172d4ad62fa2c1c6bc043fc2e71c931918bd76cd70555dddd692f003c54f8783','宁作吾','2026-08-28 11:34:44'),(4,'9217','scrypt:32768:8:1$eJwXimNgv27pR29a$67617c93abf7de2d046bfec356abf40b7234fc4aec8a11c44fe2ca923390648b635b721394926df2069e3b7ae8d22294a5fc4937e67d3b1285f5073dae698204','9217','2026-09-10 11:08:23'),(5,'shai','scrypt:32768:8:1$YWsKrYAD08kaHH2V$8ca95865b888ca25a2e5e9250da4904f757328de86fe6c95b7154961545ee857387749133b6c3d9aa0a3b03a8e5b27548f8a595f28c22a387de9dcc9292b6599','shai','2026-09-20 17:58:37');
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

-- Dump completed on 2026-10-13  9:58:41

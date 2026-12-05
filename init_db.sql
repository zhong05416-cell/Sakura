-- workbench_db 建表结构导出
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS `ai_messages`;
CREATE TABLE `ai_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_id` int NOT NULL,
  `role` varchar(20) DEFAULT NULL,
  `content` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `ai_sessions`;
CREATE TABLE `ai_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `customer_issues`;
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

DROP TABLE IF EXISTS `notes`;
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

DROP TABLE IF EXISTS `tasks`;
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
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(255) NOT NULL COMMENT '加密密码',
  `nickname` varchar(50) DEFAULT '用户' COMMENT '昵称',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=1;
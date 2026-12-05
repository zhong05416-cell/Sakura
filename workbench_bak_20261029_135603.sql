-- workbench_db backup 2026-10-29 13:56:03.786050
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS ai_messages;
CREATE TABLE `ai_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_id` int NOT NULL,
  `role` varchar(20) DEFAULT NULL,
  `content` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (1,1,'user','你好','2026-10-29 13:28:15');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (2,1,'assistant','你好！我可以帮你优化话术、生成任务模板、整理日程或提升工作效率。有什么需要处理的吗？','2026-10-29 13:28:17');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (3,2,'user','杭州好玩吗','2026-10-29 13:29:11');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (4,2,'assistant','杭州很好玩，属于“风景+文化+城市便利”都很均衡的旅游城市，适合短途游、情侣游、亲子游和第一次来江南的人。

**推荐玩法：**
- **西湖核心区**：断桥、苏堤、雷峰塔、花港观鱼、游船  
- **灵隐寺/飞来峰**：适合祈福、看古迹、感受山林氛围  
- **西溪湿地**：适合慢游、坐船、拍照  
- **河坊街/南宋御街**：适合晚上逛吃  
- **龙井村/梅家坞**：喝茶、看茶园，体验杭州慢生活  
- **钱塘江/城市阳台**：适合看夜景和灯光秀  

**最佳季节：**
- **3—5月**：春暖花开，西湖最舒服  
- **9—11月**：天气凉爽，桂花季很值得  
- 夏天偏热，节假日人会比较多  

**简短结论：**  
如果你喜欢自然风光、历史文化、慢节奏城市氛围，杭州很值得去；如果只是追求强刺激型游乐项目，可能会觉得偏“温和”。','2026-10-29 13:29:20');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (5,2,'user','你好','2026-10-29 13:29:28');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (6,2,'assistant','你好！有什么我可以帮你的吗？','2026-10-29 13:29:31');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (7,2,'user','杭州好玩吗','2026-10-29 13:30:51');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (8,2,'assistant','杭州很好玩，适合喜欢自然风光、历史文化和慢节奏旅行的人。

**值得去的地方：**
- 西湖：断桥、苏堤、雷峰塔、游船  
- 灵隐寺：祈福、古刹、山林景观  
- 西溪湿地：坐船、拍照、休闲游  
- 龙井村/梅家坞：喝茶、看茶园  
- 河坊街：逛吃、体验老城氛围  

**最佳时间：**
3—5月、9—11月最舒服。

**结论：**  
杭州很适合短途游、情侣游、亲子游和第一次体验江南的人；整体偏风景人文型，不是强刺激游乐型城市。','2026-10-29 13:30:57');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (9,2,'user','帮我写一份简洁的今日工作日报，包含三个部分：1. 今日完成事项（3-5条）2. 明日工作计划3. 需要协助或反馈的问题请用简洁的 bullet point 格式，语言专业干练。','2026-10-29 13:32:52');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (10,2,'assistant','**今日工作日报**

**1. 今日完成事项**
- 完成 [项目/任务名称] 的 [具体内容]，已输出阶段性成果  
- 跟进 [事项/客户/需求]，确认关键信息与执行节点  
- 整理并更新 [文档/数据/流程]，确保信息同步  
- 协同 [部门/同事] 推进 [事项]，明确后续分工  
- 处理日常事务及临时支持需求，保障业务正常运转  

**2. 明日工作计划**
- 继续推进 [项目/任务名称]，完成 [下一步动作]  
- 跟进 [待办事项]，确认进展并闭环  
- 梳理 [资料/数据/方案]，为后续决策提供依据  
- 与相关方沟通 [事项]，对齐目标与时间安排  

**3. 需要协助或反馈的问题**
- 需 [领导/同事/部门] 确认 [事项/方案/节点]  
- 需协调 [资源/权限/信息]，以便推进后续工作  
- 暂无其他阻塞项，如有变化将及时同步','2026-10-29 13:33:00');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (11,2,'user','# 工作台项目（Flask + MySQL）云端部署指南适用：阿里云轻量应用服务器 / Ubuntu 22.04 / 2核2G项目路径（本地）：D:\\workbench云端目标路径：/opt/workbench---## 0. 购买后你会得到什么- 公网 IP（形如 47.xx.xx.xx）- root 密码（购买时设置，或控制台"重置密码"）- 登录阿里云控制台 → 轻量服务器 → 详情页，先在「防火墙」里放行端口：  - 22（SSH，默认一般已放行）  - 80（HTTP 网页）——若未备案，可改用 8080 等端口，同样放行---## 1. 连接服务器（Windows 上操作）打开 PowerShell，输入：```bashssh root@你的公网IP```首次输入 yes，再粘贴 root 密码（输入时屏幕不显示，正常现象），回车即可进入服务器。> 这一步你也可以直接把 IP 和密码发给我，由我远程连上去执行后面所有命令，你不用自己操作。---## 2. 安装基础环境（在服务器上执行）```bashapt update && apt upgrade -yapt install -y python3 python3-venv python3-pip mysql-server nginx```说明：Python 跑 Flask、MySQL 存数据、Nginx 做对外转发。---## 3. 配置 MySQL 并建库启动并安全初始化：```bashsystemctl enable --now mysqlmysql_secure_installation```进入 MySQL 建库建用户（把下面的 `换成强密码` 改成你自己的密码）：```bashmysql -u root -p``````sqlCREATE DATABASE workbench_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;CREATE USER \'workbench\'@\'localhost\' IDENTIFIED BY \'换成强密码\';GRANT ALL ON workbench_db.* TO \'workbench\'@\'localhost\';FLUSH PRIVILEGES;EXIT;```导入建表结构（先把本地的 init_db.sql 传到服务器 /opt/workbench/ 下）：```bashmysql -u root -p workbench_db < /opt/workbench/init_db.sql```导入后会看到 6 张表：users、tasks、notes、customer_issues、ai_sessions、ai_messages。---## 4. 上传代码在本地 PowerShell（不是服务器里）执行，把项目传上去：```bashscp -r D:\\workbench root@你的公网IP:/opt/workbench```> 排除 .venv、__pycache__、.idea 这类本机文件（云端会重建虚拟环境）。---## 5. 安装 Python 依赖（在服务器上）```bashcd /opt/workbenchpython3 -m venv .venv. .venv/bin/activatepip install -r requirements.txt```---## 6. 修改云端配置编辑 `/opt/workbench/config.py`：```pythonDB_HOST = "127.0.0.1"DB_USER = "workbench"DB_PASSWORD = "第3步你设的强密码"DB_NAME = "workbench_db"DB_PORT = 3306AI_API_KEY = "保留你现有的百炼密钥"AI_BASE_URL = "https://dashscope.aliyuncs.com/compatible-mode/v1"```编辑 `/opt/workbench/app.py` 最后两行，关闭调试模式：```pythonif __name__ == \'__main__\':    app.run(host=\'127.0.0.1\', port=5000)```同时把 `app.secret_key = \'workbench_secret_key_2026\'` 改成一段随机字符串（生产环境不要用默认值）。---## 7. 用 Gunicorn 启动并设为开机自启新建服务文件 `/etc/systemd/system/workbench.service`：```ini[Unit]Description=Workbench FlaskAfter=network.target mysql.service[Service]WorkingDirectory=/opt/workbenchExecStart=/opt/workbench/.venv/bin/gunicorn -w 2 -b 127.0.0.1:5000 app:appRestart=alwaysUser=www-data[Install]WantedBy=multi-user.target```启动并设开机自启：```bashsystemctl daemon-reloadsystemctl enable --now workbenchsystemctl status workbench   # 看到 active (running) 即成功```---## 8. 配置 Nginx 反向代理新建 `/etc/nginx/conf.d/workbench.conf`：```nginxserver {    listen 80;    server_name _;    location / {        proxy_pass http://127.0.0.1:5000;        proxy_set_header Host $host;        proxy_set_header X-Real-IP $remote_addr;        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;    }}```检查并重载：```bashnginx -tsystemctl enable --now nginxsystemctl reload nginx```---## 9. 开放端口- 阿里云控制台「防火墙」放行 80（或你要用的 8080）- 服务器本机防火墙（如启用了 ufw）：```bashufw allow 80```---## 10. 验证上线浏览器打开：`http://你的公网IP/`- 能看到登录页 → 成功- 注册一个账号 → 登录 → 加个任务 → 点 AI 对话，确认数据库和 API 都通---## 常见问题| 现象 | 排查 ||---|---|| 浏览器打不开 | 控制台防火墙端口没放行；或 80 未备案，换 8080 || 502 Bad Gateway | Gunicorn 没起来：`systemctl status workbench` 看日志 || 登录报数据库错 | config.py 里 DB 密码和第 3 步不一致，或库名不对 || AI 不能用 | AI_API_KEY 是否保留正确，服务器能否访问 dashscope || 忘记密码 | `systemctl restart workbench` 重启服务 |## 安全提醒- MySQL 只允许本机连，不要在控制台对外开放 3306- config.py 里的数据库密码、API Key 不要提交到公开 Git 仓库- 80 端口长期对外建议在阿里云备案（免费，约 1-2 周）','2026-10-29 13:33:24');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (12,2,'assistant','已收到。整体方案可落地，但建议先修正以下 **4 个关键点**，避免部署时卡住：

### 需要修正的问题

- **执行顺序问题**
  - 第 3 步要求导入 `/opt/workbench/init_db.sql`，但第 4 步才上传项目代码。
  - 建议改为：先创建目录并上传 `init_db.sql`，或把“上传代码”提前到导入数据库之前。

- **Gunicorn 依赖需确认**
  - `requirements.txt` 中必须包含：
    ```txt
    gunicorn
    ```
  - 否则第 7 步服务无法启动。

- **Nginx 默认站点可能冲突**
  - Ubuntu 的 Nginx 默认站点通常监听 80。
  - 建议执行：
    ```bash
    rm -f /etc/nginx/sites-enabled/default
    nginx -t
    systemctl reload nginx
    ```

- **Gunicorn 运行用户权限**
  - 服务使用 `User=www-data`，需要确保其有权限访问 `/opt/workbench`：
    ```bash
    chown -R www-data:www-data /opt/workbench
    ```

---

### 建议优化后的部署顺序

1. 连接服务器  
2. 安装 Python / MySQL / Nginx  
3. 创建 `/opt/workbench` 目录  
4. 上传项目代码或至少上传 `init_db.sql`  
5. 初始化 MySQL 数据库并导入表结构  
6. 创建 Python 虚拟环境并安装依赖  
7. 修改 `config.py`、`app.py`  
8. 配置 systemd 服务  
9. 配置 Nginx 反向代理  
10. 开放端口并验证访问  

如果你需要，我可以继续帮你把这份内容整理成：  
- **客户可执行版部署手册**
- **一键部署 Shell 脚本**
- **部署排错 Checklist**','2026-10-29 13:33:52');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (13,3,'user','你好，你会什么','2026-10-29 13:40:52');
INSERT INTO ai_messages (id,session_id,role,content,created_at) VALUES (14,3,'assistant','你好！我可以帮你高效完成这些工作：

1. **优化表达话术**  
   - 润色沟通、汇报、通知、客服、销售、邮件话术  
   - 让表达更清晰、专业、有说服力

2. **生成任务模板**  
   - 待办清单、项目计划、会议纪要、复盘模板  
   - SOP、检查表、周报/日报模板

3. **整理日程安排**  
   - 帮你规划一天/一周工作安排  
   - 区分优先级，排出时间表和提醒事项

4. **辅助办公写作**  
   - 写通知、总结、方案、汇报材料  
   - 提炼重点、压缩长文、改写语气

5. **拆解问题与决策辅助**  
   - 分析目标、风险、资源、步骤  
   - 给出可执行的行动建议

你可以直接说：  
“帮我优化这句话”“帮我做一个项目计划”“帮我安排明天日程”“帮我写一封邮件”。','2026-10-29 13:40:59');
DROP TABLE IF EXISTS ai_sessions;
CREATE TABLE `ai_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO ai_sessions (id,user_id,title,created_at) VALUES (1,13,'新对话','2026-10-29 13:28:15');
INSERT INTO ai_sessions (id,user_id,title,created_at) VALUES (2,1,'新对话','2026-10-29 13:29:11');
INSERT INTO ai_sessions (id,user_id,title,created_at) VALUES (3,14,'新对话','2026-10-29 13:40:52');
DROP TABLE IF EXISTS custom_categories;
CREATE TABLE `custom_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `type` varchar(30) NOT NULL COMMENT 'task_category/note_category/issue_status/priority',
  `name` varchar(50) NOT NULL,
  `color` varchar(20) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `is_default` tinyint(1) DEFAULT '0',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_type` (`user_id`,`type`)
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (1,1,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (2,1,'task_category','学习','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (3,1,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (4,1,'task_category','其他','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (5,1,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (6,1,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (7,1,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (8,1,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (9,1,'note_category','其他','#64748b',5,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (10,1,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (11,1,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (12,1,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (13,1,'issue_status','已关闭',NULL,4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (14,1,'priority','高','#ef4444',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (15,1,'priority','中','#f59e0b',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (16,1,'priority','低','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (17,2,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (18,2,'task_category','学习','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (19,2,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (20,2,'task_category','其他','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (21,2,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (22,2,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (23,2,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (24,2,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (25,2,'note_category','其他','#64748b',5,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (26,2,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (27,2,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (28,2,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (29,2,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (30,2,'priority','高','#ef4444',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (31,2,'priority','中','#f59e0b',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (32,2,'priority','低','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (33,3,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (34,3,'task_category','学习','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (35,3,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (36,3,'task_category','其他','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (37,3,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (38,3,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (39,3,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (40,3,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (41,3,'note_category','其他','#64748b',5,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (42,3,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (43,3,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (44,3,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (45,3,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (46,3,'priority','高','#ef4444',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (47,3,'priority','中','#f59e0b',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (48,3,'priority','低','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (49,4,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (50,4,'task_category','学习','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (51,4,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (52,4,'task_category','其他','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (53,4,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (54,4,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (55,4,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (56,4,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (57,4,'note_category','其他','#64748b',5,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (58,4,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (59,4,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (60,4,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (61,4,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (62,4,'priority','高','#ef4444',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (63,4,'priority','中','#f59e0b',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (64,4,'priority','低','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (65,5,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (66,5,'task_category','学习','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (67,5,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (68,5,'task_category','其他','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (69,5,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (70,5,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (71,5,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (72,5,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (73,5,'note_category','其他','#64748b',5,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (74,5,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (75,5,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (76,5,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (77,5,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (78,5,'priority','高','#ef4444',1,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (79,5,'priority','中','#f59e0b',2,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (80,5,'priority','低','#10b981',3,1,'2026-10-28 15:05:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (82,9,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (83,9,'task_category','学习','#10b981',2,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (84,9,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (85,9,'task_category','其他','#64748b',4,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (86,9,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (87,9,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (88,9,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (89,9,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (90,9,'note_category','其他','#64748b',5,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (91,9,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (92,9,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (93,9,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (94,9,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (95,9,'priority','高','#ef4444',1,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (96,9,'priority','中','#f59e0b',2,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (97,9,'priority','低','#10b981',3,1,'2026-10-28 15:14:54');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (98,10,'task_category','工作','#3b82f6',1,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (99,10,'task_category','学习','#10b981',2,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (100,10,'task_category','生活','#f59e0b',3,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (101,10,'task_category','其他','#64748b',4,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (102,10,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (103,10,'note_category','常用话术','#10b981',2,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (104,10,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (105,10,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (106,10,'note_category','其他','#64748b',5,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (107,10,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (108,10,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (109,10,'issue_status','已解决','#10b981',3,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (110,10,'issue_status','已关闭','#64748b',4,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (111,10,'priority','高','#ef4444',1,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (112,10,'priority','中','#f59e0b',2,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (113,10,'priority','低','#10b981',3,1,'2026-10-28 15:15:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (114,1,'task_category','测试分类','#ff6600',5,0,'2026-10-28 15:36:18');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (125,11,'task_category','工作','#3b82f6',1,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (126,11,'task_category','学习','#10b981',2,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (127,11,'task_category','生活','#f59e0b',3,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (128,11,'task_category','其他','#64748b',4,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (129,11,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (130,11,'note_category','常用话术','#10b981',2,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (131,11,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (132,11,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (133,11,'note_category','其他','#64748b',5,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (134,11,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (135,11,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (136,11,'issue_status','已解决','#10b981',3,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (137,11,'issue_status','已关闭','#64748b',4,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (138,11,'priority','高','#ef4444',1,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (139,11,'priority','中','#f59e0b',2,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (140,11,'priority','低','#10b981',3,1,'2026-10-28 16:19:08');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (141,13,'task_category','工作','#3b82f6',1,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (142,13,'task_category','学习','#10b981',2,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (143,13,'task_category','生活','#f59e0b',3,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (144,13,'task_category','其他','#64748b',4,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (145,13,'note_category','工作模板','#3b82f6',1,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (146,13,'note_category','常用话术','#10b981',2,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (147,13,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (148,13,'note_category','生活备忘','#f59e0b',4,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (149,13,'note_category','其他','#64748b',5,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (150,13,'issue_status','待处理','#f59e0b',1,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (151,13,'issue_status','处理中','#3b82f6',2,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (152,13,'issue_status','已解决','#10b981',3,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (153,13,'issue_status','已关闭','#64748b',4,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (154,13,'priority','高','#ef4444',1,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (155,13,'priority','中','#f59e0b',2,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (156,13,'priority','低','#10b981',3,1,'2026-10-28 17:27:55');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (157,14,'task_category','工作','#3b82f6',1,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (158,14,'task_category','学习','#10b981',2,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (159,14,'task_category','生活','#f59e0b',3,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (160,14,'task_category','其他','#64748b',4,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (161,14,'note_category','工作模板','#3b82f6',1,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (162,14,'note_category','常用话术','#10b981',2,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (163,14,'note_category','学习笔记','#8b5cf6',3,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (164,14,'note_category','生活备忘','#f59e0b',4,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (165,14,'note_category','其他','#64748b',5,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (166,14,'issue_status','待处理','#f59e0b',1,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (167,14,'issue_status','处理中','#3b82f6',2,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (168,14,'issue_status','已解决','#10b981',3,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (169,14,'issue_status','已关闭','#64748b',4,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (170,14,'priority','高','#ef4444',1,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (171,14,'priority','中','#f59e0b',2,1,'2026-10-29 13:40:12');
INSERT INTO custom_categories (id,user_id,type,name,color,sort_order,is_default,create_time) VALUES (172,14,'priority','低','#10b981',3,1,'2026-10-29 13:40:12');
DROP TABLE IF EXISTS customer_issues;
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客户实施问题反馈记录表';
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (4,1,'双杰台布工业实施项目','平台功能','生产订单页面，导出的生产订单是业务订单的模板，且不支持导入。需要改成压延订单模板，且做一个EXCEl导入功能。','','','closed','中',NULL,1,'2026-10-13 10:51:12','2026-10-27 17:30:38');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (5,1,'双杰台布工业实施项目','平台功能','生产订单功能点进添加之后就没有内销类型了','问题复现，需求盘问','','solved','中',NULL,1,'2026-10-13 10:52:56','2026-10-14 16:41:48');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (6,1,'双杰台布工业实施项目','平台功能','生产产量工序界面，导出的报表中不显示当班人员和上下班时间。需要导出的Excel中需新增【当班人员】、【上班时间】、【下班时间】三个独立列。数据需与平板报工记录关联。若当天有换班（如白班/夜班），需显示对应班次的时间。','确认问题，复现步骤，盘问是否为工作需要还是平台体验','','closed','中',NULL,1,'2026-10-13 10:54:50','2026-10-27 17:30:41');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (7,1,'双杰台布工业实施项目','平台功能','生产订单页面，调用业务订单时需要填完币种、业务员、订单号等必填数据之后才能调用，需要改成调用业务订单后，以上数据按业务订单自动填充，同时，填充数据允许修改。','','','solved','中',NULL,1,'2026-10-13 10:55:55','2026-10-16 15:26:37');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (8,1,'双杰台布工业实施项目','平台功能','在人事管理里已经删除已离职人员的信息，但是在订单模块----生产/业务订单中的业务员下拉选择框中还存在已离职并删除员工','','','solved','中',NULL,1,'2026-10-13 10:58:35','2026-10-21 17:31:51');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (9,1,'双杰台布工业实施项目','财务系统','应收、应付模块不能固定币种，因为有时候发货客户说要用美元结账，但最后收货是用人民币结账','','','pending','低',NULL,0,'2026-10-22 14:31:16','2026-10-28 14:46:29');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (10,6,'阿里巴巴','登录页面卡死','用户反馈点击登录无响应',NULL,NULL,'pending','高',NULL,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (11,6,'腾讯云','数据导出慢','万条数据导出超时',NULL,NULL,'processing','中',NULL,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (12,6,'字节跳动','报表格式问题','日期列显示错位',NULL,NULL,'resolved','低',NULL,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO customer_issues (id,user_id,customer_name,issue_title,issue_content,handle_solution,remark,status,priority,related_task_id,is_deleted,create_time,update_time) VALUES (13,1,'双杰台布工业实施项目','平台功能','仓库发货直接调用产成品入库数据的','','','processing','中',NULL,0,'2026-10-28 14:46:16','2026-10-28 14:46:35');
DROP TABLE IF EXISTS notes;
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO notes (id,user_id,title,content,category,is_deleted,create_time,update_time) VALUES (12,1,'车间平板操作流程','一、打开平板（按压平板背后红色按钮）
二、登录软件（输入账号及密码）
三、点击印刷报工
四、点击上工，录入当班人员（人员必须录入）
五、选择生产产品，点击上级
六、生产完成后点击报工，输入生产卷数及米数，确认即可','学习笔记',0,'2026-10-13 11:03:09','2026-10-13 11:03:09');
INSERT INTO notes (id,user_id,title,content,category,is_deleted,create_time,update_time) VALUES (13,1,'超级管理员账号密码','账号：next
密码：AwElr4PU@61533','其他',0,'2026-10-14 08:40:27','2026-10-14 08:40:27');
INSERT INTO notes (id,user_id,title,content,category,is_deleted,create_time,update_time) VALUES (14,1,'正式环境地址-双杰','http://192.168.0.251:60169','其他',0,'2026-10-14 08:41:18','2026-10-14 08:42:01');
INSERT INTO notes (id,user_id,title,content,category,is_deleted,create_time,update_time) VALUES (15,1,'测试环境','https://gxrjnext.gnway.org:882/','其他',0,'2026-10-14 08:41:51','2026-10-14 08:41:51');
DROP TABLE IF EXISTS tasks;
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
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (8,2,'26.8.19log','1、山西华隆昌实业集团有限公司破产清算案
2、中医附一日巡检；
3、VPN使用注意事项、clash小蓝猫、codex；
4、','2026-08-19','2026-08-19','8:38:00','17:39:00','工作','中','待办',0,0,'2026-08-19 09:10:30','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (28,5,'shai','来了','2026-09-20','2026-09-20','17:59:00','17:59:00','工作','中','待办',0,0,'2026-09-20 17:59:19','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (29,1,'压延移动端系统实施','把新员工添加到系统，测试工业平板','2026-10-12','2026-10-21',NULL,NULL,'工作','高','已完成',1,1,'2026-10-13 10:38:56','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (30,1,'包装移动端系统实施','添加员工权限班组，测试工业平板','2026-10-12','2026-10-28',NULL,NULL,'工作','高','待办',0,0,'2026-10-13 10:41:29','2026-10-29 10:51:09');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (31,1,'分卷移动端系统实施','新增员工、班组权限，测试工业平板','2026-10-12','2026-10-29',NULL,NULL,'工作','高','已完成',1,1,'2026-10-13 10:42:11','2026-10-29 10:46:43');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (32,1,'仓库产品出入口初步流程','测试步骤，写文档，思维导图','2026-10-13','2026-10-13',NULL,NULL,'工作','高','已完成',1,1,'2026-10-13 10:44:47','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (33,1,'采购申请单审核步骤未完善版','测试步骤，写文档、思维导图','2026-10-15','2026-10-15',NULL,NULL,'工作','中','待办',0,0,'2026-10-13 10:47:19','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (34,1,'革新移动端班组、工序、员工绑定SOP','执行文档、思维导图','2026-10-14','2026-10-14',NULL,NULL,'工作','中','已完成',1,1,'2026-10-14 17:17:42','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (35,1,'梳理仓库管理员反馈的问题','整理成在线文档，判断问题是否合理','2026-10-16','2026-10-17',NULL,NULL,'工作','高','已完成',1,1,'2026-10-16 14:07:57','2026-10-28 14:38:01');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (36,1,'车间平板更新输入法','','2026-10-26','2026-10-26',NULL,NULL,'工作','高','已完成',1,1,'2026-10-24 13:37:48','2026-10-28 14:58:41');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (37,6,'完成项目需求文档','写详细需求','2026-10-28',NULL,NULL,NULL,'开发','高','进行中',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (38,6,'代码审查','review PR','2026-10-27',NULL,NULL,NULL,'开发','中','已完成',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (39,6,'周会纪要','整理会议要点','2026-10-26',NULL,NULL,NULL,'会议','低','已完成',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (40,6,'修复登录bug','解决issue#123','2026-10-25',NULL,NULL,NULL,'开发','高','已完成',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (41,6,'准备演示PPT','周五演示用','2026-10-29',NULL,NULL,NULL,'其他','中','待办',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (42,6,'客户电话回访','跟进合同','2026-10-24',NULL,NULL,NULL,'沟通','中','已完成',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (43,6,'更新接口文档','v2.0版本','2026-10-23',NULL,NULL,NULL,'文档','低','已完成',0,0,'2026-10-28 14:38:36','2026-10-28 14:38:36');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (44,1,'仓库问题跟踪','1、仓库反馈发货出库单不能超出上限出库','2026-10-29','2026-10-29',NULL,NULL,'工作','高','进行中',0,0,'2026-10-29 10:46:04','2026-10-29 10:46:04');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (45,1,'分卷车间问题跟踪','1、车间4个平板需要有认领工单界面
2、操作机台不能同时上工bug','2026-10-29','2026-10-29',NULL,NULL,'工作','高','进行中',0,0,'2026-10-29 10:48:12','2026-10-29 10:48:12');
INSERT INTO tasks (id,user_id,title,content,task_date,end_date,start_time,end_time,category,priority,status,is_finished,is_deleted,create_time,update_time) VALUES (46,1,'包装问题调研','1、车间工人工资问题
2、任务工序步骤问题','2026-10-29','2026-10-29',NULL,NULL,'工作','高','已完成',1,0,'2026-10-29 10:49:41','2026-10-29 13:07:41');
DROP TABLE IF EXISTS users;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(255) NOT NULL COMMENT '加密密码',
  `nickname` varchar(50) DEFAULT '用户' COMMENT '昵称',
  `avatar` varchar(50) DEFAULT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (1,'zhongjian','scrypt:32768:8:1$nmyBC1HEKR9QHatw$b0f46a6e25805a758962735b56855a88aafcbcc1db51cb7362cc2f0a51ceae226ed132573337484a0ad431ed09e22370de315b409f215d8973cbc759f87bb1af','钟健','钟','2026-08-17 16:02:07');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (2,'ningzuowu','scrypt:32768:8:1$cMeFdZ4dNgwX2QA7$457c1b0cec6cac3c66fb670c78c630f6ce1dae3db1b54604928787c436bfca4cba3dab81fec07c5f4e1c71d009c7988406c7182329222daa9659ce6a371a1cb6','宁作吾',NULL,'2026-08-19 09:07:27');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (3,'宁作吾','scrypt:32768:8:1$PjZKg5tFzaAgk183$b9ed685441185181ac724e59a075df44a09f8d5a9377437730032ff258ebcaf7172d4ad62fa2c1c6bc043fc2e71c931918bd76cd70555dddd692f003c54f8783','宁作吾',NULL,'2026-08-28 11:34:44');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (4,'9217','scrypt:32768:8:1$eJwXimNgv27pR29a$67617c93abf7de2d046bfec356abf40b7234fc4aec8a11c44fe2ca923390648b635b721394926df2069e3b7ae8d22294a5fc4937e67d3b1285f5073dae698204','9217',NULL,'2026-09-10 11:08:23');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (5,'shai','scrypt:32768:8:1$YWsKrYAD08kaHH2V$8ca95865b888ca25a2e5e9250da4904f757328de86fe6c95b7154961545ee857387749133b6c3d9aa0a3b03a8e5b27548f8a595f28c22a387de9dcc9292b6599','shai',NULL,'2026-09-20 17:58:37');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (6,'admintest','scrypt:32768:8:1$vugr83MUyAs7D6st$2178d993fe99228eef38d8e1fe7bbeddf38328bfd11c7a81b2c41fca8ee00a9a0bb2b757e5b8633aa8be86a1607f3a8457696e2b6433e90142e820ea7677f57c','Test',NULL,'2026-10-28 14:25:11');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (7,'testdash','scrypt:32768:8:1$CZwD50cMZLvZ1GLp$3fc52ec6b9a093361bdb264c3887d8af5f6f7c02e1ba06fc6bbbd9a21a521ec4521fa9d914a4e33bfba1f25de6b25996d2c9e412e358bde4085a66e0fc61f854','DashTest',NULL,'2026-10-28 14:38:16');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (8,'settest','scrypt:32768:8:1$wpgMZtTrbccCkmf3$af181c07b0d8c39f9a4459b8cfd6897371a91ed68a5033fcf843a5c26c12664ac71a04eacb21a86ad2c2570c97ec7ee8fc892b68b9b9b5c6debb6fe097e59641','新昵称','🧑','2026-10-28 15:13:08');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (9,'newtest','scrypt:32768:8:1$Tqa1XAVkAXj6fDd7$9869f32e552350efb7ef5c54be3311dd3676ca0c97f8e609ed0d10bc3414a965b9c22af2ed5f2be242f0e52c1eea21bb73720e5e9bcc415daf77c5a41376fd41','新测试',NULL,'2026-10-28 15:14:54');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (10,'brandnew_xyz_99','scrypt:32768:8:1$auUL4c0K2SWTGX19$e16e9734c2f75880e425e34694b28d05da02825010b83510617362ee5467b6d4020dae75475d52b86229ad924523b9af53dd903341eda83f2197907b77f09dbf','全新用户',NULL,'2026-10-28 15:15:18');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (11,'uitest2','scrypt:32768:8:1$O6hx7EMqHftrlwXL$548c92e6996b222f4a4e44e5e03a2b5d639569faa3fa8f5a5c782dd8dacf172fbabfbceb77e9b6eab600f416587ecbb00d4900ff5ee7addea91a70814547b246','UI测试',NULL,'2026-10-28 16:19:07');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (12,'uitest','scrypt:32768:8:1$uEL2JGiG7CWkLaEI$73200b94c2c60330fbafcb4839a274b14e0f1ac02bc2be9f65a4e9319f8328423a19888427028b681cde2a9c1fc757a946845b0101e9c2d58a55d737e0bc3ba6','UI测试','测','2026-10-28 16:19:54');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (13,'testfix','scrypt:32768:8:1$HX4IZIcNM7LfAYOI$e98cf461a1c1f020def2444cbd47092ff772c60a971c952f96589855da1cf91eaf95618dec2ed397e62fada9b847ee3dffd6539e164fbc376cf1eeb5d7b57cf9','用户',NULL,'2026-10-28 17:27:55');
INSERT INTO users (id,username,password,nickname,avatar,create_time) VALUES (14,'zj001','scrypt:32768:8:1$XapuJEyK85eIWRXD$45148cf471012696c5e4e76192cc5b3dba7afcc04d77b96d4a72a27066e4e7584fc3c87283522ea4719dc0c3eb70dc14cdfdd8c93335a86004aec2783d75744f','龙',NULL,'2026-10-29 13:40:12');
SET FOREIGN_KEY_CHECKS=1;
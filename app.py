import csv
import io
import zipfile
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape
import requests
import pymysql
from contextlib import contextmanager
from datetime import date, datetime, timedelta
from werkzeug.security import generate_password_hash, check_password_hash
from flask import Flask, render_template, request, jsonify, session, redirect, url_for, Response
from config import (
    DB_HOST, DB_USER, DB_PASSWORD, DB_NAME, DB_PORT,
    AI_API_KEY, AI_BASE_URL, SECRET_KEY,
)

app = Flask(__name__)
app.secret_key = SECRET_KEY

SYSTEM_PROMPT = "你是高效工作助手，擅长优化话术、生成任务模板、整理日程，回答简洁专业。"


def get_db_conn():
    return pymysql.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASSWORD,
        database=DB_NAME,
        port=DB_PORT,
        charset="utf8mb4",
        cursorclass=pymysql.cursors.DictCursor,
    )


@contextmanager
def db_cursor(commit=False):
    conn = get_db_conn()
    try:
        cur = conn.cursor()
        try:
            yield cur
            if commit:
                conn.commit()
        except Exception:
            conn.rollback()
            raise
        finally:
            cur.close()
    finally:
        conn.close()


def db_fetch(sql, params=None):
    with db_cursor(commit=False) as cur:
        cur.execute(sql, params or ())
        return cur.fetchall()


def db_fetchone(sql, params=None):
    with db_cursor(commit=False) as cur:
        cur.execute(sql, params or ())
        return cur.fetchone()


def db_execute(sql, params=None):
    with db_cursor(commit=True) as cur:
        cur.execute(sql, params or ())
        return cur.lastrowid


def format_row(row):
    if row is None:
        return None
    result = dict(row)
    for key, value in result.items():
        if isinstance(value, timedelta):
            total_seconds = int(value.total_seconds())
            hours = total_seconds // 3600
            minutes = (total_seconds % 3600) // 60
            seconds = total_seconds % 60
            result[key] = f"{hours:02d}:{minutes:02d}:{seconds:02d}"
        elif isinstance(value, (date, datetime)):
            result[key] = str(value)
    return result


def login_required():
    return 'user_id' in session


def ok(msg="ok", data=None):
    return jsonify({"code": 200, "msg": msg, "data": data})


def fail(msg, code=400, http=None):
    resp = jsonify({"code": code, "msg": msg})
    if http:
        resp.status_code = http
    return resp


# ======================页面路由======================
@app.route('/')
def index():
    if not login_required():
        return redirect(url_for('login_page'))
    return render_template('index.html', user=session)


@app.route('/login')
def login_page():
    return render_template('login.html')


@app.route('/api/logout')
def logout():
    session.clear()
    return ok()


# ======================认证======================
@app.route('/api/register', methods=['POST'])
def register():
    data = request.get_json()
    username = data.get('username', '').strip()
    password = data.get('password', '').strip()
    nickname = data.get('nickname', '用户').strip()

    if not username or not password:
        return fail("用户名和密码不能为空")

    if db_fetchone("SELECT id FROM users WHERE username = %s", (username,)):
        return fail("用户名已存在")

    hashed_pwd = generate_password_hash(password)
    db_execute(
        "INSERT INTO users (username, password, nickname) VALUES (%s, %s, %s)",
        (username, hashed_pwd, nickname),
    )
    new_uid = db_fetchone("SELECT id FROM users WHERE username=%s", (username,))['id']
    _seed_default_categories(new_uid)
    return ok()


def _seed_default_categories(uid):
    defaults = [
        (uid, 'task_category', '工作', '#3b82f6', 1, 1),
        (uid, 'task_category', '学习', '#10b981', 2, 1),
        (uid, 'task_category', '生活', '#f59e0b', 3, 1),
        (uid, 'task_category', '其他', '#64748b', 4, 1),
        (uid, 'note_category', '工作模板', '#3b82f6', 1, 1),
        (uid, 'note_category', '常用话术', '#10b981', 2, 1),
        (uid, 'note_category', '学习笔记', '#8b5cf6', 3, 1),
        (uid, 'note_category', '生活备忘', '#f59e0b', 4, 1),
        (uid, 'note_category', '其他', '#64748b', 5, 1),
        (uid, 'issue_status', '待处理', '#f59e0b', 1, 1),
        (uid, 'issue_status', '处理中', '#3b82f6', 2, 1),
        (uid, 'issue_status', '已解决', '#10b981', 3, 1),
        (uid, 'issue_status', '已关闭', '#64748b', 4, 1),
        (uid, 'priority', '高', '#ef4444', 1, 1),
        (uid, 'priority', '中', '#f59e0b', 2, 1),
        (uid, 'priority', '低', '#10b981', 3, 1),
    ]
    with db_cursor(commit=True) as cur:
        cur.executemany(
            "INSERT INTO custom_categories(user_id,type,name,color,sort_order,is_default) VALUES(%s,%s,%s,%s,%s,%s)",
            defaults,
        )


@app.route('/api/login', methods=['POST'])
def login():
    data = request.get_json()
    username = data.get('username', '').strip()
    password = data.get('password', '').strip()

    if not username or not password:
        return fail("用户名和密码不能为空")

    user = db_fetchone("SELECT * FROM users WHERE username = %s", (username,))
    if not user or not check_password_hash(user['password'], password):
        return fail("用户名或密码错误")

    session['user_id'] = user['id']
    session['username'] = user['username']
    session['nickname'] = user['nickname']
    return ok()


# ======================任务======================
@app.route("/api/tasks")
def get_tasks():
    if not login_required():
        return fail("未登录", http=401)
    user_id = session['user_id']

    keyword = request.args.get("keyword", "").strip()
    category = request.args.get("category", "").strip()
    priority = request.args.get("priority", "").strip()
    status = request.args.get("status", "").strip()
    task_date = request.args.get("task_date", "").strip()

    sql = "SELECT * FROM tasks WHERE is_deleted = 0 AND user_id = %s"
    params = [user_id]
    if keyword:
        sql += " AND (title LIKE %s OR content LIKE %s)"
        params.extend([f"%{keyword}%", f"%{keyword}%"])
    if category:
        sql += " AND category = %s"
        params.append(category)
    if priority:
        sql += " AND priority = %s"
        params.append(priority)
    if status:
        sql += " AND status = %s"
        params.append(status)
    if task_date:
        sql += " AND task_date <= %s AND (end_date >= %s OR end_date IS NULL)"
        params.append(task_date)
        params.append(task_date)
    sql += " ORDER BY task_date DESC, start_time ASC"

    data = [format_row(r) for r in db_fetch(sql, params)]
    return jsonify(data)


@app.route("/api/tasks/calendar")
def get_calendar_tasks():
    if not login_required():
        return jsonify([])
    rows = db_fetch(
        "SELECT id, title, task_date as start, end_date as end, priority, status "
        "FROM tasks WHERE is_deleted = 0 AND user_id = %s AND task_date IS NOT NULL",
        (session['user_id'],),
    )
    color_map = {'高': '#ef4444', '中': '#f59e0b', '低': '#10b981'}
    events = []
    for r in rows:
        priority = r['priority'] or '中'
        events.append({
            'id': r['id'],
            'title': r['title'],
            'start': str(r['start']),
            'end': str(r['end']) if r['end'] else str(r['start']),
            'color': color_map.get(priority, '#9ca3af'),
            'extendedProps': {'status': r['status'], 'priority': priority},
        })
    return jsonify(events)


@app.route("/api/tasks/trash")
def get_recycle_tasks():
    if not login_required():
        return jsonify([])
    rows = db_fetch(
        "SELECT * FROM tasks WHERE is_deleted = 1 AND user_id = %s ORDER BY create_time DESC",
        (session['user_id'],),
    )
    return jsonify([format_row(r) for r in rows])


@app.route("/api/task/add", methods=["POST"])
def add_task():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    title = d.get("title", "")
    if not title:
        return fail("任务标题不能为空")

    is_finished = 1 if d.get("status", "待办") == "已完成" else 0
    project_id = d.get("project_id") or None
    db_execute(
        "INSERT INTO tasks (user_id, title, content, task_date, end_date, start_time, end_time, category, priority, status, is_finished, project_id) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (session['user_id'], title, d.get("content", ""), d.get("task_date"), d.get("end_date"),
         d.get("start_time"), d.get("end_time"), d.get("category", "其他"), d.get("priority", "中"),
         d.get("status", "待办"), is_finished, project_id),
    )
    return ok()


@app.route("/api/task/update/<int:task_id>", methods=["PUT"])
def update_task(task_id):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    if not d.get("title", ""):
        return fail("任务标题不能为空")

    is_finished = 1 if d.get("status", "待办") == "已完成" else 0
    project_id = d.get("project_id") or None
    db_execute(
        "UPDATE tasks SET title=%s, content=%s, task_date=%s, end_date=%s, start_time=%s, end_time=%s, "
        "category=%s, priority=%s, status=%s, is_finished=%s, project_id=%s WHERE id=%s AND user_id=%s",
        (d.get("title"), d.get("content", ""), d.get("task_date"), d.get("end_date"),
         d.get("start_time"), d.get("end_time"), d.get("category", "其他"), d.get("priority", "中"),
         d.get("status", "待办"), is_finished, project_id, task_id, session['user_id']),
    )
    return ok()


@app.route("/api/task/status/<int:task_id>", methods=["PUT"])
def change_status(task_id):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    status = d.get("status", "待办")
    db_execute(
        "UPDATE tasks SET status=%s, is_finished=%s WHERE id=%s AND user_id=%s",
        (status, 1 if status == "已完成" else 0, task_id, session['user_id']),
    )
    return ok()


@app.route("/api/task/delete/<int:task_id>", methods=["DELETE"])
def delete_task(task_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE tasks SET is_deleted = 1 WHERE id = %s AND user_id = %s",
               (task_id, session['user_id']))
    return ok("已移入回收站")


@app.route("/api/task/restore/<int:task_id>", methods=["PUT"])
def restore_task(task_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE tasks SET is_deleted = 0 WHERE id = %s AND user_id = %s",
               (task_id, session['user_id']))
    return ok("任务已恢复")


@app.route("/api/task/delete/forever/<int:task_id>", methods=["DELETE"])
def delete_task_forever(task_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("DELETE FROM tasks WHERE id = %s AND user_id = %s", (task_id, session['user_id']))
    return ok("已永久删除")


# ======================笔记======================
@app.route("/api/notes")
def get_notes():
    if not login_required():
        return jsonify([])
    keyword = request.args.get("keyword", "").strip()
    category = request.args.get("category", "").strip()

    sql = "SELECT * FROM notes WHERE is_deleted = 0 AND user_id = %s"
    params = [session['user_id']]
    if keyword:
        sql += " AND (title LIKE %s OR content LIKE %s)"
        params.extend([f"%{keyword}%", f"%{keyword}%"])
    if category:
        sql += " AND category = %s"
        params.append(category)
    sql += " ORDER BY update_time DESC"

    return jsonify([format_row(r) for r in db_fetch(sql, params)])


@app.route("/api/notes/recycle")
def get_recycle_notes():
    if not login_required():
        return jsonify([])
    rows = db_fetch(
        "SELECT * FROM notes WHERE is_deleted = 1 AND user_id = %s ORDER BY update_time DESC",
        (session['user_id'],),
    )
    return jsonify([format_row(r) for r in rows])


@app.route("/api/note/add", methods=["POST"])
def add_note():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    if not d.get("title", ""):
        return fail("笔记标题不能为空")
    project_id = d.get("project_id") or None
    db_execute(
        "INSERT INTO notes (user_id, title, content, category, project_id) VALUES (%s, %s, %s, %s, %s)",
        (session['user_id'], d.get("title"), d.get("content", ""), d.get("category", "工作模板"), project_id),
    )
    return ok()


@app.route("/api/note/update/<int:note_id>", methods=["PUT"])
def update_note(note_id):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    if not d.get("title", ""):
        return fail("笔记标题不能为空")
    project_id = d.get("project_id") or None
    db_execute(
        "UPDATE notes SET title=%s, content=%s, category=%s, project_id=%s WHERE id=%s AND user_id=%s",
        (d.get("title"), d.get("content", ""), d.get("category", "工作模板"), project_id, note_id, session['user_id']),
    )
    return ok()


@app.route("/api/note/delete/<int:note_id>", methods=["DELETE"])
def delete_note(note_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE notes SET is_deleted = 1 WHERE id = %s AND user_id = %s",
               (note_id, session['user_id']))
    return ok("已移入回收站")


@app.route("/api/note/restore/<int:note_id>", methods=["PUT"])
def restore_note(note_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE notes SET is_deleted = 0 WHERE id = %s AND user_id = %s",
               (note_id, session['user_id']))
    return ok("笔记已恢复")


@app.route("/api/note/delete/forever/<int:note_id>", methods=["DELETE"])
def delete_note_forever(note_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("DELETE FROM notes WHERE id = %s AND user_id = %s", (note_id, session['user_id']))
    return ok("已永久删除")


# ======================AI 会话======================
@app.route("/api/ai/session", methods=["POST"])
def ai_create_session():
    if not login_required():
        return fail("未登录", http=401)
    title = request.get_json().get("title", "新对话") if request.get_json() else "新对话"
    sid = db_execute(
        "INSERT INTO ai_sessions (user_id, title) VALUES (%s, %s)",
        (session['user_id'], title),
    )
    return jsonify({"ok": True, "data": {"id": sid, "title": title}})


@app.route("/api/ai/session/list")
def ai_session_list():
    if not login_required():
        return jsonify({"data": []})
    rows = db_fetch(
        "SELECT id, title, created_at FROM ai_sessions WHERE user_id = %s ORDER BY created_at DESC",
        (session['user_id'],),
    )
    return jsonify({"data": [format_row(r) for r in rows]})


@app.route("/api/ai/session/<int:sid>", methods=["DELETE"])
def ai_delete_session(sid):
    if not login_required():
        return fail("未登录", http=401)
    with db_cursor(commit=True) as cur:
        cur.execute("DELETE FROM ai_messages WHERE session_id = %s", (sid,))
        cur.execute("DELETE FROM ai_sessions WHERE id = %s AND user_id = %s", (sid, session['user_id']))
    return ok()


@app.route("/api/ai/message")
def ai_message_list():
    if not login_required():
        return jsonify({"data": []})
    sid = request.args.get("session_id", type=int)
    if not sid:
        return jsonify({"data": []})
    rows = db_fetch(
        "SELECT role, content FROM ai_messages WHERE session_id = %s ORDER BY created_at ASC",
        (sid,),
    )
    return jsonify({"data": rows})


@app.route("/api/ai/chat", methods=["POST"])
def ai_chat():
    if not login_required():
        return fail("未登录", http=401)

    data = request.get_json()
    prompt = (data.get("prompt") or data.get("message") or "").strip()
    session_id = data.get("session_id")

    if not prompt:
        return fail("请输入问题")

    if not session_id:
        existing = db_fetchone(
            "SELECT id FROM ai_sessions WHERE user_id = %s ORDER BY created_at DESC LIMIT 1",
            (session['user_id'],),
        )
        if existing:
            session_id = existing['id']
        else:
            session_id = db_execute(
                "INSERT INTO ai_sessions (user_id, title) VALUES (%s, %s)",
                (session['user_id'], "新对话"),
            )

    session_row = db_fetchone(
        "SELECT id, user_id FROM ai_sessions WHERE id = %s AND user_id = %s",
        (session_id, session['user_id']),
    )
    if not session_row:
        return fail("对话不存在")

    history = db_fetch(
        "SELECT role, content FROM ai_messages WHERE session_id = %s ORDER BY created_at ASC",
        (session_id,),
    )
    messages = [{"role": "system", "content": SYSTEM_PROMPT}]
    for h in history:
        messages.append({"role": h['role'], "content": h['content']})
    messages.append({"role": "user", "content": prompt})

    db_execute(
        "INSERT INTO ai_messages (session_id, role, content) VALUES (%s, 'user', %s)",
        (session_id, prompt),
    )

    try:
        resp = requests.post(
            f"{AI_BASE_URL}/chat/completions",
            json={"model": "qwen3.8-max", "messages": messages, "temperature": 0.7},
            headers={"Authorization": f"Bearer {AI_API_KEY}", "Content-Type": "application/json"},
            timeout=60,
        )
        result = resp.json()
        reply = result["choices"][0]["message"]["content"]
    except Exception as e:
        print("ai调用异常:", e)
        reply = "AI 调用失败，请检查密钥或网络连接"

    db_execute(
        "INSERT INTO ai_messages (session_id, role, content) VALUES (%s, 'assistant', %s)",
        (session_id, reply),
    )

    return jsonify({"code": 200, "reply": reply})


# ======================客户实施问题======================
@app.route("/api/issues")
def get_issues():
    if not login_required():
        return jsonify([])
    customer_name = request.args.get("customer_name", "").strip()
    status = request.args.get("status", "").strip()
    priority = request.args.get("priority", "").strip()

    sql = "SELECT * FROM customer_issues WHERE is_deleted = 0 AND user_id = %s"
    params = [session['user_id']]
    if customer_name:
        sql += " AND customer_name LIKE %s"
        params.append(f"%{customer_name}%")
    if status:
        sql += " AND status = %s"
        params.append(status)
    if priority:
        sql += " AND priority = %s"
        params.append(priority)
    sql += " ORDER BY update_time DESC"

    return jsonify([format_row(r) for r in db_fetch(sql, params)])


@app.route("/api/issues/recycle")
def get_recycle_issues():
    if not login_required():
        return jsonify([])
    rows = db_fetch(
        "SELECT * FROM customer_issues WHERE is_deleted = 1 AND user_id = %s ORDER BY update_time DESC",
        (session['user_id'],),
    )
    return jsonify([format_row(r) for r in rows])


@app.route("/api/issue/add", methods=["POST"])
def add_issue():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    customer_name = d.get("customer_name", "").strip()
    issue_title = d.get("issue_title", "").strip()
    customer_id = d.get("customer_id") or None
    project_id = d.get("project_id") or None

    if not customer_name and customer_id:
        cust = db_fetchone("SELECT name FROM customers WHERE id=%s AND user_id=%s", (customer_id, session['user_id']))
        if cust:
            customer_name = cust['name']

    if not customer_name or not issue_title:
        return fail("客户名称、问题标题不能为空")

    db_execute(
        "INSERT INTO customer_issues(user_id, customer_name, issue_title, issue_content, "
        "handle_solution, remark, status, priority, related_task_id, customer_id, project_id) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (session['user_id'], customer_name, issue_title, d.get("issue_content", ""),
         d.get("handle_solution", ""), d.get("remark", ""), d.get("status", "pending"),
         d.get("priority", "中"), d.get("related_task_id"), customer_id, project_id),
    )
    return ok()


@app.route("/api/issue/update/<int:issue_id>", methods=["PUT"])
def update_issue(issue_id):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    customer_name = d.get("customer_name", "").strip()
    issue_title = d.get("issue_title", "").strip()
    customer_id = d.get("customer_id") or None
    project_id = d.get("project_id") or None

    if not customer_name and customer_id:
        cust = db_fetchone("SELECT name FROM customers WHERE id=%s AND user_id=%s", (customer_id, session['user_id']))
        if cust:
            customer_name = cust['name']

    if not customer_name or not issue_title:
        return fail("客户名称、问题标题不能为空")

    db_execute(
        "UPDATE customer_issues SET customer_name=%s, issue_title=%s, issue_content=%s, "
        "handle_solution=%s, remark=%s, status=%s, priority=%s, related_task_id=%s, customer_id=%s, project_id=%s "
        "WHERE id=%s AND user_id=%s",
        (customer_name, issue_title, d.get("issue_content", ""), d.get("handle_solution", ""),
         d.get("remark", ""), d.get("status", "pending"), d.get("priority", "中"),
         d.get("related_task_id"), customer_id, project_id, issue_id, session['user_id']),
    )
    return ok()


@app.route("/api/issue/delete/<int:issue_id>", methods=["DELETE"])
def delete_issue(issue_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE customer_issues SET is_deleted = 1 WHERE id=%s AND user_id=%s",
               (issue_id, session['user_id']))
    return ok()


@app.route("/api/issue/restore/<int:issue_id>", methods=["PUT"])
def restore_issue(issue_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE customer_issues SET is_deleted = 0 WHERE id=%s AND user_id=%s",
               (issue_id, session['user_id']))
    return ok()


@app.route("/api/issue/delete/forever/<int:issue_id>", methods=["DELETE"])
def delete_issue_forever(issue_id):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("DELETE FROM customer_issues WHERE id=%s AND user_id=%s",
               (issue_id, session['user_id']))
    return ok()


# ======================客户 CRUD======================
@app.route("/api/customers")
def list_customers():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    keyword = request.args.get("keyword", "").strip()
    status = request.args.get("status", "").strip()

    sql = "SELECT * FROM customers WHERE is_deleted = 0 AND user_id = %s"
    params = [uid]
    if keyword:
        sql += " AND (name LIKE %s OR contact LIKE %s)"
        params.extend([f"%{keyword}%", f"%{keyword}%"])
    if status:
        sql += " AND status = %s"
        params.append(status)
    sql += " ORDER BY update_time DESC"

    rows = db_fetch(sql, params)
    customers = []
    for r in rows:
        c = format_row(r)
        pid = c['id']
        c['project_count'] = db_fetchone(
            "SELECT COUNT(*) AS cnt FROM projects WHERE customer_id=%s AND is_deleted=0", (pid,)
        )['cnt']
        c['issue_count'] = db_fetchone(
            "SELECT COUNT(*) AS cnt FROM customer_issues WHERE customer_id=%s AND is_deleted=0", (pid,)
        )['cnt']
        customers.append(c)
    return jsonify(customers)


@app.route("/api/customers/recycle")
def recycle_customers():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    rows = db_fetch(
        "SELECT * FROM customers WHERE is_deleted = 1 AND user_id = %s ORDER BY update_time DESC",
        (uid,)
    )
    return jsonify([format_row(r) for r in rows])


@app.route("/api/customer/add", methods=["POST"])
def add_customer():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    name = d.get("name", "").strip()
    if not name:
        return fail("客户名称不能为空")
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    cid = db_execute(
        "INSERT INTO customers (user_id, name, contact, phone, industry, location, status, remark, create_time, update_time) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (session['user_id'], name, d.get("contact", ""), d.get("phone", ""),
         d.get("industry", ""), d.get("location", ""), d.get("status", "active"),
         d.get("remark", ""), now, now),
    )
    return ok(data={"id": cid})


@app.route("/api/customer/<int:cid>", methods=["PUT"])
def update_customer(cid):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    name = d.get("name", "").strip()
    if not name:
        return fail("客户名称不能为空")
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    db_execute(
        "UPDATE customers SET name=%s, contact=%s, phone=%s, industry=%s, location=%s, status=%s, remark=%s, update_time=%s "
        "WHERE id=%s AND user_id=%s",
        (name, d.get("contact", ""), d.get("phone", ""), d.get("industry", ""),
         d.get("location", ""), d.get("status", "active"), d.get("remark", ""), now,
         cid, session['user_id']),
    )
    return ok()


@app.route("/api/customer/<int:cid>", methods=["DELETE"])
def delete_customer(cid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE customers SET is_deleted=1, update_time=%s WHERE id=%s AND user_id=%s",
               (datetime.now().strftime("%Y-%m-%d %H:%M:%S"), cid, session['user_id']))
    return ok()


@app.route("/api/customer/restore/<int:cid>", methods=["PUT"])
def restore_customer(cid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE customers SET is_deleted=0 WHERE id=%s AND user_id=%s",
               (cid, session['user_id']))
    return ok()


@app.route("/api/customer/forever/<int:cid>", methods=["DELETE"])
def delete_customer_forever(cid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("DELETE FROM customers WHERE id=%s AND user_id=%s", (cid, session['user_id']))
    return ok()


@app.route("/api/customer/<int:cid>")
def get_customer_detail(cid):
    if not login_required():
        return fail("未登录", http=401)
    uid = session['user_id']
    cust = db_fetchone("SELECT * FROM customers WHERE id=%s AND user_id=%s", (cid, uid))
    if not cust:
        return fail("客户不存在", http=404)
    c = format_row(cust)
    projects = db_fetch(
        "SELECT * FROM projects WHERE customer_id=%s AND is_deleted=0 ORDER BY update_time DESC", (cid,)
    )
    proj_list = []
    for r in projects:
        p = format_row(r)
        pid = p['id']
        p['stats'] = {
            "task_total": db_fetchone("SELECT COUNT(*) cnt FROM tasks WHERE project_id=%s AND is_deleted=0", (pid,))['cnt'],
            "task_done": db_fetchone("SELECT COUNT(*) cnt FROM tasks WHERE project_id=%s AND is_deleted=0 AND status='已完成'", (pid,))['cnt'],
            "issue_total": db_fetchone("SELECT COUNT(*) cnt FROM customer_issues WHERE project_id=%s AND is_deleted=0", (pid,))['cnt'],
            "issue_done": db_fetchone("SELECT COUNT(*) cnt FROM customer_issues WHERE project_id=%s AND is_deleted=0 AND status IN ('done','solved','resolved','closed')", (pid,))['cnt'],
        }
        proj_list.append(p)
    c['projects'] = proj_list
    return ok(data=c)


@app.route("/api/customer/<int:cid>/dashboard")
def get_customer_dashboard(cid):
    if not login_required():
        return fail("未登录", http=401)
    uid = session['user_id']
    cust = db_fetchone("SELECT * FROM customers WHERE id=%s AND user_id=%s", (cid, uid))
    if not cust:
        return fail("客户不存在", http=404)
    c = format_row(cust)

    projects = db_fetch(
        "SELECT * FROM projects WHERE customer_id=%s AND is_deleted=0 ORDER BY update_time DESC", (cid,)
    )
    proj_list = [format_row(r) for r in projects]

    issues = db_fetch(
        "SELECT * FROM customer_issues WHERE customer_id=%s AND user_id=%s AND is_deleted=0 ORDER BY update_time DESC",
        (cid, uid)
    )
    issue_list = [format_row(r) for r in issues]

    tasks = db_fetch(
        "SELECT t.* FROM tasks t JOIN projects p ON t.project_id=p.id WHERE p.customer_id=%s AND t.user_id=%s AND t.is_deleted=0 ORDER BY t.update_time DESC",
        (cid, uid)
    )
    task_list = [format_row(r) for r in tasks]

    issue_summary = {
        "total": len(issue_list),
        "pending": sum(1 for i in issue_list if i['status'] in ('pending', 'processing')),
        "done": sum(1 for i in issue_list if i['status'] in ('done', 'solved', 'resolved', 'closed')),
    }
    task_summary = {
        "total": len(task_list),
        "done": sum(1 for t in task_list if t['status'] == '已完成'),
        "pending": sum(1 for t in task_list if t['status'] != '已完成'),
    }
    issue_priority = {}
    for i in issue_list:
        p = i.get('priority') or '中'
        issue_priority[p] = issue_priority.get(p, 0) + 1

    return ok(data={
        "customer": c,
        "projects": proj_list,
        "issues": issue_list,
        "tasks": task_list,
        "issue_summary": issue_summary,
        "task_summary": task_summary,
        "issue_priority": issue_priority,
    })


# ======================项目 CRUD======================
@app.route("/api/projects")
def list_projects():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    customer_id = request.args.get("customer_id", "").strip()
    keyword = request.args.get("keyword", "").strip()

    sql = "SELECT p.*, c.name AS customer_name FROM projects p LEFT JOIN customers c ON p.customer_id=c.id " \
          "WHERE p.is_deleted=0 AND p.user_id=%s"
    params = [uid]
    if customer_id:
        sql += " AND p.customer_id=%s"
        params.append(customer_id)
    if keyword:
        sql += " AND p.name LIKE %s"
        params.append(f"%{keyword}%")
    sql += " ORDER BY p.update_time DESC"

    rows = db_fetch(sql, params)
    projects = []
    for r in rows:
        p = format_row(r)
        pid = p['id']
        p['stats'] = {
            "task_total": db_fetchone("SELECT COUNT(*) cnt FROM tasks WHERE project_id=%s AND is_deleted=0", (pid,))['cnt'],
            "task_done": db_fetchone("SELECT COUNT(*) cnt FROM tasks WHERE project_id=%s AND is_deleted=0 AND status='已完成'", (pid,))['cnt'],
            "issue_total": db_fetchone("SELECT COUNT(*) cnt FROM customer_issues WHERE project_id=%s AND is_deleted=0", (pid,))['cnt'],
            "issue_done": db_fetchone("SELECT COUNT(*) cnt FROM customer_issues WHERE project_id=%s AND is_deleted=0 AND status IN ('done','solved','resolved','closed')", (pid,))['cnt'],
        }
        projects.append(p)
    return jsonify(projects)


@app.route("/api/projects/recycle")
def recycle_projects():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    rows = db_fetch(
        "SELECT p.*, c.name AS customer_name FROM projects p LEFT JOIN customers c ON p.customer_id=c.id "
        "WHERE p.is_deleted=1 AND p.user_id=%s ORDER BY p.update_time DESC",
        (uid,)
    )
    return jsonify([format_row(r) for r in rows])


@app.route("/api/project/add", methods=["POST"])
def add_project():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    name = d.get("name", "").strip()
    customer_id = d.get("customer_id")
    if not name:
        return fail("项目名称不能为空")
    if not customer_id:
        return fail("请选择所属客户")
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    pid = db_execute(
        "INSERT INTO projects (user_id, customer_id, name, status, start_date, end_date, description, create_time, update_time) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (session['user_id'], customer_id, name, d.get("status", "active"),
         d.get("start_date"), d.get("end_date"), d.get("description", ""), now, now),
    )
    return ok(data={"id": pid})


@app.route("/api/project/<int:pid>", methods=["PUT"])
def update_project(pid):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json()
    name = d.get("name", "").strip()
    if not name:
        return fail("项目名称不能为空")
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    db_execute(
        "UPDATE projects SET name=%s, customer_id=%s, status=%s, start_date=%s, end_date=%s, description=%s, update_time=%s "
        "WHERE id=%s AND user_id=%s",
        (name, d.get("customer_id"), d.get("status", "active"),
         d.get("start_date"), d.get("end_date"), d.get("description", ""), now,
         pid, session['user_id']),
    )
    return ok()


@app.route("/api/project/<int:pid>", methods=["DELETE"])
def delete_project(pid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE projects SET is_deleted=1, update_time=%s WHERE id=%s AND user_id=%s",
               (datetime.now().strftime("%Y-%m-%d %H:%M:%S"), pid, session['user_id']))
    return ok()


@app.route("/api/project/restore/<int:pid>", methods=["PUT"])
def restore_project(pid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("UPDATE projects SET is_deleted=0 WHERE id=%s AND user_id=%s",
               (pid, session['user_id']))
    return ok()


@app.route("/api/project/forever/<int:pid>", methods=["DELETE"])
def delete_project_forever(pid):
    if not login_required():
        return fail("未登录", http=401)
    db_execute("DELETE FROM projects WHERE id=%s AND user_id=%s", (pid, session['user_id']))
    return ok()


@app.route("/api/project/<int:pid>")
def get_project_detail(pid):
    if not login_required():
        return fail("未登录", http=401)
    uid = session['user_id']
    proj = db_fetchone(
        "SELECT p.*, c.name AS customer_name FROM projects p LEFT JOIN customers c ON p.customer_id=c.id "
        "WHERE p.id=%s AND p.user_id=%s", (pid, uid)
    )
    if not proj:
        return fail("项目不存在", http=404)
    p = format_row(proj)

    tasks = db_fetch(
        "SELECT * FROM tasks WHERE project_id=%s AND user_id=%s AND is_deleted=0 ORDER BY update_time DESC",
        (pid, uid)
    )
    issues = db_fetch(
        "SELECT * FROM customer_issues WHERE project_id=%s AND user_id=%s AND is_deleted=0 ORDER BY update_time DESC",
        (pid, uid)
    )
    notes = db_fetch(
        "SELECT * FROM notes WHERE project_id=%s AND user_id=%s AND is_deleted=0 ORDER BY update_time DESC",
        (pid, uid)
    )
    p['tasks'] = [format_row(r) for r in tasks]
    p['issues'] = [format_row(r) for r in issues]
    p['notes'] = [format_row(r) for r in notes]
    p['stats'] = {
        "task_total": len(tasks),
        "task_done": sum(1 for t in tasks if t['status'] == '已完成'),
        "issue_total": len(issues),
        "issue_done": sum(1 for i in issues if i['status'] in ('done','solved','resolved','closed')),
    }
    return ok(data=p)


# ======================下拉选项======================
@app.route("/api/options/customers")
def options_customers():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    rows = db_fetch("SELECT id, name FROM customers WHERE is_deleted=0 AND user_id=%s ORDER BY update_time DESC", (uid,))
    return jsonify([{"id": r['id'], "name": r['name']} for r in rows])


@app.route("/api/options/projects")
def options_projects():
    if not login_required():
        return jsonify([])
    uid = session['user_id']
    rows = db_fetch(
        "SELECT p.id, p.name, p.customer_id, c.name AS customer_name FROM projects p "
        "LEFT JOIN customers c ON p.customer_id=c.id "
        "WHERE p.is_deleted=0 AND p.user_id=%s ORDER BY p.update_time DESC", (uid,)
    )
    return jsonify([format_row(r) for r in rows])


# ======================数据看板======================
@app.route("/api/stats/dashboard")
def dashboard_stats():
    if not login_required():
        return fail("未登录", http=401)
    uid = session['user_id']

    task_summary = db_fetchone(
        "SELECT COUNT(*) AS total, "
        "SUM(CASE WHEN status='已完成' THEN 1 ELSE 0 END) AS done, "
        "SUM(CASE WHEN status='待办' THEN 1 ELSE 0 END) AS todo, "
        "SUM(CASE WHEN status='进行中' THEN 1 ELSE 0 END) AS doing "
        "FROM tasks WHERE is_deleted=0 AND user_id=%s",
        (uid,),
    )
    task_summary = task_summary or {"total": 0, "done": 0, "todo": 0, "doing": 0}
    total = task_summary["total"] or 0
    done = task_summary["done"] or 0
    task_summary["completion_rate"] = round(done / total * 100, 1) if total else 0

    category_dist = [{"category": r["category"], "count": r["cnt"]} for r in db_fetch(
        "SELECT category, COUNT(*) AS cnt FROM tasks WHERE is_deleted=0 AND user_id=%s GROUP BY category",
        (uid,),
    )]

    status_dist = [{"status": r["status"], "count": r["cnt"]} for r in db_fetch(
        "SELECT status, COUNT(*) AS cnt FROM tasks WHERE is_deleted=0 AND user_id=%s GROUP BY status",
        (uid,),
    )]

    today = date.today()
    weekly = []
    for i in range(6, -1, -1):
        d = today - timedelta(days=i)
        row = db_fetchone(
            "SELECT COUNT(*) AS cnt FROM tasks WHERE user_id=%s AND DATE(create_time)=%s AND status='已完成'",
            (uid, d),
        )
        weekly.append({"date": str(d), "count": row["cnt"] if row else 0})

    issue_summary = db_fetchone(
        "SELECT COUNT(*) AS total, "
        "SUM(CASE WHEN status='resolved' THEN 1 ELSE 0 END) AS resolved, "
        "SUM(CASE WHEN status='closed' THEN 1 ELSE 0 END) AS closed, "
        "SUM(CASE WHEN status='pending' THEN 1 ELSE 0 END) AS pending, "
        "SUM(CASE WHEN status='processing' THEN 1 ELSE 0 END) AS processing "
        "FROM customer_issues WHERE is_deleted=0 AND user_id=%s",
        (uid,),
    )
    issue_summary = issue_summary or {"total": 0, "resolved": 0, "closed": 0, "pending": 0, "processing": 0}

    issue_priority = [{"priority": r["priority"], "count": r["cnt"]} for r in db_fetch(
        "SELECT priority, COUNT(*) AS cnt FROM customer_issues WHERE is_deleted=0 AND user_id=%s GROUP BY priority",
        (uid,),
    )]

    recent_tasks = [format_row(r) for r in db_fetch(
        "SELECT id, title, status, priority, task_date FROM tasks WHERE is_deleted=0 AND user_id=%s ORDER BY update_time DESC LIMIT 5",
        (uid,),
    )]
    recent_issues = [format_row(r) for r in db_fetch(
        "SELECT id, issue_title AS title, status, priority FROM customer_issues WHERE is_deleted=0 AND user_id=%s ORDER BY update_time DESC LIMIT 5",
        (uid,),
    )]

    return ok(data={
        "total_tasks": total,
        "done_tasks": done,
        "completion_rate": task_summary["completion_rate"],
        "category_dist": category_dist,
        "status_dist": status_dist,
        "weekly_completion": weekly,
        "issue_stats": {
            "total": issue_summary["total"],
            "resolved": issue_summary["resolved"],
            "closed": issue_summary["closed"],
            "pending": issue_summary["pending"],
            "processing": issue_summary["processing"],
            "priority_dist": issue_priority,
        },
        "recent_tasks": recent_tasks,
        "recent_issues": recent_issues,
    })


# ======================用户设置中心======================
@app.route("/api/user/profile")
def user_profile():
    if not login_required():
        return fail("未登录", http=401)
    row = db_fetchone(
        "SELECT id, username, nickname, avatar, create_time FROM users WHERE id=%s",
        (session['user_id'],),
    )
    if not row:
        return fail("用户不存在", http=404)
    cats = db_fetch(
        "SELECT id, type, name, color, sort_order, is_default FROM custom_categories "
        "WHERE user_id=%s ORDER BY type, sort_order",
        (session['user_id'],),
    )
    grouped = {}
    for c in cats:
        grouped.setdefault(c['type'], []).append(c)
    row['categories'] = grouped
    return ok(data=row)


@app.route("/api/user/profile", methods=["PUT"])
def user_update_profile():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json(silent=True) or {}
    nickname = (d.get("nickname") or "").strip()
    avatar = (d.get("avatar") or "").strip() or None
    if not nickname:
        return fail("昵称不能为空")
    if len(nickname) > 50:
        return fail("昵称太长，最多 50 字")
    db_execute(
        "UPDATE users SET nickname=%s, avatar=%s WHERE id=%s",
        (nickname, avatar, session['user_id']),
    )
    session['nickname'] = nickname
    return ok(msg="已更新资料")


@app.route("/api/user/password", methods=["PUT"])
def user_change_password():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json(silent=True) or {}
    old_pwd = d.get("old_password", "")
    new_pwd = d.get("new_password", "")
    if not old_pwd or not new_pwd:
        return fail("请填写旧密码和新密码")
    if len(new_pwd) < 6:
        return fail("新密码至少 6 位")
    if old_pwd == new_pwd:
        return fail("新密码不能和旧密码相同")
    row = db_fetchone("SELECT password FROM users WHERE id=%s", (session['user_id'],))
    if not row or not check_password_hash(row['password'], old_pwd):
        return fail("旧密码不正确")
    db_execute(
        "UPDATE users SET password=%s WHERE id=%s",
        (generate_password_hash(new_pwd), session['user_id']),
    )
    return ok(msg="密码已修改")


@app.route("/api/user/category", methods=["POST"])
def user_category_add():
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json(silent=True) or {}
    ctype = (d.get("type") or "").strip()
    name = (d.get("name") or "").strip()
    color = (d.get("color") or "").strip() or None
    if ctype not in ("task_category", "note_category", "issue_status", "priority"):
        return fail("无效的分类类型")
    if not name or len(name) > 50:
        return fail("分类名称不合法")
    exist = db_fetchone(
        "SELECT id FROM custom_categories WHERE user_id=%s AND type=%s AND name=%s",
        (session['user_id'], ctype, name),
    )
    if exist:
        return fail("该分类已存在")
    max_sort = db_fetchone(
        "SELECT COALESCE(MAX(sort_order),0) AS m FROM custom_categories WHERE user_id=%s AND type=%s",
        (session['user_id'], ctype),
    )['m']
    new_id = db_execute(
        "INSERT INTO custom_categories(user_id,type,name,color,sort_order,is_default) VALUES(%s,%s,%s,%s,%s,0)",
        (session['user_id'], ctype, name, color, max_sort + 1),
    )
    return ok(data={"id": new_id}, msg="已添加")


@app.route("/api/user/category/<int:cat_id>", methods=["PUT"])
def user_category_update(cat_id):
    if not login_required():
        return fail("未登录", http=401)
    d = request.get_json(silent=True) or {}
    name = (d.get("name") or "").strip()
    color = (d.get("color") or "").strip() or None
    if not name or len(name) > 50:
        return fail("分类名称不合法")
    exist = db_fetchone(
        "SELECT id FROM custom_categories WHERE user_id=%s AND type=%s AND name=%s AND id!=%s",
        (session['user_id'], d.get("type", ""), name, cat_id),
    )
    if exist:
        return fail("该分类名已存在")
    db_execute(
        "UPDATE custom_categories SET name=%s, color=%s WHERE id=%s AND user_id=%s",
        (name, color, cat_id, session['user_id']),
    )
    return ok(msg="已更新")


@app.route("/api/user/category/<int:cat_id>", methods=["DELETE"])
def user_category_delete(cat_id):
    if not login_required():
        return fail("未登录", http=401)
    row = db_fetchone(
        "SELECT type, is_default FROM custom_categories WHERE id=%s AND user_id=%s",
        (cat_id, session['user_id']),
    )
    if not row:
        return fail("分类不存在", http=404)
    if row['is_default']:
        return fail("默认分类不能删除")
    db_execute("DELETE FROM custom_categories WHERE id=%s AND user_id=%s", (cat_id, session['user_id']))
    return ok(msg="已删除")


# ======================导出 Excel / CSV======================
def _to_xlsx_response(rows, filename, columns):
    content_types = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>
  <Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
  <Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>
</Types>'''
    root_rels = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
</Relationships>'''
    workbook_xml = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets><sheet name="Sheet1" sheetId="1" r:id="rId1"/></sheets>
</workbook>'''
    workbook_rels = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>
  <Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>
</Relationships>'''
    styles_xml = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
  <fonts count="2">
    <font><sz val="11"/><name val="微软雅黑"/></font>
    <font><b/><sz val="11"/><name val="微软雅黑"/></font>
  </fonts>
  <fills count="2">
    <fill><patternFill patternType="none"/></fill>
    <fill><patternFill patternType="gray125"/></fill>
  </fills>
  <borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>
  <cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>
  <cellXfs count="2">
    <xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
    <xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/>
  </cellXfs>
  <cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles>
</styleSheet>'''

    def cell_ref(row, col):
        letters = ''
        while col > 0:
            col, rem = divmod(col - 1, 26)
            letters = chr(65 + rem) + letters
        return f'{letters}{row}'

    sheet_rows = []
    header_cells = ''.join(
        f'<c r="{cell_ref(1, i+1)}" t="inlineStr" s="1"><is><t>{escape(str(c[0]))}</t></is></c>'
        for i, c in enumerate(columns)
    )
    sheet_rows.append(f'<row r="1">{header_cells}</row>')

    for ri, row in enumerate(rows):
        row_num = ri + 2
        cells = []
        for ci, col in enumerate(columns):
            val = row.get(col[1], '')
            if val is None:
                val = ''
            if isinstance(val, datetime):
                val = val.strftime('%Y-%m-%d %H:%M:%S')
            elif isinstance(val, date):
                val = val.strftime('%Y-%m-%d')
            cells.append(
                f'<c r="{cell_ref(row_num, ci+1)}" t="inlineStr"><is><t xml:space="preserve">{escape(str(val))}</t></is></c>'
            )
        sheet_rows.append(f'<row r="{row_num}">{"".join(cells)}</row>')

    sheet_xml = (
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
        f'<sheetData>{"".join(sheet_rows)}</sheetData></worksheet>'
    )

    buf = io.BytesIO()
    with zipfile.ZipFile(buf, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', content_types)
        z.writestr('_rels/.rels', root_rels)
        z.writestr('xl/workbook.xml', workbook_xml)
        z.writestr('xl/_rels/workbook.xml.rels', workbook_rels)
        z.writestr('xl/styles.xml', styles_xml)
        z.writestr('xl/worksheets/sheet1.xml', sheet_xml)
    buf.seek(0)

    return Response(
        buf.read(),
        mimetype="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        headers={"Content-Disposition": f"attachment; filename={filename}.xlsx"},
    )


def _to_csv_response(rows, filename, columns):
    buf = io.StringIO()
    writer = csv.writer(buf)
    writer.writerow([c[0] for c in columns])
    for r in rows:
        writer.writerow([r.get(c[1], "") or "" for c in columns])
    buf.seek(0)
    return Response(
        buf.read(),
        mimetype="text/csv; charset=utf-8-sig",
        headers={"Content-Disposition": f"attachment; filename={filename}.csv"},
    )


@app.route("/api/export/tasks")
def export_tasks():
    if not login_required():
        return fail("未登录", http=401)
    fmt = request.args.get("format", "xlsx")
    rows = db_fetch(
        "SELECT title, content, task_date, end_date, category, priority, status, is_finished, create_time, update_time "
        "FROM tasks WHERE is_deleted=0 AND user_id=%s ORDER BY task_date DESC",
        (session['user_id'],),
    )
    columns = [
        ("任务标题", "title"), ("任务描述", "content"), ("计划日期", "task_date"),
        ("截止日期", "end_date"), ("分类", "category"), ("优先级", "priority"),
        ("状态", "status"), ("是否完成", "is_finished"), ("创建时间", "create_time"), ("更新时间", "update_time"),
    ]
    return (_to_csv_response if fmt == "csv" else _to_xlsx_response)(rows, "tasks", columns)


@app.route("/api/export/issues")
def export_issues():
    if not login_required():
        return fail("未登录", http=401)
    fmt = request.args.get("format", "xlsx")
    rows = db_fetch(
        "SELECT customer_name, issue_title, issue_content, handle_solution, remark, status, priority, create_time, update_time "
        "FROM customer_issues WHERE is_deleted=0 AND user_id=%s ORDER BY update_time DESC",
        (session['user_id'],),
    )
    columns = [
        ("客户/项目名称", "customer_name"), ("问题标题", "issue_title"), ("问题描述", "issue_content"),
        ("处理方案", "handle_solution"), ("备注", "remark"), ("状态", "status"),
        ("优先级", "priority"), ("创建时间", "create_time"), ("更新时间", "update_time"),
    ]
    return (_to_csv_response if fmt == "csv" else _to_xlsx_response)(rows, "customer_issues", columns)


@app.route("/api/export/notes")
def export_notes():
    if not login_required():
        return fail("未登录", http=401)
    fmt = request.args.get("format", "xlsx")
    rows = db_fetch(
        "SELECT title, content, category, create_time, update_time FROM notes WHERE is_deleted=0 AND user_id=%s ORDER BY update_time DESC",
        (session['user_id'],),
    )
    columns = [
        ("笔记标题", "title"), ("笔记内容", "content"), ("分类", "category"),
        ("创建时间", "create_time"), ("更新时间", "update_time"),
    ]
    return (_to_csv_response if fmt == "csv" else _to_xlsx_response)(rows, "notes", columns)


# ======================AI 周报/日报生成======================
def _generate_ai_report(period):
    uid = session['user_id']
    today = date.today()

    if period == "day":
        start = today
        title_suffix = f"{today} 工作日报"
    else:
        start = today - timedelta(days=6)
        title_suffix = f"{start} ~ {today} 工作周报"

    if period == "day":
        task_filter = "DATE(update_time)=%s"
        task_params = (uid, today)
    else:
        task_filter = "DATE(update_time) BETWEEN %s AND %s"
        task_params = (uid, start, today)

    tasks = db_fetch(
        f"SELECT title, content, status, priority, category FROM tasks WHERE is_deleted=0 AND user_id=%s AND {task_filter} ORDER BY update_time DESC",
        task_params,
    )
    issues = db_fetch(
        f"SELECT customer_name, issue_title, status, priority FROM customer_issues WHERE is_deleted=0 AND user_id=%s AND {task_filter} ORDER BY update_time DESC",
        task_params,
    )
    notes = db_fetch(
        f"SELECT title, category FROM notes WHERE is_deleted=0 AND user_id=%s AND {task_filter} ORDER BY update_time DESC",
        task_params,
    )

    done_tasks = [t for t in tasks if t["status"] == "已完成"]
    todo_tasks = [t for t in tasks if t["status"] != "已完成"]

    data_summary = f"""【时间范围】{start} 至 {today}
【已完成任务】{len(done_tasks)} 条
{chr(10).join(f'- {t["title"]}' for t in done_tasks) if done_tasks else '- 无'}

【进行中/待办】{len(todo_tasks)} 条
{chr(10).join(f'- {t["title"]}({t["status"]})' for t in todo_tasks) if todo_tasks else '- 无'}

【客户问题】{len(issues)} 条
{chr(10).join(f'- {i["customer_name"]}: {i["issue_title"]}({i["status"]})' for i in issues) if issues else '- 无'}

【记录笔记】{len(notes)} 条
{chr(10).join(f'- {n["title"]}' for n in notes) if notes else '- 无'}"""

    messages = [
        {"role": "system", "content": f"你是一个专业的工作汇报助手，请根据用户提供的数据生成一份{title_suffix}。"
                                       "要求：1) 结构清晰，分模块列出已完成工作、进行中工作、遇到的问题、下周/明日计划；"
                                       "2) 语言正式简洁但不生硬；3) 对于数据不足的项主动写'暂无相关内容'；"
                                       "4) 结尾给出简短的工作建议。输出 Markdown 格式。"},
        {"role": "user", "content": data_summary},
    ]

    resp = requests.post(
        f"{AI_BASE_URL}/chat/completions",
        json={"model": "qwen3.8-max", "messages": messages, "temperature": 0.7},
        headers={"Authorization": f"Bearer {AI_API_KEY}", "Content-Type": "application/json"},
        timeout=60,
    )
    result = resp.json()
    report = result["choices"][0]["message"]["content"]
    return title_suffix, report


def _markdown_to_report_rows(md_text):
    rows = []
    for raw_line in md_text.split('\n'):
        line = raw_line.rstrip()
        if not line.strip():
            continue
        if line.startswith('#### '):
            rows.append(('子标题', line.replace('#### ', '', 1)))
        elif line.startswith('### '):
            rows.append(('子标题', line.replace('### ', '', 1)))
        elif line.startswith('## '):
            rows.append(('模块', line.replace('## ', '', 1)))
        elif line.startswith('# '):
            rows.append(('标题', line.replace('# ', '', 1)))
        elif line.startswith('---'):
            rows.append(('分隔线', ''))
        elif line.startswith('- ') or line.startswith('* '):
            rows.append(('列表项', line[2:]))
        elif line[0:1].isdigit() and line[1:3] in ('. ', '、'):
            rows.append(('列表项', line[3:] if line[1:3] == '、' else line[2:]))
        else:
            rows.append(('正文', line))
    return rows


@app.route("/api/ai/report")
def ai_generate_report():
    if not login_required():
        return fail("未登录", http=401)
    period = request.args.get("period", "week")
    try:
        title, report = _generate_ai_report(period)
    except Exception as e:
        print("AI 周报生成异常:", e)
        return fail("AI 调用失败，请稍后重试")
    return ok(data={"title": title, "report": report})


@app.route("/api/ai/report/xlsx")
def ai_report_xlsx():
    if not login_required():
        return fail("未登录", http=401)
    period = request.args.get("period", "week")
    try:
        title, report = _generate_ai_report(period)
    except Exception as e:
        print("AI 周报生成异常:", e)
        return fail("AI 调用失败，请稍后重试")

    rows = _markdown_to_report_rows(report)
    xlsx_rows = []
    xlsx_rows.append({"type": "title", "content": title})
    xlsx_rows.append({"type": "divider", "content": ""})
    for t, c in rows:
        xlsx_rows.append({"type": t, "content": c})
    xlsx_rows.append({"type": "divider", "content": ""})
    xlsx_rows.append({"type": "generated", "content": f"生成时间：{datetime.now().strftime('%Y-%m-%d %H:%M:%S')}"})

    return _to_xlsx_response(
        xlsx_rows,
        f"AI_{period}",
        [("段落类型", "type"), ("内容", "content")],
    )


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)

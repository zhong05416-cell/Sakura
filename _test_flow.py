from app import app
import json

c = app.test_client()
with c.session_transaction() as s:
    s['user_id'] = 4
    s['username'] = '9217'

def show(label, resp):
    j = resp.get_json()
    if isinstance(j, list):
        print(f"  {label} -> list[{len(j)}]")
        return j
    print(f"  {label} -> code={j.get('code')}, msg={j.get('msg')}, data={j.get('data')}")
    return j

print("=== 1. 客户 CRUD ===")
show("GET /api/customers (空)", c.get('/api/customers'))
r = show("POST /api/customer/add", c.post('/api/customer/add', json={
    'name': '测试客户A', 'contact': '张三', 'phone': '13800000000',
    'industry': 'IT', 'location': '北京', 'status': 'active', 'remark': '测试'
}))
cid = r.get('data', {}).get('id') if isinstance(r.get('data'), dict) else None
print(f"  -> customer id = {cid}")
show("GET /api/customers (1条)", c.get('/api/customers'))

print("\n=== 2. 项目 CRUD ===")
r2 = show("POST /api/project/add", c.post('/api/project/add', json={
    'name': '测试项目P1', 'customer_id': cid, 'status': 'active',
    'start_date': '2025-01-01', 'end_date': '2025-12-31', 'description': '测试项目'
}))
pid = r2.get('data', {}).get('id') if isinstance(r2.get('data'), dict) else None
print(f"  -> project id = {pid}")
show("GET /api/projects", c.get('/api/projects'))

print("\n=== 3. 下拉选项 ===")
show("GET /api/options/customers", c.get('/api/options/customers'))
show("GET /api/options/projects", c.get('/api/options/projects'))

print("\n=== 4. 关联任务 ===")
show("POST /api/task/add (带project_id)", c.post('/api/task/add', json={
    'title': '关联任务T1', 'content': '测试', 'status': '待办',
    'priority': '中', 'category': '开发', 'project_id': pid
}))
show("GET /api/tasks", c.get('/api/tasks'))

print("\n=== 5. 关联笔记 ===")
show("POST /api/note/add (带project_id)", c.post('/api/note/add', json={
    'title': '关联笔记N1', 'content': '测试笔记', 'category': '技术',
    'project_id': pid
}))

print("\n=== 6. 关联问题 + 自动填充customer_name ===")
r3 = show("POST /api/issue/add (带customer_id+project_id, customer_name空)",
          c.post('/api/issue/add', json={
              'customer_id': cid, 'project_id': pid,
              'customer_name': '', 'issue_title': '测试问题',
              'issue_content': '客户反馈故障', 'priority': '高', 'status': 'pending'
          }))
show("GET /api/issues (验证自动填充)", c.get('/api/issues'))

print("\n=== 7. 客户详情 + 聚合看板 ===")
show(f"GET /api/customer/{cid}", c.get(f'/api/customer/{cid}'))
show(f"GET /api/customer/{cid}/dashboard", c.get(f'/api/customer/{cid}/dashboard'))

print("\n=== 8. 项目详情 ===")
show(f"GET /api/project/{pid}", c.get(f'/api/project/{pid}'))

print("\n=== 9. 前端页面 ===")
r = c.get('/')
html = r.get_data(as_text=True)
checks = ['customerPanel', 'customerModal', 'projectModal', 'customerDetailModal',
          'issueCustomerSelect', 'issueProjectSelect', 'taskProjectSelect', 'noteProjectSelect']
for ch in checks:
    print(f"  {ch}: {ch in html}")

print("\n=== 清理测试数据 ===")
if cid:
    show(f"PUT /api/customer/{cid} 删", c.put(f'/api/customer/{cid}', json={'is_deleted': 1}))
print("\n全部完成 ✓")

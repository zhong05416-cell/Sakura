from werkzeug.security import generate_password_hash

# 把引号里换成你想要的新密码
new_password = "123456"
new_hash = generate_password_hash(new_password, method="scrypt")

print("生成的密码哈希：")
print(new_hash)

#这是去MySQL里执行的
#UPDATE users SET password = '完整哈希字符串' WHERE id = 1;#后台数据库对应的id
# 社区图书漂流与共享管理系统 - 后端（Spring Boot + MyBatis + MySQL）

## 运行前准备
1. 确保 MySQL 已启动
2. 使用 Navicat 或命令行执行：`src/main/resources/db/init.sql`
3. 修改 `src/main/resources/application.yml` 里的数据库账号密码（默认 root/123456）

## 启动
- IntelliJ IDEA 直接运行：`com.fuzzes.bookshare.CommunityBookShareApplication`

启动后：
- 接口前缀：`http://localhost:8080/api`
- Swagger：`http://localhost:8080/swagger`

## 管理员账号
- 用户名：admin
- 密码：Admin123456

## 文件上传
- 上传目录：项目根目录 `./files`
- 访问路径：`http://localhost:8080/files/xxx.jpg`

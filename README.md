# 社区图书漂流与共享管理系统 (Community Book Drift & Share)

这是一个基于 **Spring Boot 3** 和 **Vue 3** 开发的前后端分离社区图书共享平台。该系统旨在促进社区内的图书流动，实现资源共享，并记录每一本书的“漂流轨迹”。

## 🌟 系统核心功能

- **图书管理**：用户可发布闲置图书，支持图片上传、分类标签、状态追踪（闲置/借出/漂流中）。
- **漂流记录**：记录图书在不同用户间的流转轨迹，打造“图书社交”。
- **申请与交易**：支持用户申请借阅或申领漂流图书，包含完整的状态审批流程。
- **互动评论**：用户可对图书进行心得交流和评论。
- **数据看板**：后台管理系统集成了 ECharts 可视化报表，实时展示社区图书流动数据。
- **通知系统**：即时反馈审核进度、借阅到期提醒等信息。

## 🛠️ 技术栈

### 后端 (Backend)
- **核心框架**：Spring Boot 3.3.5 / Java 17
- **持久层**：MyBatis
- **数据库**：MySQL 8.x
- **安全认证**：JWT (JSON Web Token) + BCrypt 加密
- **文档工具**：SpringDoc (Swagger UI)
- **工具库**：Lombok

### 前端 (Frontend)
- **框架**：Vue 3 (Composition API)
- **构建工具**：Vite
- **状态管理**：Pinia
- **组件库**：Element Plus
- **图表库**：ECharts
- **网络请求**：Axios

## 📂 项目目录结构

```text
my-fullstack-project/
├── community-book-backend/     # 后端 Spring Boot 源码
│   ├── src/                    # 业务代码
│   └── pom.xml                 # Maven 依赖管理
├── community-book-frontend/    # 前端 Vue 3 源码
│   ├── src/                    # 页面与组件
│   └── package.json            # 前端依赖管理
└── community_book.sql          # 数据库初始化脚本

🚀 快速开始
1. 数据库配置
(1)创建名为 community_book 的数据库。
(2)运行根目录下的 community_book.sql 脚本导入表结构和基础数据。
(3)修改后端 application.yml 中的数据库账号密码。

2. 后端启动
cd community-book-backend
# 确保已安装 Maven 和 JDK 17
mvn clean install
# 运行项目 (或通过 IDE 运行 CommunityBookShareApplication)
mvn spring-boot:run

后端地址：http://localhost:8080
API 文档：http://localhost:8080/swagger

3. 前端启动
cd community-book-frontend
# 安装依赖
npm install
# 启动开发服务器
npm run dev

访问地址：http://localhost:5173 (根据 Vite 默认端口)

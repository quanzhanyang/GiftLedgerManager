# 礼账管理系统

基于 Java Spring Boot + Vue 3 + Element Plus 的礼账（人情往来）管理系统。

## 技术栈

**后端**
- Java 1.8
- Spring Boot 2.7
- Spring Data JPA
- MySQL 8

**前端**
- Vue 3 + TypeScript
- Element Plus
- Vite
- Axios

## 数据库配置

- 地址：`jdbc:mysql://localhost:13306/democursor`
- 用户名：`root`
- 密码：`123abc`

### 初始化数据库

```bash
# 使用 MySQL 命令行
mysql -h 127.0.0.1 -P 13306 -u root -p123abc < scripts/init-db.sql

# 或手动执行
mysql -h 127.0.0.1 -P 13306 -u root -p123abc -e "CREATE DATABASE IF NOT EXISTS democursor DEFAULT CHARACTER SET utf8mb4;"
```

表结构由 JPA 自动创建（`ddl-auto: update`）。

## 运行项目

### 1. 启动后端

```bash
cd backend
# 使用指定 Maven
set MAVEN_HOME=C:\develop\apache-maven-3.9.9
%MAVEN_HOME%\bin\mvn spring-boot:run
```

### 2. 启动前端

```bash
cd frontend
npm install
npm run dev
```

### 3. 访问

- 前端：http://localhost:5173
- 后端 API：http://localhost:8080/api

## 功能说明

- **新增记录**：记录礼金往来（收礼/送礼）
- **编辑/删除**：管理已有记录
- **搜索筛选**：按姓名、类型、日期范围查询
- **统计汇总**：选定日期范围内的收支结余

## 项目结构

```
demo01/
├── backend/          # Spring Boot 后端
├── frontend/         # Vue 前端
├── scripts/          # 数据库脚本
└── README.md
```

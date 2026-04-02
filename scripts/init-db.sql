-- 创建数据库 democursor
CREATE DATABASE IF NOT EXISTS democursor
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE democursor;

-- 表由 JPA 自动创建，此脚本仅用于创建数据库
-- gift_record 表结构（参考）:
-- id BIGINT PRIMARY KEY AUTO_INCREMENT
-- record_date DATE NOT NULL
-- name VARCHAR(50) NOT NULL
-- relationship VARCHAR(50)
-- occasion VARCHAR(100)
-- amount DECIMAL(10,2) NOT NULL
-- type VARCHAR(10) NOT NULL  -- income/expense
-- remark VARCHAR(500)

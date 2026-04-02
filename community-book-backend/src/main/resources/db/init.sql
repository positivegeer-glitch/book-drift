/*
 Navicat / MySQL 8.0 直接运行本脚本即可。
 数据库：community_book
 字符集：utf8mb4
*/

CREATE DATABASE IF NOT EXISTS community_book DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE community_book;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS quiz_record;
DROP TABLE IF EXISTS quiz_question;
DROP TABLE IF EXISTS announcement;
DROP TABLE IF EXISTS book_comment;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS book_order;
DROP TABLE IF EXISTS book;
DROP TABLE IF EXISTS book_category;
DROP TABLE IF EXISTS sys_user;

CREATE TABLE sys_user (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL,
  phone VARCHAR(11) NOT NULL UNIQUE,
  nickname VARCHAR(50) NOT NULL,
  avatar_url VARCHAR(255) DEFAULT NULL,
  role VARCHAR(10) NOT NULL DEFAULT 'USER',        -- USER / ADMIN
  status VARCHAR(10) NOT NULL DEFAULT 'NORMAL',    -- NORMAL / BANNED
  credit_score INT NOT NULL DEFAULT 90,
  last_login_time DATETIME DEFAULT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_category (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL UNIQUE,
  sort INT NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(100) NOT NULL,
  author VARCHAR(100) NOT NULL,
  isbn VARCHAR(30) DEFAULT NULL,
  description TEXT DEFAULT NULL,
  category_id BIGINT DEFAULT NULL,
  condition_level VARCHAR(10) NOT NULL,            -- NEW/GOOD/FAIR/POOR
  mode VARCHAR(10) NOT NULL,                       -- CIRCULATE/DRIFT
  cover_url VARCHAR(255) DEFAULT NULL,             -- 可是网络链接或 /files/xxx.jpg
  owner_id BIGINT NOT NULL,                        -- 发布人（原主人）
  holder_id BIGINT NOT NULL,                       -- 当前持书人
  owner_message VARCHAR(255) DEFAULT NULL,         -- 主人寄语
  status VARCHAR(12) NOT NULL DEFAULT 'IDLE',      -- IDLE/APPLYING/IN_PROGRESS/OFF_SHELF
  on_shelf TINYINT NOT NULL DEFAULT 1,             -- 1上架 0下架
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_book_title(title),
  INDEX idx_book_holder(holder_id),
  INDEX idx_book_owner(owner_id),
  CONSTRAINT fk_book_category FOREIGN KEY (category_id) REFERENCES book_category(id),
  CONSTRAINT fk_book_owner FOREIGN KEY (owner_id) REFERENCES sys_user(id),
  CONSTRAINT fk_book_holder FOREIGN KEY (holder_id) REFERENCES sys_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_order (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  book_id BIGINT NOT NULL,
  mode VARCHAR(10) NOT NULL,                       -- CIRCULATE/DRIFT
  status VARCHAR(20) NOT NULL,                     -- APPLYING/REJECTED/WAIT_PICKUP/IN_PROGRESS/WAIT_RETURN/FINISHED/CANCELED
  from_user_id BIGINT NOT NULL,                    -- 发起流转前持书人（或原主人）
  to_user_id BIGINT NOT NULL,                      -- 申请人/借阅者/新持书人
  apply_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  approve_time DATETIME DEFAULT NULL,
  pickup_code CHAR(6) DEFAULT NULL,
  pickup_time DATETIME DEFAULT NULL,
  borrow_days INT DEFAULT NULL,                    -- 循环借阅：指定天数
  due_time DATETIME DEFAULT NULL,                  -- 循环借阅：到期时间；漂流：pickup_time+30天
  return_code CHAR(6) DEFAULT NULL,
  return_apply_time DATETIME DEFAULT NULL,
  finish_time DATETIME DEFAULT NULL,
  penalty_days INT NOT NULL DEFAULT 0,             -- 已扣分天数
  remark VARCHAR(255) DEFAULT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_order_book(book_id),
  INDEX idx_order_to(to_user_id),
  INDEX idx_order_from(from_user_id),
  CONSTRAINT fk_order_book FOREIGN KEY (book_id) REFERENCES book(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE notification (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  type VARCHAR(30) NOT NULL,
  title VARCHAR(100) NOT NULL,
  content VARCHAR(500) NOT NULL,
  related_order_id BIGINT DEFAULT NULL,
  related_book_id BIGINT DEFAULT NULL,
  is_read TINYINT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_notify_user(user_id),
  CONSTRAINT fk_notify_user FOREIGN KEY (user_id) REFERENCES sys_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_comment (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  book_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  rating TINYINT NOT NULL,
  content VARCHAR(500) NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_comment_book(book_id),
  CONSTRAINT fk_comment_book FOREIGN KEY (book_id) REFERENCES book(id),
  CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES sys_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE announcement (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(100) NOT NULL,
  content VARCHAR(500) NOT NULL,
  is_enabled TINYINT NOT NULL DEFAULT 1,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE quiz_question (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  type VARCHAR(10) NOT NULL,                       -- SINGLE / TRUEFALSE
  question VARCHAR(300) NOT NULL,
  option_a VARCHAR(200) NOT NULL,
  option_b VARCHAR(200) NOT NULL,
  option_c VARCHAR(200) DEFAULT NULL,
  option_d VARCHAR(200) DEFAULT NULL,
  answer VARCHAR(5) NOT NULL,                      -- A/B/C/D 或 T/F
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE quiz_record (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  session_id VARCHAR(36) NOT NULL,
  question_id BIGINT NOT NULL,
  answer_given VARCHAR(5) NOT NULL,
  is_correct TINYINT NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_quiz_user(user_id),
  INDEX idx_quiz_session(session_id),
  CONSTRAINT fk_quiz_user FOREIGN KEY (user_id) REFERENCES sys_user(id),
  CONSTRAINT fk_quiz_question FOREIGN KEY (question_id) REFERENCES quiz_question(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;

-- ====== 初始化数据 ======

INSERT INTO book_category(name, sort) VALUES
('文学', 1),('社科', 2),('计算机', 3),('少儿', 4),('生活', 5),('其他', 99);

INSERT INTO announcement(title, content, is_enabled) VALUES
('欢迎使用《社区图书漂流与共享管理系统》', '提示：借阅前请保持信用分≥70；爱心漂流周期固定30天，读完请及时点击【传递】。', 1);

-- 预置题库（可在后台继续增删改）
INSERT INTO quiz_question(type, question, option_a, option_b, option_c, option_d, answer) VALUES
('TRUEFALSE','拿到漂流书后可以随意涂画、撕页。','对','错',NULL,NULL,'F'),
('SINGLE','书籍封面有轻微破损时，最合理的处理是？','自行粘贴简单修补并告知下一位持书人','直接丢弃','不做任何处理也不告知','撕掉破损部分','A'),
('SINGLE','线下取书交接时，取书码应该由谁出示？','申请人出示给持书人核销','持书人出示给申请人','管理员出示','不需要取书码','A'),
('TRUEFALSE','循环借阅到期后必须归还原主。','对','错',NULL,NULL,'T'),
('SINGLE','为了保护书籍，借阅过程中建议？','远离水源和油污','随手放在餐桌边','用力折页当书签','把书借给未申请的陌生人','A'),
('SINGLE','发现书籍严重破损且影响阅读，应该？','联系原主/管理员说明情况','隐瞒不报','继续传递不说明','直接弃置','A'),
('TRUEFALSE','爱心漂流读完可以点击“传递”结束订单，成为新持书人。','对','错',NULL,NULL,'T'),
('SINGLE','循环借阅申请时，系统会拦截哪种情况？','信用分低于70','书籍封面很好看','作者很有名','书名长度很短','A'),
('SINGLE','评论星级的合理范围是？','1-5星','0-10星','只允许5星','不限','A'),
('TRUEFALSE','管理员可以封号/解封用户。','对','错',NULL,NULL,'T');

-- 创建管理员账号：admin / Admin123456
-- BCrypt 密文（Spring Security Crypto生成）：$2a$10$u..（这里是已生成好的）
INSERT INTO sys_user(username,password_hash,phone,nickname,avatar_url,role,status,credit_score)
VALUES ('admin','$2a$10$5gNrp/UxKOV1elHJvu6wpe9kP8QprIDptA755O3YwnLMpYDzg/FsO','13800000000','系统管理员',NULL,'ADMIN','NORMAL',100);


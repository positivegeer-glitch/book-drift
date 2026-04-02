/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3306
 Source Schema         : community_book

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 10/03/2026 23:29:03
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for announcement
-- ----------------------------
DROP TABLE IF EXISTS `announcement`;
CREATE TABLE `announcement`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_enabled` tinyint NOT NULL DEFAULT 1,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of announcement
-- ----------------------------
INSERT INTO `announcement` VALUES (1, '欢迎使用《社区图书漂流与共享管理系统》', '提示：借阅前请保持信用分≥70；爱心漂流周期固定30天，读完请及时点击【传递】。', 1, '2026-02-05 21:39:50');

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `isbn` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `condition_level` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cover_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `owner_id` bigint NOT NULL,
  `holder_id` bigint NOT NULL,
  `owner_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'IDLE',
  `on_shelf` tinyint NOT NULL DEFAULT 1,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_book_title`(`title` ASC) USING BTREE,
  INDEX `idx_book_holder`(`holder_id` ASC) USING BTREE,
  INDEX `idx_book_owner`(`owner_id` ASC) USING BTREE,
  INDEX `fk_book_category`(`category_id` ASC) USING BTREE,
  CONSTRAINT `fk_book_category` FOREIGN KEY (`category_id`) REFERENCES `book_category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_holder` FOREIGN KEY (`holder_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_book_owner` FOREIGN KEY (`owner_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 64 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES (1, '活着', '余华', '9787506365437', '社区共享：活着（王五分享1）（余华）。请文明借阅/漂流，爱护书籍。', 1, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/389698/32/1793/33881/696d8074F96c19829/00831f41f4a584a5.jpg.avif', 2, 2, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2025-11-04 09:58:00', '2026-02-08 01:00:32');
INSERT INTO `book` VALUES (2, '平凡的世界', '路遥', '9787020049295', '社区共享：平凡的世界（王五分享2）（路遥）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/148599/27/30480/36401/6413f60cFc9171741/02cf04652313d7d4.jpg.avif', 2, 2, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-10-16 04:05:00', '2026-02-08 01:00:16');
INSERT INTO `book` VALUES (3, '白夜行', '东野圭吾', '9787544258609', '社区共享：白夜行（王五分享3）（东野圭吾）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/306072/18/14872/19786/6863a314Fcb32fde0/a06716b2c39db71e.jpg.avif', 2, 8, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-12-05 15:07:00', '2026-02-08 00:59:49');
INSERT INTO `book` VALUES (4, '百年孤独', '加西亚·马尔克斯', '9787544253994', '社区共享：百年孤独（叶六分享1）（加西亚·马尔克斯）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/390177/3/2726/68704/696e40cdFbae5e48a/0083320320eedb0d.jpg.avif', 3, 3, '轻翻轻放，别折角哦。', 'IDLE', 1, '2026-01-06 14:43:00', '2026-02-08 00:59:31');
INSERT INTO `book` VALUES (5, '围城', '钱钟书', '9787020090006', '社区共享：围城（叶六分享2）（钱钟书）。请文明借阅/漂流，爱护书籍。', 1, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/261186/19/30470/115931/67ccd086F70424d2b/f3b5cb6fec1f18b8.jpg.avif', 3, 3, '希望这本书能带给你一点启发。', 'IDLE', 1, '2026-01-12 21:36:00', '2026-02-08 00:59:17');
INSERT INTO `book` VALUES (6, '追风筝的人', '卡勒德·胡赛尼', '9787208061644', '社区共享：追风筝的人（叶六分享3）（卡勒德·胡赛尼）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'CIRCULATE', 'https://img12.360buyimg.com/pcpubliccms/s1440x1440_g7/M01/0E/0E/rBEHZlCkwNYIAAAAAADxGasjrC8AAC0pQNFHQYAAPEx408.jpg', 3, 3, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-10-18 10:46:00', '2026-02-08 00:58:57');
INSERT INTO `book` VALUES (7, '三体', '刘慈欣', '9787536692930', '社区共享：三体（张七分享1）（刘慈欣）。请文明借阅/漂流，爱护书籍。', 1, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/336721/37/24256/86743/68f9ffebF631f235f/15f2df06e02fa668.jpg.avif', 4, 13, '保持干燥，远离水杯～', 'IDLE', 1, '2025-12-30 09:47:00', '2026-02-08 00:58:43');
INSERT INTO `book` VALUES (8, '小王子', '圣埃克苏佩里', '9787020042494', '社区共享：小王子（张七分享2）（圣埃克苏佩里）。请文明借阅/漂流，爱护书籍。', 1, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/138657/34/32243/120171/63b01b26F2e3d77d9/5a2559dec562d582.jpg.avif', 4, 4, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2025-12-13 15:31:00', '2026-02-08 00:58:13');
INSERT INTO `book` VALUES (9, '人类简史', '尤瓦尔·赫拉利', '9787508647357', '社区共享：人类简史（张七分享3）（尤瓦尔·赫拉利）。请文明借阅/漂流，爱护书籍。', 2, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/334847/18/8095/32615/68b6cd2dF89a6ba53/c1e7b1bdbf42ade6.jpg.avif', 4, 4, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-10-29 18:26:00', '2026-02-08 00:57:40');
INSERT INTO `book` VALUES (10, '乌合之众', '勒庞', '9787801093660', '社区共享：乌合之众（刘八分享1）（勒庞）。请文明借阅/漂流，爱护书籍。', 2, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/320705/4/128/219840/6822ab9eFe302ea25/4ff50d87ea279117.jpg.avif', 5, 5, '保持干燥，远离水杯～', 'IDLE', 1, '2025-12-18 04:52:00', '2026-02-08 00:57:23');
INSERT INTO `book` VALUES (11, '社会心理学', '戴维·迈尔斯', '9787115369840', '社区共享：社会心理学（刘八分享2）（戴维·迈尔斯）。请文明借阅/漂流，爱护书籍。', 2, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/199071/1/42961/34720/672d5f12F5bf8f63f/05df510409e948cd.jpg.avif', 5, 5, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-10-29 10:05:00', '2026-02-08 00:57:06');
INSERT INTO `book` VALUES (12, '枪炮、病菌与钢铁', '贾雷德·戴蒙德', '9787532739233', '社区共享：枪炮、病菌与钢铁（刘八分享3）（贾雷德·戴蒙德）。请文明借阅/漂流，爱护书籍。', 2, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/214385/17/9481/111627/61caca92Ee8d717e2/ce0e1a2a058d1726.jpg.avif', 5, 5, '保持干燥，远离水杯～', 'IDLE', 1, '2025-10-23 14:33:00', '2026-02-08 00:56:51');
INSERT INTO `book` VALUES (13, '原则', '瑞·达利欧', '9787508684031', '社区共享：原则（陈九分享1）（瑞·达利欧）。请文明借阅/漂流，爱护书籍。', 2, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/214936/33/15049/122673/6233de1aE55beadb5/2cd859174640152e.jpg.avif', 6, 6, '保持干燥，远离水杯～', 'IDLE', 1, '2025-12-15 16:31:00', '2026-02-08 00:56:34');
INSERT INTO `book` VALUES (14, '自控力', '凯利·麦格尼格尔', '9787514205039', '社区共享：自控力（陈九分享2）（凯利·麦格尼格尔）。请文明借阅/漂流，爱护书籍。', 2, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/290004/32/17763/68499/6914c7deF6ea04984/f968b50cd0cbdc8c.jpg.avif', 6, 6, '保持干燥，远离水杯～', 'OFF_SHELF', 0, '2025-11-06 12:53:00', '2026-02-08 00:56:15');
INSERT INTO `book` VALUES (15, '沟通的艺术', '罗纳德·B·阿德勒', '9787559608208', '社区共享：沟通的艺术（陈九分享3）（罗纳德·B·阿德勒）。请文明借阅/漂流，爱护书籍。', 2, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/339059/23/2702/54295/68af2873Fc4924228/87f294b7cd74b71d.jpg.avif', 6, 6, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2026-01-19 02:33:00', '2026-02-08 00:56:01');
INSERT INTO `book` VALUES (16, '深入理解计算机系统', 'Randal E. Bryant', '9787111544937', '社区共享：深入理解计算机系统（杨十分享1）（Randal E. Bryant）。请文明借阅/漂流，爱护书籍。', 3, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/8575/28/20611/33887/637df063Ef4543148/a1f1ab5a91410d67.jpg.avif', 7, 7, '保持干燥，远离水杯～', 'IDLE', 1, '2025-11-01 12:44:00', '2026-02-08 00:55:46');
INSERT INTO `book` VALUES (17, '算法图解', 'Aditya Bhargava', '9787115447630', '社区共享：算法图解（杨十分享2）（Aditya Bhargava）。请文明借阅/漂流，爱护书籍。', 3, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/220025/17/22474/28907/640c5afbF37d587f8/5872a09818200e60.jpg.avif', 7, 7, '保持干燥，远离水杯～', 'IDLE', 1, '2025-10-13 15:41:00', '2026-02-08 00:55:33');
INSERT INTO `book` VALUES (18, '代码整洁之道', 'Robert C. Martin', '9787115546081', '社区共享：代码整洁之道（杨十分享3）（Robert C. Martin）。请文明借阅/漂流，爱护书籍。', 3, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/156194/31/18738/326099/606270ffE7995f4e4/356aba552b721960.jpg.avif', 7, 7, '保持干燥，远离水杯～', 'IDLE', 1, '2025-12-17 06:26:00', '2026-02-08 00:55:15');
INSERT INTO `book` VALUES (19, 'Effective Java', 'Joshua Bloch', '9787111113850', '社区共享：Effective Java（赵十一分享1）（Joshua Bloch）。请文明借阅/漂流，爱护书籍。', 3, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/206049/13/42271/46317/664cc698Fd627b1c7/0945bb99ec81e67b.jpg.avif', 8, 8, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-12-02 11:53:00', '2026-02-08 00:55:03');
INSERT INTO `book` VALUES (20, 'Java核心技术', 'Cay S. Horstmann', '9787111445142', '社区共享：Java核心技术（赵十一分享2）（Cay S. Horstmann）。请文明借阅/漂流，爱护书籍。', 3, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/128210/13/37141/89685/647941caF3356b43a/584e3d86fd6d7399.jpg.avif', 8, 8, '保持干燥，远离水杯～', 'IDLE', 1, '2026-01-26 04:04:00', '2026-02-08 00:54:49');
INSERT INTO `book` VALUES (21, 'Spring实战', 'Craig Walls', '9787115417305', '社区共享：Spring实战（赵十一分享3）（Craig Walls）。请文明借阅/漂流，爱护书籍。', 3, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/179819/37/30510/96450/638036b8E67473ce7/11c2261700d8c7e0.jpg.avif', 8, 8, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-10-31 20:08:00', '2026-02-08 00:54:33');
INSERT INTO `book` VALUES (22, 'Vue.js设计与实现', '霍春阳', '9787115556332', '社区共享：Vue.js设计与实现（孙十二分享1）（霍春阳）。请文明借阅/漂流，爱护书籍。', 3, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/121576/29/37046/17772/649cb2f7Fd28ecf38/1cdfff6965b99d07.jpg.avif', 9, 9, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2025-11-09 20:25:00', '2026-02-08 00:54:15');
INSERT INTO `book` VALUES (23, '图解HTTP', '上野宣', '9787115351531', '社区共享：图解HTTP（孙十二分享2）（上野宣）。请文明借阅/漂流，爱护书籍。', 3, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/129373/40/32066/12565/637df231E19b42dfd/99d899d5c754d79b.jpg.avif', 9, 12, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2026-01-05 18:12:00', '2026-02-08 00:54:00');
INSERT INTO `book` VALUES (24, '深入浅出Docker', 'Nigel Poulton', '9787115504890', '社区共享：深入浅出Docker（孙十二分享3）（Nigel Poulton）。请文明借阅/漂流，爱护书籍。', 3, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/18066/2/10655/91138/5c88834aEeace63ac/a628287656019cbf.jpg.avif', 9, 9, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-12-07 19:32:00', '2026-02-08 00:53:47');
INSERT INTO `book` VALUES (25, 'Head First设计模式', 'Freeman', '9787115218209', '社区共享：Head First设计模式（周十三分享1）（Freeman）。请文明借阅/漂流，爱护书籍。', 3, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/118517/5/38129/25402/647a4c53F110cd055/0eaeef41027d01e1.jpg.avif', 10, 10, '保持干燥，远离水杯～', 'OFF_SHELF', 0, '2026-01-25 01:59:00', '2026-02-08 00:53:34');
INSERT INTO `book` VALUES (26, '时间简史', '史蒂芬·霍金', '9787535732309', '社区共享：时间简史（周十三分享2）（史蒂芬·霍金）。请文明借阅/漂流，爱护书籍。', 2, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/166938/15/34401/34213/647a4084Fd1fe88f7/d0f48c88c75c9071.jpg.avif', 10, 10, '轻翻轻放，别折角哦。', 'IDLE', 1, '2026-02-02 09:15:00', '2026-02-08 00:53:16');
INSERT INTO `book` VALUES (27, '夏洛的网', 'E. B. 怀特', '9787533260980', '社区共享：夏洛的网（周十三分享3）（E. B. 怀特）。请文明借阅/漂流，爱护书籍。', 4, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/99183/33/22026/142261/61dfd680E2b7533d5/7658245b6e45c9c4.jpg.avif', 10, 10, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-10-10 10:05:00', '2026-02-08 00:52:58');
INSERT INTO `book` VALUES (28, '窗边的小豆豆', '黑柳彻子', '9787513316057', '社区共享：窗边的小豆豆（吴十四分享1）（黑柳彻子）。请文明借阅/漂流，爱护书籍。', 4, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/62380/3/27624/57020/66d7e6ddF1bb5beb5/12f7c59732a95136.jpg.avif', 11, 11, '读完请及时处理订单，谢谢～', 'OFF_SHELF', 0, '2025-12-28 14:29:00', '2026-02-08 00:51:15');
INSERT INTO `book` VALUES (29, '昆虫记', '法布尔', '9787533956116', '社区共享：昆虫记（吴十四分享2）（法布尔）。请文明借阅/漂流，爱护书籍。', 4, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/288167/19/11690/46107/685a70bbF8bdd5b94/0862548ac255b6bf.jpg.avif', 11, 11, '爱书之人，善待书籍。', 'IDLE', 1, '2026-01-01 20:09:00', '2026-02-08 00:50:55');
INSERT INTO `book` VALUES (30, '哈利波特与魔法石', 'J.K. 罗琳', '9787020033427', '社区共享：哈利·波特与魔法石（吴十四分享3）（J.K. 罗琳）。请文明借阅/漂流，爱护书籍。', 4, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/119924/21/40642/68737/65016e1bF8e5c24c6/4caae63541f7adc7.jpg.avif', 11, 11, '希望这本书能带给你一点启发。', 'IDLE', 1, '2026-01-20 14:33:00', '2026-02-08 00:49:57');
INSERT INTO `book` VALUES (31, '不一样的卡梅拉', '约里波瓦', '9787556808175', '社区共享：不一样的卡梅拉（郑十五分享1）（约里波瓦）。请文明借阅/漂流，爱护书籍。', 4, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/146784/40/16226/302314/5fc24cd4E62b87f17/cadf96dc7b1e97e6.jpg.avif', 12, 12, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-12-04 12:57:00', '2026-02-08 00:49:40');
INSERT INTO `book` VALUES (32, '小猪唏哩呼噜', '孙幼军', '9787531332212', '社区共享：小猪唏哩呼噜（郑十五分享2）（孙幼军）。请文明借阅/漂流，爱护书籍。', 4, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/206275/23/8938/298986/6155575aEc9684d0b/eea5b6c5e450f336.jpg.avif', 12, 12, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-11-01 01:09:00', '2026-02-08 00:49:17');
INSERT INTO `book` VALUES (33, '给孩子讲宇宙', '尼尔·泰森', '9787559615030', '社区共享：给孩子讲宇宙（郑十五分享3）（尼尔·泰森）。请文明借阅/漂流，爱护书籍。', 4, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/241070/21/16065/132877/66ac8bdeFfeaf1986/cc866789cd5979b0.jpg.avif', 12, 12, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2026-01-08 18:32:00', '2026-02-08 00:49:00');
INSERT INTO `book` VALUES (34, '断舍离', '山下英子', '9787540467194', '社区共享：断舍离（冯十六分享1）（山下英子）。请文明借阅/漂流，爱护书籍。', 5, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/316732/14/16973/47171/68788754F74a5b330/39115711a79cf6a1.png.avif', 13, 13, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-12-28 21:45:00', '2026-02-08 00:48:40');
INSERT INTO `book` VALUES (35, '睡眠革命', '尼克·利特尔黑尔斯', '9787550299658', '社区共享：睡眠革命（冯十六分享2）（尼克·利特尔黑尔斯）。请文明借阅/漂流，爱护书籍。', 5, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/388678/37/15071/85759/697b2ff9Fd0541982/0083320320c1b945.jpg.avif', 13, 4, '轻翻轻放，别折角哦。', 'IDLE', 1, '2026-01-26 15:26:00', '2026-02-08 00:48:14');
INSERT INTO `book` VALUES (36, '跑步圣经', '比尔·皮尔斯', '9787213060588', '社区共享：跑步圣经（冯十六分享3）（比尔·皮尔斯）。请文明借阅/漂流，爱护书籍。', 5, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/143771/38/2275/468414/5f040463E0157c4a1/d6e44baecfa22a82.jpg.avif', 13, 13, '爱书之人，善待书籍。', 'IDLE', 1, '2026-01-11 22:29:00', '2026-02-08 00:47:45');
INSERT INTO `book` VALUES (37, '小家，越住越大', '逯薇', '9787508660196', '社区共享：小家，越住越大（吕十七分享1）（逯薇）。请文明借阅/漂流，爱护书籍。', 5, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t18640/288/2312350186/193783/2f3f5a17/5aefc45eNaeb36b28.jpg.avif', 14, 14, '爱书之人，善待书籍。', 'IDLE', 1, '2025-10-10 10:50:00', '2026-02-08 00:47:28');
INSERT INTO `book` VALUES (38, '刻意练习', '安德斯·艾利克森', '9787508667825', '社区共享：刻意练习（吕十七分享2）（安德斯·艾利克森）。请文明借阅/漂流，爱护书籍。', 5, 'POOR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/97070/22/34868/141836/65040e39Fb41a14d7/81f3ce688aa8365c.jpg.avif', 14, 14, '爱书之人，善待书籍。', 'OFF_SHELF', 0, '2025-12-30 21:42:00', '2026-02-08 00:47:07');
INSERT INTO `book` VALUES (39, '了不起的我', '史蒂夫·斯科特', '9787559641443', '社区共享：了不起的我（吕十七分享3）（史蒂夫·斯科特）。请文明借阅/漂流，爱护书籍。', 5, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/142688/38/32715/206645/63aead9aFe32bff36/63b003e5da7c3ec0.jpg.avif', 14, 14, '轻翻轻放，别折角哦。', 'IDLE', 1, '2026-01-09 02:47:00', '2026-02-08 00:46:41');
INSERT INTO `book` VALUES (40, '瓦尔登湖', '梭罗', '9787532768951', '社区共享：瓦尔登湖（史十八分享1）（梭罗）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/339857/24/1371/89370/68abfa5dFcd880ef0/b4a677f8cd0809fb.png.avif', 15, 15, '爱书之人，善待书籍。', 'IDLE', 1, '2026-01-26 10:23:00', '2026-02-08 00:46:23');
INSERT INTO `book` VALUES (41, '月亮与六便士', '毛姆', '9787544288372', '社区共享：月亮与六便士（史十八分享2）（毛姆）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/99340/19/32929/81871/63085eb8Eaf902506/d4dcc15dd42a2f8b.jpg.avif', 15, 15, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2025-11-29 09:06:00', '2026-02-08 00:46:00');
INSERT INTO `book` VALUES (42, '目送', '龙应台', '9787530210604', '社区共享：目送（史十八分享3）（龙应台）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/359241/5/15445/407663/692c236eF53d4474b/94a055761d13c256.jpg.avif', 15, 15, '轻翻轻放，别折角哦。', 'OFF_SHELF', 0, '2025-11-08 04:35:00', '2026-02-08 00:45:38');
INSERT INTO `book` VALUES (43, '解忧杂货店', '东野圭吾', '9787544270878', '社区共享：解忧杂货店（邱十九分享1）（东野圭吾）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/383435/25/22781/67007/6969974bF10a59529/0083320320d3a38b.jpg.avif', 16, 16, '保持干燥，远离水杯～', 'IDLE', 1, '2025-11-15 09:34:00', '2026-02-08 00:45:10');
INSERT INTO `book` VALUES (44, '活着', '余华', '9787506365437', '社区共享：活着（邱十九分享2）（余华）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/300914/34/23665/66641/687a0bd0F35f496f9/d9597a22db3ca032.jpg.avif', 16, 16, '希望这本书能带给你一点启发。', 'IDLE', 1, '2026-01-06 14:15:00', '2026-02-08 00:44:46');
INSERT INTO `book` VALUES (45, '平凡的世界', '路遥', '9787020049129', '社区共享：平凡的世界（邱十九分享3）（路遥）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/246323/18/12497/274186/667e65fbF61266e1c/5fdb08a618717e29.png.avif', 16, 16, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-12-14 07:18:00', '2026-02-08 00:44:32');
INSERT INTO `book` VALUES (46, '白夜行', '东野圭吾', '9787544258609', '社区共享：白夜行（孔二十分享1）（东野圭吾）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/306072/18/14872/19786/6863a314Fcb32fde0/a06716b2c39db71e.jpg.avif', 17, 17, '爱书之人，善待书籍。', 'IDLE', 1, '2025-10-29 10:00:00', '2026-02-08 00:44:03');
INSERT INTO `book` VALUES (47, '百年孤独', '加西亚·马尔克斯', '9787544253994', '社区共享：百年孤独（孔二十分享2）（加西亚·马尔克斯）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/320748/19/15438/69573/6870ded7F2cd9c63f/32aa6b344225796d.jpg.avif', 17, 17, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-11-26 05:28:00', '2026-02-08 00:43:38');
INSERT INTO `book` VALUES (48, '围城', '钱钟书', '9787020024759', '社区共享：围城（孔二十分享3）（钱钟书）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/261186/19/30470/115931/67ccd086F70424d2b/f3b5cb6fec1f18b8.jpg.avif', 17, 17, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2025-10-13 09:04:00', '2026-02-08 00:43:19');
INSERT INTO `book` VALUES (49, '追风筝的人', '卡勒德·胡赛尼', '9787544244240', '社区共享：追风筝的人（曹二十一分享1）（卡勒德·胡赛尼）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'DRIFT', 'https://img12.360buyimg.com/pcpubliccms/s1440x1440_g7/M01/0E/0E/rBEHZlCkwNYIAAAAAADxGasjrC8AAC0pQNFHQYAAPEx408.jpg', 18, 18, '保持干燥，远离水杯～', 'IDLE', 1, '2026-01-12 21:07:00', '2026-02-08 00:43:03');
INSERT INTO `book` VALUES (50, '三体', '刘慈欣', '9787536692930', '社区共享：三体（曹二十一分享2）（刘慈欣）。请文明借阅/漂流，爱护书籍。', 1, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/158489/6/34720/23440/63e29ab2F0fd3fe25/da284cb6940311f9.jpg.avif', 18, 18, '轻翻轻放，别折角哦。', 'OFF_SHELF', 0, '2025-11-08 18:41:00', '2026-02-08 00:42:31');
INSERT INTO `book` VALUES (51, '小王子', '圣埃克苏佩里', '9787544253256', '社区共享：小王子（曹二十一分享3）（圣埃克苏佩里）。请文明借阅/漂流，爱护书籍。', 1, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/138657/34/32243/120171/63b01b26F2e3d77d9/5a2559dec562d582.jpg.avif', 18, 18, '保持干燥，远离水杯～', 'IDLE', 1, '2026-01-19 08:13:00', '2026-02-08 00:42:07');
INSERT INTO `book` VALUES (52, '人类简史', '尤瓦尔·赫拉利', '9787508647357', '社区共享：人类简史（严二十二分享1）（尤瓦尔·赫拉利）。请文明借阅/漂流，爱护书籍。', 2, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/334847/18/8095/32615/68b6cd2dF89a6ba53/c1e7b1bdbf42ade6.jpg.avif', 19, 19, '希望这本书能带给你一点启发。', 'IDLE', 1, '2025-12-27 16:47:00', '2026-02-08 00:41:49');
INSERT INTO `book` VALUES (53, '乌合之众', '勒庞', '9787510055515', '社区共享：乌合之众（严二十二分享2）（勒庞）。请文明借阅/漂流，爱护书籍。', 2, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/320705/4/128/219840/6822ab9eFe302ea25/4ff50d87ea279117.jpg.avif', 19, 19, '爱书之人，善待书籍。', 'IDLE', 1, '2026-01-01 10:55:00', '2026-02-08 00:41:23');
INSERT INTO `book` VALUES (54, '社会心理学', '戴维·迈尔斯', '9787115416315', '社区共享：社会心理学（严二十二分享3）（戴维·迈尔斯）。请文明借阅/漂流，爱护书籍。', 2, 'NEW', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/199071/1/42961/34720/672d5f12F5bf8f63f/05df510409e948cd.jpg.avif', 19, 19, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2026-02-02 01:11:00', '2026-02-08 00:41:03');
INSERT INTO `book` VALUES (55, '枪炮、病菌与钢铁', '贾雷德·戴蒙德', '9787508643154', '社区共享：枪炮、病菌与钢铁（华二十三分享1）（贾雷德·戴蒙德）。请文明借阅/漂流，爱护书籍。', 2, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/207681/28/50528/41998/67497020F37728385/b52cd0ee28b9ccfe.jpg.avif', 20, 20, '爱书之人，善待书籍。', 'IDLE', 1, '2025-10-30 21:25:00', '2026-02-08 00:40:45');
INSERT INTO `book` VALUES (56, '原则', '瑞·达利欧', '9787508686846', '社区共享：原则（华二十三分享2）（瑞·达利欧）。请文明借阅/漂流，爱护书籍。', 2, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/342833/37/4263/29332/68cb047bF2d82a202/94bd8d9f628e737b.jpg.avif', 20, 20, '读完请及时处理订单，谢谢～', 'IDLE', 1, '2026-01-23 13:03:00', '2026-02-08 00:40:33');
INSERT INTO `book` VALUES (57, '自控力', '凯利·麦格尼格尔', '9787508633559', '社区共享：自控力（华二十三分享3）（凯利·麦格尼格尔）。请文明借阅/漂流，爱护书籍。', 2, 'FAIR', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/290004/32/17763/68499/6914c7deF6ea04984/f968b50cd0cbdc8c.jpg.avif', 20, 20, '爱书之人，善待书籍。', 'OFF_SHELF', 0, '2025-11-19 18:51:00', '2026-02-08 00:39:46');
INSERT INTO `book` VALUES (58, '沟通的艺术', '罗纳德·B·阿德勒', '9787115482074', '社区共享：沟通的艺术（秦二十四分享1）（罗纳德·B·阿德勒）。请文明借阅/漂流，爱护书籍。', 2, 'NEW', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/339059/23/2702/54295/68af2873Fc4924228/87f294b7cd74b71d.jpg.avif', 21, 21, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-12-25 00:03:00', '2026-02-08 00:39:27');
INSERT INTO `book` VALUES (59, '深入理解计算机系统', 'Randal E. Bryant', '9787111544937', '社区共享：深入理解计算机系统（秦二十四分享2）（Randal E. Bryant）。请文明借阅/漂流，爱护书籍。', 3, 'GOOD', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/8575/28/20611/33887/637df063Ef4543148/a1f1ab5a91410d67.jpg.avif', 21, 21, '轻翻轻放，别折角哦。', 'IDLE', 1, '2025-11-07 04:18:00', '2026-02-08 00:39:09');
INSERT INTO `book` VALUES (60, '算法图解', 'Aditya Bhargava', '9787115447630', '社区共享：算法图解（秦二十四分享3）（Aditya Bhargava）。请文明借阅/漂流，爱护书籍。', 3, 'POOR', 'DRIFT', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/220025/17/22474/28907/640c5afbF37d587f8/5872a09818200e60.jpg.avif', 21, 21, '读完请及时处理订单，谢谢～', 'OFF_SHELF', 0, '2025-11-14 12:51:00', '2026-02-08 11:40:12');
INSERT INTO `book` VALUES (61, '计算机组成原理', '唐朔飞', '9787040545180', '本书通过对一台实际计 算机的剖析，使读者 深入 地理解总线是如何将计算机 各大部件互连成整机的。全 书共分为4篇，第1篇（ 、2章）介绍计算机的基本 组成、发展及应用；第2篇 （第3～5章）介绍系统总线 、存储器（包括主存储器、 高速缓冲存储器和辅助存储 器）和输入输出系统；第3 篇（第6～8章）介绍CPU的 特性、结构和功能，包括计 算机的算术逻辑单元、指令 系统、指令流水、RISC技 术及中断系统；第4篇（第9 、10章）介绍控制单元的功 能和设计，包括时序系统以 及采用组合逻辑和微程序设 计控制单元的设计思想与实 现措施。每章后均附有思考 题与习题。', 3, 'GOOD', 'CIRCULATE', 'https://img10.360buyimg.com/pcpubliccms/s1440x1440_jfs/t1/236532/12/17592/33888/665b1a2fF8165b485/0a56f60a9fdf26f9.jpg.avif', 10, 10, '增加知识', 'IDLE', 1, '2026-02-06 02:34:19', '2026-02-08 00:38:49');
INSERT INTO `book` VALUES (62, '生死疲劳', '莫言', '9787533960223', '讲述了一个被冤杀的地主经历了六道轮回，变成驴、牛、猪、狗、猴，最后终于又转生为一个带着先天性不可治愈疾病的大头婴儿；这个大头婴儿滔滔不绝地讲述着他身为畜牲时的种种奇特感受，以及地主西门闹一家和农民蓝解放一家半个多世纪生死疲劳的悲欢故事。小说透过各种动物的眼睛，观照并体味了五十多年来中国乡村社会的庞杂喧哗、充满苦难的蜕变历史。', 1, 'FAIR', 'CIRCULATE', 'http://localhost:8080/files/246d5b2893c3426fbb1f30867311736d.jpg', 1, 1, '请爱惜', 'IDLE', 1, '2026-02-08 01:04:13', '2026-02-28 21:33:22');
INSERT INTO `book` VALUES (63, '黑客与画家', '保罗·格雷厄姆', '9787115249494', '本书是硅谷创业之父Paul Graham 的文集，主要介绍黑客即优秀程序员的爱好和动机，讨论黑客成长、黑客对世界的贡献以及编程语言和黑客工作方法等所有对计算机时代感兴趣的人的一些话题。书中的内容不但有助于了解计算机编程的本质、互联网行业的规则，还会帮助读者了解我们这个时代，迫使读者独立思考。', 3, 'FAIR', 'CIRCULATE', 'http://localhost:8080/files/ab2032752e234eada0988f1301bf5f5b.png', 22, 22, '还行', 'IDLE', 1, '2026-02-09 17:29:19', '2026-02-28 21:32:26');

-- ----------------------------
-- Table structure for book_category
-- ----------------------------
DROP TABLE IF EXISTS `book_category`;
CREATE TABLE `book_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sort` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book_category
-- ----------------------------
INSERT INTO `book_category` VALUES (1, '文学', 1);
INSERT INTO `book_category` VALUES (2, '社科', 2);
INSERT INTO `book_category` VALUES (3, '计算机', 3);
INSERT INTO `book_category` VALUES (4, '少儿', 4);
INSERT INTO `book_category` VALUES (5, '生活', 5);
INSERT INTO `book_category` VALUES (6, '其他', 99);

-- ----------------------------
-- Table structure for book_comment
-- ----------------------------
DROP TABLE IF EXISTS `book_comment`;
CREATE TABLE `book_comment`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `book_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `rating` tinyint NOT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_comment_book`(`book_id` ASC) USING BTREE,
  INDEX `fk_comment_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_comment_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 92 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book_comment
-- ----------------------------
INSERT INTO `book_comment` VALUES (1, 25, 21, 3, '故事很打动人，读完还想再翻一遍。', '2026-01-29 13:33:00');
INSERT INTO `book_comment` VALUES (2, 1, 19, 5, '内容有点深，需要慢慢消化。', '2025-12-19 22:56:00');
INSERT INTO `book_comment` VALUES (3, 43, 12, 5, '书页很干净，读起来很舒服。', '2025-11-12 08:14:00');
INSERT INTO `book_comment` VALUES (4, 58, 11, 5, '故事很打动人，读完还想再翻一遍。', '2025-11-10 22:40:00');
INSERT INTO `book_comment` VALUES (5, 26, 12, 5, '排版清晰，适合碎片时间阅读。', '2026-01-10 22:18:00');
INSERT INTO `book_comment` VALUES (6, 25, 7, 5, '故事很打动人，读完还想再翻一遍。', '2025-12-14 18:07:00');
INSERT INTO `book_comment` VALUES (7, 1, 12, 4, '内容有点深，需要慢慢消化。', '2025-12-10 17:22:00');
INSERT INTO `book_comment` VALUES (8, 42, 12, 4, '适合静下心慢慢读。', '2025-12-09 14:47:00');
INSERT INTO `book_comment` VALUES (9, 33, 18, 5, '排版清晰，适合碎片时间阅读。', '2025-11-12 09:42:00');
INSERT INTO `book_comment` VALUES (10, 33, 13, 3, '内容有点深，需要慢慢消化。', '2025-11-10 02:46:00');
INSERT INTO `book_comment` VALUES (11, 52, 8, 3, '封面有一点点磨损，但整体很新。', '2026-01-30 04:30:00');
INSERT INTO `book_comment` VALUES (12, 40, 4, 4, '建议大家遵守规则，按时归还/传递。', '2025-11-15 17:48:00');
INSERT INTO `book_comment` VALUES (13, 46, 14, 4, '建议大家遵守规则，按时归还/传递。', '2026-01-04 07:19:00');
INSERT INTO `book_comment` VALUES (14, 45, 2, 3, '建议大家遵守规则，按时归还/传递。', '2026-01-07 06:09:00');
INSERT INTO `book_comment` VALUES (15, 45, 19, 4, '封面有一点点磨损，但整体很新。', '2025-11-25 04:02:00');
INSERT INTO `book_comment` VALUES (16, 55, 5, 4, '排版清晰，适合碎片时间阅读。', '2025-12-06 14:27:00');
INSERT INTO `book_comment` VALUES (17, 36, 12, 4, '好书，值得二刷。', '2025-12-11 18:32:00');
INSERT INTO `book_comment` VALUES (18, 58, 7, 5, '适合静下心慢慢读。', '2025-12-09 03:12:00');
INSERT INTO `book_comment` VALUES (19, 16, 11, 5, '适合静下心慢慢读。', '2025-11-16 04:43:00');
INSERT INTO `book_comment` VALUES (20, 29, 4, 5, '故事很打动人，读完还想再翻一遍。', '2026-01-05 03:39:00');
INSERT INTO `book_comment` VALUES (21, 21, 20, 3, '排版清晰，适合碎片时间阅读。', '2026-01-16 04:36:00');
INSERT INTO `book_comment` VALUES (22, 45, 6, 5, '内容有点深，需要慢慢消化。', '2026-01-26 22:34:00');
INSERT INTO `book_comment` VALUES (23, 22, 20, 4, '建议大家遵守规则，按时归还/传递。', '2026-01-28 05:07:00');
INSERT INTO `book_comment` VALUES (24, 27, 15, 5, '封面有一点点磨损，但整体很新。', '2025-11-22 23:30:00');
INSERT INTO `book_comment` VALUES (25, 1, 14, 4, '建议大家遵守规则，按时归还/传递。', '2025-12-12 18:13:00');
INSERT INTO `book_comment` VALUES (26, 48, 20, 5, '内容有点深，需要慢慢消化。', '2025-12-04 04:43:00');
INSERT INTO `book_comment` VALUES (27, 28, 18, 3, '建议大家遵守规则，按时归还/传递。', '2025-12-22 14:17:00');
INSERT INTO `book_comment` VALUES (28, 52, 14, 5, '排版清晰，适合碎片时间阅读。', '2025-12-07 07:21:00');
INSERT INTO `book_comment` VALUES (29, 35, 2, 4, '封面有一点点磨损，但整体很新。', '2026-01-24 15:33:00');
INSERT INTO `book_comment` VALUES (30, 9, 17, 3, '封面有一点点磨损，但整体很新。', '2026-01-01 23:40:00');
INSERT INTO `book_comment` VALUES (31, 14, 17, 4, '书页很干净，读起来很舒服。', '2025-12-18 03:12:00');
INSERT INTO `book_comment` VALUES (32, 54, 15, 4, '读完收获很大，感谢分享！', '2025-12-06 11:13:00');
INSERT INTO `book_comment` VALUES (33, 35, 3, 4, '内容有点深，需要慢慢消化。', '2025-11-13 09:11:00');
INSERT INTO `book_comment` VALUES (34, 42, 3, 3, '内容有点深，需要慢慢消化。', '2026-01-10 11:21:00');
INSERT INTO `book_comment` VALUES (35, 10, 10, 3, '适合静下心慢慢读。', '2025-11-11 08:24:00');
INSERT INTO `book_comment` VALUES (36, 14, 17, 5, '故事很打动人，读完还想再翻一遍。', '2025-12-19 06:22:00');
INSERT INTO `book_comment` VALUES (37, 39, 5, 3, '故事很打动人，读完还想再翻一遍。', '2026-01-21 17:59:00');
INSERT INTO `book_comment` VALUES (38, 60, 11, 5, '建议大家遵守规则，按时归还/传递。', '2025-12-15 13:48:00');
INSERT INTO `book_comment` VALUES (39, 5, 21, 5, '内容有点深，需要慢慢消化。', '2026-01-21 13:11:00');
INSERT INTO `book_comment` VALUES (40, 20, 5, 5, '封面有一点点磨损，但整体很新。', '2025-12-21 18:33:00');
INSERT INTO `book_comment` VALUES (41, 43, 13, 3, '好书，值得二刷。', '2025-11-14 02:00:00');
INSERT INTO `book_comment` VALUES (42, 55, 15, 4, '读完收获很大，感谢分享！', '2025-12-11 00:20:00');
INSERT INTO `book_comment` VALUES (43, 58, 16, 5, '排版清晰，适合碎片时间阅读。', '2025-12-11 06:14:00');
INSERT INTO `book_comment` VALUES (44, 34, 10, 5, '好书，值得二刷。', '2025-12-04 21:33:00');
INSERT INTO `book_comment` VALUES (45, 53, 21, 4, '书页很干净，读起来很舒服。', '2026-01-04 09:43:00');
INSERT INTO `book_comment` VALUES (46, 57, 16, 3, '适合静下心慢慢读。', '2025-11-23 16:18:00');
INSERT INTO `book_comment` VALUES (47, 25, 13, 3, '适合静下心慢慢读。', '2025-12-25 06:29:00');
INSERT INTO `book_comment` VALUES (48, 14, 14, 4, '书页很干净，读起来很舒服。', '2025-12-30 16:16:00');
INSERT INTO `book_comment` VALUES (49, 57, 10, 5, '封面有一点点磨损，但整体很新。', '2025-11-30 05:55:00');
INSERT INTO `book_comment` VALUES (50, 16, 16, 4, '好书，值得二刷。', '2026-01-04 13:30:00');
INSERT INTO `book_comment` VALUES (51, 42, 18, 4, '封面有一点点磨损，但整体很新。', '2026-01-24 02:46:00');
INSERT INTO `book_comment` VALUES (52, 26, 9, 4, '书页很干净，读起来很舒服。', '2025-12-05 18:27:00');
INSERT INTO `book_comment` VALUES (53, 23, 16, 5, '好书，值得二刷。', '2025-12-24 00:16:00');
INSERT INTO `book_comment` VALUES (54, 30, 10, 4, '故事很打动人，读完还想再翻一遍。', '2026-01-06 08:14:00');
INSERT INTO `book_comment` VALUES (55, 13, 13, 3, '好书，值得二刷。', '2025-11-08 06:48:00');
INSERT INTO `book_comment` VALUES (56, 14, 18, 4, '好书，值得二刷。', '2025-11-20 02:54:00');
INSERT INTO `book_comment` VALUES (57, 54, 8, 4, '内容有点深，需要慢慢消化。', '2025-12-20 06:41:00');
INSERT INTO `book_comment` VALUES (58, 1, 20, 3, '故事很打动人，读完还想再翻一遍。', '2026-01-30 10:25:00');
INSERT INTO `book_comment` VALUES (59, 19, 6, 5, '适合静下心慢慢读。', '2026-01-22 11:24:00');
INSERT INTO `book_comment` VALUES (60, 19, 18, 4, '适合静下心慢慢读。', '2025-12-23 06:57:00');
INSERT INTO `book_comment` VALUES (61, 17, 18, 3, '读完收获很大，感谢分享！', '2025-12-14 20:56:00');
INSERT INTO `book_comment` VALUES (62, 37, 3, 3, '排版清晰，适合碎片时间阅读。', '2025-11-24 02:55:00');
INSERT INTO `book_comment` VALUES (63, 16, 5, 5, '建议大家遵守规则，按时归还/传递。', '2025-11-18 16:10:00');
INSERT INTO `book_comment` VALUES (64, 40, 9, 5, '建议大家遵守规则，按时归还/传递。', '2025-12-08 21:41:00');
INSERT INTO `book_comment` VALUES (65, 56, 21, 4, '故事很打动人，读完还想再翻一遍。', '2025-11-23 16:57:00');
INSERT INTO `book_comment` VALUES (66, 40, 5, 3, '内容有点深，需要慢慢消化。', '2026-01-01 14:55:00');
INSERT INTO `book_comment` VALUES (67, 11, 10, 3, '好书，值得二刷。', '2026-01-26 07:00:00');
INSERT INTO `book_comment` VALUES (68, 27, 17, 5, '适合静下心慢慢读。', '2025-12-29 10:46:00');
INSERT INTO `book_comment` VALUES (69, 19, 12, 5, '适合静下心慢慢读。', '2026-01-25 14:46:00');
INSERT INTO `book_comment` VALUES (70, 60, 10, 5, '内容有点深，需要慢慢消化。', '2025-12-12 08:26:00');
INSERT INTO `book_comment` VALUES (71, 15, 7, 4, '排版清晰，适合碎片时间阅读。', '2026-01-26 10:50:00');
INSERT INTO `book_comment` VALUES (72, 51, 11, 5, '故事很打动人，读完还想再翻一遍。', '2025-12-10 08:31:00');
INSERT INTO `book_comment` VALUES (73, 45, 11, 5, '建议大家遵守规则，按时归还/传递。', '2025-12-31 19:26:00');
INSERT INTO `book_comment` VALUES (74, 32, 17, 3, '封面有一点点磨损，但整体很新。', '2025-12-10 12:40:00');
INSERT INTO `book_comment` VALUES (75, 39, 10, 3, '读完收获很大，感谢分享！', '2026-01-05 14:07:00');
INSERT INTO `book_comment` VALUES (76, 56, 21, 5, '封面有一点点磨损，但整体很新。', '2025-11-10 03:24:00');
INSERT INTO `book_comment` VALUES (77, 3, 8, 4, '好书，值得二刷。', '2025-11-12 21:02:00');
INSERT INTO `book_comment` VALUES (78, 18, 8, 5, '建议大家遵守规则，按时归还/传递。', '2025-11-14 20:55:00');
INSERT INTO `book_comment` VALUES (79, 31, 14, 4, '书页很干净，读起来很舒服。', '2025-12-24 14:54:00');
INSERT INTO `book_comment` VALUES (80, 55, 7, 4, '建议大家遵守规则，按时归还/传递。', '2025-11-07 20:42:00');
INSERT INTO `book_comment` VALUES (81, 43, 14, 5, '封面有一点点磨损，但整体很新。', '2025-12-08 09:40:00');
INSERT INTO `book_comment` VALUES (82, 17, 13, 3, '建议大家遵守规则，按时归还/传递。', '2025-12-01 11:18:00');
INSERT INTO `book_comment` VALUES (83, 56, 19, 4, '建议大家遵守规则，按时归还/传递。', '2026-01-29 05:27:00');
INSERT INTO `book_comment` VALUES (84, 24, 18, 5, '适合静下心慢慢读。', '2026-01-29 05:43:00');
INSERT INTO `book_comment` VALUES (85, 36, 6, 4, '适合静下心慢慢读。', '2025-11-06 20:53:00');
INSERT INTO `book_comment` VALUES (86, 2, 10, 5, '排版清晰，适合碎片时间阅读。', '2025-12-26 19:00:00');
INSERT INTO `book_comment` VALUES (87, 36, 16, 3, '内容有点深，需要慢慢消化。', '2026-01-20 21:53:00');
INSERT INTO `book_comment` VALUES (88, 42, 6, 4, '故事很打动人，读完还想再翻一遍。', '2025-11-30 13:43:00');
INSERT INTO `book_comment` VALUES (89, 27, 18, 4, '内容有点深，需要慢慢消化。', '2025-12-07 18:51:00');
INSERT INTO `book_comment` VALUES (90, 25, 8, 5, '好书，值得二刷。', '2026-01-18 09:43:00');
INSERT INTO `book_comment` VALUES (91, 62, 22, 5, '看过，很好看', '2026-02-28 21:31:07');

-- ----------------------------
-- Table structure for book_order
-- ----------------------------
DROP TABLE IF EXISTS `book_order`;
CREATE TABLE `book_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `book_id` bigint NOT NULL,
  `mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `from_user_id` bigint NOT NULL,
  `to_user_id` bigint NOT NULL,
  `apply_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `approve_time` datetime NULL DEFAULT NULL,
  `pickup_code` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pickup_time` datetime NULL DEFAULT NULL,
  `borrow_days` int NULL DEFAULT NULL,
  `due_time` datetime NULL DEFAULT NULL,
  `return_code` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `return_apply_time` datetime NULL DEFAULT NULL,
  `finish_time` datetime NULL DEFAULT NULL,
  `penalty_days` int NOT NULL DEFAULT 0,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_book`(`book_id` ASC) USING BTREE,
  INDEX `idx_order_to`(`to_user_id` ASC) USING BTREE,
  INDEX `idx_order_from`(`from_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book_order
-- ----------------------------
INSERT INTO `book_order` VALUES (1, 3, 'DRIFT', 'FINISHED', 2, 8, '2025-12-30 06:09:00', '2025-12-30 12:09:00', '025990', '2025-12-31 15:09:00', NULL, '2026-01-30 15:09:00', NULL, NULL, '2026-02-07 15:50:40', 7, NULL, '2026-02-05 21:40:06', '2026-02-07 15:50:40');
INSERT INTO `book_order` VALUES (2, 7, 'DRIFT', 'FINISHED', 4, 13, '2026-01-20 12:01:00', '2026-01-20 23:01:00', '841204', '2026-01-22 02:01:00', NULL, '2026-02-21 02:01:00', NULL, NULL, '2026-02-05 21:51:43', 0, NULL, '2026-02-05 21:40:06', '2026-02-05 21:51:43');
INSERT INTO `book_order` VALUES (3, 8, 'CIRCULATE', 'FINISHED', 4, 11, '2026-01-04 12:09:00', '2026-01-04 20:09:00', '166931', '2026-01-05 14:09:00', 7, '2026-01-12 14:09:00', '231647', '2026-02-05 21:56:22', '2026-02-05 21:57:33', 0, NULL, '2026-02-05 21:40:06', '2026-02-05 21:57:33');
INSERT INTO `book_order` VALUES (4, 16, 'DRIFT', 'CANCELED', 7, 15, '2026-02-02 20:46:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '申请人取消', '2026-02-05 21:40:06', '2026-02-05 21:55:07');
INSERT INTO `book_order` VALUES (5, 19, 'CIRCULATE', 'REJECTED', 8, 9, '2026-01-21 00:41:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '自己还想看', '2026-02-05 21:40:06', '2026-02-05 21:46:16');
INSERT INTO `book_order` VALUES (6, 23, 'DRIFT', 'FINISHED', 9, 12, '2025-12-31 04:46:00', '2025-12-31 05:46:00', '202511', '2026-01-02 00:46:00', NULL, '2026-02-01 00:46:00', NULL, NULL, '2026-02-05 21:55:52', 0, NULL, '2026-02-05 21:40:06', '2026-02-05 21:55:52');
INSERT INTO `book_order` VALUES (7, 30, 'CIRCULATE', 'CANCELED', 11, 15, '2026-01-25 03:05:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '申请人取消', '2026-02-05 21:40:06', '2026-02-05 21:55:06');
INSERT INTO `book_order` VALUES (8, 35, 'DRIFT', 'FINISHED', 13, 4, '2026-01-27 00:19:00', '2026-02-05 21:51:41', '525766', '2026-02-05 21:53:03', NULL, '2026-03-07 21:53:03', NULL, NULL, '2026-02-05 21:53:28', 0, NULL, '2026-02-05 21:40:06', '2026-02-05 21:53:28');
INSERT INTO `book_order` VALUES (9, 40, 'CIRCULATE', 'CANCELED', 15, 19, '2026-01-22 14:07:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '申请人取消', '2026-02-05 21:40:06', '2026-02-05 21:50:37');
INSERT INTO `book_order` VALUES (10, 43, 'CIRCULATE', 'FINISHED', 16, 21, '2026-01-09 01:59:00', '2026-01-09 05:59:00', '187241', '2026-01-09 22:59:00', 14, '2026-01-23 22:59:00', '259392', '2026-02-05 21:48:44', '2026-02-05 21:49:25', 0, NULL, '2026-02-05 21:40:06', '2026-02-05 21:49:25');
INSERT INTO `book_order` VALUES (11, 49, 'DRIFT', 'REJECTED', 18, 3, '2026-01-31 16:33:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '书丢了', '2026-02-05 21:40:06', '2026-02-05 21:47:26');
INSERT INTO `book_order` VALUES (12, 52, 'CIRCULATE', 'FINISHED', 19, 8, '2026-01-14 12:10:00', '2026-01-14 23:10:00', '635656', '2026-01-16 03:10:00', 7, '2026-01-23 03:10:00', '340780', '2026-02-07 15:50:38', '2026-02-07 15:51:38', 14, NULL, '2026-02-05 21:40:06', '2026-02-07 15:51:38');
INSERT INTO `book_order` VALUES (13, 26, 'CIRCULATE', 'FINISHED', 10, 8, '2026-02-05 21:59:52', '2026-02-05 22:00:23', '271620', '2026-02-05 22:31:14', 4, '2026-02-09 22:31:14', '644198', '2026-02-05 22:31:43', '2026-02-05 22:32:32', 0, NULL, '2026-02-05 21:59:52', '2026-02-05 22:32:32');
INSERT INTO `book_order` VALUES (14, 26, 'CIRCULATE', 'FINISHED', 10, 1, '2026-02-05 23:11:01', '2026-02-05 23:11:07', '565909', '2026-02-05 23:11:19', 14, '2026-02-19 23:11:19', '780331', '2026-02-05 23:11:26', '2026-02-05 23:11:58', 0, NULL, '2026-02-05 23:11:01', '2026-02-05 23:11:57');
INSERT INTO `book_order` VALUES (15, 26, 'CIRCULATE', 'FINISHED', 10, 1, '2026-02-05 23:49:30', '2026-02-05 23:49:40', '403241', '2026-02-05 23:49:55', 14, '2026-02-19 23:49:55', '589783', '2026-02-05 23:50:02', '2026-02-05 23:52:53', 0, NULL, '2026-02-05 23:49:30', '2026-02-05 23:52:53');
INSERT INTO `book_order` VALUES (16, 26, 'CIRCULATE', 'FINISHED', 10, 1, '2026-02-06 00:04:47', '2026-02-06 00:04:54', '213094', '2026-02-06 00:05:09', 14, '2026-02-20 00:05:09', '607686', '2026-02-06 00:05:17', '2026-02-06 00:05:36', 0, NULL, '2026-02-06 00:04:47', '2026-02-06 00:05:36');
INSERT INTO `book_order` VALUES (17, 62, 'CIRCULATE', 'FINISHED', 1, 22, '2026-02-28 21:31:15', '2026-02-28 21:31:29', '434601', '2026-02-28 21:31:44', 14, '2026-03-14 21:31:44', '209480', '2026-02-28 21:33:10', '2026-02-28 21:33:22', 0, NULL, '2026-02-28 21:31:15', '2026-02-28 21:33:22');

-- ----------------------------
-- Table structure for notification
-- ----------------------------
DROP TABLE IF EXISTS `notification`;
CREATE TABLE `notification`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `related_order_id` bigint NULL DEFAULT NULL,
  `related_book_id` bigint NULL DEFAULT NULL,
  `is_read` tinyint NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_notify_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_notify_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 138 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notification
-- ----------------------------
INSERT INTO `notification` VALUES (1, 2, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 1, '2025-12-16 22:39:00');
INSERT INTO `notification` VALUES (2, 2, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 1, '2026-01-04 03:08:00');
INSERT INTO `notification` VALUES (3, 2, 'PUBLISH', '发布成功', '你发布的图书已上架，感谢分享！', NULL, NULL, 1, '2026-01-17 12:41:00');
INSERT INTO `notification` VALUES (4, 3, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 1, '2025-12-29 17:18:00');
INSERT INTO `notification` VALUES (5, 3, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 1, '2025-12-12 07:32:00');
INSERT INTO `notification` VALUES (6, 3, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 1, '2026-01-06 00:39:00');
INSERT INTO `notification` VALUES (7, 4, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 1, '2025-12-18 18:36:00');
INSERT INTO `notification` VALUES (8, 4, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 1, '2025-12-08 01:05:00');
INSERT INTO `notification` VALUES (9, 4, 'APPLY', '新的申请提醒', '有人对你的图书发起了申请，请及时处理。', NULL, NULL, 1, '2025-12-23 04:24:00');
INSERT INTO `notification` VALUES (10, 5, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2026-01-21 22:58:00');
INSERT INTO `notification` VALUES (11, 5, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-19 20:15:00');
INSERT INTO `notification` VALUES (12, 5, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-11 23:18:00');
INSERT INTO `notification` VALUES (13, 6, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2025-12-14 15:51:00');
INSERT INTO `notification` VALUES (14, 6, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2026-02-03 07:28:00');
INSERT INTO `notification` VALUES (15, 6, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 0, '2026-01-15 08:05:00');
INSERT INTO `notification` VALUES (16, 7, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-08 08:27:00');
INSERT INTO `notification` VALUES (17, 7, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2026-02-04 12:51:00');
INSERT INTO `notification` VALUES (18, 7, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-11 15:51:00');
INSERT INTO `notification` VALUES (19, 8, 'PUBLISH', '发布成功', '你发布的图书已上架，感谢分享！', NULL, NULL, 1, '2026-01-06 03:39:00');
INSERT INTO `notification` VALUES (20, 8, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 1, '2025-12-22 23:19:00');
INSERT INTO `notification` VALUES (21, 8, 'PUBLISH', '发布成功', '你发布的图书已上架，感谢分享！', NULL, NULL, 1, '2025-12-13 01:06:00');
INSERT INTO `notification` VALUES (22, 9, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2025-12-12 18:36:00');
INSERT INTO `notification` VALUES (23, 9, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-26 13:04:00');
INSERT INTO `notification` VALUES (24, 9, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-04 18:58:00');
INSERT INTO `notification` VALUES (25, 10, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 0, '2026-02-01 04:20:00');
INSERT INTO `notification` VALUES (26, 10, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2025-12-09 02:46:00');
INSERT INTO `notification` VALUES (27, 10, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2026-01-30 22:54:00');
INSERT INTO `notification` VALUES (28, 11, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2025-12-26 13:05:00');
INSERT INTO `notification` VALUES (29, 11, 'PUBLISH', '发布成功', '你发布的图书已上架，感谢分享！', NULL, NULL, 0, '2026-01-08 06:16:00');
INSERT INTO `notification` VALUES (30, 11, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-10 11:58:00');
INSERT INTO `notification` VALUES (31, 12, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-17 10:42:00');
INSERT INTO `notification` VALUES (32, 12, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2026-01-12 22:51:00');
INSERT INTO `notification` VALUES (33, 12, 'APPLY', '新的申请提醒', '有人对你的图书发起了申请，请及时处理。', NULL, NULL, 0, '2026-01-02 22:24:00');
INSERT INTO `notification` VALUES (34, 13, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2025-12-17 06:50:00');
INSERT INTO `notification` VALUES (35, 13, 'APPLY', '新的申请提醒', '有人对你的图书发起了申请，请及时处理。', NULL, NULL, 0, '2026-01-30 16:05:00');
INSERT INTO `notification` VALUES (36, 13, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-27 14:45:00');
INSERT INTO `notification` VALUES (37, 14, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-08 17:51:00');
INSERT INTO `notification` VALUES (38, 14, 'APPLY', '新的申请提醒', '有人对你的图书发起了申请，请及时处理。', NULL, NULL, 0, '2026-01-06 15:44:00');
INSERT INTO `notification` VALUES (39, 14, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2026-01-19 15:00:00');
INSERT INTO `notification` VALUES (40, 15, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-07 02:17:00');
INSERT INTO `notification` VALUES (41, 15, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 0, '2026-01-26 09:32:00');
INSERT INTO `notification` VALUES (42, 15, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-30 02:20:00');
INSERT INTO `notification` VALUES (43, 16, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-23 03:31:00');
INSERT INTO `notification` VALUES (44, 16, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-17 05:36:00');
INSERT INTO `notification` VALUES (45, 16, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-06 08:45:00');
INSERT INTO `notification` VALUES (46, 17, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-31 00:24:00');
INSERT INTO `notification` VALUES (47, 17, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-23 02:59:00');
INSERT INTO `notification` VALUES (48, 17, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2025-12-24 23:43:00');
INSERT INTO `notification` VALUES (49, 18, 'PUBLISH', '发布成功', '你发布的图书已上架，感谢分享！', NULL, NULL, 0, '2025-12-30 14:11:00');
INSERT INTO `notification` VALUES (50, 18, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2026-02-01 16:13:00');
INSERT INTO `notification` VALUES (51, 18, 'PICKUP', '交接成功', '取书码已核销，订单开始计时，请按时归还/传递。', NULL, NULL, 0, '2025-12-14 02:11:00');
INSERT INTO `notification` VALUES (52, 19, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 1, '2026-01-21 16:09:00');
INSERT INTO `notification` VALUES (53, 19, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 1, '2026-01-21 15:48:00');
INSERT INTO `notification` VALUES (54, 19, 'RETURN', '归还提醒', '订单临近到期，请按时归还原主。', NULL, NULL, 1, '2026-01-19 14:12:00');
INSERT INTO `notification` VALUES (55, 20, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2025-12-17 14:17:00');
INSERT INTO `notification` VALUES (56, 20, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-27 15:54:00');
INSERT INTO `notification` VALUES (57, 20, 'OVERDUE', '逾期警告', '订单已逾期，请尽快处理以避免信用分扣减。', NULL, NULL, 0, '2025-12-26 10:41:00');
INSERT INTO `notification` VALUES (58, 21, 'SYSTEM', '系统提示', '保持信用分≥70可正常借阅；漂流请在30天内传递。', NULL, NULL, 0, '2026-01-08 10:23:00');
INSERT INTO `notification` VALUES (59, 21, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2025-12-21 07:55:00');
INSERT INTO `notification` VALUES (60, 21, 'APPROVED', '审批通过', '你的申请已通过，请联系持书人线下取书。', NULL, NULL, 0, '2026-01-15 12:34:00');
INSERT INTO `notification` VALUES (61, 9, 'REJECTED', '申请被拒绝', '你申请的《Effective Java（赵十一分享1）》被持书人拒绝：自己还想看', 5, 19, 0, '2026-02-05 21:46:16');
INSERT INTO `notification` VALUES (62, 3, 'REJECTED', '申请被拒绝', '你申请的《追风筝的人（曹二十一分享1）》被持书人拒绝：书丢了', 11, 49, 1, '2026-02-05 21:47:26');
INSERT INTO `notification` VALUES (63, 16, 'RETURN_APPLY', '借阅者发起归还', '《解忧杂货店（邱十九分享1）》归还码：259392（线下归还后由你核销）', 10, 43, 0, '2026-02-05 21:48:43');
INSERT INTO `notification` VALUES (64, 21, 'RETURN_APPLY', '已生成归还码', '归还码：259392，请线下归还给原主并让对方核销', 10, 43, 0, '2026-02-05 21:48:43');
INSERT INTO `notification` VALUES (65, 21, 'RETURN_SUCCESS', '归还完成', '《解忧杂货店（邱十九分享1）》归还流程已结束，感谢守约！', 10, 43, 0, '2026-02-05 21:49:25');
INSERT INTO `notification` VALUES (66, 16, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 10, 43, 0, '2026-02-05 21:49:25');
INSERT INTO `notification` VALUES (67, 19, 'CANCELED', '订单已取消', '《瓦尔登湖（史十八分享1）》订单已取消：申请人取消', 9, 40, 1, '2026-02-05 21:50:37');
INSERT INTO `notification` VALUES (68, 15, 'CANCELED', '订单已取消', '《瓦尔登湖（史十八分享1）》订单已取消：申请人取消', 9, 40, 0, '2026-02-05 21:50:37');
INSERT INTO `notification` VALUES (69, 4, 'APPROVED', '审批通过，等待线下取书', '你申请的《睡眠革命（冯十六分享2）》已通过审批，取书码：525766（交接时出示给持书人核销）', 8, 35, 1, '2026-02-05 21:51:40');
INSERT INTO `notification` VALUES (70, 13, 'DRIFT_FINISH', '漂流阶段已结束', '你已完成《三体（张七分享1）》本轮漂流，可等待下一位申请人。', 2, 7, 0, '2026-02-05 21:51:43');
INSERT INTO `notification` VALUES (71, 4, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《睡眠革命（冯十六分享2）》，请按规则使用并在到期前完成归还/传递。', 8, 35, 0, '2026-02-05 21:53:02');
INSERT INTO `notification` VALUES (72, 13, 'PICKUP_SUCCESS', '线下交接成功', '你已将《睡眠革命（冯十六分享2）》交接给对方，系统开始计时。', 8, 35, 0, '2026-02-05 21:53:02');
INSERT INTO `notification` VALUES (73, 4, 'DRIFT_FINISH', '漂流阶段已结束', '你已完成《睡眠革命（冯十六分享2）》本轮漂流，可等待下一位申请人。', 8, 35, 0, '2026-02-05 21:53:28');
INSERT INTO `notification` VALUES (74, 15, 'CANCELED', '订单已取消', '《哈利·波特与魔法石（吴十四分享3）》订单已取消：申请人取消', 7, 30, 0, '2026-02-05 21:55:06');
INSERT INTO `notification` VALUES (75, 11, 'CANCELED', '订单已取消', '《哈利·波特与魔法石（吴十四分享3）》订单已取消：申请人取消', 7, 30, 0, '2026-02-05 21:55:06');
INSERT INTO `notification` VALUES (76, 15, 'CANCELED', '订单已取消', '《深入理解计算机系统（杨十分享1）》订单已取消：申请人取消', 4, 16, 0, '2026-02-05 21:55:07');
INSERT INTO `notification` VALUES (77, 7, 'CANCELED', '订单已取消', '《深入理解计算机系统（杨十分享1）》订单已取消：申请人取消', 4, 16, 0, '2026-02-05 21:55:07');
INSERT INTO `notification` VALUES (78, 12, 'DRIFT_FINISH', '漂流阶段已结束', '你已完成《图解HTTP（孙十二分享2）》本轮漂流，可等待下一位申请人。', 6, 23, 0, '2026-02-05 21:55:52');
INSERT INTO `notification` VALUES (79, 4, 'RETURN_APPLY', '借阅者发起归还', '《小王子（张七分享2）》归还码：231647（线下归还后由你核销）', 3, 8, 0, '2026-02-05 21:56:22');
INSERT INTO `notification` VALUES (80, 11, 'RETURN_APPLY', '已生成归还码', '归还码：231647，请线下归还给原主并让对方核销', 3, 8, 0, '2026-02-05 21:56:22');
INSERT INTO `notification` VALUES (81, 11, 'RETURN_SUCCESS', '归还完成', '《小王子（张七分享2）》归还流程已结束，感谢守约！', 3, 8, 0, '2026-02-05 21:57:33');
INSERT INTO `notification` VALUES (82, 4, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 3, 8, 0, '2026-02-05 21:57:33');
INSERT INTO `notification` VALUES (83, 10, 'APPLY', '新的借阅申请', '用户【赵十一】申请《时间简史（周十三分享2）》', 13, 26, 0, '2026-02-05 21:59:52');
INSERT INTO `notification` VALUES (84, 8, 'APPLY', '申请已提交', '你已申请《时间简史（周十三分享2）》，请等待持书人审批', 13, 26, 1, '2026-02-05 21:59:52');
INSERT INTO `notification` VALUES (85, 8, 'APPROVED', '审批通过，等待线下取书', '你申请的《时间简史（周十三分享2）》已通过审批，取书码：271620（交接时出示给持书人核销）', 13, 26, 1, '2026-02-05 22:00:22');
INSERT INTO `notification` VALUES (86, 8, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《时间简史（周十三分享2）》，请按规则使用并在到期前完成归还/传递。', 13, 26, 1, '2026-02-05 22:31:13');
INSERT INTO `notification` VALUES (87, 10, 'PICKUP_SUCCESS', '线下交接成功', '你已将《时间简史（周十三分享2）》交接给对方，系统开始计时。', 13, 26, 0, '2026-02-05 22:31:13');
INSERT INTO `notification` VALUES (88, 10, 'RETURN_APPLY', '借阅者发起归还', '《时间简史（周十三分享2）》归还码：644198（线下归还后由你核销）', 13, 26, 0, '2026-02-05 22:31:43');
INSERT INTO `notification` VALUES (89, 8, 'RETURN_APPLY', '已生成归还码', '归还码：644198，请线下归还给原主并让对方核销', 13, 26, 1, '2026-02-05 22:31:43');
INSERT INTO `notification` VALUES (90, 8, 'RETURN_SUCCESS', '归还完成', '《时间简史（周十三分享2）》归还流程已结束，感谢守约！', 13, 26, 1, '2026-02-05 22:32:32');
INSERT INTO `notification` VALUES (91, 10, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 13, 26, 0, '2026-02-05 22:32:32');
INSERT INTO `notification` VALUES (92, 10, 'APPLY', '新的借阅申请', '用户【系统管理员】申请《时间简史（周十三分享2）》', 14, 26, 0, '2026-02-05 23:11:01');
INSERT INTO `notification` VALUES (93, 1, 'APPLY', '申请已提交', '你已申请《时间简史（周十三分享2）》，请等待持书人审批', 14, 26, 1, '2026-02-05 23:11:01');
INSERT INTO `notification` VALUES (94, 1, 'APPROVED', '审批通过，等待线下取书', '你申请的《时间简史（周十三分享2）》已通过审批，取书码：565909（交接时出示给持书人核销）', 14, 26, 1, '2026-02-05 23:11:07');
INSERT INTO `notification` VALUES (95, 1, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《时间简史（周十三分享2）》，请按规则使用并在到期前完成归还/传递。', 14, 26, 1, '2026-02-05 23:11:18');
INSERT INTO `notification` VALUES (96, 10, 'PICKUP_SUCCESS', '线下交接成功', '你已将《时间简史（周十三分享2）》交接给对方，系统开始计时。', 14, 26, 0, '2026-02-05 23:11:18');
INSERT INTO `notification` VALUES (97, 10, 'RETURN_APPLY', '借阅者发起归还', '《时间简史（周十三分享2）》归还码：780331（线下归还后由你核销）', 14, 26, 0, '2026-02-05 23:11:26');
INSERT INTO `notification` VALUES (98, 1, 'RETURN_APPLY', '已发起归还', '你已发起《时间简史（周十三分享2）》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。', 14, 26, 1, '2026-02-05 23:11:26');
INSERT INTO `notification` VALUES (99, 1, 'RETURN_SUCCESS', '归还完成', '《时间简史（周十三分享2）》归还流程已结束，感谢守约！', 14, 26, 1, '2026-02-05 23:11:57');
INSERT INTO `notification` VALUES (100, 10, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 14, 26, 0, '2026-02-05 23:11:57');
INSERT INTO `notification` VALUES (101, 10, 'APPLY', '新的借阅申请', '用户【系统管理员】申请《时间简史（周十三分享2）》', 15, 26, 0, '2026-02-05 23:49:30');
INSERT INTO `notification` VALUES (102, 1, 'APPLY', '申请已提交', '你已申请《时间简史（周十三分享2）》，请等待持书人审批', 15, 26, 1, '2026-02-05 23:49:30');
INSERT INTO `notification` VALUES (103, 1, 'APPROVED', '审批通过，等待线下取书', '你申请的《时间简史（周十三分享2）》已通过审批，取书码：403241（交接时出示给持书人核销）', 15, 26, 1, '2026-02-05 23:49:40');
INSERT INTO `notification` VALUES (104, 1, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《时间简史（周十三分享2）》，请按规则使用并在到期前完成归还/传递。', 15, 26, 1, '2026-02-05 23:49:54');
INSERT INTO `notification` VALUES (105, 10, 'PICKUP_SUCCESS', '线下交接成功', '你已将《时间简史（周十三分享2）》交接给对方，系统开始计时。', 15, 26, 0, '2026-02-05 23:49:54');
INSERT INTO `notification` VALUES (106, 10, 'RETURN_APPLY', '借阅者发起归还', '《时间简史（周十三分享2）》归还码：589783（线下归还后由你核销）', 15, 26, 0, '2026-02-05 23:50:02');
INSERT INTO `notification` VALUES (107, 1, 'RETURN_APPLY', '已发起归还', '你已发起《时间简史（周十三分享2）》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。', 15, 26, 1, '2026-02-05 23:50:02');
INSERT INTO `notification` VALUES (108, 1, 'RETURN_SUCCESS', '归还完成', '《时间简史（周十三分享2）》归还流程已结束，感谢守约！', 15, 26, 1, '2026-02-05 23:52:53');
INSERT INTO `notification` VALUES (109, 10, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 15, 26, 0, '2026-02-05 23:52:53');
INSERT INTO `notification` VALUES (110, 8, 'OVERDUE_WARN', '超期警告与扣分', '《白夜行（王五分享3）》已超期 7 天，本次扣除信用分 21 分，当前信用分：76。', 1, 3, 1, '2026-02-06 00:00:00');
INSERT INTO `notification` VALUES (111, 8, 'OVERDUE_WARN', '超期警告与扣分', '《人类简史（严二十二分享1）》已超期 14 天，本次扣除信用分 42 分，当前信用分：34。', 12, 52, 1, '2026-02-06 00:00:00');
INSERT INTO `notification` VALUES (112, 10, 'APPLY', '新的借阅申请', '用户【系统管理员】申请《时间简史（周十三分享2）》', 16, 26, 0, '2026-02-06 00:04:47');
INSERT INTO `notification` VALUES (113, 1, 'APPLY', '申请已提交', '你已申请《时间简史（周十三分享2）》，请等待持书人审批', 16, 26, 1, '2026-02-06 00:04:47');
INSERT INTO `notification` VALUES (114, 1, 'APPROVED', '审批通过，等待线下取书', '你申请的《时间简史（周十三分享2）》已通过审批，取书码：213094（交接时出示给持书人核销）', 16, 26, 1, '2026-02-06 00:04:53');
INSERT INTO `notification` VALUES (115, 1, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《时间简史（周十三分享2）》，请按规则使用并在到期前完成归还/传递。', 16, 26, 1, '2026-02-06 00:05:09');
INSERT INTO `notification` VALUES (116, 10, 'PICKUP_SUCCESS', '线下交接成功', '你已将《时间简史（周十三分享2）》交接给对方，系统开始计时。', 16, 26, 0, '2026-02-06 00:05:09');
INSERT INTO `notification` VALUES (117, 10, 'RETURN_APPLY', '借阅者发起归还', '《时间简史（周十三分享2）》归还码：607686（线下归还后由你核销）', 16, 26, 0, '2026-02-06 00:05:17');
INSERT INTO `notification` VALUES (118, 1, 'RETURN_APPLY', '已发起归还', '你已发起《时间简史（周十三分享2）》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。', 16, 26, 1, '2026-02-06 00:05:17');
INSERT INTO `notification` VALUES (119, 1, 'RETURN_SUCCESS', '归还完成', '《时间简史（周十三分享2）》归还流程已结束，感谢守约！', 16, 26, 1, '2026-02-06 00:05:36');
INSERT INTO `notification` VALUES (120, 10, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 16, 26, 0, '2026-02-06 00:05:36');
INSERT INTO `notification` VALUES (121, 10, 'SYSTEM', '发布成功', '你发布了《计算机组成原理》，信用分 +5，当前信用分：100', NULL, 61, 0, '2026-02-06 02:34:19');
INSERT INTO `notification` VALUES (122, 19, 'RETURN_APPLY', '借阅者发起归还', '《人类简史（严二十二分享1）》归还码：340780（线下归还后由你核销）', 12, 52, 1, '2026-02-07 15:50:38');
INSERT INTO `notification` VALUES (123, 8, 'RETURN_APPLY', '已发起归还', '你已发起《人类简史（严二十二分享1）》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。', 12, 52, 0, '2026-02-07 15:50:38');
INSERT INTO `notification` VALUES (124, 8, 'DRIFT_FINISH', '漂流阶段已结束', '你已完成《白夜行（王五分享3）》本轮漂流，可等待下一位申请人。', 1, 3, 0, '2026-02-07 15:50:40');
INSERT INTO `notification` VALUES (125, 8, 'RETURN_SUCCESS', '归还完成', '《人类简史（严二十二分享1）》归还流程已结束，感谢守约！', 12, 52, 0, '2026-02-07 15:51:38');
INSERT INTO `notification` VALUES (126, 19, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 12, 52, 1, '2026-02-07 15:51:38');
INSERT INTO `notification` VALUES (127, 1, 'SYSTEM', '发布成功', '你发布了《生死疲劳》，信用分 +5，当前信用分：100', NULL, 62, 1, '2026-02-08 01:04:13');
INSERT INTO `notification` VALUES (128, 22, 'SYSTEM', '发布成功', '你发布了《黑客与画家》，信用分 +5，当前信用分：95', NULL, 63, 1, '2026-02-09 17:29:19');
INSERT INTO `notification` VALUES (129, 1, 'APPLY', '新的借阅申请', '用户【李四】申请《生死疲劳》', 17, 62, 1, '2026-02-28 21:31:15');
INSERT INTO `notification` VALUES (130, 22, 'APPLY', '申请已提交', '你已申请《生死疲劳》，请等待持书人审批', 17, 62, 1, '2026-02-28 21:31:15');
INSERT INTO `notification` VALUES (131, 22, 'APPROVED', '审批通过，等待线下取书', '你申请的《生死疲劳》已通过审批，取书码：434601（交接时出示给持书人核销）', 17, 62, 1, '2026-02-28 21:31:28');
INSERT INTO `notification` VALUES (132, 22, 'PICKUP_SUCCESS', '线下交接成功', '你已成功取到《生死疲劳》，请按规则使用并在到期前完成归还/传递。', 17, 62, 1, '2026-02-28 21:31:44');
INSERT INTO `notification` VALUES (133, 1, 'PICKUP_SUCCESS', '线下交接成功', '你已将《生死疲劳》交接给对方，系统开始计时。', 17, 62, 0, '2026-02-28 21:31:44');
INSERT INTO `notification` VALUES (134, 1, 'RETURN_APPLY', '借阅者发起归还', '《生死疲劳》归还码：209480（线下归还后由你核销）', 17, 62, 0, '2026-02-28 21:33:10');
INSERT INTO `notification` VALUES (135, 22, 'RETURN_APPLY', '已发起归还', '你已发起《生死疲劳》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。', 17, 62, 0, '2026-02-28 21:33:10');
INSERT INTO `notification` VALUES (136, 22, 'RETURN_SUCCESS', '归还完成', '《生死疲劳》归还流程已结束，感谢守约！', 17, 62, 0, '2026-02-28 21:33:22');
INSERT INTO `notification` VALUES (137, 1, 'RETURN_SUCCESS', '归还完成', '你已核销归还码，订单结束。', 17, 62, 0, '2026-02-28 21:33:22');

-- ----------------------------
-- Table structure for quiz_question
-- ----------------------------
DROP TABLE IF EXISTS `quiz_question`;
CREATE TABLE `quiz_question`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `question` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `option_a` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `option_b` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `option_c` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `option_d` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `answer` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_question
-- ----------------------------
INSERT INTO `quiz_question` VALUES (1, 'TRUEFALSE', '拿到漂流书后可以随意涂画、撕页。', '对', '错', NULL, NULL, 'F', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (2, 'SINGLE', '书籍封面有轻微破损时，最合理的处理是？', '自行粘贴简单修补并告知下一位持书人', '直接丢弃', '不做任何处理也不告知', '撕掉破损部分', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (3, 'SINGLE', '线下取书交接时，取书码应该由谁出示？', '申请人出示给持书人核销', '持书人出示给申请人', '管理员出示', '不需要取书码', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (4, 'TRUEFALSE', '循环借阅到期后必须归还原主。', '对', '错', NULL, NULL, 'T', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (5, 'SINGLE', '为了保护书籍，借阅过程中建议？', '远离水源和油污', '随手放在餐桌边', '用力折页当书签', '把书借给未申请的陌生人', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (6, 'SINGLE', '发现书籍严重破损且影响阅读，应该？', '联系原主/管理员说明情况', '隐瞒不报', '继续传递不说明', '直接弃置', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (7, 'TRUEFALSE', '爱心漂流读完可以点击“传递”结束订单，成为新持书人。', '对', '错', NULL, NULL, 'T', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (8, 'SINGLE', '循环借阅申请时，系统会拦截哪种情况？', '信用分低于70', '书籍封面很好看', '作者很有名', '书名长度很短', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (9, 'SINGLE', '评论星级的合理范围是？', '1-5星', '0-10星', '只允许5星', '不限', 'A', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (10, 'TRUEFALSE', '管理员可以封号/解封用户。', '对', '错', NULL, NULL, 'T', '2026-02-05 21:39:50');
INSERT INTO `quiz_question` VALUES (11, 'SINGLE', '发布一本图书，系统会奖励多少信用分？', '5分', '1分', '10分', '不奖励', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (12, 'SINGLE', '借阅订单超期后，每天会扣除多少信用分？', '1分', '2分', '3分', '5分', 'C', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (13, 'SINGLE', '如果图书不慎丢失，应该首先做什么？', '联系持书人/发布者协商赔偿', '假装不知道', '直接点击归还', '注销账号', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (14, 'SINGLE', '以下哪种行为会导致信用分被扣除？', '按时归还图书', '发布高质量图书', '借阅订单逾期', '参与答题', 'C', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (15, 'SINGLE', '“漂流模式”下，默认的持有期限是多少天？', '7天', '15天', '30天', '永久', 'C', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (16, 'SINGLE', '收到书后，发现与描述严重不符（如缺页），应如何处理？', '在评论区如实反馈并评分', '撕掉书页', '私下谩骂发布者', '不处理', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (17, 'SINGLE', '线下交接图书时，推荐的地点是？', '社区中心或人多的公共场所', '自己家里', '偏僻的胡同', '对方卧室', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (18, 'SINGLE', '归还图书时，如果不小心弄脏了封面，应该？', '主动告知并致歉，必要时修补', '用涂改液遮盖', '直接归还不管', '说是上一个人弄的', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (19, 'SINGLE', '如果连续多次恶意申请借阅但不去取书，可能会？', '被扣除信用分或封号', '获得奖励', '没有任何影响', '成为VIP', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (20, 'SINGLE', '关于“取书码”的描述，正确的是？', '是取书时的核销凭证，需展示给持书人', '可以告诉任何人', '只是一个装饰数字', '归还时才用到', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (21, 'SINGLE', '当信用分低于多少分时，将无法发起新的借阅申请？', '60分', '70分', '80分', '90分', 'B', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (22, 'SINGLE', '我想把手里的漂流书传给下一位书友，应该点击什么按钮？', '发起归还', '确认收货', '不用操作', '等待对方申请并通过', 'D', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (23, 'SINGLE', '看到一本喜欢的书显示“借阅中”，你应该？', '立即联系管理员', '等待当前订单结束后再申请', '强行取走', '重复提交申请', 'B', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (24, 'SINGLE', '为了保护隐私，发布图书时建议？', '不要在描述中泄露具体门牌号', '写上详细的家庭住址', '写上银行卡号', '写上身份证号', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (25, 'SINGLE', '不仅可以借书，还可以通过什么方式获得信用分？', '发布闲置图书', '举报他人', '频繁登录', '浏览页面', 'A', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (26, 'TRUEFALSE', '借阅书籍时，可以在书上做笔记或划线。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (27, 'TRUEFALSE', '漂流书读完后，如果没人申请，我可以一直持有直到有人申请。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (28, 'TRUEFALSE', '信用分修复答题每天没有次数限制，可以一直答题直到满分。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (29, 'TRUEFALSE', '为了省事，我可以把书直接放在门口让对方自取，不进行当面核销。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (30, 'TRUEFALSE', '我发布的图书，管理员有权在违规时进行强制下架处理。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (31, 'TRUEFALSE', '如果因为生病住院导致无法按时还书，可以联系管理员说明情况，但不一定能免除扣分。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (32, 'TRUEFALSE', '归还码应该由还书人出示，由原主（收书人）进行扫码或输入核销。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (33, 'TRUEFALSE', '图书封面严重破损只要不影响阅读，发布时选“全新”也没关系。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (34, 'TRUEFALSE', '系统内的所有图书都是用户自愿分享的，我们应该珍惜爱护。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (35, 'TRUEFALSE', '如果我和持书人很熟，可以不走系统流程直接拿书看。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (36, 'TRUEFALSE', '评论时可以进行人身攻击或发布广告。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (37, 'TRUEFALSE', '只有图书的发布者（主人）才有权将图书下架。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (38, 'TRUEFALSE', '漂流模式下，书籍的所有权始终属于最初的发布者。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (39, 'TRUEFALSE', '取书码和归还码是一样的，可以混用。', '对', '错', NULL, NULL, 'F', '2026-02-08 12:08:48');
INSERT INTO `quiz_question` VALUES (40, 'TRUEFALSE', '当面交接检查书籍状况是一个好习惯，可以避免后续纠纷。', '对', '错', NULL, NULL, 'T', '2026-02-08 12:08:48');

-- ----------------------------
-- Table structure for quiz_record
-- ----------------------------
DROP TABLE IF EXISTS `quiz_record`;
CREATE TABLE `quiz_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `session_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `question_id` bigint NOT NULL,
  `answer_given` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_correct` tinyint NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_quiz_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_quiz_session`(`session_id` ASC) USING BTREE,
  INDEX `fk_quiz_question`(`question_id` ASC) USING BTREE,
  CONSTRAINT `fk_quiz_question` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_quiz_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 71 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_record
-- ----------------------------
INSERT INTO `quiz_record` VALUES (1, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 9, 'A', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (2, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 5, 'A', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (3, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 8, 'A', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (4, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 3, 'A', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (5, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 4, 'T', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (6, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 6, 'A', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (7, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 10, 'T', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (8, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 1, 'F', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (9, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 7, 'T', 1, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (10, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 2, 'B', 0, '2026-02-07 17:18:25');
INSERT INTO `quiz_record` VALUES (11, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 9, 'A', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (12, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 5, 'A', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (13, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 8, 'A', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (14, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 3, 'A', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (15, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 4, 'T', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (16, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 6, 'A', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (17, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 10, 'T', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (18, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 1, 'F', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (19, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 7, 'T', 1, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (20, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 2, 'B', 0, '2026-02-07 17:18:31');
INSERT INTO `quiz_record` VALUES (21, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 9, 'A', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (22, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 5, 'A', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (23, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 8, 'A', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (24, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 3, 'A', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (25, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 4, 'T', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (26, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 6, 'A', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (27, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 10, 'T', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (28, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 1, 'F', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (29, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 7, 'T', 1, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (30, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 2, 'B', 0, '2026-02-07 17:18:32');
INSERT INTO `quiz_record` VALUES (31, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 9, 'A', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (32, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 5, 'A', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (33, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 8, 'A', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (34, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 3, 'A', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (35, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 4, 'T', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (36, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 6, 'A', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (37, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 10, 'T', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (38, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 1, 'F', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (39, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 7, 'T', 1, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (40, 8, 'b07833ae-c058-4bed-a158-ab3f7eedcebd', 2, 'B', 0, '2026-02-07 17:18:33');
INSERT INTO `quiz_record` VALUES (41, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 4, 'F', 0, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (42, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 3, 'A', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (43, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 1, 'F', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (44, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 6, 'A', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (45, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 7, 'F', 0, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (46, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 10, 'T', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (47, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 8, 'B', 0, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (48, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 5, 'A', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (49, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 9, 'B', 0, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (50, 19, 'ff8925f5-1392-489f-bfc5-4204cd5ae5f6', 2, 'A', 1, '2026-02-07 19:51:11');
INSERT INTO `quiz_record` VALUES (51, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 1, 'F', 1, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (52, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 7, 'F', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (53, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 6, 'B', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (54, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 2, 'B', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (55, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 3, 'C', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (56, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 9, 'D', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (57, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 8, 'C', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (58, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 10, 'T', 1, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (59, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 5, 'B', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (60, 19, 'eb4f0b23-9d94-4fec-b8b6-d26ac196059d', 4, 'F', 0, '2026-02-07 20:08:20');
INSERT INTO `quiz_record` VALUES (61, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 22, 'D', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (62, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 19, 'A', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (63, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 10, 'T', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (64, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 17, 'A', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (65, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 38, 'T', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (66, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 24, 'A', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (67, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 30, 'T', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (68, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 29, 'F', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (69, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 23, 'B', 1, '2026-02-08 12:23:02');
INSERT INTO `quiz_record` VALUES (70, 2, '3a934f40-dedb-454f-864e-c7d4bca2979c', 37, 'F', 0, '2026-02-08 12:23:02');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password_hash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'USER',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'NORMAL',
  `credit_score` int NOT NULL DEFAULT 90,
  `last_login_time` datetime NULL DEFAULT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '$2a$10$5gNrp/UxKOV1elHJvu6wpe9kP8QprIDptA755O3YwnLMpYDzg/FsO', '13800000000', '系统管理员', NULL, 'ADMIN', 'NORMAL', 100, '2026-02-28 21:30:43', '2026-02-05 21:39:50', '2026-02-28 21:30:43');
INSERT INTO `sys_user` VALUES (2, 'wangwu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000005', '王五', 'http://localhost:8080/files/b146a32aafdd47bcb374ec8dfe314173.png', 'USER', 'NORMAL', 97, '2026-02-09 17:29:37', '2026-02-05 21:40:06', '2026-02-09 17:29:37');
INSERT INTO `sys_user` VALUES (3, 'yeliu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000006', '叶六', '/avatar_2.png', 'USER', 'NORMAL', 95, '2026-02-05 21:47:47', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (4, 'zhangqi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000007', '张七', '/avatar_3.png', 'USER', 'NORMAL', 90, '2026-02-05 21:57:18', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (5, 'liuba', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000008', '刘八', '/avatar_4.png', 'USER', 'NORMAL', 92, '2026-01-26 12:05:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (6, 'chenjiu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000009', '陈九', '/avatar_5.png', 'USER', 'NORMAL', 90, '2026-02-01 21:56:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (7, 'yangshi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000010', '杨十', '/avatar_6.png', 'USER', 'NORMAL', 88, '2026-01-28 14:14:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (8, 'zhaoshiyi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000011', '赵十一', '/avatar_7.png', 'USER', 'NORMAL', 70, '2026-02-07 15:49:26', '2026-02-05 21:40:06', '2026-02-07 17:18:33');
INSERT INTO `sys_user` VALUES (9, 'sunshier', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000012', '孙十二', '/avatar_8.png', 'USER', 'NORMAL', 86, '2026-01-24 11:44:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (10, 'zhoushisan', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000013', '周十三', '/avatar_1.png', 'USER', 'NORMAL', 100, '2026-02-06 02:02:16', '2026-02-05 21:40:06', '2026-02-06 02:34:19');
INSERT INTO `sys_user` VALUES (11, 'wushisi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000014', '吴十四', '/avatar_2.png', 'USER', 'NORMAL', 97, '2026-02-05 21:56:18', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (12, 'zhengshiwu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000015', '郑十五', '/avatar_3.png', 'USER', 'NORMAL', 97, '2026-02-05 21:55:48', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (13, 'fengshiliu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000016', '冯十六', '/avatar_4.png', 'USER', 'NORMAL', 88, '2026-02-05 21:52:57', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (14, 'lvshiba', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000017', '吕十七', '/avatar_5.png', 'USER', 'NORMAL', 95, '2026-01-25 16:46:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (15, 'shishiba', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000018', '史十八', '/avatar_6.png', 'USER', 'NORMAL', 97, '2026-02-05 21:54:56', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (16, 'qiushijiu', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000019', '邱十九', '/avatar_7.png', 'USER', 'NORMAL', 92, '2026-02-05 21:49:20', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (17, 'kongershi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000020', '孔二十', '/avatar_8.png', 'USER', 'NORMAL', 86, '2026-02-01 10:58:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (18, 'caoershiyi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000021', '曹二十一', '/avatar_1.png', 'USER', 'NORMAL', 90, '2026-02-05 21:47:10', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (19, 'yanershier', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000022', '严二十二', '/avatar_2.png', 'USER', 'NORMAL', 96, '2026-02-07 15:51:13', '2026-02-05 21:40:06', '2026-02-07 20:08:20');
INSERT INTO `sys_user` VALUES (20, 'huaershisan', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000023', '华二十三', '/avatar_3.png', 'USER', 'NORMAL', 90, '2026-01-22 17:13:00', '2026-02-05 21:40:06', '2026-02-06 01:48:11');
INSERT INTO `sys_user` VALUES (21, 'qinershisi', '$2b$10$I8b730liRZeKHmMn3Ffgx.yQdRLK9zs.qDQlN/Am7k6wwlroB1pVi', '13000000024', '秦二十四', '/avatar_4.png', 'USER', 'NORMAL', 97, '2026-02-05 21:48:39', '2026-02-05 21:40:06', '2026-02-08 11:39:33');
INSERT INTO `sys_user` VALUES (22, 'lisi', '$2a$10$kxDlj6Y6jhUzyNzCdQ5vsOugwkiTC7eywDCPU3HNFlHGCpZEWp3oq', '13000000004', '李四', NULL, 'USER', 'NORMAL', 95, '2026-02-28 21:30:27', '2026-02-08 14:34:01', '2026-02-28 21:30:27');

SET FOREIGN_KEY_CHECKS = 1;

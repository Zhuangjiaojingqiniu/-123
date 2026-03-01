/*
 Navicat Premium Data Transfer

 Source Server         : mysql-win
 Source Server Type    : MySQL
 Source Server Version : 80035 (8.0.35)
 Source Host           : localhost:3306
 Source Schema         : venue

 Target Server Type    : MySQL
 Target Server Version : 80035 (8.0.35)
 File Encoding         : 65001

 Date: 25/01/2026 19:59:35
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for venue_booking
-- ----------------------------
DROP TABLE IF EXISTS `venue_booking`;
CREATE TABLE `venue_booking`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `venue_id` int NOT NULL COMMENT '场馆id',
  `user_id` int NOT NULL COMMENT '用户id',
  `booking_date` date NULL DEFAULT NULL COMMENT '预约日期',
  `time_slot` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '预约时段',
  `booking_num` int NULL DEFAULT NULL COMMENT '预约人数',
  `booking_status` tinyint NULL DEFAULT 0 COMMENT '预约状态: 0-审核中，1-已预约，2-未通过',
  `err_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '失败原因',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '预约说明',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_booking
-- ----------------------------
INSERT INTO `venue_booking` VALUES (1, 1, 3, '2025-10-04', '上午', 1, 2, NULL, 'test', '王五', '2024-07-19 22:44:27', '张三', '2026-01-18 22:49:10', 1);
INSERT INTO `venue_booking` VALUES (2, 10, 5, '2025-10-04', '上午', 2, 1, NULL, '补课', '嘿嘿嘿', '2024-07-19 23:22:01', '张三', '2026-01-18 22:49:15', 1);
INSERT INTO `venue_booking` VALUES (3, 10, 3, '2025-10-06', '上午', 1, 1, NULL, '复习', '王五', '2024-07-20 21:03:55', '张三', '2026-01-18 22:49:22', 1);
INSERT INTO `venue_booking` VALUES (4, 20, 3, '2025-10-04', '上午', 2, 1, NULL, '复习', '王五', '2024-07-20 21:05:52', '张三', '2026-01-18 22:49:06', 1);
INSERT INTO `venue_booking` VALUES (5, 28, 6, '2025-10-04', '上午', 1, 2, '已过期', 'yrdy', '哈哈哈', '2024-09-05 14:56:21', '张三', '2025-11-02 01:10:52', 0);
INSERT INTO `venue_booking` VALUES (6, 30, 5, '2025-10-06', '上午', 1, 1, NULL, '', '萧炎', '2025-10-04 22:22:36', '萧炎', '2026-01-21 21:20:34', 1);
INSERT INTO `venue_booking` VALUES (7, 30, 16, '2025-11-03', '上午', 1, 1, NULL, '', '王五', '2025-10-31 16:25:09', '张三', '2025-10-31 16:26:11', 0);
INSERT INTO `venue_booking` VALUES (8, 10, 16, '2025-11-03', '下午', 1, 2, '过期', NULL, '王五', '2025-10-31 16:54:35', '张三', '2026-01-18 22:49:36', 0);
INSERT INTO `venue_booking` VALUES (9, 29, 16, '2025-11-03', '晚上', 1, 2, '已过期', '阶段考试', '王五', '2025-10-31 16:56:01', '张三', '2025-11-02 01:09:04', 0);
INSERT INTO `venue_booking` VALUES (10, 30, 6, '2025-11-05', '上午', 1, 2, '已经过期', '', '王林', '2025-11-02 16:36:39', '张三', '2026-01-18 22:49:54', 0);
INSERT INTO `venue_booking` VALUES (11, 10, 6, '2025-11-03', '上午', 1, 3, NULL, '', '王林', '2025-11-02 16:36:57', '王林', '2025-11-03 00:34:32', 1);
INSERT INTO `venue_booking` VALUES (12, 30, 6, '2025-11-05', '上午', 1, 3, NULL, '', '王林', '2025-11-02 16:37:41', '王林', '2025-11-03 00:34:36', 1);
INSERT INTO `venue_booking` VALUES (13, 1, 6, '2025-11-05', '上午', 1, 1, NULL, '', '王林', '2025-11-02 16:39:40', '张三', '2025-11-03 00:04:58', 0);
INSERT INTO `venue_booking` VALUES (14, 29, 6, '2025-11-03', '上午', 1, 1, NULL, '', '王林', '2025-11-02 16:43:41', '张三', '2025-11-03 00:04:55', 0);
INSERT INTO `venue_booking` VALUES (15, 30, 16, '2025-12-08', '上午', 1, 1, NULL, '', '王五', '2025-12-05 00:46:43', '张三', '2026-01-18 22:50:02', 0);
INSERT INTO `venue_booking` VALUES (16, 12, 6, '2026-01-19', '上午', 1, 1, NULL, '', '王林', '2026-01-18 19:47:43', '张三', '2026-01-18 20:00:37', 0);
INSERT INTO `venue_booking` VALUES (17, 12, 5, '2026-01-22', '上午', 1, 1, NULL, '', '萧炎', '2026-01-21 22:34:37', '张三', '2026-01-21 22:35:23', 0);
INSERT INTO `venue_booking` VALUES (18, 12, 5, '2026-01-26', '上午', 3, 1, NULL, '33', '萧炎', '2026-01-25 19:19:04', '张三', '2026-01-25 19:19:35', 0);

-- ----------------------------
-- Table structure for venue_chat_history
-- ----------------------------
DROP TABLE IF EXISTS `venue_chat_history`;
CREATE TABLE `venue_chat_history`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '用户id',
  `sender_type` tinyint NULL DEFAULT NULL COMMENT '发送者类型: 1-用户，2-系统',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of venue_chat_history
-- ----------------------------
INSERT INTO `venue_chat_history` VALUES (1, 1, 1, '今天天气怎么样', '2026-01-21 22:03:00');
INSERT INTO `venue_chat_history` VALUES (2, 1, 2, '抱歉，我无法提供实时天气信息。建议您查看天气预报应用或网站获取今天的天气情况。', '2026-01-21 22:03:19');
INSERT INTO `venue_chat_history` VALUES (3, 1, 1, '好吧', '2026-01-21 22:03:27');
INSERT INTO `venue_chat_history` VALUES (4, 1, 2, '如果您有关于校园场馆预约或设施使用的问题，我很乐意为您提供帮助！', '2026-01-21 22:03:52');
INSERT INTO `venue_chat_history` VALUES (5, 1, 1, '没有', '2026-01-21 22:04:16');
INSERT INTO `venue_chat_history` VALUES (6, 1, 2, '\n好的，如果您有任何关于校园场馆预约或设施使用的问题，随时可以询问我。', '2026-01-21 22:04:46');
INSERT INTO `venue_chat_history` VALUES (7, 1, 1, '明白', '2026-01-21 22:04:55');
INSERT INTO `venue_chat_history` VALUES (8, 1, 2, '\n如果您需要预约场馆或了解设施使用，随时告诉我！', '2026-01-21 22:04:57');
INSERT INTO `venue_chat_history` VALUES (9, 1, 1, '明白', '2026-01-21 22:05:05');
INSERT INTO `venue_chat_history` VALUES (10, 1, 2, '\n好的，有需要随时告诉我！', '2026-01-21 22:05:07');
INSERT INTO `venue_chat_history` VALUES (11, 1, 1, '明白', '2026-01-21 22:05:12');
INSERT INTO `venue_chat_history` VALUES (12, 1, 2, '\n请问您需要预约场馆或了解设施吗？', '2026-01-21 22:05:24');
INSERT INTO `venue_chat_history` VALUES (13, 1, 1, '不需要', '2026-01-21 22:05:31');
INSERT INTO `venue_chat_history` VALUES (14, 1, 2, '\n好的，有需要随时告诉我！', '2026-01-21 22:05:35');
INSERT INTO `venue_chat_history` VALUES (15, 1, 1, '你好', '2026-01-21 22:12:36');
INSERT INTO `venue_chat_history` VALUES (16, 1, 2, '\n您好！请问需要预约场馆吗？', '2026-01-21 22:12:47');
INSERT INTO `venue_chat_history` VALUES (17, 1, 1, '你好', '2026-01-21 22:13:00');
INSERT INTO `venue_chat_history` VALUES (18, 1, 2, '\n您好！请问需要预约场馆吗？', '2026-01-21 22:13:03');
INSERT INTO `venue_chat_history` VALUES (19, 1, 1, '不需要', '2026-01-21 22:13:10');
INSERT INTO `venue_chat_history` VALUES (20, 1, 2, '\n好的，如需预约场馆随时联系我。', '2026-01-21 22:13:40');
INSERT INTO `venue_chat_history` VALUES (21, 1, 1, '你好', '2026-01-21 22:40:11');
INSERT INTO `venue_chat_history` VALUES (22, 1, 2, '\n您好！请问需要预约场馆吗？', '2026-01-21 22:40:15');
INSERT INTO `venue_chat_history` VALUES (23, 1, 1, '不需要', '2026-01-21 22:40:20');
INSERT INTO `venue_chat_history` VALUES (24, 1, 2, '\n好的，如需预约场馆随时联系我。', '2026-01-21 22:40:23');
INSERT INTO `venue_chat_history` VALUES (25, 1, 1, '你好', '2026-01-25 17:00:35');
INSERT INTO `venue_chat_history` VALUES (26, 1, 2, '\n您好！请问需要预约场馆吗？', '2026-01-25 17:00:39');
INSERT INTO `venue_chat_history` VALUES (27, 5, 1, '你好', '2026-01-25 19:34:32');
INSERT INTO `venue_chat_history` VALUES (28, 5, 2, '您好！校园场馆预约助手为您服务，可解答预约、设施使用等问题。请问有什么可以帮您？', '2026-01-25 19:34:33');
INSERT INTO `venue_chat_history` VALUES (29, 5, 1, 'java是什么', '2026-01-25 19:34:39');
INSERT INTO `venue_chat_history` VALUES (30, 5, 2, 'Java是一种编程语言，广泛用于开发软件、网站和安卓应用。', '2026-01-25 19:34:40');
INSERT INTO `venue_chat_history` VALUES (31, 5, 1, 'springboot 是什么', '2026-01-25 19:34:51');
INSERT INTO `venue_chat_history` VALUES (32, 5, 2, '\nSpring Boot是简化Java应用开发的框架，提供自动配置和快速启动功能，让开发者更容易创建独立的、生产级的Spring应用程序。', '2026-01-25 19:34:53');
INSERT INTO `venue_chat_history` VALUES (33, 3, 1, '你是谁', '2026-01-25 19:49:28');
INSERT INTO `venue_chat_history` VALUES (34, 3, 2, '我是校园场馆预约系统的智能助手，可帮您解答场馆预约、设施使用等问题。有什么需要了解的吗？', '2026-01-25 19:49:30');
INSERT INTO `venue_chat_history` VALUES (35, 3, 1, '怎么预约', '2026-01-25 19:51:08');
INSERT INTO `venue_chat_history` VALUES (36, 3, 2, '\n可通过学校官网或APP预约，选择场馆、时段，填写信息提交即可。', '2026-01-25 19:51:10');

-- ----------------------------
-- Table structure for venue_course
-- ----------------------------
DROP TABLE IF EXISTS `venue_course`;
CREATE TABLE `venue_course`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '课程名',
  `teacher` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '老师',
  `up_time` datetime NULL DEFAULT NULL COMMENT '上课时间',
  `down_time` datetime NULL DEFAULT NULL COMMENT '下课时间',
  `venue_id` int NULL DEFAULT NULL COMMENT '场馆',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '场馆课程表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_course
-- ----------------------------
INSERT INTO `venue_course` VALUES (1, '计算机组成原理', '张老师', '2022-12-12 08:30:00', '2022-12-12 09:10:00', 30, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:43:38', 0);
INSERT INTO `venue_course` VALUES (2, '嵌入式技术', '李老师', '2022-12-12 09:20:00', '2022-12-12 10:00:00', 8, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:43:52', 0);
INSERT INTO `venue_course` VALUES (3, '电子技术', '王老师', '2022-12-12 10:10:00', '2022-12-12 10:50:00', 8, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:44:11', 0);
INSERT INTO `venue_course` VALUES (4, '电磁场与电磁波', '曾老师', '2022-12-12 11:00:00', '2022-12-12 11:50:00', 8, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:44:00', 0);
INSERT INTO `venue_course` VALUES (5, '高频电子线路', '刘老师', '2022-12-12 14:00:00', '2022-12-12 14:40:00', 8, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:44:20', 0);
INSERT INTO `venue_course` VALUES (6, '通信原理', '鑫老师', '2022-12-12 14:50:00', '2022-12-12 15:30:00', 30, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:50:23', 0);
INSERT INTO `venue_course` VALUES (8, '拉伸教学1', '指导员', '2022-12-12 16:30:00', '2022-12-12 17:10:00', 7, '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:43:30', 0);
INSERT INTO `venue_course` VALUES (13, '大数据', '指导员', '2022-12-12 16:30:00', '2022-12-12 17:10:00', 30, '张三', '2024-08-28 01:42:17', '张三', '2026-01-18 22:43:12', 0);
INSERT INTO `venue_course` VALUES (14, 'Java基础', '张三', '2024-09-04 09:00:00', '2024-09-04 09:40:00', 30, '张三', '2024-09-04 14:15:22', '张三', '2026-01-18 22:43:06', 0);
INSERT INTO `venue_course` VALUES (15, '计算机基础', '何老师', '2025-11-12 08:30:00', '2025-11-12 09:10:00', 30, '张三', '2025-05-24 15:58:38', '张三', '2026-01-18 22:42:51', 0);
INSERT INTO `venue_course` VALUES (18, 'Word', '何老师', '2025-11-12 08:30:00', '2025-11-12 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:12', 0);
INSERT INTO `venue_course` VALUES (19, 'CAD', '何老师', '2025-11-13 08:30:00', '2025-11-13 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:20', 0);
INSERT INTO `venue_course` VALUES (20, 'CDR', '何老师', '2025-11-14 08:30:00', '2025-11-14 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:25', 0);
INSERT INTO `venue_course` VALUES (21, 'PR', '何老师', '2025-11-15 08:30:00', '2025-11-15 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:31', 0);
INSERT INTO `venue_course` VALUES (22, 'Excel', '何老师', '2025-11-16 08:30:00', '2025-11-16 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:37', 0);
INSERT INTO `venue_course` VALUES (23, 'PPT', '何老师', '2025-11-17 08:30:00', '2025-11-17 09:10:00', 30, '张三', '2025-05-24 16:11:52', '张三', '2026-01-18 22:42:43', 0);
INSERT INTO `venue_course` VALUES (24, '乒乓球实践', '小黑', '2026-01-29 06:00:00', '2026-01-29 09:00:00', 1, '张三', '2026-01-25 17:12:48', '张三', '2026-01-25 17:12:48', 0);
INSERT INTO `venue_course` VALUES (25, '实践1', 'xx', '2026-01-25 19:30:55', '2026-01-25 20:30:57', 1, '张三', '2026-01-25 19:31:04', '张三', '2026-01-25 19:31:04', 0);

-- ----------------------------
-- Table structure for venue_device
-- ----------------------------
DROP TABLE IF EXISTS `venue_device`;
CREATE TABLE `venue_device`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `device_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `device_date` date NOT NULL COMMENT '购买时间',
  `device_price` int NOT NULL COMMENT '价格',
  `guarantee` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '一年' COMMENT '保修时间',
  `device_factory` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '生产厂商',
  `device_status` tinyint NULL DEFAULT 0 COMMENT '设备状态',
  `venue_id` int NOT NULL,
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '场馆设备表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_device
-- ----------------------------
INSERT INTO `venue_device` VALUES (1, '电脑显示屏', '2020-12-12', 800, '一年', '深圳联想电子信息有限公司', 0, 30, '张三', '2025-03-15 19:53:52', '张三', '2026-01-18 22:41:15', 0);
INSERT INTO `venue_device` VALUES (2, '存储柜', '2021-01-12', 200, '一年', 'xxx', 1, 2, '张三', '2025-03-14 19:53:52', '张三', '2026-01-18 22:40:05', 0);
INSERT INTO `venue_device` VALUES (3, '多媒体', '2022-07-23', 700, '三年', 'xxx', 1, 3, '张三', '2025-03-13 19:53:52', '张三', '2026-01-18 22:39:06', 0);
INSERT INTO `venue_device` VALUES (4, '书架', '2022-09-02', 300, '一年', 'xxx', 2, 4, '张三', '2025-03-12 19:53:52', '张三', '2026-01-18 22:38:49', 0);
INSERT INTO `venue_device` VALUES (5, '哑铃', '2022-11-11', 100, '二年', 'xx', 2, 5, '张三', '2025-03-11 19:53:52', '张三', '2026-01-18 22:38:35', 0);
INSERT INTO `venue_device` VALUES (6, '瑜伽垫', '2023-01-01', 1000, '二年', 'xx', 0, 6, '张三', '2025-03-15 19:53:52', '张三', '2026-01-18 22:40:29', 0);
INSERT INTO `venue_device` VALUES (8, '乒乓球拍', '2024-04-12', 900, '一年', 'xxx', 0, 1, '张三', '2025-03-04 19:53:52', '张三', '2026-01-18 22:39:31', 0);
INSERT INTO `venue_device` VALUES (12, '洗衣机', '2024-04-12', 900, '一年', '小米', 0, 20, '张三', '2025-03-15 19:53:52', '张三', '2026-01-18 22:41:04', 0);
INSERT INTO `venue_device` VALUES (13, '乒乓球桌', '2024-04-12', 99, '一年', 'xx', 0, 1, '张三', '2025-11-03 16:34:45', '张三', '2026-01-18 22:38:16', 0);

-- ----------------------------
-- Table structure for venue_device_repair
-- ----------------------------
DROP TABLE IF EXISTS `venue_device_repair`;
CREATE TABLE `venue_device_repair`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `device_id` int NULL DEFAULT NULL COMMENT '设备ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '故障描述',
  `repair_date` date NULL DEFAULT NULL COMMENT '报修时间',
  `technician_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '维修技术员',
  `status` int NULL DEFAULT 2 COMMENT '维修状态;1-已维修,2-未维修,3-维修中',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '设备报修表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_device_repair
-- ----------------------------
INSERT INTO `venue_device_repair` VALUES (1, 1, '设备故障1', '2022-01-01', '张三', 3, '管理员A', '2024-04-21 16:40:13', '张三', '2024-04-21 17:58:40', 0);
INSERT INTO `venue_device_repair` VALUES (2, 2, '设备故障2', '2022-01-02', '李四', 2, '管理员B', '2024-04-21 16:40:13', '管理员B', '2024-04-21 16:40:13', 0);
INSERT INTO `venue_device_repair` VALUES (3, 3, '设备故障3', '2022-01-03', '王五', 1, '管理员A', '2025-10-30 16:40:13', '管理员A', '2025-11-03 00:18:15', 0);
INSERT INTO `venue_device_repair` VALUES (4, 4, '设备故障4', '2022-01-04', '赵六', 2, '管理员B', '2025-10-31 16:40:13', '管理员B', '2025-11-03 00:18:08', 0);
INSERT INTO `venue_device_repair` VALUES (6, 6, '设备故障6', '2022-01-06', '孙八', 2, '管理员B', '2025-10-31 16:40:13', '管理员B', '2025-10-31 16:40:13', 0);
INSERT INTO `venue_device_repair` VALUES (9, 1, '花屏', '2022-01-01', '张三', 3, '张三', '2025-05-24 16:35:34', '张三', '2025-11-03 00:05:08', 0);
INSERT INTO `venue_device_repair` VALUES (10, 1, '花屏', '2025-11-02', 'xx', 2, '王五', '2025-11-03 00:06:49', '王五', '2025-11-03 00:08:01', 0);
INSERT INTO `venue_device_repair` VALUES (11, 1, '花屏', '2025-12-05', '1', 2, '张三', '2025-12-05 00:30:24', '张三', '2025-12-05 00:30:24', 0);
INSERT INTO `venue_device_repair` VALUES (12, 12, '有异响', '2026-01-18', '小张', 2, '张三', '2026-01-18 22:47:54', '张三', '2026-01-18 22:48:01', 0);
INSERT INTO `venue_device_repair` VALUES (13, 8, '...', '2026-01-21', '', 2, '萧炎', '2026-01-21 21:20:21', '萧炎', '2026-01-21 21:20:21', 0);
INSERT INTO `venue_device_repair` VALUES (14, 13, 'xxx', '2026-01-25', 'xxx', 2, '张三', '2026-01-25 19:33:13', '张三', '2026-01-25 19:33:13', 0);
INSERT INTO `venue_device_repair` VALUES (15, 1, '花屏', '2026-01-25', '', 2, '萧炎', '2026-01-25 19:33:49', '萧炎', '2026-01-25 19:33:49', 0);

-- ----------------------------
-- Table structure for venue_info
-- ----------------------------
DROP TABLE IF EXISTS `venue_info`;
CREATE TABLE `venue_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '序号',
  `venue_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '场馆名称',
  `venue_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '场馆类型',
  `venue_create_year` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '场馆创建年份',
  `venue_area` int NOT NULL COMMENT '场馆面积',
  `venue_addr` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '场馆地点',
  `venue_seat` int NULL DEFAULT NULL COMMENT '场馆座位数',
  `venue_major` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '场馆使用专业',
  `venue_status` tinyint NULL DEFAULT 0 COMMENT '场馆状态',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '分室表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_info
-- ----------------------------
INSERT INTO `venue_info` VALUES (1, '乒乓球馆', '体育与健身类', '2005', 64, 'S0701', 50, '计算机科学与技术,软件工程,物联网工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:09:47', 0);
INSERT INTO `venue_info` VALUES (2, '游泳馆', '体育与健身类', '2006', 96, 'S0712', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:04', 0);
INSERT INTO `venue_info` VALUES (3, '教学楼', '教学与科研类', '2006', 96, 'S0713', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:04', 0);
INSERT INTO `venue_info` VALUES (4, '图书馆', '教学与科研类', '2012', 80, 'S0809', 20, '电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (5, '健身房', '体育与健身类', '2002', 96, 'S0811', 50, '电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (6, '瑜伽室', '体育与健身类', '2002', 96, 'S0812', 50, '物联网工程,电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (7, '舞蹈室', '体育与健身类', '2020', 96, 'S0613', 50, '物联网工程,电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (8, '工程实训基地', '教学与科研类', '2014', 96, 'S0703', 50, '物联网工程,电子信息工程', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (9, '排球馆', '体育与健身类', '2005', 96, 'S0803', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (10, '羽毛球馆', '体育与健身类', '2002', 96, 'S0804', 49, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:09:32', 0);
INSERT INTO `venue_info` VALUES (11, '篮球馆', '体育与健身类', '2002', 184, 'S0805', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (12, '社团办公室', '文化与活动类', '2002', 184, 'S0808', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 22:48:57', 0);
INSERT INTO `venue_info` VALUES (13, '排练室', '文化与活动类', '2020', 96, 'S0603', 44, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (14, '文艺演出', '文化与活动类', '2020', 96, 'S0604', 44, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (15, '美术馆', '文化与活动类', '2016', 96, 'S0614', 48, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 0, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:05', 0);
INSERT INTO `venue_info` VALUES (16, '音乐厅', '文化与活动类', '2007', 184, 'S0605', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 1, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:12:24', 0);
INSERT INTO `venue_info` VALUES (17, '校史馆', '文化与活动类', '2007', 184, 'S0609', 50, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 1, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:12:50', 0);
INSERT INTO `venue_info` VALUES (18, '博物馆', '文化与活动类', '2013', 96, 'S0704', 49, '计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术', 2, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:09', 0);
INSERT INTO `venue_info` VALUES (19, '学生公寓', '生活与服务类', '2014', 184, 'S0705', 50, '其他,软件工程', 2, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:09', 0);
INSERT INTO `venue_info` VALUES (20, '洗衣房', '生活与服务类', '2013', 184, 'S0709', 50, '计算机科学与技术', 2, '张三', '2024-04-02 14:02:41', '张三', '2026-01-18 17:22:09', 0);
INSERT INTO `venue_info` VALUES (28, '便利店', '生活与服务类', '2020', 96, '11', 50, '11,计算机科学与技术,软件工程,物联网工程', 1, '张三', '2024-08-28 01:43:56', '张三', '2026-01-18 17:13:54', 0);
INSERT INTO `venue_info` VALUES (29, '自习室', '教学与科研类', '2020', 96, '11', 50, '11,计算机科学与技术,软件工程,物联网工程', 3, '张三', '2025-10-31 16:36:47', '张三', '2026-01-18 17:22:15', 0);
INSERT INTO `venue_info` VALUES (30, '计算机房', '教学与科研类', '2020', 1, 'S0302', 1, '计算机科学与技术', 3, '张三', '2025-11-03 15:45:39', '张三', '2026-01-18 17:22:15', 0);
INSERT INTO `venue_info` VALUES (32, '快递站', '生活与服务类', '2021-12-31T16:00:00.000Z', 10, 'er', 4, '11,计算机科学与技术,软件工程,物联网工程', 0, '张三', '2026-01-18 17:16:47', '张三', '2026-01-18 17:16:47', 0);

-- ----------------------------
-- Table structure for venue_login_log
-- ----------------------------
DROP TABLE IF EXISTS `venue_login_log`;
CREATE TABLE `venue_login_log`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户名',
  `login_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '登录时间',
  `login_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录ip',
  `login_addr` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录地址',
  `driver_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '驱动名称',
  `os_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作系统',
  `login_state` tinyint NULL DEFAULT 1 COMMENT '登录状态: 0-失败，1-成功',
  `login_result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录结果',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 467 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '登录日志' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_login_log
-- ----------------------------
INSERT INTO `venue_login_log` VALUES (331, 'super', '2025-03-08 14:00:51', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (332, 'admin', '2025-03-08 14:14:07', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (333, '张三sssss', '2025-03-08 20:12:07', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 0, '用户名不存在');
INSERT INTO `venue_login_log` VALUES (334, 'admin', '2025-03-08 20:12:12', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (335, 'wangwu', '2025-03-08 20:22:45', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (336, 'wangwu', '2025-03-08 20:25:08', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (337, 'admin', '2025-03-08 20:29:43', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (338, 'admin', '2025-03-08 20:38:00', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (339, 'admin', '2025-03-08 20:41:35', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 0, '密码错误');
INSERT INTO `venue_login_log` VALUES (340, 'admin', '2025-03-08 20:41:38', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (341, 'admin', '2025-03-08 20:41:52', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (342, 'admin', '2025-03-08 21:24:29', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 0, '密码错误');
INSERT INTO `venue_login_log` VALUES (343, 'admin', '2025-03-08 21:24:32', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (344, 'admin', '2025-03-08 21:27:03', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (345, 'admin', '2025-03-08 21:27:28', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (346, 'admin', '2025-03-08 21:28:33', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (347, 'admin', '2025-03-08 21:29:00', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 0, '密码错误');
INSERT INTO `venue_login_log` VALUES (348, 'admin', '2025-03-08 21:29:04', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (349, 'admin', '2025-03-08 21:31:14', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (350, 'admin', '2025-03-08 21:31:38', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (351, 'admin', '2025-03-08 21:32:05', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (352, 'admin', '2025-03-08 21:33:32', '14.150.214.133', '中国|广东省|佛山市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (353, 'admin', '2025-03-15 13:48:13', '223.153.211.27', '中国|湖南省|张家界市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (354, 'admin', '2025-03-15 17:20:21', '223.153.211.27', '中国|湖南省|张家界市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (355, 'admin', '2025-03-15 18:39:29', '127.0.0.1', '0|内网IP|内网IP', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (356, 'admin', '2025-05-24 12:54:00', '114.102.234.63', '中国|安徽省|安庆市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (357, 'admin', '2025-05-24 14:17:51', '114.102.234.63', '中国|安徽省|安庆市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (369, 'shihao', '2025-10-04 13:26:40', '183.9.67.43', '中国|广东省|揭阳市|电信', 'Chrome 131.0.0.0', 'Windows 10', 0, '账号已被禁用');
INSERT INTO `venue_login_log` VALUES (378, 'admin', '2025-10-30 18:51:17', '112.96.49.141', '中国|广东省|广州市|联通', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (379, 'wanglin', '2025-10-30 18:54:10', '112.96.49.141', '中国|广东省|广州市|联通', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (380, 'wanglin', '2025-10-30 19:10:53', '112.96.49.141', '中国|广东省|广州市|联通', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (381, 'wanglin', '2025-10-30 19:11:14', '112.96.49.141', '中国|广东省|广州市|联通', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (382, 'wangling', '2025-10-30 19:11:33', '112.96.49.141', '中国|广东省|广州市|联通', 'Chrome 131.0.0.0', 'Windows 10', 0, '用户名不存在');
INSERT INTO `venue_login_log` VALUES (413, 'admin', '2025-11-03 00:20:26', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (414, 'admin', '2025-11-03 00:22:18', '14.31.73.60', '中国|广东省|广州市|电信', 'MSEdge 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (415, 'wanglin', '2025-11-03 00:32:12', '14.31.73.60', '中国|广东省|广州市|电信', 'MSEdge 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (416, 'wangwu', '2025-11-03 00:37:10', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (417, 'admin', '2025-11-03 00:48:57', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (418, 'wanglin', '2025-11-03 00:54:08', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (419, 'admin', '2025-11-03 00:58:52', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (420, 'xiaoyan', '2025-11-03 01:05:18', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (421, 'admin', '2025-11-03 01:10:56', '14.31.73.60', '中国|广东省|广州市|电信', 'MSEdge 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (422, 'admin', '2025-11-03 01:16:08', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (423, 'admin', '2025-11-03 01:16:26', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (424, 'admin', '2025-11-03 01:17:25', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (425, 'admin', '2025-11-03 01:17:43', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (426, 'admin', '2025-11-03 01:18:10', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (427, 'admin', '2025-11-03 01:18:38', '14.31.73.60', '中国|广东省|广州市|电信', 'Lenovo 9.0.6.8151', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (428, 'admin', '2025-11-03 01:19:24', '14.31.73.60', '中国|广东省|广州市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (429, 'admin', '2025-12-04 23:23:55', '14.31.66.159', '中国|广东省|东莞市|电信', 'Chrome 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (430, 'wangwu', '2025-12-05 00:46:26', '14.31.66.159', '中国|广东省|东莞市|电信', 'MSEdge 131.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (431, 'admin', '2026-01-18 16:52:52', '14.24.129.78', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (432, 'shihao', '2026-01-18 19:06:41', '14.24.129.78', '中国|广东省|广州市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 0, '账号已被禁用');
INSERT INTO `venue_login_log` VALUES (433, 'wanglin', '2026-01-18 19:06:52', '14.24.129.78', '中国|广东省|广州市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (434, 'admin', '2026-01-19 20:23:00', '14.24.129.78', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (435, 'admin', '2026-01-20 20:07:01', '14.31.161.95', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (436, 'admin', '2026-01-20 20:42:13', '14.31.168.169', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (437, 'admin', '2026-01-20 21:38:41', '14.31.168.169', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (438, 'admin', '2026-01-20 21:41:45', '14.31.168.169', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (439, 'admin', '2026-01-20 22:02:12', '14.31.168.169', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (440, 'admin', '2026-01-20 22:11:22', '14.31.168.169', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (441, 'admin', '2026-01-20 22:11:58', '14.31.168.169', '中国|广东省|广州市|电信', 'MicroMessenger 7.0.20.1781', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (442, 'admin', '2026-01-20 22:18:34', '14.31.168.169', '中国|广东省|广州市|电信', 'MicroMessenger 8.0.67.3000', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (443, 'admin', '2026-01-20 22:57:08', '14.31.168.169', '中国|广东省|广州市|电信', 'MicroMessenger 8.0.67', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (444, 'admin', '2026-01-21 20:24:55', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (445, 'admin', '2026-01-21 20:47:42', '14.26.161.9', '中国|广东省|广州市|电信', 'MSEdge 144.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (446, 'admin', '2026-01-21 21:01:51', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (447, 'admin', '2026-01-21 21:09:43', '14.26.161.9', '中国|广东省|广州市|电信', 'MSEdge 144.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (448, 'admin', '2026-01-21 21:11:24', '14.26.161.9', '中国|广东省|广州市|电信', 'MSEdge 144.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (449, 'maxiu', '2026-01-21 21:14:08', '14.26.161.9', '中国|广东省|广州市|电信', 'MSEdge 144.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (450, 'xiaoyan', '2026-01-21 21:18:42', '14.26.161.9', '中国|广东省|广州市|电信', 'MicroMessenger 7.0.20.1781', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (451, 'xiaoyan', '2026-01-21 21:19:59', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (452, 'admin', '2026-01-21 21:51:56', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (453, 'xiaoyan', '2026-01-21 22:26:49', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (454, 'admin', '2026-01-21 22:35:16', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (455, 'wangwu', '2026-01-21 22:35:47', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (456, 'admin', '2026-01-21 22:36:14', '14.26.161.9', '中国|广东省|广州市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (457, 'admin', '2026-01-21 22:39:57', '14.26.161.9', '中国|广东省|广州市|电信', 'MicroMessenger 8.0.67.3000', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (458, 'admin', '2026-01-25 16:59:46', '183.9.202.84', '中国|广东省|揭阳市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (459, 'admin', '2026-01-25 17:03:14', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (460, 'xiaoyan', '2026-01-25 17:03:33', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (461, 'admin', '2026-01-25 17:07:26', '183.9.202.84', '中国|广东省|揭阳市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (462, 'admin', '2026-01-25 19:14:17', '183.9.202.84', '中国|广东省|揭阳市|电信', 'Chrome 141.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (463, 'xiaoyan', '2026-01-25 19:17:37', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (464, 'wangwu', '2026-01-25 19:36:48', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');
INSERT INTO `venue_login_log` VALUES (465, 'shihao', '2026-01-25 19:43:02', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 0, '账号已被禁用');
INSERT INTO `venue_login_log` VALUES (466, 'shihao', '2026-01-25 19:43:14', '183.9.202.84', '中国|广东省|揭阳市|电信', 'MSEdge 143.0.0.0', 'Windows 10', 1, '登录成功');

-- ----------------------------
-- Table structure for venue_open
-- ----------------------------
DROP TABLE IF EXISTS `venue_open`;
CREATE TABLE `venue_open`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '管理人',
  `sex` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未知' COMMENT '性别',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '手机号',
  `open_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '周一至周五' COMMENT '开放日期范围',
  `open_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '8:00:00-17:30:00' COMMENT '开放时间范围',
  `venue_id` int NOT NULL,
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 68 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '场馆开放表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_open
-- ----------------------------
INSERT INTO `venue_open` VALUES (2, '李老师', '女', '18937563782', '1-5', '08:30-17:30', 2, '张三', '2024-04-01 19:53:52', '张三', '2025-10-04 15:44:40', 0);
INSERT INTO `venue_open` VALUES (3, '赵老师', '男', '15894834123', '1-5', '8:00-17:30', 3, '张三', '2024-04-01 19:53:52', '张三', '2025-10-04 14:57:48', 0);
INSERT INTO `venue_open` VALUES (4, '刘老师', '男', '19842342134', '1-5', '8:00-17:30', 4, '张三', '2024-04-01 19:53:52', '张三', '2025-10-04 14:57:48', 0);
INSERT INTO `venue_open` VALUES (5, '王老师', '女', '18927476453', '1-5', '8:00-17:30', 5, '张三', '2024-04-01 19:53:52', '张三', '2025-10-04 14:57:48', 0);
INSERT INTO `venue_open` VALUES (6, '曾老师', '男', '15973872983', '1-5', '8:00-17:30', 1, '张三', '2024-04-01 19:53:52', '张三', '2025-10-04 14:57:48', 0);
INSERT INTO `venue_open` VALUES (48, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 6, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (49, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 7, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (50, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 8, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (51, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 9, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (52, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 10, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (53, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 11, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (54, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 12, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (55, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 13, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (56, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 14, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (57, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 15, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (58, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 16, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (59, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 17, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (60, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 18, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (61, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 19, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (62, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 20, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (63, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 26, '张三', '2025-10-04 17:36:30', '张三', '2026-01-18 18:05:30', 1);
INSERT INTO `venue_open` VALUES (64, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 28, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (65, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 29, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (66, '管理员', '保密', '18888888888', '1-5', '08:30-17:30', 30, '张三', '2025-10-04 17:36:30', '张三', '2025-10-04 17:36:30', 0);
INSERT INTO `venue_open` VALUES (67, '管理员', '保密', '18888888866', '1-5', '08:30-17:30', 32, '张三', '2026-01-18 17:16:47', '张三', '2026-01-25 19:21:53', 0);

-- ----------------------------
-- Table structure for venue_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `venue_operation_log`;
CREATE TABLE `venue_operation_log`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作类型',
  `operation_module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作模块',
  `operation_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `operation_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作ip',
  `operation_addr` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作地址',
  `operation_state` tinyint NULL DEFAULT 1 COMMENT '操作状态: 0-失败，1-成功',
  `operation_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '操作结果',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2774 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_operation_log
-- ----------------------------
INSERT INTO `venue_operation_log` VALUES (2638, '张三', '导出', '登录日志管理', '2025-05-24 13:12:24', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})');
INSERT INTO `venue_operation_log` VALUES (2639, '张三', '导出', '登录日志管理', '2025-05-24 13:13:00', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=63, pages=11, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=63, pages=11, reasonable=true, pageSizeZero=false}[OperationLog(id=2638, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:12:24 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2636, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:11:04 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2637, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:10:52 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=21)), OperationLog(id=2635, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:10:10 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=导出成功)), OperationLog(id=2634, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:08:24 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=导出成功)), OperationLog(id=2633, username=张三, operation=修改, operationModule=用户管理, operationTime=Sat May 24 12:57:43 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=null))], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})');
INSERT INTO `venue_operation_log` VALUES (2640, '张三', '导出', '登录日志管理', '2025-05-24 13:20:47', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=[0, 0, 0, 0, 0, 0, 0])');
INSERT INTO `venue_operation_log` VALUES (2641, '张三', '导出', '登录日志管理', '2025-05-24 13:45:07', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})');
INSERT INTO `venue_operation_log` VALUES (2642, '张三', '导出', '登录日志管理', '2025-05-24 13:50:34', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=66, pages=11, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=66, pages=11, reasonable=true, pageSizeZero=false}[OperationLog(id=2641, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:45:07 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2640, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:20:47 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=[0, 0, 0, 0, 0, 0, 0])), OperationLog(id=2639, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:13:00 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=63, pages=11, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=63, pages=11, reasonable=true, pageSizeZero=false}[OperationLog(id=2638, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:12:24 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2636, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:11:04 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2637, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:10:52 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=21)), OperationLog(id=2635, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:10:10 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=导出成功)), OperationLog(id=2634, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:08:24 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=导出成功)), OperationLog(id=2633, username=张三, operation=修改, operationModule=用户管理, operationTime=Sat May 24 12:57:43 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=null))], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2638, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:12:24 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2636, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:11:04 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})), OperationLog(id=2637, username=张三, operation=导出, operationModule=登录日志管理, operationTime=Sat May 24 13:10:52 CST 2025, operationIp=114.102.234.63, operationAddr=中国|安徽省|安庆市|电信, operationState=1, operationResult=Result(code=200, message=操作成功, data=21))], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})');
INSERT INTO `venue_operation_log` VALUES (2643, '张三', '导出', '操作日志管理', '2025-05-24 13:52:27', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=User(username=admin, nickname=张三, password=e10adc3949ba59abbe56e057f20f883e, userSex=男, userImg=http://117.72.221.62:9000/venueoratory/174806265995864923.jpg, userEmail=zhangsan@qq.com, status=0, roleId=1))');
INSERT INTO `venue_operation_log` VALUES (2644, '张三', '导出', '操作日志管理', '2025-05-24 13:51:55', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=8)');
INSERT INTO `venue_operation_log` VALUES (2645, '张三', '导出', '登录日志管理', '2025-05-24 14:11:31', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=69, pages=12, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=69, pages=12, reasonable=true, pageSizeZero=false}[LoginLog(id=356, username=admin, loginTime=Sat May 24 12:54:00 CST 2025, loginIp=114.102.234.63, loginAddr=中国|安徽省|安庆市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=355, username=admin, loginTime=Sat Mar 15 18:39:29 CST 2025, loginIp=127.0.0.1, loginAddr=0|内网IP|内网IP, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=354, username=admin, loginTime=Sat Mar 15 17:20:21 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=353, username=admin, loginTime=Sat Mar 15 13:48:13 CST 2025, loginIp=223.153.211.27, loginAddr=中国|湖南省|张家界市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=352, username=admin, loginTime=Sat Mar 08 21:33:32 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功), LoginLog(id=351, username=admin, loginTime=Sat Mar 08 21:32:05 CST 2025, loginIp=14.150.214.133, loginAddr=中国|广东省|佛山市|电信, driverName=Chrome 131.0.0.0, osName=Windows 10, loginState=1, loginResult=登录成功)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=8, navigatepageNums=[1, 2, 3, 4, 5, 6, 7, 8]})');
INSERT INTO `venue_operation_log` VALUES (2646, '张三', '导出', '设备报修管理', '2025-05-24 14:31:54', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导出成功)');
INSERT INTO `venue_operation_log` VALUES (2647, '张三', '导出', '设备报修管理', '2025-05-24 14:31:58', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导出成功)');
INSERT INTO `venue_operation_log` VALUES (2648, '张三', '导出', '设备报修管理', '2025-05-24 14:31:56', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导出成功)');
INSERT INTO `venue_operation_log` VALUES (2649, '张三', '导出', '设备报修管理', '2025-05-24 14:31:58', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导出成功)');
INSERT INTO `venue_operation_log` VALUES (2650, '张三', '导出', '设备报修管理', '2025-05-24 14:32:05', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导出成功)');
INSERT INTO `venue_operation_log` VALUES (2651, '张三', '导入', '设备报修管理', '2025-05-24 14:31:53', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2652, '张三', '导出', '场馆分室管理', '2025-05-24 14:59:52', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=[Sub(venueName=计算机组成原理场馆, venueType=教学, venueCreateYear=2005, venueArea=64, venueStatus=0, venueAddr=S0701, venueSeat=50, venueMajor=计算机科学与技术,软件工程,物联网工程, venueId=1), Sub(venueName=嵌入式技术场馆, venueType=教学, venueCreateYear=2006, venueArea=96, venueStatus=1, venueAddr=S0712, venueSeat=50, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程, venueId=1), Sub(venueName=电子技术场馆, venueType=教学, venueCreateYear=2006, venueArea=96, venueStatus=2, venueAddr=S0713, venueSeat=50, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程, venueId=1), Sub(venueName=电磁场与电磁波场馆, venueType=教学, venueCreateYear=2012, venueArea=80, venueStatus=3, venueAddr=S0809, venueSeat=20, venueMajor=电子信息工程, venueId=2), Sub(venueName=高频电子线路场馆, venueType=教学, venueCreateYear=2002, venueArea=96, venueStatus=1, venueAddr=S0811, venueSeat=50, venueMajor=电子信息工程, venueId=2), Sub(venueName=通信原理场馆, venueType=教学, venueCreateYear=2002, venueArea=96, venueStatus=1, venueAddr=S0812, venueSeat=50, venueMajor=物联网工程,电子信息工程, venueId=2), Sub(venueName=大学生创新综合实训室, venueType=教学, venueCreateYear=2020, venueArea=96, venueStatus=1, venueAddr=S0613, venueSeat=50, venueMajor=物联网工程,电子信息工程, venueId=2), Sub(venueName=无分室, venueType=教学, venueCreateYear=2014, venueArea=96, venueStatus=1, venueAddr=S0703, venueSeat=50, venueMajor=物联网工程,电子信息工程, venueId=3), Sub(venueName=无分室, venueType=教学, venueCreateYear=2005, venueArea=96, venueStatus=1, venueAddr=S0803, venueSeat=50, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数据科学与大数据技术, venueId=4), Sub(venueName=实训机房1, venueType=教学, venueCreateYear=2002, venueArea=96, venueStatus=1, venueAddr=S0804, venueSeat=49, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=5), Sub(venueName=实训机房2, venueType=教学, venueCreateYear=2002, venueArea=184, venueStatus=1, venueAddr=S0805, venueSeat=93, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=5), Sub(venueName=实训机房3, venueType=教学, venueCreateYear=2002, venueArea=184, venueStatus=1, venueAddr=S0808, venueSeat=91, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=5), Sub(venueName=大数据场馆1, venueType=教学, venueCreateYear=2020, venueArea=96, venueStatus=1, venueAddr=S0603, venueSeat=44, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=大数据场馆2, venueType=教学, venueCreateYear=2020, venueArea=96, venueStatus=1, venueAddr=S0604, venueSeat=44, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=数据挖掘与建模场馆, venueType=教学, venueCreateYear=2016, venueArea=96, venueStatus=1, venueAddr=S0614, venueSeat=48, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=软件应用场馆1, venueType=教学, venueCreateYear=2007, venueArea=184, venueStatus=1, venueAddr=S0605, venueSeat=91, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=软件应用场馆2, venueType=教学, venueCreateYear=2007, venueArea=184, venueStatus=1, venueAddr=S0609, venueSeat=91, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=软件应用场馆3, venueType=教学, venueCreateYear=2013, venueArea=96, venueStatus=1, venueAddr=S0704, venueSeat=49, venueMajor=计算机科学与技术,软件工程,物联网工程,电子信息工程,数学与应用数学,数据科学与大数据技术, venueId=6), Sub(venueName=软件应用场馆4, venueType=教学, venueCreateYear=2014, venueArea=184, venueStatus=1, venueAddr=S0705, venueSeat=80, venueMajor=其他,软件工程, venueId=6), Sub(venueName=软件应用场馆5, venueType=生物场馆, venueCreateYear=2013, venueArea=184, venueStatus=1, venueAddr=S0709, venueSeat=91, venueMajor=计算机科学与技术, venueId=6), Sub(venueName=python爬虫, venueType=计算机场馆, venueCreateYear=2020, venueArea=96, venueStatus=1, venueAddr=11, venueSeat=111, venueMajor=11, venueId=1), Sub(venueName=视频剪辑, venueType=计算机场馆, venueCreateYear=2020, venueArea=96, venueStatus=1, venueAddr=11, venueSeat=50, venueMajor=11,计算机科学与技术,软件工程,物联网工程, venueId=1)])');
INSERT INTO `venue_operation_log` VALUES (2657, '张三', '导出', '场馆设备管理', '2025-05-24 15:04:02', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=6, pages=1, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=6, pages=1, reasonable=true, pageSizeZero=false}[User(username=wangwu, nickname=王五, password=e10adc3949ba59abbe56e057f20f883e, userSex=未知, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=wangwu@qq.com, status=0, roleId=3), User(username=zhangsan, nickname=张三, password=e10adc3949ba59abbe56e057f20f883e, userSex=未知, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=zhangsan@qq.com, status=1, roleId=3), User(username=super, nickname=王五, password=e10adc3949ba59abbe56e057f20f883e, userSex=男, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=wangwu@qq.com, status=0, roleId=3), User(username=CC0003, nickname=嘿嘿嘿, password=e10adc3949ba59abbe56e057f20f883e, userSex=男, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=qwqqwqw@qq.com, status=0, roleId=2), User(username=AA001, nickname=哈哈哈, password=e10adc3949ba59abbe56e057f20f883e, userSex=女, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=666@qq.com, status=0, roleId=3), User(username=parent, nickname=小白, password=e10adc3949ba59abbe56e057f20f883e, userSex=未知, userImg=https://img03.sogoucdn.com/app/a/100520093/d71a6360ba8601ff-19264876bfd6a308-dfbd047d3bb4f2621f01d7ae18979b6e.jpg, userEmail=xiaobai@qq.com, status=0, roleId=1)], prePage=0, nextPage=0, isFirstPage=true, isLastPage=true, hasPreviousPage=false, hasNextPage=false, navigatePages=8, navigateFirstPage=1, navigateLastPage=1, navigatepageNums=[1]})');
INSERT INTO `venue_operation_log` VALUES (2658, '张三', '导出', '设备报修管理', '2025-05-24 15:04:08', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=5, startRow=1, endRow=5, total=5, pages=1, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=5, pages=1, reasonable=true, pageSizeZero=false}[BookingVO(venueName=软件应用场馆5, username=嘿嘿嘿, roleId=2, bookingTime=2024-07-10 00:00:00 - 2024-07-19 00:00:00, bookingStatus=1, remark=补课), BookingVO(venueName=视频剪辑, username=哈哈哈, roleId=3, bookingTime=2024-09-05 14:56:15 - 2024-09-05 14:56:17, bookingStatus=0, remark=yrdy), BookingVO(venueName=计算机组成原理场馆, username=王五, roleId=3, bookingTime=2024-07-10 00:01:01 - 2024-07-18 00:02:00, bookingStatus=2, remark=test), BookingVO(venueName=软件应用场馆5, username=王五, roleId=3, bookingTime=2024-07-09 00:02:00 - 2024-07-17 00:00:00, bookingStatus=1, remark=复习), BookingVO(venueName=软件应用场馆5, username=王五, roleId=3, bookingTime=2024-07-25 00:00:00 - 2024-08-02 00:00:00, bookingStatus=1, remark=复习)], prePage=0, nextPage=0, isFirstPage=true, isLastPage=true, hasPreviousPage=false, hasNextPage=false, navigatePages=8, navigateFirstPage=1, navigateLastPage=1, navigatepageNums=[1]})');
INSERT INTO `venue_operation_log` VALUES (2660, '张三', '导入', '场馆课程管理', '2025-05-24 15:42:37', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2661, '张三', '导入', '场馆课程管理', '2025-05-24 15:47:07', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2665, '张三', '导入', '场馆课程管理', '2025-05-24 15:58:37', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2666, '张三', '导入', '场馆课程管理', '2025-05-24 15:59:15', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2667, '张三', '导入', '场馆课程管理', '2025-05-24 16:04:04', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2668, '张三', '批量删除', '场馆课程管理', '2025-05-24 16:10:09', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2669, '张三', '导入', '场馆课程管理', '2025-05-24 16:11:51', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2670, '张三', '导入', '场馆设备管理', '2025-05-24 16:34:45', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2671, '张三', '导入', '设备报修管理', '2025-05-24 16:35:34', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2672, '张三', '导入', '场馆分室管理', '2025-05-24 16:36:47', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=导入成功)');
INSERT INTO `venue_operation_log` VALUES (2673, '张三', '批量删除', '操作日志管理', '2025-05-24 17:01:10', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2674, '张三', '修改', '用户管理', '2025-05-24 20:54:42', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2675, '张三', '修改', '用户管理', '2025-05-24 20:55:13', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2676, '张三', '修改', '用户管理', '2025-05-24 20:55:44', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2677, '张三', '修改', '用户管理', '2025-05-24 20:55:57', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2678, '张三', '修改', '用户管理', '2025-05-24 20:56:37', '114.102.234.63', '中国|安徽省|安庆市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2719, '张三', '批量删除', '操作日志管理', '2025-10-04 22:57:08', '183.9.67.43', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2720, '张三', '批量删除', '登录日志管理', '2025-10-04 22:57:42', '183.9.67.43', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2721, '张三', '批量删除', '操作日志管理', '2025-10-04 23:00:03', '183.9.67.43', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2722, '张三', '批量删除', '操作日志管理', '2025-10-04 23:00:39', '183.9.67.43', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2723, '王五', '添加', '场馆预约管理', '2025-10-31 16:25:08', '112.96.49.141', '中国|广东省|广州市|联通', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2724, '张三', '修改', '场馆预约管理', '2025-10-31 16:26:11', '112.96.49.141', '中国|广东省|广州市|联通', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2725, '王五', '添加', '场馆预约管理', '2025-10-31 16:54:35', '112.96.49.141', '中国|广东省|广州市|联通', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2726, '王五', '添加', '场馆预约管理', '2025-10-31 16:56:00', '112.96.49.141', '中国|广东省|广州市|联通', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2727, '张三', '修改', '场馆预约管理', '2025-11-02 01:09:03', '14.31.64.156', '中国|广东省|东莞市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2728, '张三', '修改', '场馆预约管理', '2025-11-02 01:10:51', '14.31.64.156', '中国|广东省|东莞市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2729, '王林', '导出', '场馆课程管理', '2025-11-02 16:19:08', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=1, startRow=1, endRow=1, total=1, pages=1, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=1, pages=1, reasonable=true, pageSizeZero=false}[BookingVO(venueName=实训机房1, username=王五, roleId=2, bookingDate=2025-11-03, timeSlot=下午, bookingNum=1, bookingStatus=0, errReason=null, description=null)], prePage=0, nextPage=0, isFirstPage=true, isLastPage=true, hasPreviousPage=false, hasNextPage=false, navigatePages=8, navigateFirstPage=1, navigateLastPage=1, navigatepageNums=[1]})');
INSERT INTO `venue_operation_log` VALUES (2730, '王林', '添加', '场馆预约管理', '2025-11-02 16:36:37', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2731, '王林', '添加', '场馆预约管理', '2025-11-02 16:36:56', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2732, '王林', '添加', '场馆预约管理', '2025-11-02 16:37:40', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2733, '王林', '添加', '场馆预约管理', '2025-11-02 16:39:39', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2734, '王林', '添加', '场馆预约管理', '2025-11-02 16:43:41', '14.31.160.87', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2735, '王林', '修改', '用户管理', '2025-11-03 00:03:02', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2736, '张三', '修改', '场馆预约管理', '2025-11-03 00:04:55', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2737, '张三', '修改', '场馆预约管理', '2025-11-03 00:04:57', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2738, '张三', '修改', '设备报修管理', '2025-11-03 00:05:07', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2739, '张三', '修改', '场馆分室管理', '2025-11-03 00:05:49', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2740, '王五', '添加', '设备报修管理', '2025-11-03 00:06:48', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2741, '王五', '修改', '设备报修管理', '2025-11-03 00:08:01', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2742, '张三', '批量删除', '登录日志管理', '2025-11-03 00:19:45', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2743, '张三', '批量删除', '登录日志管理', '2025-11-03 00:19:50', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2744, '张三', '批量删除', '登录日志管理', '2025-11-03 00:19:55', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2745, '张三', '批量删除', '登录日志管理', '2025-11-03 00:19:59', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2746, '张三', '批量删除', '登录日志管理', '2025-11-03 00:20:05', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2747, '王林', '修改', '场馆预约管理', '2025-11-03 00:32:23', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2748, '王林', '修改', '场馆预约管理', '2025-11-03 00:32:30', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2749, '王林', '修改', '场馆预约管理', '2025-11-03 00:32:34', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2750, '王林', '修改', '场馆预约管理', '2025-11-03 00:32:41', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2751, '王林', '修改', '场馆预约管理', '2025-11-03 00:34:14', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2752, '王林', '修改', '场馆预约管理', '2025-11-03 00:34:29', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2753, '王林', '删除', '场馆预约管理', '2025-11-03 00:34:32', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2754, '王林', '删除', '场馆预约管理', '2025-11-03 00:34:36', '14.31.73.60', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2755, '张三', '其他', '场馆开放管理', '2026-01-18 18:05:30', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2756, '张三', '修改', '场馆预约管理', '2026-01-18 20:00:37', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2757, '张三', '批量删除', '登录日志管理', '2026-01-18 22:48:44', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2758, '张三', '批量删除', '操作日志管理', '2026-01-18 22:48:51', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2759, '张三', '修改', '场馆预约管理', '2026-01-18 22:49:36', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2760, '张三', '修改', '场馆预约管理', '2026-01-18 22:49:54', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2761, '张三', '修改', '场馆预约管理', '2026-01-18 22:50:02', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2762, '张三', '修改', '场馆开放管理', '2026-01-18 22:50:13', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2763, '张三', '修改', '用户管理', '2026-01-18 22:50:40', '14.24.129.78', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2764, '萧炎', '导出', '场馆课程管理', '2026-01-21 21:21:36', '14.26.161.9', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=4, pageSize=6, size=6, startRow=19, endRow=24, total=24, pages=4, list=Page{count=true, pageNum=4, pageSize=6, startRow=18, endRow=24, total=24, pages=4, reasonable=true, pageSizeZero=false}[OpenVo(venueName=计算机房, name=管理员, sex=保密, phone=18888888888, openDate=1-5, openTime=08:30-17:30), OpenVo(venueName=游泳馆, name=李老师, sex=女, phone=18937563782, openDate=1-5, openTime=08:30-17:30), OpenVo(venueName=教学楼, name=赵老师, sex=男, phone=15894834123, openDate=1-5, openTime=8:00-17:30), OpenVo(venueName=图书馆, name=刘老师, sex=男, phone=19842342134, openDate=1-5, openTime=8:00-17:30), OpenVo(venueName=健身房, name=王老师, sex=女, phone=18927476453, openDate=1-5, openTime=8:00-17:30), OpenVo(venueName=乒乓球馆, name=曾老师, sex=男, phone=15973872983, openDate=1-5, openTime=8:00-17:30)], prePage=3, nextPage=0, isFirstPage=false, isLastPage=true, hasPreviousPage=true, hasNextPage=false, navigatePages=8, navigateFirstPage=1, navigateLastPage=4, navigatepageNums=[1, 2, 3, 4]})');
INSERT INTO `venue_operation_log` VALUES (2765, '萧炎', '导出', '场馆课程管理', '2026-01-21 21:21:29', '14.26.161.9', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=PageInfo{pageNum=1, pageSize=6, size=6, startRow=1, endRow=6, total=16, pages=3, list=Page{count=true, pageNum=1, pageSize=6, startRow=0, endRow=6, total=16, pages=3, reasonable=true, pageSizeZero=false}[CourseVo(name=通信原理, teacher=鑫老师, upTime=Mon Dec 12 14:50:00 CST 2022, downTime=Mon Dec 12 15:30:00 CST 2022, venueName=计算机房), CourseVo(name=高频电子线路, teacher=刘老师, upTime=Mon Dec 12 14:00:00 CST 2022, downTime=Mon Dec 12 14:40:00 CST 2022, venueName=工程实训基地), CourseVo(name=电子技术, teacher=王老师, upTime=Mon Dec 12 10:10:00 CST 2022, downTime=Mon Dec 12 10:50:00 CST 2022, venueName=工程实训基地), CourseVo(name=电磁场与电磁波, teacher=曾老师, upTime=Mon Dec 12 11:00:00 CST 2022, downTime=Mon Dec 12 11:50:00 CST 2022, venueName=工程实训基地), CourseVo(name=嵌入式技术, teacher=李老师, upTime=Mon Dec 12 09:20:00 CST 2022, downTime=Mon Dec 12 10:00:00 CST 2022, venueName=工程实训基地), CourseVo(name=计算机组成原理, teacher=张老师, upTime=Mon Dec 12 08:30:00 CST 2022, downTime=Mon Dec 12 09:10:00 CST 2022, venueName=计算机房)], prePage=0, nextPage=2, isFirstPage=true, isLastPage=false, hasPreviousPage=false, hasNextPage=true, navigatePages=8, navigateFirstPage=1, navigateLastPage=3, navigatepageNums=[1, 2, 3]})');
INSERT INTO `venue_operation_log` VALUES (2766, '张三', '修改', '场馆预约管理', '2026-01-21 22:35:23', '14.26.161.9', '中国|广东省|广州市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2767, '张三', '修改', '场馆开放管理', '2026-01-25 17:10:47', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2768, '张三', '修改', '场馆开放管理', '2026-01-25 17:11:11', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2769, '张三', '导出', '操作日志管理', '2026-01-25 19:16:21', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=User(username=xiaoyan, nickname=萧炎, password=e10adc3949ba59abbe56e057f20f883e, userSex=男, userImg=https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg, userEmail=xiaoyan@qq.com, status=0, remark=三十年河东三十年河西, roleId=3))');
INSERT INTO `venue_operation_log` VALUES (2770, '张三', '修改', '场馆预约管理', '2026-01-25 19:19:34', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2771, '张三', '修改', '场馆开放管理', '2026-01-25 19:20:46', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2772, '张三', '修改', '场馆开放管理', '2026-01-25 19:21:47', '183.9.202.84', '中国|广东省|揭阳市|电信', 1, 'Result(code=200, message=操作成功, data=null)');
INSERT INTO `venue_operation_log` VALUES (2773, '张三', '修改', '场馆开放管理', '2026-01-25 19:21:32', '127.0.0.1', '0|内网IP|内网IP', 1, 'Result(code=200, message=操作成功, data=null)');

-- ----------------------------
-- Table structure for venue_person
-- ----------------------------
DROP TABLE IF EXISTS `venue_person`;
CREATE TABLE `venue_person`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '人员姓名',
  `sex` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '男' COMMENT '性别',
  `age` int NOT NULL COMMENT '年龄',
  `address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '地址',
  `venue_id` int NOT NULL,
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '场馆人员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_person
-- ----------------------------
INSERT INTO `venue_person` VALUES (2, '丰妙琳', '女', 22, '广东深圳', 1, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (3, '智昙', '男', 19, '广东深圳', 1, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (4, '丰冉冉', '女', 20, '湖南长沙', 1, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (5, '君鸿', '男', 20, '广东深圳', 2, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (6, '传恒', '男', 28, '广东深圳', 2, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (7, '王鸣哲', '女', 22, '湖南长沙', 2, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (8, '刘泉浚', '女', 20, '广东韶关', 2, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (9, '李靖向', '女', 22, '湖南长沙', 3, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (10, '李闲恒', '男', 21, '广东韶关', 3, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (11, '赵清勉', '女', 18, '广东珠海', 3, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (12, '赵然厉', '男', 19, '湖南长沙', 3, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (13, '张宸川', '女', 17, '广东珠海', 4, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (14, '张启钦', '男', 30, '湖南长沙', 4, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (15, '智棕', '女', 25, '湖南长沙', 4, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (16, '张君苛', '男', 22, '广东佛山', 4, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (17, '舟云', '男', 23, '广东佛山', 5, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (18, '鸿然', '女', 24, '湖南长沙', 5, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (19, '封辰', '女', 22, '广东江门', 5, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (20, '意清', '女', 21, '广东江门', 5, '张三', '2024-04-01 19:53:52', '张三', '2024-04-02 12:10:45', 0);
INSERT INTO `venue_person` VALUES (24, '赵六', '男', 22, '湖南永州', 7, '张三', '2024-09-04 14:49:52', '张三', '2026-01-18 22:50:17', 0);

-- ----------------------------
-- Table structure for venue_project
-- ----------------------------
DROP TABLE IF EXISTS `venue_project`;
CREATE TABLE `venue_project`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `course_id` int NOT NULL COMMENT '课程ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目名称',
  `start_time` date NOT NULL COMMENT '项目启动时间',
  `stop_time` date NOT NULL COMMENT '项目结束时间',
  `description` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目介绍',
  `person_ids` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目成员',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '场馆课程项目表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_project
-- ----------------------------
INSERT INTO `venue_project` VALUES (1, 1, '大数据可视化', '2020-01-12', '2020-02-12', '数据分析', '2,3', '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:50:28', 0);
INSERT INTO `venue_project` VALUES (2, 1, '京东购物网站', '2020-03-12', '2020-05-11', '购物', '2,3', '张三', '2024-04-01 19:53:52', '张三', '2024-09-04 17:09:54', 0);
INSERT INTO `venue_project` VALUES (3, 2, '场馆管理系统', '2022-12-01', '2023-01-12', '管理', '2,3', '张三', '2024-04-01 19:53:52', '张三', '2024-09-04 17:09:54', 0);
INSERT INTO `venue_project` VALUES (4, 2, '图书馆管理', '2022-07-12', '2022-07-28', '管理', '2,3', '张三', '2024-04-01 19:53:52', '张三', '2024-09-04 17:09:54', 0);
INSERT INTO `venue_project` VALUES (5, 2, '淘宝购物网站', '2022-06-01', '2022-08-02', '购物', '2,3', '张三', '2024-04-01 19:53:52', '张三', '2024-09-04 17:09:54', 0);
INSERT INTO `venue_project` VALUES (9, 3, '权限管理系统', '2024-09-24', '2024-09-28', '后端使用 springboot, 前端使用 vue', '2,3', '张三', '2024-09-04 15:07:45', '张三', '2024-09-04 17:09:54', 0);
INSERT INTO `venue_project` VALUES (11, 24, '使用', '2026-01-29', '2026-01-29', '', '16,18,17', '张三', '2026-01-25 17:13:55', '张三', '2026-01-25 17:13:55', 0);
INSERT INTO `venue_project` VALUES (12, 25, 'xxx', '2026-01-25', '2026-01-25', '', '9,10', '张三', '2026-01-25 19:31:37', '张三', '2026-01-25 19:31:37', 0);

-- ----------------------------
-- Table structure for venue_user
-- ----------------------------
DROP TABLE IF EXISTS `venue_user`;
CREATE TABLE `venue_user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账号',
  `nickname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '昵称',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `user_sex` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '男' COMMENT '性别',
  `user_img` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg' COMMENT '头像',
  `user_email` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邮箱',
  `status` tinyint NULL DEFAULT 0 COMMENT '状态',
  `role_id` int NOT NULL DEFAULT 3 COMMENT '角色id: 1-管理员，2-教师，3-学生',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除: 0-未删除，1-已删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_name`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of venue_user
-- ----------------------------
INSERT INTO `venue_user` VALUES (1, 'admin', '张三', 'e10adc3949ba59abbe56e057f20f883e', '未知', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'zhangsan@qq.com', 0, 1, '路漫漫其修远兮，吾将上下而求索', '张三', '2024-04-01 19:53:52', '张三', '2026-01-18 22:50:40', 0);
INSERT INTO `venue_user` VALUES (3, 'shihao', '石昊', 'e10adc3949ba59abbe56e057f20f883e', '男', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'shihao@qq.com', 0, 3, '若无超脱之法，我便踏出一条来', '张三', '2024-04-01 21:59:47', '张三', '2026-01-25 19:43:12', 0);
INSERT INTO `venue_user` VALUES (5, 'xiaoyan', '萧炎', 'e10adc3949ba59abbe56e057f20f883e', '男', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'xiaoyan@qq.com', 0, 3, '三十年河东三十年河西', '张三', '2024-04-21 12:46:22', '张三', '2025-11-03 01:05:03', 0);
INSERT INTO `venue_user` VALUES (6, 'wanglin', '王林', 'e10adc3949ba59abbe56e057f20f883e', '男', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'wanglin@qq.com', 0, 3, '666', '张三', '2024-04-21 14:18:52', '张三', '2026-01-25 19:26:06', 0);
INSERT INTO `venue_user` VALUES (10, 'maxiu', '马修', 'e10adc3949ba59abbe56e057f20f883e', '女', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'maxiu@qq.com', 0, 2, '教育不只是传授知识，更是唤醒灵魂', '张三', '2025-01-14 08:45:45', '张三', '2026-01-18 16:53:07', 0);
INSERT INTO `venue_user` VALUES (16, 'wangwu', '王五', 'e10adc3949ba59abbe56e057f20f883e', '男', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'wangwu@qq.com', 0, 2, '教育不是灌满一桶水，而是点燃一把火', '张三', '2025-03-08 20:22:36', '张三', '2026-01-18 16:53:07', 0);
INSERT INTO `venue_user` VALUES (17, 'testt', '测试', 'e10adc3949ba59abbe56e057f20f883e', '未知', 'https://q6.itc.cn/q_70/images03/20250306/355fba6a5cb049f5b98c2ed9f03cc5e1.jpeg', 'test@qq.com', 0, 3, '', '张三', '2026-01-25 19:26:44', '张三', '2026-01-25 19:26:44', 0);

SET FOREIGN_KEY_CHECKS = 1;

/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 80037
Source Host           : localhost:3306
Source Database       : tdrback

Target Server Type    : MYSQL
Target Server Version : 80037
File Encoding         : 65001

Date: 2025-09-26 11:17:00
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `account`
-- ----------------------------
DROP TABLE IF EXISTS `account`;
CREATE TABLE `account` (
  `ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '账号',
  `PWD` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '密码',
  `USER_TYPE` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '用户类型',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='账户';

-- ----------------------------
-- Records of account
-- ----------------------------
INSERT INTO `account` VALUES ('admin', 'admin', '1');
INSERT INTO `account` VALUES ('S001', 'S001', '3');
INSERT INTO `account` VALUES ('S002', 'S002', '3');
INSERT INTO `account` VALUES ('S003', 'S003', '3');
INSERT INTO `account` VALUES ('S004', 'S004', '3');
INSERT INTO `account` VALUES ('S005', 'S005', '3');
INSERT INTO `account` VALUES ('S006', 'S006', '3');
INSERT INTO `account` VALUES ('T002', 'T002', '2');
INSERT INTO `account` VALUES ('T003', 'T003', '2');
INSERT INTO `account` VALUES ('teacher', 'teacher', '2');
INSERT INTO `account` VALUES ('XUESHENG', 'XUESHENG', '3');

-- ----------------------------
-- Table structure for `comment`
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `COMMENT_ID` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '评论编号',
  `CONTENT` varchar(900) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '评论内容',
  `ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '账号',
  `CREATED_TIME` datetime DEFAULT NULL COMMENT '发表时间',
  `COURSE_ID` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程编号',
  `PARENT_ID` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`COMMENT_ID`) USING BTREE,
  KEY `parent_id` (`PARENT_ID`) USING BTREE,
  KEY `id` (`ID`) USING BTREE,
  CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `id` FOREIGN KEY (`ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `parent_id` FOREIGN KEY (`PARENT_ID`) REFERENCES `comment` (`COMMENT_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='评论';

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES ('1cf1cc90cf91473f8d8194d071229af3', '有哪些事情马克思主义现代化的真实实践', 'S002', '2025-09-22 08:51:13', 'bc8a33379e7e496fa116c321149ca69e', null);
INSERT INTO `comment` VALUES ('d445c42f13f9469a911acb2c0eab7531', '同学们发表讨论吧', 'teacher', '2022-08-28 17:42:01', 'b42b70150b9742eeb192524571d88681', null);

-- ----------------------------
-- Table structure for `course`
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course` (
  `COURSE_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '课程编号',
  `NAME` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程名称',
  `TEACHER_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '教师账号',
  `CREATED_TIME` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`COURSE_ID`) USING BTREE,
  KEY `teacher_id` (`TEACHER_ID`) USING BTREE,
  CONSTRAINT `course_ibfk_1` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `teacher_id` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='课程';

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES ('0bf0f95c73c34288b6610376f9b4ec10', '数据结构', 'teacher', '2022-08-27 21:23:58');
INSERT INTO `course` VALUES ('1', '课程1', 'teacher', '2021-09-04 14:55:35');
INSERT INTO `course` VALUES ('b42b70150b9742eeb192524571d88681', '数据结构与算法', 'teacher', '2022-08-28 17:40:42');
INSERT INTO `course` VALUES ('bc8a33379e7e496fa116c321149ca69e', '马克思主义基本原理', 'S002', '2025-09-22 08:50:13');

-- ----------------------------
-- Table structure for `course_material`
-- ----------------------------
DROP TABLE IF EXISTS `course_material`;
CREATE TABLE `course_material` (
  `NAME` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `MATERIAL_ID` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '资料编号',
  `COURSE_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程编号',
  `MATERIAL_PATH` varchar(10000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '资料路径',
  `TEACHER_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '教师编号',
  `CREATED_TIME` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`MATERIAL_ID`) USING BTREE,
  KEY `teacher_id_del` (`TEACHER_ID`) USING BTREE,
  KEY `course_id_del` (`COURSE_ID`) USING BTREE,
  CONSTRAINT `course_id_del` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `course_material_ibfk_1` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `course_material_ibfk_2` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `teacher_id_del` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='课程资料';

-- ----------------------------
-- Records of course_material
-- ----------------------------
INSERT INTO `course_material` VALUES ('2.jpg', 'b42b70150b9742eeb192524571d886812.jpg', 'b42b70150b9742eeb192524571d88681', 'D:\\workspace\\2022\\online-study-platform\\online-study-platform-springboot/files/b42b70150b9742eeb192524571d886812.jpg', 'teacher', '2022-08-28 17:47:48');
INSERT INTO `course_material` VALUES ('操作系统期末试卷9套合集-有答案.pdf', 'b42b70150b9742eeb192524571d88681操作系统期末试卷9套合集-有答案.pdf', 'b42b70150b9742eeb192524571d88681', 'D:\\workspace\\2022\\online-study-platform\\online-study-platform-springboot/files/b42b70150b9742eeb192524571d88681操作系统期末试卷9套合集-有答案.pdf', 'teacher', '2022-08-28 23:29:38');

-- ----------------------------
-- Table structure for `docourse`
-- ----------------------------
DROP TABLE IF EXISTS `docourse`;
CREATE TABLE `docourse` (
  `COURSE_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程编号',
  `STUDENT_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '学生编号',
  KEY `do_course_id` (`COURSE_ID`) USING BTREE,
  KEY `do_student_id` (`STUDENT_ID`) USING BTREE,
  CONSTRAINT `do_course_id` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `do_student_id` FOREIGN KEY (`STUDENT_ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `docourse_ibfk_1` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `docourse_ibfk_2` FOREIGN KEY (`STUDENT_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='上课';

-- ----------------------------
-- Records of docourse
-- ----------------------------
INSERT INTO `docourse` VALUES ('b42b70150b9742eeb192524571d88681', 'teacher');
INSERT INTO `docourse` VALUES ('b42b70150b9742eeb192524571d88681', 'S001');
INSERT INTO `docourse` VALUES ('bc8a33379e7e496fa116c321149ca69e', 'S002');

-- ----------------------------
-- Table structure for `doexam`
-- ----------------------------
DROP TABLE IF EXISTS `doexam`;
CREATE TABLE `doexam` (
  `EXAM_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '考试编号',
  `ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '账号',
  `SCORE` decimal(24,2) DEFAULT NULL COMMENT '得分',
  KEY `ID` (`ID`) USING BTREE,
  CONSTRAINT `doexam_ibfk_1` FOREIGN KEY (`ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='进行考试';

-- ----------------------------
-- Records of doexam
-- ----------------------------
INSERT INTO `doexam` VALUES ('f03ec6be96284411aff08788b9e747cf', 'XUESHENG', '100.00');
INSERT INTO `doexam` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', 'S001', '75.00');
INSERT INTO `doexam` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', 'S002', '80.00');
INSERT INTO `doexam` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', 'S003', '85.00');

-- ----------------------------
-- Table structure for `dohomework`
-- ----------------------------
DROP TABLE IF EXISTS `dohomework`;
CREATE TABLE `dohomework` (
  `HOMEWORK_ID` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '作业编号',
  `ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '账号',
  `PATH` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '作业路径',
  `SCORE` decimal(24,6) DEFAULT NULL COMMENT '得分',
  KEY `do_homework_studentid` (`ID`) USING BTREE,
  KEY `do_homework_id` (`HOMEWORK_ID`) USING BTREE,
  CONSTRAINT `do_homework_id` FOREIGN KEY (`HOMEWORK_ID`) REFERENCES `homework` (`HOMEWORK_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `do_homework_studentid` FOREIGN KEY (`ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `dohomework_ibfk_1` FOREIGN KEY (`ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='完成作业';

-- ----------------------------
-- Records of dohomework
-- ----------------------------
INSERT INTO `dohomework` VALUES ('7569a39051be4206b5589d21f1be3d7a', 'S001', 'b6a1b2a60a064904a5c7d70d52370ea52.jpg', '5.000000');

-- ----------------------------
-- Table structure for `exam`
-- ----------------------------
DROP TABLE IF EXISTS `exam`;
CREATE TABLE `exam` (
  `EXAM_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '考试编号',
  `NAME` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '考试名称',
  `COURSE_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程编号',
  `CREATED_TIME` datetime DEFAULT NULL COMMENT '创建时间',
  `TEACHER_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '教师账号',
  `BEGINTIME` datetime DEFAULT NULL COMMENT '开始时间',
  `LASTTIME` double DEFAULT NULL COMMENT '考试时长',
  PRIMARY KEY (`EXAM_ID`) USING BTREE,
  KEY `exam_course_id` (`COURSE_ID`) USING BTREE,
  KEY `exam_teacher_id` (`TEACHER_ID`) USING BTREE,
  CONSTRAINT `exam_course_id` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `exam_ibfk_1` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `exam_ibfk_2` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `exam_teacher_id` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='考试';

-- ----------------------------
-- Records of exam
-- ----------------------------
INSERT INTO `exam` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', '第一次', 'b42b70150b9742eeb192524571d88681', '2022-08-28 22:41:41', 'teacher', '2022-08-28 22:50:33', '1');

-- ----------------------------
-- Table structure for `homework`
-- ----------------------------
DROP TABLE IF EXISTS `homework`;
CREATE TABLE `homework` (
  `HOMEWORK_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '作业编号',
  `NAME` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '作业名称',
  `TEACHER_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '教师编号',
  `CREATED_TIME` datetime DEFAULT NULL COMMENT '创建时间',
  `DEADLINE` datetime DEFAULT NULL COMMENT '结束时间',
  `CONTENT` varchar(900) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '作业内容',
  `COURSE_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '课程编号',
  PRIMARY KEY (`HOMEWORK_ID`) USING BTREE,
  KEY `course_id` (`COURSE_ID`) USING BTREE,
  KEY `homework_teacherid` (`TEACHER_ID`) USING BTREE,
  CONSTRAINT `course_id` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `homework_ibfk_1` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `homework_ibfk_2` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `homework_teacherid` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='作业';

-- ----------------------------
-- Records of homework
-- ----------------------------
INSERT INTO `homework` VALUES ('7569a39051be4206b5589d21f1be3d7a', '第一次课后作业', 'teacher', '2022-08-28 08:00:00', '2022-08-30 08:00:00', '<p>解一下三行四列的行列式</p>', 'b42b70150b9742eeb192524571d88681');

-- ----------------------------
-- Table structure for `paper`
-- ----------------------------
DROP TABLE IF EXISTS `paper`;
CREATE TABLE `paper` (
  `EXAM_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '考试编号',
  `PROBLEM_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '题目编号',
  KEY `PROBLEM_ID` (`PROBLEM_ID`) USING BTREE,
  KEY `exam_id` (`EXAM_ID`) USING BTREE,
  CONSTRAINT `exam_id` FOREIGN KEY (`EXAM_ID`) REFERENCES `exam` (`EXAM_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `paper_ibfk_1` FOREIGN KEY (`EXAM_ID`) REFERENCES `exam` (`EXAM_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `paper_ibfk_2` FOREIGN KEY (`PROBLEM_ID`) REFERENCES `problem` (`PROBLEM_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='试卷';

-- ----------------------------
-- Records of paper
-- ----------------------------
INSERT INTO `paper` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', '3e3b58d740124000ba01b31e700c4d07');
INSERT INTO `paper` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', '46e17df1e85e4aaa8354ae2290d7951d');
INSERT INTO `paper` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', '74d3cbf505cf4a4cadfafa0dd7f90c98');
INSERT INTO `paper` VALUES ('54dfe7565d79404ebbfcdc05a5b03ea5', 'f8b98b277312485fb9837cdcf5a37570');

-- ----------------------------
-- Table structure for `problem`
-- ----------------------------
DROP TABLE IF EXISTS `problem`;
CREATE TABLE `problem` (
  `PROBLEM_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '题目编号',
  `DESCRIBES` varchar(300) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '题目描述',
  `TEACHER_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '教师账号',
  `CREATED_DATE` datetime DEFAULT NULL COMMENT '创建时间',
  `OPTION_A` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '选项A',
  `OPTION_B` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '选项B',
  `OPTION_C` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '选项C',
  `OPTION_D` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '选项D',
  `ANSWER` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '答案',
  `PARSE` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '解析',
  PRIMARY KEY (`PROBLEM_ID`) USING BTREE,
  KEY `TEACHER_ID` (`TEACHER_ID`) USING BTREE,
  CONSTRAINT `problem_ibfk_1` FOREIGN KEY (`TEACHER_ID`) REFERENCES `account` (`ID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='题目';

-- ----------------------------
-- Records of problem
-- ----------------------------
INSERT INTO `problem` VALUES ('3e3b58d740124000ba01b31e700c4d07', '协议三要素不包括哪项', 'teacher', '2021-09-29 21:53:06', '语法', '语义', '定时', '制定人', 'D', '协议三要素：语法、语义、定时');
INSERT INTO `problem` VALUES ('46e17df1e85e4aaa8354ae2290d7951d', '3从用户的观点看，操作系统是', 'teacher', '2022-08-28 22:35:59', '用户与计算机硬件之间的接口', '控制和管理计算机资源的软件', '合理组织计算机工作流程的软件', '计算机资源的的管理者', 'A', 'A');
INSERT INTO `problem` VALUES ('5690c7e8f58a4a56b5979d616fb336e4', 'TCP协议具有哪些特点：', 'teacher', '2021-09-29 21:53:06', '面向连接', '流量控制', '拥塞控制', '以上都有', 'D', 'TCP：可靠传输、流量控制、拥塞控制、面向连接');
INSERT INTO `problem` VALUES ('74d3cbf505cf4a4cadfafa0dd7f90c98', '5从用户的观点看，操作系统是', 'teacher', '2022-08-28 22:35:59', '用户与计算机硬件之间的接口', '控制和管理计算机资源的软件', '合理组织计算机工作流程的软件', '计算机资源的的管理者', 'A', 'A');
INSERT INTO `problem` VALUES ('7ab64b0fa6404cf48cc57e65ba5d521e', '因特网协议栈有几层', 'teacher', '2021-09-29 21:53:06', '3', '4', '5', '7', 'C', '因特网协议栈是一个五层模型');
INSERT INTO `problem` VALUES ('8af60a46d2ea4eacb95c2c131cad9192', '6当 CPU 处于管态时，它可以执行的指令是', 'teacher', '2022-08-28 22:35:59', '计算机系统中的全部指令', '仅限于非特权指令', '仅限于访管指令', '仅限于特权指令', 'A', 'A');
INSERT INTO `problem` VALUES ('9c52769c22b14570a846e6373a4b1d19', 'TCP/IP模型几层', 'teacher', '2021-09-29 21:53:06', '3', '4', '6', '7', 'B', 'TCP/IP模型是一个四层模型');
INSERT INTO `problem` VALUES ('d25d0a8a22834dc2b9393d36fc60d898', '4当 CPU 处于管态时，它可以执行的指令是', 'teacher', '2022-08-28 22:35:59', '计算机系统中的全部指令', '仅限于非特权指令', '仅限于访管指令', '仅限于特权指令', 'A', 'A');
INSERT INTO `problem` VALUES ('d334389b0d8046f1bceed005810e1bf0', '2当 CPU 处于管态时，它可以执行的指令是', 'teacher', '2022-08-28 22:35:59', '计算机系统中的全部指令', '仅限于非特权指令', '仅限于访管指令', '仅限于特权指令', 'A', 'A');
INSERT INTO `problem` VALUES ('de993286748c4dc688428b998d924f6f', '1从用户的观点看，操作系统是', 'teacher', '2022-08-28 22:35:59', '用户与计算机硬件之间的接口', '控制和管理计算机资源的软件', '合理组织计算机工作流程的软件', '计算机资源的的管理者', 'A', 'A');
INSERT INTO `problem` VALUES ('e7f1f789efc94c4fad2513d1ceab3062', 'IPv4地址的长度是', 'teacher', '2021-09-29 21:53:06', '2字节', '4字节', '8字节', '16字节', 'B', 'IPv4地址的长度是4字节32比特');
INSERT INTO `problem` VALUES ('f5a8617125f3477c964cc10f7236d6f9', '网络按拓扑结构划分包括：', 'teacher', '2021-09-29 21:53:06', '总线型', '星型', '环形', '以上都是', 'D', '按拓扑结构：总线型、星型、环形、树形、网状网');
INSERT INTO `problem` VALUES ('f8b98b277312485fb9837cdcf5a37570', '6从用户的观点看，操作系统是', 'teacher', '2022-08-28 22:45:22', '用户与计算机硬件之间的接口', '控制和管理计算机资源的软件', '合理组织计算机工作流程的软件', '计算机资源的的管理者', 'A', '操作系统是用户与计算机硬件之间的接口');

-- ----------------------------
-- Table structure for `school`
-- ----------------------------
DROP TABLE IF EXISTS `school`;
CREATE TABLE `school` (
  `SCHOOL_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '学院编号',
  `NAME` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '学院名称',
  PRIMARY KEY (`SCHOOL_ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='学院';

-- ----------------------------
-- Records of school
-- ----------------------------
INSERT INTO `school` VALUES ('1', '人工智能与大数据学院');
INSERT INTO `school` VALUES ('2', '先进制造工程学院');
INSERT INTO `school` VALUES ('3', '外国语学院');

-- ----------------------------
-- Table structure for `td_menu`
-- ----------------------------
DROP TABLE IF EXISTS `td_menu`;
CREATE TABLE `td_menu` (
  `id` int NOT NULL,
  `parent_id` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `layout` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `menu_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `order_num` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of td_menu
-- ----------------------------
INSERT INTO `td_menu` VALUES ('1', '0', '课程管理', '/courseManage', 'el-icon-message', 'RouteView', 'BasicLayout', 'CourseManage', null, null);
INSERT INTO `td_menu` VALUES ('2', '1', '课程', '/course', 'el-icon-info', 'Course', 'BasicLayout', 'Course', null, null);
INSERT INTO `td_menu` VALUES ('3', '0', '考试管理', '/examManage', 'el-icon-menu', 'RouteView', 'BasicLayout', 'ExamManage', null, null);
INSERT INTO `td_menu` VALUES ('4', '3', '所有考试', '/exam', 'el-icon-info', 'Exam', 'BasicLayout', 'Exam', null, null);
INSERT INTO `td_menu` VALUES ('5', '0', '学习情况', '/studyCondition', 'el-icon-setting', 'RouteView', 'BasicLayout', 'StudyCondition', null, null);
INSERT INTO `td_menu` VALUES ('6', '5', '查看统计', '/statistics', 'el-icon-info', 'Statistics', 'BasicLayout', 'Statistics', null, null);
INSERT INTO `td_menu` VALUES ('7', '0', '系统管理', '/systemSetting', 'el-icon-setting', 'RouteView', 'BasicLayout', 'SystemSetting', null, null);
INSERT INTO `td_menu` VALUES ('8', '7', '人员管理', '/manage', 'el-icon-info', 'Manage', 'BasicLayout', 'Manage', null, null);
INSERT INTO `td_menu` VALUES ('9', '7', '学院管理', '/school', 'el-icon-info', 'School', 'BasicLayout', 'School', null, null);
INSERT INTO `td_menu` VALUES ('10', '7', '角色分配', '/roleInfo', 'el-icon-info', 'RoleInfo', 'BasicLayout', 'RoleInfo', null, null);

-- ----------------------------
-- Table structure for `td_role`
-- ----------------------------
DROP TABLE IF EXISTS `td_role`;
CREATE TABLE `td_role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role_level` int DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of td_role
-- ----------------------------
INSERT INTO `td_role` VALUES ('1', 'admin', '1', '管理员');
INSERT INTO `td_role` VALUES ('2', 'teacher', '2', '教师');
INSERT INTO `td_role` VALUES ('3', 'student', '3', '学生');

-- ----------------------------
-- Table structure for `td_role_menu`
-- ----------------------------
DROP TABLE IF EXISTS `td_role_menu`;
CREATE TABLE `td_role_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int DEFAULT NULL,
  `menu_id` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of td_role_menu
-- ----------------------------
INSERT INTO `td_role_menu` VALUES ('56', '3', '1');
INSERT INTO `td_role_menu` VALUES ('57', '3', '2');
INSERT INTO `td_role_menu` VALUES ('58', '3', '3');
INSERT INTO `td_role_menu` VALUES ('59', '3', '4');
INSERT INTO `td_role_menu` VALUES ('60', '3', '5');
INSERT INTO `td_role_menu` VALUES ('61', '3', '6');
INSERT INTO `td_role_menu` VALUES ('82', '1', '7');
INSERT INTO `td_role_menu` VALUES ('83', '1', '8');
INSERT INTO `td_role_menu` VALUES ('84', '1', '9');
INSERT INTO `td_role_menu` VALUES ('85', '1', '10');
INSERT INTO `td_role_menu` VALUES ('86', '2', '1');
INSERT INTO `td_role_menu` VALUES ('87', '2', '2');
INSERT INTO `td_role_menu` VALUES ('88', '2', '3');
INSERT INTO `td_role_menu` VALUES ('89', '2', '4');

-- ----------------------------
-- Table structure for `td_role_user`
-- ----------------------------
DROP TABLE IF EXISTS `td_role_user`;
CREATE TABLE `td_role_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stu_id` int DEFAULT NULL,
  `tea_id` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of td_role_user
-- ----------------------------

-- ----------------------------
-- Table structure for `user`
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `ID` varchar(21) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '账号',
  `WORK_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '学工号',
  `NAME` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '姓名',
  `SCHOOL_ID` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '学院编号',
  `AVATAR` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`WORK_ID`) USING BTREE,
  KEY `school_id` (`SCHOOL_ID`) USING BTREE,
  CONSTRAINT `school_id` FOREIGN KEY (`SCHOOL_ID`) REFERENCES `school` (`SCHOOL_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='用户';

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('admin', 'admin', 'admin', '1', 'http://localhost:9090/files/avatar/a7f6f8e5fd5b4dbbb862f0e9bcd71316adminAvatar.jpg');
INSERT INTO `user` VALUES ('S001', 'S001', 'S001', '1', 'http://localhost:9090/files/avatar/27463a4313814e249d27ad4b00ea20b7hhh.jpg');
INSERT INTO `user` VALUES ('S002', 'S002', 'S002', '1', 'http://localhost:9090/files/avatar/8fa1e41d43984b9d804f411533fad48dc2d224307178ef1e5b445768cab49ff9.jpg');
INSERT INTO `user` VALUES ('S003', 'S003', 'S003', '1', '');
INSERT INTO `user` VALUES ('S004', 'S004', 'S004', '1', '');
INSERT INTO `user` VALUES ('S005', 'S005', 'S005', '1', '');
INSERT INTO `user` VALUES ('S006', 'S006', 'S006', '1', '');
INSERT INTO `user` VALUES ('T002', 'T002', 'T002', '1', null);
INSERT INTO `user` VALUES ('T003', 'T003', 'T003', '1', '');
INSERT INTO `user` VALUES ('teacher', 'teacher', '教师1', '1', 'http://localhost:9090/files/avatar/a7f6f8e5fd5b4dbbb862f0e9bcd71316adminAvatar.jpg');
INSERT INTO `user` VALUES ('XUESHENG', 'XUESHENG', '胡厚虎', '1', 'http://localhost:9090/files/avatar/ece5c32c0483418eb70445e136b17d74studentAvatar.jpg');

-- ----------------------------
-- Table structure for `video`
-- ----------------------------
DROP TABLE IF EXISTS `video`;
CREATE TABLE `video` (
  `VIDEO_ID` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `COURSE_ID` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `PATH` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `CREATED_TIME` date DEFAULT NULL,
  `NAME` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SEQ` int DEFAULT NULL,
  PRIMARY KEY (`VIDEO_ID`) USING BTREE,
  KEY `video_course_id` (`COURSE_ID`) USING BTREE,
  CONSTRAINT `video_course_id` FOREIGN KEY (`COURSE_ID`) REFERENCES `course` (`COURSE_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of video
-- ----------------------------
INSERT INTO `video` VALUES ('54119c1f66e144138a0a5252aeff77c82-1双链表.mp4', 'b42b70150b9742eeb192524571d88681', 'http://localhost:9090/files/video/54119c1f66e144138a0a5252aeff77c82-1双链表.mp4', '2022-08-28', '2-1', '2');
INSERT INTO `video` VALUES ('5d3a3eacd32a4d80ad544c3e930330f51-1算法的基本概念.mp4', 'b42b70150b9742eeb192524571d88681', 'http://localhost:9090/files/video/5d3a3eacd32a4d80ad544c3e930330f51-1算法的基本概念.mp4', '2022-08-28', '1-1', '1');
INSERT INTO `video` VALUES ('6b67fd4262cf45bc9bd41cabc4b6a11dMakesiLife.mp4', 'bc8a33379e7e496fa116c321149ca69e', 'http://localhost:9090/files/video/6b67fd4262cf45bc9bd41cabc4b6a11dMakesiLife.mp4', '2025-09-22', '马克思的一生简介', '1');
INSERT INTO `video` VALUES ('a80222ea59734af3bbe9286269bbb7952-2循环链表.mp4', '0bf0f95c73c34288b6610376f9b4ec10', 'http://localhost:9090/files/video/a80222ea59734af3bbe9286269bbb7952-2循环链表.mp4', '2022-08-28', '2-2循环链表', '3');
INSERT INTO `video` VALUES ('b354891a78534ea29a0943d9c85a3a1f2-2循环链表.mp4', 'b42b70150b9742eeb192524571d88681', 'http://localhost:9090/files/video/b354891a78534ea29a0943d9c85a3a1f2-2循环链表.mp4', '2022-08-28', '2-2', '3');
INSERT INTO `video` VALUES ('d5d2569c46f74ac19d44a87f0c7f8d4c2-1双链表.mp4', '0bf0f95c73c34288b6610376f9b4ec10', 'http://localhost:9090/files/video/d5d2569c46f74ac19d44a87f0c7f8d4c2-1双链表.mp4', '2022-08-28', '2-1双链表', '2');
INSERT INTO `video` VALUES ('edafee03f548417aa92afd2a510382381-1算法的基本概念.mp4', '0bf0f95c73c34288b6610376f9b4ec10', 'http://localhost:9090/files/video/edafee03f548417aa92afd2a510382381-1算法的基本概念.mp4', '2022-08-28', '1-1算法的基本概念', '1');

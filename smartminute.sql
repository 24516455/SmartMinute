/*
 Navicat Premium Data Transfer

 Source Server         : mysql-local
 Source Server Type    : MySQL
 Source Server Version : 80029
 Source Host           : localhost:3306
 Source Schema         : smartminute

 Target Server Type    : MySQL
 Target Server Version : 80029
 File Encoding         : 65001

 Date: 16/05/2026 21:00:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for audio_files
-- ----------------------------
DROP TABLE IF EXISTS `audio_files`;
CREATE TABLE `audio_files`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint NOT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `file_size` bigint NOT NULL,
  `duration_seconds` int NULL DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'uploaded',
  `transcript_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_audio_files_meeting`(`meeting_id` ASC) USING BTREE,
  CONSTRAINT `fk_audio_files_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of audio_files
-- ----------------------------
INSERT INTO `audio_files` VALUES (1, 1, 'b0915d4c2ebd4b549e65d7a0985308fd.mp3', 'output.mp3', 'uploads\\b0915d4c2ebd4b549e65d7a0985308fd.mp3', 1636180, 102, 'transcribed', '大家早上好,我们今天开会的主要目的\n是确认下周会议的各项准备工作。\n时间紧迫,所以我希望大家明确认五分工。\n好的,比经理,我已经把上次的会议纪录整理好了,\n并列出了主要需要准备的文案和资料清单。\n我这边也整理了物资清单,\n包括签到用品投影设备和查诈安排。\n很好,\n王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。\n明白,我会在两天内完成分发和确认,并更新到共享文件家。\n张主管,你负责现场不知和技术支持。\n包括会场不知投影一条式以及查协准备。\n没问题,我会安排团对提前一天不知会场,并去认识被运行正常。\n另外,会议期间我们可能会有嘉宾临时需求\n张主管,您那边能及时详应吗?\n可以,我会安排两名同事作为现场协调员,处理临时需求\n王柱理,你负责收集会议反馈和签到数据,会议及数后行程仅要报告\n收到,我会做好记录,保证报告可以在当天提交\n很好,任务都明确了\n大家有问题吗?\n正是没有,我这边一切按计划之行。\n我也没有问题,按这个分工执行就行。\n那就这样,大家回去各自推进,有任何问题随时沟通。\n会议结束。', NULL, NULL);
INSERT INTO `audio_files` VALUES (2, 1, 'f840fd1451cd46018c49489fffae7d33.mp3', '会议音频.mp3', 'uploads\\f840fd1451cd46018c49489fffae7d33.mp3', 1636180, 102, 'transcribed', '大家早上好,我们今天开会的主要目的\n是确认下周会议的各项准备工作。\n时间紧迫,所以我希望大家明确认五分工。\n好的,比经理,我已经把上次的会议纪录整理好了,\n并列出了主要需要准备的文案和资料清单。\n我这边也整理了物资清单,\n包括签到用品投影设备和查诈安排。\n很好,\n王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。\n明白,我会在两天内完成分发和确认,并更新到共享文件家。\n张主管,你负责现场不知和技术支持。\n包括会场不知投影一条式以及查协准备。\n没问题,我会安排团对提前一天不知会场,并去认识被运行正常。\n另外,会议期间我们可能会有嘉宾临时需求\n张主管,您那边能及时详应吗?\n可以,我会安排两名同事作为现场协调员,处理临时需求\n王柱理,你负责收集会议反馈和签到数据,会议及数后行程仅要报告\n收到,我会做好记录,保证报告可以在当天提交\n很好,任务都明确了\n大家有问题吗?\n正是没有,我这边一切按计划之行。\n我也没有问题,按这个分工执行就行。\n那就这样,大家回去各自推进,有任何问题随时沟通。\n会议结束。', NULL, NULL);
INSERT INTO `audio_files` VALUES (3, 4, '3d6669c09f6b4a3d907bf09fd18e29f7.mp3', '晨会.mp3', 'uploads\\3d6669c09f6b4a3d907bf09fd18e29f7.mp3', 2723284, 170, 'transcribed', '大家早上好 现在开始今天的诚会\n先简单回顾一下昨天整体运营情况\n昨天酒店入住率达到92%\n比前天提升了6个百分点 整体情况不错\n但也出现了一些需要重点关注的问题\n昨天晚上高峰时段办理入住排队时间天长\n主要是因为团队客人集中到店\n加上有两位新员工操作还不够熟练\n导致部分客人等待时间超过了十分钟\n这个问题需要尽快优化\n培训方面有没有安排\n已经安排今天下午进行一次系统操作专项培训\n同时会增加高峰使断的值班人员\n客房这边昨天总体情况稳定\n但有三间房因为空调问题被客人投诉\n其中一千两百零八房的客人情绪比较激动\n要求尽快维修\n我们昨晚已经安排维修人员检查,初步判断是空调外机老化导致致冷不稳定。\n今天上午会优先处理12808和1200医师方,另外建议下周统一排查高楼层空调设备。\n工程部这边整理一份排查计划,今天下班前发给我。\n早餐厅今天早上出现了短时间课流拥挤的问题,主要是旅行团集中下楼时间重叠。\n后面我们准备增加一个临时去参区,环节排队压力。\n可以,参影部这边今天先做临时调整,后续在评估长期优化方案。\n昨天收到一条关于服务响应速度的差评,客人反应夜间送务品等待时间较长。\n我们回访后,客人表示希望酒店加强夜班服务人员安排。\n这个问题比较重要,前厅和客房不一起看一下业班排班情况,本周内给我一个优化方案。\n好的,我们会联合整理。\n另外提醒一下,今天下午3点有消防设备例行检查,需要各部门配合。\n收到,各部门提前通知员工,不要影响客人正常入住体验。\n最后强调几点\n第一 今天重点关注高峰入住效率\n第二 工程部优先处理空调问题\n第三 各部门提高克肃响应速度\n第四 本周内完成业颁排班优化\n还有补充吗?\n没有了\n好的 那今天成会到这里 辛苦大家', NULL, NULL);

-- ----------------------------
-- Table structure for audio_segments
-- ----------------------------
DROP TABLE IF EXISTS `audio_segments`;
CREATE TABLE `audio_segments`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `audio_id` bigint NOT NULL,
  `segment_index` int NOT NULL,
  `start_seconds` double NOT NULL,
  `end_seconds` double NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `chunk_file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_audio_segments_audio`(`audio_id` ASC) USING BTREE,
  CONSTRAINT `fk_audio_segments_audio` FOREIGN KEY (`audio_id`) REFERENCES `audio_files` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 85 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of audio_segments
-- ----------------------------
INSERT INTO `audio_segments` VALUES (1, 1, 1, 3.25, 6.25, '大家早上好,我们今天开会的主要目的', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (2, 1, 2, 6.25, 8.65, '是确认下周会议的各项准备工作。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (3, 1, 3, 9.45, 13.05, '时间紧迫,所以我希望大家明确认五分工。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (4, 1, 4, 13.75, 17.85, '好的,比经理,我已经把上次的会议纪录整理好了,', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (5, 1, 5, 17.85, 20.75, '并列出了主要需要准备的文案和资料清单。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (6, 1, 6, 21.55, 23.55, '我这边也整理了物资清单,', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (7, 1, 7, 23.55, 26.35, '包括签到用品投影设备和查诈安排。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (8, 1, 8, 27.35, 28.35, '很好,', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (9, 1, 9, 28.35, 35.35, '王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (10, 1, 10, 35.35, 41.35, '明白,我会在两天内完成分发和确认,并更新到共享文件家。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (11, 1, 11, 41.35, 45.35, '张主管,你负责现场不知和技术支持。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (12, 1, 12, 45.35, 49.35, '包括会场不知投影一条式以及查协准备。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (13, 1, 13, 49.35, 55.35, '没问题,我会安排团对提前一天不知会场,并去认识被运行正常。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (14, 1, 14, 55.35, 59.95, '另外,会议期间我们可能会有嘉宾临时需求', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (15, 1, 15, 59.95, 63.63, '张主管,您那边能及时详应吗?', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (16, 1, 16, 63.63, 69.63, '可以,我会安排两名同事作为现场协调员,处理临时需求', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (17, 1, 17, 69.63, 76.55, '王柱理,你负责收集会议反馈和签到数据,会议及数后行程仅要报告', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (18, 1, 18, 76.55, 81.43, '收到,我会做好记录,保证报告可以在当天提交', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (19, 1, 19, 81.43, 84.47, '很好,任务都明确了', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (20, 1, 20, 84.47, 86.47, '大家有问题吗?', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (21, 1, 21, 86.47, 90.47, '正是没有,我这边一切按计划之行。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (22, 1, 22, 90.47, 94.47, '我也没有问题,按这个分工执行就行。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (23, 1, 23, 94.47, 99.47, '那就这样,大家回去各自推进,有任何问题随时沟通。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (24, 1, 24, 99.47, 101.47, '会议结束。', 'uploads\\processed\\1\\b0915d4c2ebd4b549e65d7a0985308fd_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (25, 2, 1, 3.25, 6.25, '大家早上好,我们今天开会的主要目的', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (26, 2, 2, 6.25, 8.65, '是确认下周会议的各项准备工作。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (27, 2, 3, 9.45, 13.05, '时间紧迫,所以我希望大家明确认五分工。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (28, 2, 4, 13.75, 17.85, '好的,比经理,我已经把上次的会议纪录整理好了,', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (29, 2, 5, 17.85, 20.75, '并列出了主要需要准备的文案和资料清单。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (30, 2, 6, 21.55, 23.55, '我这边也整理了物资清单,', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (31, 2, 7, 23.55, 26.35, '包括签到用品投影设备和查诈安排。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (32, 2, 8, 27.35, 28.35, '很好,', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (33, 2, 9, 28.35, 35.35, '王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (34, 2, 10, 35.35, 41.35, '明白,我会在两天内完成分发和确认,并更新到共享文件家。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (35, 2, 11, 41.35, 45.35, '张主管,你负责现场不知和技术支持。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (36, 2, 12, 45.35, 49.35, '包括会场不知投影一条式以及查协准备。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (37, 2, 13, 49.35, 55.35, '没问题,我会安排团对提前一天不知会场,并去认识被运行正常。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (38, 2, 14, 55.35, 59.95, '另外,会议期间我们可能会有嘉宾临时需求', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (39, 2, 15, 59.95, 63.63, '张主管,您那边能及时详应吗?', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (40, 2, 16, 63.63, 69.63, '可以,我会安排两名同事作为现场协调员,处理临时需求', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (41, 2, 17, 69.63, 76.55, '王柱理,你负责收集会议反馈和签到数据,会议及数后行程仅要报告', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (42, 2, 18, 76.55, 81.43, '收到,我会做好记录,保证报告可以在当天提交', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (43, 2, 19, 81.43, 84.47, '很好,任务都明确了', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (44, 2, 20, 84.47, 86.47, '大家有问题吗?', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (45, 2, 21, 86.47, 90.47, '正是没有,我这边一切按计划之行。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (46, 2, 22, 90.47, 94.47, '我也没有问题,按这个分工执行就行。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (47, 2, 23, 94.47, 99.47, '那就这样,大家回去各自推进,有任何问题随时沟通。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (48, 2, 24, 99.47, 101.47, '会议结束。', 'uploads\\processed\\2\\f840fd1451cd46018c49489fffae7d33_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (49, 3, 1, 1.62, 5.42, '大家早上好 现在开始今天的诚会', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (50, 3, 2, 5.42, 9.68, '先简单回顾一下昨天整体运营情况', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (51, 3, 3, 9.68, 13.16, '昨天酒店入住率达到92%', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (52, 3, 4, 13.16, 16.92, '比前天提升了6个百分点 整体情况不错', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (53, 3, 5, 16.92, 20.48, '但也出现了一些需要重点关注的问题', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (54, 3, 6, 20.48, 24.88, '昨天晚上高峰时段办理入住排队时间天长', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (55, 3, 7, 24.88, 27.66, '主要是因为团队客人集中到店', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (56, 3, 8, 27.66, 30.8, '加上有两位新员工操作还不够熟练', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (57, 3, 9, 30.8, 33.88, '导致部分客人等待时间超过了十分钟', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (58, 3, 10, 34.9, 36.94, '这个问题需要尽快优化', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (59, 3, 11, 37.72, 39.76, '培训方面有没有安排', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (60, 3, 12, 40.52, 44.62, '已经安排今天下午进行一次系统操作专项培训', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (61, 3, 13, 44.88, 47.7, '同时会增加高峰使断的值班人员', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (62, 3, 14, 48.72, 51.28, '客房这边昨天总体情况稳定', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (63, 3, 15, 51.54, 54.6, '但有三间房因为空调问题被客人投诉', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (64, 3, 16, 54.86, 58.2, '其中一千两百零八房的客人情绪比较激动', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (65, 3, 17, 58.46, 59.74, '要求尽快维修', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (66, 3, 18, 60.8, 67.4, '我们昨晚已经安排维修人员检查,初步判断是空调外机老化导致致冷不稳定。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (67, 3, 19, 68.4, 76.48, '今天上午会优先处理12808和1200医师方,另外建议下周统一排查高楼层空调设备。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (68, 3, 20, 77.44, 82, '工程部这边整理一份排查计划,今天下班前发给我。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (69, 3, 21, 82.96, 90.28, '早餐厅今天早上出现了短时间课流拥挤的问题,主要是旅行团集中下楼时间重叠。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (70, 3, 22, 90.8, 96.08, '后面我们准备增加一个临时去参区,环节排队压力。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (71, 3, 23, 96.08, 103.08, '可以,参影部这边今天先做临时调整,后续在评估长期优化方案。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (72, 3, 24, 103.08, 110.68, '昨天收到一条关于服务响应速度的差评,客人反应夜间送务品等待时间较长。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (73, 3, 25, 110.68, 116.4, '我们回访后,客人表示希望酒店加强夜班服务人员安排。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (74, 3, 26, 116.4, 125.4, '这个问题比较重要,前厅和客房不一起看一下业班排班情况,本周内给我一个优化方案。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (75, 3, 27, 125.4, 128.4, '好的,我们会联合整理。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (76, 3, 28, 128.4, 135.4, '另外提醒一下,今天下午3点有消防设备例行检查,需要各部门配合。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (77, 3, 29, 135.4, 142.4, '收到,各部门提前通知员工,不要影响客人正常入住体验。', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (78, 3, 30, 142.4, 145.08, '最后强调几点', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (79, 3, 31, 145.08, 149.2, '第一 今天重点关注高峰入住效率', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (80, 3, 32, 149.2, 153.4, '第二 工程部优先处理空调问题', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (81, 3, 33, 153.4, 157.4, '第三 各部门提高克肃响应速度', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (82, 3, 34, 157.4, 161.4, '第四 本周内完成业颁排班优化', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (83, 3, 35, 161.4, 163.4, '还有补充吗?', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (84, 3, 36, 163.4, 165.4, '没有了', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);
INSERT INTO `audio_segments` VALUES (85, 3, 37, 165.4, 169.4, '好的 那今天成会到这里 辛苦大家', 'uploads\\processed\\3\\3d6669c09f6b4a3d907bf09fd18e29f7_processed.wav', NULL);

-- ----------------------------
-- Table structure for audit_logs
-- ----------------------------
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE `audit_logs`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entity_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `entity_id` bigint NOT NULL,
  `action` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `actor_user_id` bigint NULL DEFAULT NULL,
  `department_id` bigint NULL DEFAULT NULL,
  `target_user_id` bigint NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_audit_logs_entity`(`entity_type` ASC, `entity_id` ASC) USING BTREE,
  INDEX `idx_audit_logs_action`(`action` ASC) USING BTREE,
  INDEX `idx_audit_logs_actor`(`actor_user_id` ASC) USING BTREE,
  INDEX `idx_audit_logs_department`(`department_id` ASC) USING BTREE,
  INDEX `idx_audit_logs_target_user`(`target_user_id` ASC) USING BTREE,
  INDEX `idx_audit_logs_created_at`(`created_at` ASC) USING BTREE,
  CONSTRAINT `fk_audit_logs_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_audit_logs_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_audit_logs_target_user` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of audit_logs
-- ----------------------------
INSERT INTO `audit_logs` VALUES (1, 'task', 13, 'task.status_changed', '任务状态：todo → doing', NULL, 2, NULL, NULL, '2026-05-14 05:24:10');
INSERT INTO `audit_logs` VALUES (2, 'task', 13, 'task.status_changed', '任务状态：doing → done', NULL, 3, NULL, NULL, '2026-05-14 05:29:41');
INSERT INTO `audit_logs` VALUES (3, 'meeting', 5, 'meeting.summary_generated', '生成晨会智能纪要', '生成晨会智能纪要', 33, 1, NULL, '2026-05-14 14:38:59');
INSERT INTO `audit_logs` VALUES (4, 'task', 14, 'task.assignee_changed', '指派VIP欢迎礼任务', '指派VIP欢迎礼任务', 33, 2, NULL, '2026-05-14 14:38:59');
INSERT INTO `audit_logs` VALUES (5, 'task', 17, 'task.result_submitted', '提交早餐反馈跟进结果', '提交早餐反馈跟进结果', 36, 4, NULL, '2026-05-13 14:38:59');
INSERT INTO `audit_logs` VALUES (6, 'complaint', 2, 'complaint.created', '登记前台服务客诉', '登记前台服务客诉', 34, 2, NULL, '2026-05-14 14:38:59');
INSERT INTO `audit_logs` VALUES (7, 'complaint', 5, 'complaint.closed', '关闭设施维修客诉', '关闭设施维修客诉', 37, 19, NULL, '2026-05-10 14:38:59');
INSERT INTO `audit_logs` VALUES (8, 'handover', 5, 'handover.submitted', '提交前厅交接班', '提交前厅交接班', 33, 2, NULL, '2026-05-14 14:38:59');
INSERT INTO `audit_logs` VALUES (9, 'handover', 7, 'handover.continued', '工程事项续交下一班', '工程事项续交下一班', 37, 19, NULL, '2026-05-12 14:38:59');
INSERT INTO `audit_logs` VALUES (10, 'task', 21, 'task.review_rejected', '退回夜班预案整改', '退回夜班预案整改', 33, 1, NULL, '2026-05-11 14:38:59');

-- ----------------------------
-- Table structure for complaints
-- ----------------------------
DROP TABLE IF EXISTS `complaints`;
CREATE TABLE `complaints`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `complaint_no` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `guest_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `room_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `contact_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `source_channel` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `occurred_at` datetime NULL DEFAULT NULL,
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `department_id` bigint NULL DEFAULT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `severity` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'medium',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `guest_demand` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `initial_action` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `compensation_amount` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `compensation_method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `satisfaction` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `follow_up_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_by_user_id` bigint NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `complaint_no`(`complaint_no` ASC) USING BTREE,
  INDEX `idx_complaints_status`(`status` ASC) USING BTREE,
  INDEX `idx_complaints_category`(`category` ASC) USING BTREE,
  INDEX `idx_complaints_severity`(`severity` ASC) USING BTREE,
  INDEX `idx_complaints_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_complaints_created_by`(`created_by_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_complaints_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_complaints_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of complaints
-- ----------------------------
INSERT INTO `complaints` VALUES (1, 'COMP-20260511-001', '张三', '201', '13399999999', '前台', '2026-05-11 15:04:00', '参订', 4, '餐饮', 'medium', 'pending_review', '客户反应餐厅的豆浆有点太甜了', '', '', '', '', '', '', 3, '2026-05-11 07:04:18', '2026-05-14 03:29:31');
INSERT INTO `complaints` VALUES (2, 'COMP-DASH-001', '林先生', '1206', '13899990000', '前台', '2026-05-14 14:38:59', '1206 / 前台', 2, 'service', 'high', 'pending', '希望当天给出处理结果并回访确认。', '林先生 反馈 前台 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', NULL, NULL, NULL, NULL, 34, '2026-05-14 14:38:59', '2026-05-14 18:39:52');
INSERT INTO `complaints` VALUES (3, 'COMP-DASH-002', '王女士', '0821', '13899990000', '餐厅', '2026-05-13 13:38:59', '0821 / 餐厅', 4, 'food', 'medium', 'processing', '希望当天给出处理结果并回访确认。', '王女士 反馈 餐厅 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', NULL, NULL, NULL, NULL, 34, '2026-05-13 13:38:59', '2026-05-14 18:39:52');
INSERT INTO `complaints` VALUES (4, 'COMP-DASH-003', '赵先生', '1518', '13899990000', '客房', '2026-05-12 12:38:59', '1518 / 客房', 3, 'room', 'medium', 'pending_review', '希望当天给出处理结果并回访确认。', '赵先生 反馈 客房 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', '100', '餐饮券', NULL, NULL, 34, '2026-05-12 12:38:59', '2026-05-14 18:39:52');
INSERT INTO `complaints` VALUES (5, 'COMP-DASH-004', '刘女士', '0312', '13899990000', '电话', '2026-05-10 10:38:59', '0312 / 电话', 19, 'facility', 'high', 'closed', '希望当天给出处理结果并回访确认。', '刘女士 反馈 电话 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', '100', '餐饮券', '满意', '已回访，客人接受处理方案。', 34, '2026-05-10 10:38:59', '2026-05-14 18:39:52');
INSERT INTO `complaints` VALUES (6, 'COMP-DASH-005', '陈先生', '1808', '13899990000', '前台', '2026-05-08 13:38:59', '1808 / 前台', 20, 'safety', 'low', 'processing', '希望当天给出处理结果并回访确认。', '陈先生 反馈 前台 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', NULL, NULL, NULL, NULL, 34, '2026-05-08 13:38:59', '2026-05-14 18:39:52');
INSERT INTO `complaints` VALUES (7, 'COMP-DASH-006', '黄女士', '1009', '13899990000', '餐厅', '2026-05-06 11:38:59', '1009 / 餐厅', 4, 'food', 'medium', 'closed', '希望当天给出处理结果并回访确认。', '黄女士 反馈 餐厅 体验未达预期，需要责任部门跟进。', '已安抚客人并记录诉求，安排责任部门处理。', '100', '餐饮券', '满意', '已回访，客人接受处理方案。', 34, '2026-05-06 11:38:59', '2026-05-14 18:39:52');

-- ----------------------------
-- Table structure for data_dictionaries
-- ----------------------------
DROP TABLE IF EXISTS `data_dictionaries`;
CREATE TABLE `data_dictionaries`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `label` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `value` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT 0,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_data_dictionaries_type_value`(`dict_type` ASC, `value` ASC) USING BTREE,
  INDEX `idx_data_dictionaries_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of data_dictionaries
-- ----------------------------
INSERT INTO `data_dictionaries` VALUES (1, 'meeting_type', '晨会', '晨会', 10, '每日班前运营同步', 1);
INSERT INTO `data_dictionaries` VALUES (2, 'meeting_type', '部门例会', '部门例会', 20, '部门周期管理会议', 1);
INSERT INTO `data_dictionaries` VALUES (3, 'meeting_type', '客诉复盘会', '客诉复盘会', 30, '客诉事件复盘与整改', 1);
INSERT INTO `data_dictionaries` VALUES (4, 'meeting_type', '安全培训会', '安全培训会', 40, '安全培训与演练', 1);
INSERT INTO `data_dictionaries` VALUES (5, 'meeting_type', '经营分析会', '经营分析会', 50, '经营数据复盘与行动计划', 1);
INSERT INTO `data_dictionaries` VALUES (6, 'meeting_qa_quick_question', '最近有哪些客诉相关会议？', '最近有哪些客诉相关会议？', 10, 'AI 问答助手默认快捷问题', 1);
INSERT INTO `data_dictionaries` VALUES (7, 'meeting_qa_quick_question', '消防设备检查是谁负责跟进？', '消防设备检查是谁负责跟进？', 20, 'AI 问答助手默认快捷问题', 1);
INSERT INTO `data_dictionaries` VALUES (8, 'meeting_qa_quick_question', 'VIP接待会议里有哪些待办？', 'VIP接待会议里有哪些待办？', 30, 'AI 问答助手默认快捷问题', 1);
INSERT INTO `data_dictionaries` VALUES (9, 'meeting_qa_quick_question', '早餐出品问题最后怎么处理的？', '早餐出品问题最后怎么处理的？', 40, 'AI 问答助手默认快捷问题', 1);

-- ----------------------------
-- Table structure for departments
-- ----------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of departments
-- ----------------------------
INSERT INTO `departments` VALUES (1, '总经办', '酒店经营与跨部门协同');
INSERT INTO `departments` VALUES (2, '前厅部', '前台接待、宾客关系与入住体验');
INSERT INTO `departments` VALUES (3, '客房部', '客房清洁、查房与房态维护');
INSERT INTO `departments` VALUES (4, '餐饮部', '餐厅服务、宴会与出品协调');
INSERT INTO `departments` VALUES (5, '市场销售部', '客源开发、渠道合作、会议会展销售与品牌推广');
INSERT INTO `departments` VALUES (6, '预订收益部', '客房预订、价格管理、收益分析与入住率优化');
INSERT INTO `departments` VALUES (7, '工程安保部', '设备维护、消防安全、巡检值守与突发事件处理');
INSERT INTO `departments` VALUES (8, '财务部', '收入审核、成本控制、应收应付与经营报表');
INSERT INTO `departments` VALUES (9, '人力资源部', '招聘培训、排班考勤、员工关系与绩效管理');
INSERT INTO `departments` VALUES (10, '采购仓储部', '供应商管理、物资采购、库存盘点与仓储配送');
INSERT INTO `departments` VALUES (11, '康乐水疗部', '健身房、泳池、水疗、亲子活动与康乐服务');
INSERT INTO `departments` VALUES (12, '信息技术部', '酒店系统、网络、门锁、音视频与智能设备维护');
INSERT INTO `departments` VALUES (13, '宾客体验部', '客户反馈、会员维护、投诉跟进与服务品质提升');
INSERT INTO `departments` VALUES (14, '洗衣房', '布草洗涤、制服管理、客衣服务与织物保养');
INSERT INTO `departments` VALUES (19, '工程部', '设备设施、维修与能源保障');
INSERT INTO `departments` VALUES (20, '安保部', '消防、巡查与安全事件处置');

-- ----------------------------
-- Table structure for handover_acknowledgements
-- ----------------------------
DROP TABLE IF EXISTS `handover_acknowledgements`;
CREATE TABLE `handover_acknowledgements`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `handover_shift_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `ack_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'received',
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_handover_ack_shift`(`handover_shift_id` ASC) USING BTREE,
  INDEX `fk_handover_ack_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_handover_ack_shift` FOREIGN KEY (`handover_shift_id`) REFERENCES `handover_shifts` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_ack_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of handover_acknowledgements
-- ----------------------------

-- ----------------------------
-- Table structure for handover_items
-- ----------------------------
DROP TABLE IF EXISTS `handover_items`;
CREATE TABLE `handover_items`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `handover_shift_id` bigint NOT NULL,
  `item_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `priority` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'medium',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `source_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `source_id` bigint NULL DEFAULT NULL,
  `complaint_id` bigint NULL DEFAULT NULL,
  `task_id` bigint NULL DEFAULT NULL,
  `meeting_id` bigint NULL DEFAULT NULL,
  `department_id` bigint NULL DEFAULT NULL,
  `assignee_user_id` bigint NULL DEFAULT NULL,
  `due_date` datetime NULL DEFAULT NULL,
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_by_user_id` bigint NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_handover_items_shift`(`handover_shift_id` ASC) USING BTREE,
  INDEX `fk_handover_items_complaint`(`complaint_id` ASC) USING BTREE,
  INDEX `fk_handover_items_task`(`task_id` ASC) USING BTREE,
  INDEX `fk_handover_items_meeting`(`meeting_id` ASC) USING BTREE,
  INDEX `fk_handover_items_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_handover_items_assignee`(`assignee_user_id` ASC) USING BTREE,
  INDEX `fk_handover_items_created_by`(`created_by_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_handover_items_assignee` FOREIGN KEY (`assignee_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_shift` FOREIGN KEY (`handover_shift_id`) REFERENCES `handover_shifts` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_items_task` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of handover_items
-- ----------------------------
INSERT INTO `handover_items` VALUES (4, 4, 'meeting_task', '各部门配合消防设备例行检查', '提前通知员工，不扰客\n来源片段：今天下午3点有消防设备例行检查,需要各部门配合\n原始截止时间描述：2026-05-12 15:00', 'medium', 'in_progress', 'task', 13, NULL, 13, 4, NULL, 6, NULL, NULL, 2, '2026-05-13 13:46:38', '2026-05-13 13:48:42');
INSERT INTO `handover_items` VALUES (5, 4, 'complaint_followup', '客诉 COMP-20260511-001', '客户反应餐厅的豆浆有点太甜了', 'medium', 'follow_up', 'complaint', 1, 1, NULL, NULL, 4, NULL, NULL, NULL, 3, '2026-05-13 14:12:44', '2026-05-13 17:02:30');
INSERT INTO `handover_items` VALUES (6, 5, 'task', 'VIP房间欢迎礼待确认', 'VIP房间欢迎礼待确认，请下一班继续跟进并在原业务模块处理。', 'high', 'pending', 'task', 14, NULL, 14, NULL, 2, 34, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);
INSERT INTO `handover_items` VALUES (7, 5, 'complaint', '1206客人投诉需要回访', '1206客人投诉需要回访，请下一班继续跟进并在原业务模块处理。', 'high', 'pending', 'complaint', 2, 2, NULL, NULL, 2, 34, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);
INSERT INTO `handover_items` VALUES (8, 6, 'task', '客房地毯处理复查', '客房地毯处理复查，请下一班继续跟进并在原业务模块处理。', 'medium', 'processing', 'task', 18, NULL, 18, NULL, 3, 35, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);
INSERT INTO `handover_items` VALUES (9, 7, 'task', '201房空调异响继续排查', '201房空调异响继续排查，请下一班继续跟进并在原业务模块处理。', 'high', 'processing', 'task', 15, NULL, 15, NULL, 19, 37, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);
INSERT INTO `handover_items` VALUES (10, 8, 'complaint', '早餐豆浆甜度反馈已复盘', '早餐豆浆甜度反馈已复盘，请下一班继续跟进并在原业务模块处理。', 'medium', 'completed', 'complaint', 3, 3, NULL, NULL, 4, 36, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', '2026-05-14 14:38:59');
INSERT INTO `handover_items` VALUES (11, 9, 'task', '宴会厅消防通道夜间巡查', '宴会厅消防通道夜间巡查，请下一班继续跟进并在原业务模块处理。', 'high', 'pending', 'task', 23, NULL, 23, NULL, 20, 38, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);
INSERT INTO `handover_items` VALUES (12, 7, 'meeting', '夜班风险会结论待落实', '夜班风险会结论待落实，请下一班继续跟进并在原业务模块处理。', 'medium', 'pending', 'meeting', 9, NULL, NULL, 9, 19, 37, '2026-05-14 20:38:59', NULL, 33, '2026-05-14 14:38:59', NULL);

-- ----------------------------
-- Table structure for handover_shifts
-- ----------------------------
DROP TABLE IF EXISTS `handover_shifts`;
CREATE TABLE `handover_shifts`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `department_id` bigint NULL DEFAULT NULL,
  `shift_date` datetime NULL DEFAULT NULL,
  `shift_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `from_shift` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `to_shift` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'draft',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_by_user_id` bigint NULL DEFAULT NULL,
  `receiver_user_id` bigint NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `confirmed_at` datetime NULL DEFAULT NULL,
  `closed_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_handover_shifts_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_handover_shifts_created_by`(`created_by_user_id` ASC) USING BTREE,
  INDEX `fk_handover_shifts_receiver`(`receiver_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_handover_shifts_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_shifts_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_handover_shifts_receiver` FOREIGN KEY (`receiver_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of handover_shifts
-- ----------------------------
INSERT INTO `handover_shifts` VALUES (4, 2, '2026-05-13 00:00:00', 'morning', '行政班', '早班', 'draft', '', 2, 3, '2026-05-13 13:46:35', NULL, NULL);
INSERT INTO `handover_shifts` VALUES (5, 2, '2026-05-14 14:38:59', 'morning', '早班', '中班', 'submitted', '前厅部 submitted 交接：包含风险、待办和跨班次事项。', 33, 34, '2026-05-14 14:38:59', NULL, NULL);
INSERT INTO `handover_shifts` VALUES (6, 3, '2026-05-13 14:38:59', 'evening', '中班', '夜班', 'confirmed', '客房部 confirmed 交接：包含风险、待办和跨班次事项。', 33, 35, '2026-05-13 14:38:59', '2026-05-13 15:38:59', NULL);
INSERT INTO `handover_shifts` VALUES (7, 19, '2026-05-12 14:38:59', 'morning', '早班', '中班', 'continued', '工程部 continued 交接：包含风险、待办和跨班次事项。', 33, 37, '2026-05-12 14:38:59', '2026-05-12 15:38:59', NULL);
INSERT INTO `handover_shifts` VALUES (8, 4, '2026-05-11 14:38:59', 'evening', '中班', '夜班', 'closed', '餐饮部 closed 交接：包含风险、待办和跨班次事项。', 33, 36, '2026-05-11 14:38:59', '2026-05-11 15:38:59', '2026-05-11 22:38:59');
INSERT INTO `handover_shifts` VALUES (9, 20, '2026-05-10 14:38:59', 'morning', '早班', '中班', 'draft', '安保部 draft 交接：包含风险、待办和跨班次事项。', 33, 38, '2026-05-10 14:38:59', NULL, NULL);

-- ----------------------------
-- Table structure for meeting_complaints
-- ----------------------------
DROP TABLE IF EXISTS `meeting_complaints`;
CREATE TABLE `meeting_complaints`  (
  `meeting_id` bigint NOT NULL,
  `complaint_id` bigint NOT NULL,
  PRIMARY KEY (`meeting_id`, `complaint_id`) USING BTREE,
  INDEX `fk_meeting_complaints_complaint`(`complaint_id` ASC) USING BTREE,
  CONSTRAINT `fk_meeting_complaints_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_meeting_complaints_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meeting_complaints
-- ----------------------------

-- ----------------------------
-- Table structure for meeting_participants
-- ----------------------------
DROP TABLE IF EXISTS `meeting_participants`;
CREATE TABLE `meeting_participants`  (
  `meeting_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`meeting_id`, `user_id`) USING BTREE,
  INDEX `fk_meeting_participants_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_meeting_participants_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_meeting_participants_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meeting_participants
-- ----------------------------
INSERT INTO `meeting_participants` VALUES (1, 2);
INSERT INTO `meeting_participants` VALUES (1, 3);
INSERT INTO `meeting_participants` VALUES (3, 6);
INSERT INTO `meeting_participants` VALUES (4, 14);
INSERT INTO `meeting_participants` VALUES (4, 15);
INSERT INTO `meeting_participants` VALUES (5, 33);
INSERT INTO `meeting_participants` VALUES (6, 33);
INSERT INTO `meeting_participants` VALUES (7, 33);
INSERT INTO `meeting_participants` VALUES (8, 33);
INSERT INTO `meeting_participants` VALUES (9, 33);
INSERT INTO `meeting_participants` VALUES (10, 33);
INSERT INTO `meeting_participants` VALUES (11, 33);
INSERT INTO `meeting_participants` VALUES (12, 33);
INSERT INTO `meeting_participants` VALUES (5, 34);
INSERT INTO `meeting_participants` VALUES (6, 34);
INSERT INTO `meeting_participants` VALUES (7, 34);
INSERT INTO `meeting_participants` VALUES (8, 34);
INSERT INTO `meeting_participants` VALUES (9, 34);
INSERT INTO `meeting_participants` VALUES (10, 34);
INSERT INTO `meeting_participants` VALUES (11, 34);
INSERT INTO `meeting_participants` VALUES (12, 34);
INSERT INTO `meeting_participants` VALUES (5, 35);
INSERT INTO `meeting_participants` VALUES (6, 35);
INSERT INTO `meeting_participants` VALUES (7, 35);
INSERT INTO `meeting_participants` VALUES (8, 35);
INSERT INTO `meeting_participants` VALUES (9, 35);
INSERT INTO `meeting_participants` VALUES (10, 35);
INSERT INTO `meeting_participants` VALUES (11, 35);
INSERT INTO `meeting_participants` VALUES (12, 35);
INSERT INTO `meeting_participants` VALUES (5, 36);
INSERT INTO `meeting_participants` VALUES (6, 36);
INSERT INTO `meeting_participants` VALUES (7, 36);
INSERT INTO `meeting_participants` VALUES (8, 36);
INSERT INTO `meeting_participants` VALUES (9, 36);
INSERT INTO `meeting_participants` VALUES (10, 36);
INSERT INTO `meeting_participants` VALUES (11, 36);
INSERT INTO `meeting_participants` VALUES (12, 36);
INSERT INTO `meeting_participants` VALUES (5, 37);
INSERT INTO `meeting_participants` VALUES (6, 37);
INSERT INTO `meeting_participants` VALUES (7, 37);
INSERT INTO `meeting_participants` VALUES (8, 37);
INSERT INTO `meeting_participants` VALUES (9, 37);
INSERT INTO `meeting_participants` VALUES (10, 37);
INSERT INTO `meeting_participants` VALUES (11, 37);
INSERT INTO `meeting_participants` VALUES (12, 37);
INSERT INTO `meeting_participants` VALUES (5, 38);
INSERT INTO `meeting_participants` VALUES (6, 38);
INSERT INTO `meeting_participants` VALUES (7, 38);
INSERT INTO `meeting_participants` VALUES (8, 38);
INSERT INTO `meeting_participants` VALUES (9, 38);
INSERT INTO `meeting_participants` VALUES (10, 38);
INSERT INTO `meeting_participants` VALUES (11, 38);
INSERT INTO `meeting_participants` VALUES (12, 38);

-- ----------------------------
-- Table structure for meeting_summary_versions
-- ----------------------------
DROP TABLE IF EXISTS `meeting_summary_versions`;
CREATE TABLE `meeting_summary_versions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by_user_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_meeting_summary_versions_meeting`(`meeting_id` ASC) USING BTREE,
  INDEX `fk_meeting_summary_versions_user`(`created_by_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_meeting_summary_versions_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_meeting_summary_versions_user` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meeting_summary_versions
-- ----------------------------
INSERT INTO `meeting_summary_versions` VALUES (1, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', NULL, NULL, 2);
INSERT INTO `meeting_summary_versions` VALUES (2, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', NULL, NULL, 2);
INSERT INTO `meeting_summary_versions` VALUES (3, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', NULL, '2026-05-08 08:25:58', 2);
INSERT INTO `meeting_summary_versions` VALUES (4, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', '人工编辑', '2026-05-09 15:54:29', 2);
INSERT INTO `meeting_summary_versions` VALUES (5, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天111111', '恢复历史版本', '2026-05-09 15:55:00', 2);
INSERT INTO `meeting_summary_versions` VALUES (6, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', '人工编辑', '2026-05-09 16:06:14', 2);
INSERT INTO `meeting_summary_versions` VALUES (7, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通', '恢复历史版本', '2026-05-09 16:06:39', 2);
INSERT INTO `meeting_summary_versions` VALUES (8, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', '人工编辑', '2026-05-09 16:07:35', 2);
INSERT INTO `meeting_summary_versions` VALUES (9, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天\n\n\nsdfdsfds', '恢复历史版本', '2026-05-09 16:11:42', 2);
INSERT INTO `meeting_summary_versions` VALUES (10, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通', '恢复历史版本', '2026-05-09 16:12:16', 2);
INSERT INTO `meeting_summary_versions` VALUES (11, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', '人工编辑', '2026-05-12 03:42:29', 2);
INSERT INTO `meeting_summary_versions` VALUES (12, 1, '## 会议基本信息\n- 会议标题：第三方快递酸辣粉（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', '人工编辑', '2026-05-12 03:42:39', 2);
INSERT INTO `meeting_summary_versions` VALUES (13, 2, '## 事件概述\n## 客人诉求与影响\n## 原因分析\n## 已采取补救措施\n## 责任划分\n## 预防与整改任务', '人工编辑', '2026-05-12 15:38:50', 2);
INSERT INTO `meeting_summary_versions` VALUES (14, 4, '## 会议基本信息\n- 会议主题：2026-05-12晨会\n- 原始记录长度：0 字符\n- 转写音频数量：1\n- 已生成转写：1 条\n- 纪要来源：原始记录 + 音频转写\n\n## 核心议题\n- 主题关键词：化方案\n- 主题关键词：好的\n- 主题关键词：大家早上好\n- 主题关键词：现在开始今天的诚\n- 主题关键词：先简单回顾一下昨\n\n## 讨论要点\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n- 第四 本周内完成业颁排班优化\n- 但也出现了一些需要重点关注的问题\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们回访后,客人表示希望酒店加强夜班服务人员安排。\n\n## 会议决议\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n\n## 待办任务汇总\n- 但也出现了一些需要重点关注的问题\n- 这个问题需要尽快优化\n- 培训方面有没有安排\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们昨晚已经安排维修人员检查,初步判断是空调外机老化导致致冷不稳定。', 'AI 重新生成', '2026-05-12 17:19:55', 2);
INSERT INTO `meeting_summary_versions` VALUES (15, 4, '## 会议基本信息\n- 会议主题：2026-05-12晨会\n- 原始记录长度：0 字符\n- 转写音频数量：1\n- 已生成转写：1 条\n- 纪要来源：原始记录 + 音频转写\n\n## 核心议题\n- 主题关键词：化方案\n- 主题关键词：好的\n- 主题关键词：大家早上好\n- 主题关键词：现在开始今天的诚\n- 主题关键词：先简单回顾一下昨\n\n## 讨论要点\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n- 第四 本周内完成业颁排班优化\n- 但也出现了一些需要重点关注的问题\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们回访后,客人表示希望酒店加强夜班服务人员安排。\n\n## 会议决议\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n\n## 待办任务汇总\n- 但也出现了一些需要重点关注的问题\n- 这个问题需要尽快优化\n- 培训方面有没有安排\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们昨晚已经安排维修人员检查,初步判断是空调外机老化导致致冷不稳定。', 'AI 重新生成', '2026-05-13 02:53:38', 2);
INSERT INTO `meeting_summary_versions` VALUES (16, 4, '## 会议基本信息\n- 会议主题：2026-05-12晨会\n- 原始记录长度：0 字符\n- 转写音频数量：1\n- 已生成转写：1 条\n- 纪要来源：原始记录 + 音频转写\n\n## 核心议题\n- 主题关键词：化方案\n- 主题关键词：好的\n- 主题关键词：大家早上好\n- 主题关键词：现在开始今天的诚\n- 主题关键词：先简单回顾一下昨\n\n## 讨论要点\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n- 第四 本周内完成业颁排班优化\n- 但也出现了一些需要重点关注的问题\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们回访后,客人表示希望酒店加强夜班服务人员安排。\n\n## 会议决议\n- 培训方面有没有安排\n- 这个问题需要尽快优化\n\n## 待办任务汇总\n- 但也出现了一些需要重点关注的问题\n- 这个问题需要尽快优化\n- 培训方面有没有安排\n- 已经安排今天下午进行一次系统操作专项培训\n- 我们昨晚已经安排维修人员检查,初步判断是空调外机老化导致致冷不稳定。', 'AI 重新生成', '2026-05-13 03:06:38', 2);

-- ----------------------------
-- Table structure for meeting_templates
-- ----------------------------
DROP TABLE IF EXISTS `meeting_templates`;
CREATE TABLE `meeting_templates`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `meeting_type` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `summary_prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `task_prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `summary_structure` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `task_focus` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE,
  INDEX `idx_meeting_templates_type`(`meeting_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meeting_templates
-- ----------------------------
INSERT INTO `meeting_templates` VALUES (6, '酒店晨会 AI 模板', '晨会', '适用于每日班前会、值班交接会，重点同步当天客情、房态、接待安排和风险事项。', '请以酒店当日运营协同为核心生成会议纪要，重点关注今日客情、入住退房情况、重点接待、部门协同、昨日遗留问题、风险提醒和需要立即处理的事项。语言要求简洁、清晰、适合值班经理快速查看。', '请优先提取当天必须处理的执行事项，包括房态协调、重点客人接待、前台交接、客房清洁、餐饮准备、工程保障、安全巡检等。每条任务尽量识别责任部门、负责人、截止时间和来源依据。', '1. 今日运营概况\n2. 重点客情与接待安排\n3. 房态与入住退房情况\n4. 部门协同事项\n5. 风险提醒与异常情况\n6. 待办任务汇总', '今日必须完成\n重点客情\n房态协调\n跨部门协同\n安全风险\n昨日遗留事项', 1);
INSERT INTO `meeting_templates` VALUES (7, '酒店运营周会 AI 模板', '运营周会', '适用于酒店周度运营复盘，关注经营数据、服务质量、部门问题和下周重点工作。', '请围绕酒店经营复盘生成结构化纪要，重点分析本周运营情况、入住率、收入表现、服务质量、客户反馈、部门协作问题、运营风险和下周重点安排。需要体现管理层可读性。', '请重点提取下周行动计划、跨部门协同任务、服务质量改进任务、成本控制任务、经营指标提升任务。每条任务应尽量包含责任部门、负责人、截止时间、优先级和任务背景。', '1. 本周运营概况\n2. 经营指标与收入表现\n3. 客户反馈与服务质量\n4. 各部门问题与协同事项\n5. 管理决议\n6. 下周重点工作\n7. 待办任务汇总', '经营指标\n服务质量\n客户反馈\n成本控制\n部门协同\n下周计划', 1);
INSERT INTO `meeting_templates` VALUES (8, '客诉处理复盘 AI 模板', '客诉复盘会', '适用于客户投诉处理、事件复盘、责任分析和整改跟进会议。', '请以客诉闭环处理为核心生成会议纪要，重点还原投诉事实、客户诉求、影响范围、原因分析、责任部门、处理过程、补救措施、整改方案和后续回访安排。纪要要便于管理层追责和复盘。', '请优先提取客诉整改任务、客户回访任务、责任部门跟进任务、补救赔偿任务、流程优化任务和员工培训任务。任务应明确负责人、部门、截止时间、处理标准和来源发言。', '1. 客诉事件概述\n2. 客户诉求与影响范围\n3. 原因分析\n4. 已采取处理措施\n5. 责任部门与责任人\n6. 整改措施\n7. 客户回访安排\n8. 待办任务汇总', '客户诉求\n投诉原因\n责任部门\n整改措施\n客户回访\n服务补救\n风险预防', 1);
INSERT INTO `meeting_templates` VALUES (9, '部门例会 AI 模板', '部门例会', '适用于客房、前厅、餐饮、工程等部门内部例会，关注部门工作推进和问题闭环。', '请按照部门内部管理会议的方式生成纪要，重点总结上期任务完成情况、本期重点工作、人员安排、培训需求、物资需求、部门问题、改进措施和需要跨部门支持的事项。', '请重点提取部门内部任务、人员安排任务、培训任务、物资申领任务、流程改进任务和跨部门协同任务。每条任务尽量包含负责人、截止时间和完成标准。', '1. 上期任务回顾\n2. 部门工作进展\n3. 本期重点安排\n4. 人员与培训事项\n5. 问题与改进措施\n6. 需要协同事项\n7. 待办任务汇总', '上期任务\n部门问题\n人员安排\n培训需求\n物资需求\n跨部门协同', 1);
INSERT INTO `meeting_templates` VALUES (10, '工程维修协调 AI 模板', '工程维修会', '适用于设施设备故障、维修排期、工程协调和安全隐患处理会议。', '请重点围绕设备故障、维修事项、影响范围、维修优先级、停用区域、所需物料、外协安排、安全隐患和恢复时间生成会议纪要。要求清楚呈现每个维修事项的状态和风险。', '请优先提取维修任务、巡检任务、物料采购任务、外协联系任务、安全整改任务和恢复确认任务。每条任务需要尽量包含责任人、责任部门、截止时间、影响区域和验收标准。', '1. 故障与维修事项概述\n2. 影响范围与风险评估\n3. 维修方案与资源需求\n4. 排期与优先级\n5. 安全注意事项\n6. 验收与恢复确认\n7. 待办任务汇总', '设备故障\n维修排期\n影响区域\n安全隐患\n物料采购\n验收确认', 1);
INSERT INTO `meeting_templates` VALUES (11, '安全培训演练 AI 模板', '安全培训会', '适用于消防、食品安全、治安、应急演练等培训会议。', '请以安全管理和培训记录为核心生成纪要，重点总结培训主题、参训对象、核心知识点、演练流程、发现的问题、隐患清单、整改要求和复训安排。', '请重点提取隐患整改任务、复训任务、制度宣导任务、设备检查任务、应急物资补充任务和演练改进任务。任务应明确责任部门、负责人、截止时间和检查标准。', '1. 培训主题与目标\n2. 参训情况\n3. 核心培训内容\n4. 演练过程与结果\n5. 风险隐患与问题\n6. 整改要求\n7. 后续跟进任务', '隐患整改\n复训安排\n设备检查\n消防安全\n食品安全\n应急演练', 1);
INSERT INTO `meeting_templates` VALUES (12, '经营分析会 AI 模板', '经营分析会', '适用于酒店月度或季度经营分析，关注收入、成本、渠道、会员和竞品情况。', '请以经营管理分析为核心生成会议纪要，重点分析入住率、平均房价、RevPAR、渠道表现、会员转化、成本异常、市场活动、竞品情况和经营改进方向。表达要适合管理层决策。', '请重点提取经营改进任务、收入提升任务、渠道优化任务、成本控制任务、会员运营任务和市场活动任务。每条任务要尽量识别责任部门、负责人、完成时间和预期目标。', '1. 经营指标概览\n2. 收入与渠道分析\n3. 成本与效率分析\n4. 市场与竞品情况\n5. 会员与客户运营\n6. 问题与机会\n7. 行动计划与任务', '收入提升\n入住率\n渠道优化\n成本控制\n会员运营\n市场活动\n竞品分析', 1);
INSERT INTO `meeting_templates` VALUES (13, '大型接待保障 AI 模板', '接待保障会', '适用于会议团、重要客户、婚宴、政府/企业接待等大型接待保障会议。', '请围绕大型接待保障生成纪要，重点关注接待对象、接待流程、房间安排、餐饮安排、会场布置、车辆动线、安保要求、贵宾需求、部门分工和应急预案。', '请重点提取接待准备任务、房务安排任务、餐饮保障任务、会场布置任务、安保任务、车辆协调任务和应急预案任务。每条任务应尽量包含责任部门、负责人、时间节点和交付标准。', '1. 接待背景与对象\n2. 接待流程与时间安排\n3. 房务与入住安排\n4. 餐饮与会场保障\n5. 安保与车辆安排\n6. 部门分工\n7. 风险预案\n8. 待办任务汇总', '重要客情\n房间安排\n餐饮保障\n会场布置\n安保要求\n车辆协调\n应急预案', 1);
INSERT INTO `meeting_templates` VALUES (14, '交班会议 AI 模板', '交班会', '适用于前台、客房、安保、工程等岗位班次交接，关注未完成事项和风险提醒。', '请按照班次交接的方式生成纪要，重点记录本班已完成事项、未完成事项、异常事件、客人特殊要求、设备故障、风险提醒和下一班需要继续跟进的问题。', '请优先提取下一班必须继续跟进的任务、异常处理任务、客人需求跟进任务、设备报修任务和安全巡查任务。任务应明确交接对象、截止时间和注意事项。', '1. 本班工作概况\n2. 已完成事项\n3. 未完成事项\n4. 异常事件与处理情况\n5. 客人特殊需求\n6. 风险提醒\n7. 下一班跟进任务', '未完成事项\n异常事件\n客人需求\n设备故障\n安全提醒\n下一班跟进', 1);
INSERT INTO `meeting_templates` VALUES (15, '采购与物资协调 AI 模板', '采购物资会', '适用于酒店物资采购、库存盘点、供应商协调和成本控制会议。', '请重点围绕物资需求、库存情况、采购计划、供应商问题、成本控制、验收标准和紧急采购事项生成纪要。需要体现采购优先级和责任分工。', '请重点提取采购申请任务、供应商沟通任务、库存盘点任务、价格比对任务、验收任务和成本控制任务。每条任务尽量包含物资名称、数量、责任人、截止时间和预算/标准。', '1. 物资需求概况\n2. 库存与消耗情况\n3. 采购计划与优先级\n4. 供应商问题\n5. 成本控制要求\n6. 验收与入库安排\n7. 待办任务汇总', '物资需求\n库存盘点\n供应商沟通\n采购计划\n成本控制\n验收标准', 1);
INSERT INTO `meeting_templates` VALUES (16, '服务质量提升 AI 模板', '服务质量会', '适用于服务质量检查、客户满意度复盘、服务流程优化会议。', '请围绕服务质量提升生成纪要，重点总结客户反馈、服务短板、流程问题、员工表现、培训需求、改进措施和质量检查标准。', '请重点提取服务改进任务、员工培训任务、流程优化任务、质检跟进任务、客户体验提升任务。每条任务尽量包含责任部门、负责人、截止时间和检查方式。', '1. 服务质量现状\n2. 客户反馈与投诉热点\n3. 服务短板分析\n4. 流程与人员问题\n5. 改进措施\n6. 培训与质检安排\n7. 待办任务汇总', '客户体验\n服务短板\n流程优化\n员工培训\n质检跟进\n满意度提升', 1);
INSERT INTO `meeting_templates` VALUES (17, '项目推进会 AI 模板', '项目推进会', '适用于酒店改造、系统上线、活动筹备等项目型会议。', '请按照项目推进会议方式生成纪要，重点关注项目目标、当前进度、里程碑、风险阻塞、资源需求、责任分工和下一步计划。', '请优先提取项目推进任务、风险解决任务、资源协调任务、里程碑交付任务和验收任务。每条任务尽量包含负责人、截止时间、依赖关系和交付物。', '1. 项目背景与目标\n2. 当前进度\n3. 已完成事项\n4. 风险与阻塞\n5. 资源需求\n6. 下一步计划\n7. 任务分工与里程碑', '项目进度\n里程碑\n风险阻塞\n资源协调\n责任分工\n交付物', 1);

-- ----------------------------
-- Table structure for meetings
-- ----------------------------
DROP TABLE IF EXISTS `meetings`;
CREATE TABLE `meetings`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `template_id` bigint NULL DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `raw_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_meetings_template`(`template_id` ASC) USING BTREE,
  CONSTRAINT `fk_meetings_template` FOREIGN KEY (`template_id`) REFERENCES `meeting_templates` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meetings
-- ----------------------------
INSERT INTO `meetings` VALUES (1, NULL, '下周会议的各项准备工作', '', '## 会议基本信息\n- 会议标题：下周会议的各项准备工作（根据用户输入，会议实际内容为下周会议准备工作）\n- 时间：未明确提及\n- 地点：未明确提及\n- 参会者：test（根据用户输入，会议录音中另有比经理、王助理、张主管等角色）\n\n## 核心议题\n- 确认下周会议的各项准备工作\n- 明确各参会者的分工\n\n## 讨论要点\n- 王助理已整理上次会议记录并列出需准备的文案和资料清单\n- 王助理还整理了物资清单（签到用品、投影设备、茶歇安排）\n- 张主管确认可安排团队提前一天布置会场并测试设备\n- 张主管同意安排两名现场协调员应对嘉宾临时需求\n- 王助理确认可收集会议反馈和签到数据，并在会议当天提交报告\n\n## 会议决议\n- 所有分工已明确，各方按既定计划执行\n- 遇到问题随时沟通\n\n## 待办任务汇总\n- 整理和分发会议材料，完成会前通知及参会人员确认；负责人：王助理；截止时间：两天内\n- 负责现场布置和技术支持（会场布置、投影仪测试、茶歇准备）；负责人：张主管；截止时间：会议前一天\n- 安排两名同事作为现场协调员，处理临时需求；负责人：张主管；截止时间：会议当天\n- 收集会议反馈和签到数据，会议结束后提交报告；负责人：王助理；截止时间：会议当天', NULL);
INSERT INTO `meetings` VALUES (2, 6, 'test', '【固定字段】\n客诉编号\n发生时间\n发生地点\n涉及客人/房号\n责任部门\n事件经过\n客人诉求\n处理结果\n复盘负责人\n\n【常见任务分类】\n客户补偿\n服务补救\n流程整改\n员工辅导\n设施维修\n预防检查', '## 事件概述\n## 客人诉求与影响\n## 原因分析\n## 已采取补救措施\n## 责任划分\n## 预防与整改任务', NULL);
INSERT INTO `meetings` VALUES (3, NULL, '111', '【固定字段】\n会议日期\n值班经理\n参会部门\n昨日遗留事项\n今日入住/退房/重要客情\n重点接待/活动\n风险提醒\n需要协同事项\n\n【常见任务分类】\n客情跟进\n房态协调\n餐饮准备\n工程保障\n安全巡检\n跨部门协同', '## 今日运营概况\n## 重点客情与接待安排\n## 部门协同事项\n## 风险与注意事项\n## 待办任务', NULL);
INSERT INTO `meetings` VALUES (4, 6, '2026-05-12晨会', '', '# 2026-05-12晨会纪要\n\n## 今日运营概况\n- 昨日酒店入住率达到92%，比前日提升6个百分点\n- 昨日高峰时段入住办理排队时间过长，原因是团队客人集中到店及新员工操作不熟练\n- 早餐厅出现短时客流拥挤，为旅行团集中下楼导致\n- 收到一条关于服务响应速度的差评，客人反应夜间送物品等待时间较长\n\n## 重点客情与接待安排\n- 今日下午3点有消防设备例行检查，需各部门配合，提前通知员工，避免影响客人正常入住体验\n\n## 房态与入住退房情况\n- 未明确提及今日房态、入住及退房数据\n- 昨日有三间房因空调问题被投诉，其中1208房客人情绪激动，要求尽快维修\n\n## 部门协同事项\n- 前厅与客房需联合查看夜班排班情况，本周内给出优化方案\n- 今日安排下午进行一次系统操作专项培训，同时增加高峰时段的值班人员\n- 工程部需整理高楼层空调设备排查计划，今天下班前提交\n- 餐饮部今天先做临时调整以缓解早餐厅客流压力，后续再评估长期优化方案\n\n## 风险提醒与异常情况\n- 1208房和1202房空调问题需优先处理，初步判断为空调外机老化导致制冷不稳定\n- 收到夜间服务响应速度差评，客人希望加强夜班服务人员安排\n- 今日下午3点进行消防设备例行检查，需各部门配合，提前通知员工，避免影响客人正常入住体验\n\n## 待办任务汇总\n- 事项：今日下午进行系统操作专项培训；负责人：未明确；截止时间：今日\n- 事项：增加高峰时段值班人员；负责人：未明确；截止时间：未明确\n- 事项：优先处理1208房和1202房空调问题；负责人：未明确；截止时间：今日上午\n- 事项：工程部整理并提交高楼层空调设备排查计划；负责人：工程部；截止时间：今日下班前\n- 事项：餐饮部今日临时调整早餐厅取餐区以缓解客流压力；负责人：餐饮部；截止时间：今日\n- 事项：前厅与客房联合查看夜班排班情况并给出优化方案；负责人：前厅、客房；截止时间：本周内\n- 事项：今日下午3点配合消防设备例行检查，提前通知员工；负责人：各部门；截止时间：今日下午3点前', NULL);
INSERT INTO `meetings` VALUES (5, NULL, '晨会-入住高峰保障', '晨会-入住高峰保障 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：晨会-入住高峰保障 已梳理关键风险、责任部门和后续任务。', '2026-05-14 14:38:59');
INSERT INTO `meetings` VALUES (6, NULL, 'VIP接待复盘会', 'VIP接待复盘会 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：VIP接待复盘会 已梳理关键风险、责任部门和后续任务。', '2026-05-13 13:38:59');
INSERT INTO `meetings` VALUES (7, NULL, '消防设备例检协调会', '消防设备例检协调会 原始纪要：同步客情、风险事项、部门配合要求。', NULL, '2026-05-12 12:38:59');
INSERT INTO `meetings` VALUES (8, NULL, '客诉复盘-早餐出品', '客诉复盘-早餐出品 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：客诉复盘-早餐出品 已梳理关键风险、责任部门和后续任务。', '2026-05-11 11:38:59');
INSERT INTO `meetings` VALUES (9, NULL, '夜班交接风险会', '夜班交接风险会 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：夜班交接风险会 已梳理关键风险、责任部门和后续任务。', '2026-05-10 14:38:59');
INSERT INTO `meetings` VALUES (10, NULL, '工程维修周例会', '工程维修周例会 原始纪要：同步客情、风险事项、部门配合要求。', NULL, '2026-05-09 13:38:59');
INSERT INTO `meetings` VALUES (11, NULL, '宴会服务保障会', '宴会服务保障会 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：宴会服务保障会 已梳理关键风险、责任部门和后续任务。', '2026-05-08 12:38:59');
INSERT INTO `meetings` VALUES (12, NULL, '部门经理经营例会', '部门经理经营例会 原始纪要：同步客情、风险事项、部门配合要求。', '智能摘要：部门经理经营例会 已梳理关键风险、责任部门和后续任务。', '2026-05-06 14:38:59');

-- ----------------------------
-- Table structure for permissions
-- ----------------------------
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of permissions
-- ----------------------------
INSERT INTO `permissions` VALUES (1, 'meeting:create', '创建会议');
INSERT INTO `permissions` VALUES (2, 'meeting:update', '更新会议');
INSERT INTO `permissions` VALUES (3, 'meeting:delete', '删除会议');
INSERT INTO `permissions` VALUES (4, 'task:manage', '任务管理');
INSERT INTO `permissions` VALUES (5, 'user:manage', '用户管理');
INSERT INTO `permissions` VALUES (6, 'complaint:create', '创建客诉');
INSERT INTO `permissions` VALUES (7, 'complaint:update', '更新客诉');
INSERT INTO `permissions` VALUES (8, 'complaint:delete', '删除客诉');

-- ----------------------------
-- Table structure for role_permissions
-- ----------------------------
DROP TABLE IF EXISTS `role_permissions`;
CREATE TABLE `role_permissions`  (
  `role_id` bigint NOT NULL,
  `permission_id` bigint NOT NULL,
  PRIMARY KEY (`role_id`, `permission_id`) USING BTREE,
  INDEX `fk_role_permissions_permission`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `fk_role_permissions_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_role_permissions_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role_permissions
-- ----------------------------
INSERT INTO `role_permissions` VALUES (1, 1);
INSERT INTO `role_permissions` VALUES (2, 1);
INSERT INTO `role_permissions` VALUES (4, 1);
INSERT INTO `role_permissions` VALUES (1, 2);
INSERT INTO `role_permissions` VALUES (2, 2);
INSERT INTO `role_permissions` VALUES (1, 3);
INSERT INTO `role_permissions` VALUES (4, 3);
INSERT INTO `role_permissions` VALUES (1, 4);
INSERT INTO `role_permissions` VALUES (2, 4);
INSERT INTO `role_permissions` VALUES (1, 5);
INSERT INTO `role_permissions` VALUES (1, 6);
INSERT INTO `role_permissions` VALUES (2, 6);
INSERT INTO `role_permissions` VALUES (3, 6);
INSERT INTO `role_permissions` VALUES (1, 7);
INSERT INTO `role_permissions` VALUES (2, 7);
INSERT INTO `role_permissions` VALUES (1, 8);

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (1, 'admin', '管理员');
INSERT INTO `roles` VALUES (2, 'manager', '酒店经理');
INSERT INTO `roles` VALUES (3, 'member', '酒店员工');
INSERT INTO `roles` VALUES (4, 'viewer', '酒店客户');

-- ----------------------------
-- Table structure for task_activities
-- ----------------------------
DROP TABLE IF EXISTS `task_activities`;
CREATE TABLE `task_activities`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `task_id` bigint NOT NULL,
  `actor_user_id` bigint NULL DEFAULT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `from_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `to_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `task_id`(`task_id` ASC) USING BTREE,
  INDEX `actor_user_id`(`actor_user_id` ASC) USING BTREE,
  INDEX `ix_task_activities_id`(`id` ASC) USING BTREE,
  CONSTRAINT `task_activities_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `task_activities_ibfk_2` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of task_activities
-- ----------------------------
INSERT INTO `task_activities` VALUES (1, 4, 2, 'status_change', NULL, 'todo', 'doing', '2026-05-08 05:27:10');
INSERT INTO `task_activities` VALUES (2, 4, 2, 'status_change', NULL, 'doing', 'todo', '2026-05-08 05:27:12');
INSERT INTO `task_activities` VALUES (3, 5, 2, 'comment', '快进到付款进度', NULL, NULL, '2026-05-08 05:28:23');
INSERT INTO `task_activities` VALUES (4, 5, 2, 'status_change', NULL, 'todo', 'reported', '2026-05-11 03:35:20');
INSERT INTO `task_activities` VALUES (5, 5, 2, 'status_change', NULL, 'reported', 'assignee_assigned', '2026-05-12 04:27:34');
INSERT INTO `task_activities` VALUES (6, 13, 2, 'comment', '发快递了时空裂缝', NULL, NULL, '2026-05-13 14:09:18');
INSERT INTO `task_activities` VALUES (7, 13, 2, 'status_change', NULL, 'todo', 'doing', '2026-05-14 05:24:10');
INSERT INTO `task_activities` VALUES (8, 13, 3, 'status_change', NULL, 'doing', 'done', '2026-05-14 05:29:41');

-- ----------------------------
-- Table structure for task_assignees
-- ----------------------------
DROP TABLE IF EXISTS `task_assignees`;
CREATE TABLE `task_assignees`  (
  `task_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`task_id`, `user_id`) USING BTREE,
  INDEX `fk_task_assignees_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_task_assignees_task` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_task_assignees_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of task_assignees
-- ----------------------------
INSERT INTO `task_assignees` VALUES (4, 2);
INSERT INTO `task_assignees` VALUES (9, 2);
INSERT INTO `task_assignees` VALUES (9, 4);
INSERT INTO `task_assignees` VALUES (9, 5);
INSERT INTO `task_assignees` VALUES (13, 6);
INSERT INTO `task_assignees` VALUES (13, 7);
INSERT INTO `task_assignees` VALUES (6, 9);
INSERT INTO `task_assignees` VALUES (13, 9);
INSERT INTO `task_assignees` VALUES (24, 9);
INSERT INTO `task_assignees` VALUES (1, 29);
INSERT INTO `task_assignees` VALUES (21, 33);
INSERT INTO `task_assignees` VALUES (14, 34);
INSERT INTO `task_assignees` VALUES (18, 35);
INSERT INTO `task_assignees` VALUES (22, 35);
INSERT INTO `task_assignees` VALUES (17, 36);
INSERT INTO `task_assignees` VALUES (19, 36);
INSERT INTO `task_assignees` VALUES (15, 37);
INSERT INTO `task_assignees` VALUES (20, 37);
INSERT INTO `task_assignees` VALUES (16, 38);
INSERT INTO `task_assignees` VALUES (23, 38);

-- ----------------------------
-- Table structure for tasks
-- ----------------------------
DROP TABLE IF EXISTS `tasks`;
CREATE TABLE `tasks`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint NULL DEFAULT NULL,
  `complaint_id` bigint NULL DEFAULT NULL,
  `task_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `assignee` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `due_date` date NULL DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'todo',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `created_by_user_id` bigint NULL DEFAULT NULL,
  `department_id` bigint NULL DEFAULT NULL,
  `department_assigned_by_user_id` bigint NULL DEFAULT NULL,
  `assignee_assigned_by_user_id` bigint NULL DEFAULT NULL,
  `location` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `severity` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `result_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `result_file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `result_original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `result_content_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `result_submitted_by_user_id` bigint NULL DEFAULT NULL,
  `review_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `final_review_by_user_id` bigint NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `department_assigned_at` datetime NULL DEFAULT NULL,
  `assignee_assigned_at` datetime NULL DEFAULT NULL,
  `result_submitted_at` datetime NULL DEFAULT NULL,
  `final_reviewed_at` datetime NULL DEFAULT NULL,
  `assignee_user_id` bigint NULL DEFAULT NULL,
  `priority` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'medium',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_tasks_meeting`(`meeting_id` ASC) USING BTREE,
  INDEX `fk_tasks_assignee_user`(`assignee_user_id` ASC) USING BTREE,
  INDEX `idx_tasks_task_type`(`task_type` ASC) USING BTREE,
  INDEX `fk_tasks_created_by`(`created_by_user_id` ASC) USING BTREE,
  INDEX `fk_tasks_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_tasks_department_assigned_by`(`department_assigned_by_user_id` ASC) USING BTREE,
  INDEX `fk_tasks_assignee_assigned_by`(`assignee_assigned_by_user_id` ASC) USING BTREE,
  INDEX `fk_tasks_result_submitted_by`(`result_submitted_by_user_id` ASC) USING BTREE,
  INDEX `fk_tasks_final_review_by`(`final_review_by_user_id` ASC) USING BTREE,
  INDEX `idx_tasks_complaint`(`complaint_id` ASC) USING BTREE,
  CONSTRAINT `fk_tasks_assignee_assigned_by` FOREIGN KEY (`assignee_assigned_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_assignee_user` FOREIGN KEY (`assignee_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_complaint` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_created_by` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_department_assigned_by` FOREIGN KEY (`department_assigned_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_final_review_by` FOREIGN KEY (`final_review_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_tasks_result_submitted_by` FOREIGN KEY (`result_submitted_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tasks
-- ----------------------------
INSERT INTO `tasks` VALUES (1, 1, NULL, NULL, '会议材料的整理和分发', '蒋琪', NULL, 'todo', '包括整理上次会议记录和资料清单，并在两天内完成分发和确认\n来源片段：王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。明白,我会在两天内完成分发和确认,并更新到共享文件家。', NULL, 11, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 00:21:36', NULL, '2026-05-12 04:14:52', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (2, 1, NULL, NULL, '会前通知和参会人员确认', '王助理', NULL, 'todo', '与材料整理分发同步进行\n来源片段：王助理,我希望你负责会议材料的整理和分发,还有会前的通知和参会人员确认。明白,我会在两天内完成分发和确认,并更新到共享文件家。', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 00:21:36', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (3, 1, NULL, NULL, '现场布置和技术支持', '张主管', NULL, 'todo', '安排团队提前一天布置会场，确保投影、设备正常运行\n来源片段：张主管,你负责现场不知和技术支持。没问题,我会安排团对提前一天不知会场,并去认识被运行正常。', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 00:21:36', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (4, 1, NULL, NULL, '安排两名现场协调员处理临时需求', 'test', NULL, 'todo', '来源片段：可以,我会安排两名同事作为现场协调员,处理临时需求', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 00:21:36', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (5, 1, NULL, 'rectification', '收集会议反馈和签到数据并提交报告', '林晓晨、王子涵', NULL, 'assignee_assigned', '在会议结束后当天提交报告\n来源片段：王柱理,你负责收集会议反馈和签到数据,会议及数后行程仅要报告。收到,我会做好记录,保证报告可以在当天提交', NULL, NULL, NULL, 2, '', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 00:21:36', NULL, '2026-05-12 04:27:41', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (6, NULL, NULL, 'rectification', '测试哦标题', '张静', NULL, 'assignee_assigned', '第三方士大夫', 3, 3, 2, 2, '大唐', 'medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-10 14:04:49', '2026-05-10 14:05:35', '2026-05-10 14:34:08', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (7, 4, NULL, NULL, '下午进行系统操作专项培训', NULL, '2026-05-12', 'todo', '针对新员工操作不熟练问题\n来源片段：已经安排今天下午进行一次系统操作专项培训', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (8, 4, NULL, NULL, '增加高峰时段值班人员', '', NULL, 'todo', '缓解入住排队压力\n来源片段：同时会增加高峰使断的值班人员', NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, '2026-05-13 03:34:31', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (9, 4, NULL, NULL, '优先处理1208和1200房间空调问题', '测试账号、李明、陈雅婷', '2026-05-12', 'todo', '上午优先处理\n来源片段：今天上午会优先处理12808和1200医师方', NULL, 1, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, '2026-05-13 03:33:58', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (10, 4, NULL, NULL, '工程部整理高楼层空调排查计划', '工程部', '2026-05-12', 'todo', '今天下班前发给相关人员\n来源片段：工程部这边整理一份排查计划,今天下班前发给我', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (11, 4, NULL, NULL, '餐厅部今天临时调整早餐区', '餐厅部', '2026-05-12', 'todo', '增加临时取餐区缓解排队\n来源片段：参影部这边今天先做临时调整', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (12, 4, NULL, NULL, '前厅和客房联合优化夜班排班方案', '前厅部和客房部', NULL, 'todo', '针对夜间服务响应速度差评\n来源片段：前厅和客房不一起看一下业班排班情况,本周内给我一个优化方案\n原始截止时间描述：本周内', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, NULL, NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (13, 4, NULL, NULL, '各部门配合消防设备例行检查', '王子涵、周宇、张静', NULL, 'done', '提前通知员工，不扰客\n来源片段：今天下午3点有消防设备例行检查,需要各部门配合\n原始截止时间描述：2026-05-12 15:00', NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-13 03:11:11', NULL, '2026-05-13 04:12:36', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (14, 5, NULL, 'normal', '核对今日VIP房间欢迎礼', 'dash_front', '2026-05-14', 'todo', '前厅部 需要跟进：核对今日VIP房间欢迎礼', 33, 2, 33, 33, '前厅部', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-10 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (15, 5, NULL, 'normal', '完成201房空调异响排查', 'dash_engineer', '2026-05-15', 'doing', '工程部 需要跟进：完成201房空调异响排查', 33, 19, 33, 33, '工程部', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-09 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (16, 6, NULL, 'normal', '补齐消防设备例检记录', 'dash_security', '2026-05-16', 'department_assigned', '安保部 需要跟进：补齐消防设备例检记录', 33, 20, 33, 33, '安保部', 'medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-08 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (17, 8, NULL, 'normal', '跟进早餐豆浆甜度反馈', 'dash_food', '2026-05-13', 'submitted', '餐饮部 需要跟进：跟进早餐豆浆甜度反馈', 33, 4, 33, 33, '餐饮部', 'medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (18, 6, 7, 'rectification', '复查客房地毯污渍处理', 'dash_room', '2026-05-16', 'assignee_assigned', '客房部 需要跟进：复查客房地毯污渍处理', 33, 3, 33, 33, '客房部', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-08 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (19, 8, 7, 'rectification', '整改后厨留样标签缺失', 'dash_food', '2026-05-17', 'reported', '餐饮部 需要跟进：整改后厨留样标签缺失', 33, 4, 33, 33, '餐饮部', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-07 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (20, 10, NULL, 'normal', '确认三楼走廊照明维修', 'dash_engineer', '2026-05-12', 'done', '工程部 需要跟进：确认三楼走廊照明维修', 33, 19, 33, 33, '工程部', 'low', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-12 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'low');
INSERT INTO `tasks` VALUES (21, 9, NULL, 'normal', '完善夜班突发事件预案', 'dash_manager', '2026-05-18', 'rejected', '总经办 需要跟进：完善夜班突发事件预案', 33, 1, 33, 33, '总经办', 'medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-06 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (22, 11, 7, 'rectification', '复核客房布草盘点差异', 'dash_room', '2026-05-13', 'passed', '客房部 需要跟进：复核客房布草盘点差异', 33, 3, 33, 33, '客房部', 'medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-11 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'medium');
INSERT INTO `tasks` VALUES (23, 11, NULL, 'normal', '巡查宴会厅消防通道', 'dash_security', '2026-05-15', 'todo', '安保部 需要跟进：巡查宴会厅消防通道', 33, 20, 33, 33, '安保部', 'high', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-09 14:38:59', '2026-05-13 14:38:59', '2026-05-14 02:38:59', NULL, NULL, NULL, 'high');
INSERT INTO `tasks` VALUES (24, NULL, NULL, 'rectification', '测试哦标题', '张静', NULL, 'assignee_assigned', '从旧 rectification_items 表清理前恢复的历史整改任务。', NULL, 3, NULL, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-14 14:53:56', '2026-05-14 14:53:56', '2026-05-14 14:53:56', NULL, NULL, NULL, 'medium');

-- ----------------------------
-- Table structure for user_roles
-- ----------------------------
DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles`  (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE,
  INDEX `fk_user_roles_role`(`role_id` ASC) USING BTREE,
  CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_roles
-- ----------------------------
INSERT INTO `user_roles` VALUES (1, 1);
INSERT INTO `user_roles` VALUES (2, 2);
INSERT INTO `user_roles` VALUES (33, 2);
INSERT INTO `user_roles` VALUES (3, 3);
INSERT INTO `user_roles` VALUES (34, 3);
INSERT INTO `user_roles` VALUES (35, 3);
INSERT INTO `user_roles` VALUES (36, 3);
INSERT INTO `user_roles` VALUES (37, 3);
INSERT INTO `user_roles` VALUES (38, 3);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `employee_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `full_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `extension_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `job_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `hotel_role` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `employment_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `shift_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `work_location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `hire_date` date NULL DEFAULT NULL,
  `manager_id` bigint NULL DEFAULT NULL,
  `emergency_contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `emergency_phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `profile_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `hashed_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `department_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `email`(`email` ASC) USING BTREE,
  UNIQUE INDEX `employee_no`(`employee_no` ASC) USING BTREE,
  INDEX `fk_users_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_users_manager`(`manager_id` ASC) USING BTREE,
  CONSTRAINT `fk_users_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_users_manager` FOREIGN KEY (`manager_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'H0001', '酒店系统管理员', 'admin@smartminute.local', '13800000001', '8000', '系统管理员', '系统管理', '全职', '行政班', '后台办公室', '2023-01-01', NULL, '王丽', '13900000001', '负责系统初始化、权限配置与基础数据维护', '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 12);
INSERT INTO `users` VALUES (2, 'test', 'H0002', '测试账号', 'test@qq.com', '13800000002', '8001', '运营测试员', '系统测试', '全职', '行政班', '总经办', '2024-01-15', 1, '赵强', '13900000002', '用于演示酒店后台常用流程', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 1);
INSERT INTO `users` VALUES (3, 'employee', 'H0003', '林晓晨', 'employee@gmail.com', '13800000003', '8101', '前台接待员', '入住接待', '全职', '早班', '前台大堂', '2024-03-01', 6, '林母', '13900000003', '熟悉入住登记、退房结算与会员引导', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 2);
INSERT INTO `users` VALUES (4, 'gm_li', 'H0101', '李明', 'li.ming@smartminute.local', '13800001001', '8008', '总经理', '酒店总经理', '全职', '行政班', '总经理办公室', '2022-06-01', NULL, '李华', '13900001001', '负责酒店整体经营目标与重大事项决策', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 1);
INSERT INTO `users` VALUES (5, 'ops_chen', 'H0102', '陈雅婷', 'chen.yating@smartminute.local', '13800001002', '8009', '运营经理', '运营管理', '全职', '行政班', '运营办公室', '2022-09-10', 4, '陈建国', '13900001002', '统筹前厅、客房、餐饮等运营部门协作', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 1);
INSERT INTO `users` VALUES (6, 'fo_wang', 'H0201', '王子涵', 'wang.zihan@smartminute.local', '13800002001', '8100', '前厅经理', '前厅管理', '全职', '行政班', '前台大堂', '2023-02-20', 5, '王敏', '13900002001', '负责前厅排班、宾客接待标准与投诉处理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 2);
INSERT INTO `users` VALUES (7, 'bell_zhou', 'H0202', '周宇', 'zhou.yu@smartminute.local', '13800002002', '8102', '礼宾主管', '礼宾服务', '全职', '中班', '大堂礼宾台', '2023-08-12', 6, '周玲', '13900002002', '负责行李寄存、车辆叫停与住客引导', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 2);
INSERT INTO `users` VALUES (8, 'guest_luo', 'H0203', '罗欣', 'luo.xin@smartminute.local', '13800002003', '8103', '宾客关系专员', '宾客关系', '全职', '晚班', '前台大堂', '2024-04-05', 6, '罗杰', '13900002003', '负责VIP接待、客诉登记与回访跟进', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 13);
INSERT INTO `users` VALUES (9, 'hk_zhang', 'H0301', '张静', 'zhang.jing@smartminute.local', '13800003001', '8200', '客房经理', '房务管理', '全职', '行政班', '客房办公室', '2022-11-18', 5, '张伟', '13900003001', '负责楼层服务、清洁标准与房态管理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 3);
INSERT INTO `users` VALUES (10, 'floor_sun', 'H0302', '孙一诺', 'sun.yinuo@smartminute.local', '13800003002', '8201', '楼层主管', '楼层管理', '全职', '早班', '客房楼层', '2023-05-08', 9, '孙强', '13900003002', '负责楼层查房、客需协调与房态反馈', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 3);
INSERT INTO `users` VALUES (11, 'room_huang', 'H0303', '黄婷婷', 'huang.tingting@smartminute.local', '13800003003', '8202', '客房服务员', '客房清洁', '全职', '早班', '8-12层客房', '2024-02-10', 10, '黄莉', '13900003003', '负责退房清洁、续住整理与迷你吧检查', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 3);
INSERT INTO `users` VALUES (12, 'linen_guo', 'H1401', '郭晨', 'guo.chen@smartminute.local', '13800014001', '8401', '布草主管', '布草管理', '全职', '早班', '洗衣房', '2023-07-22', 9, '郭敏', '13900014001', '负责布草收发、制服盘点与洗涤质量检查', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 14);
INSERT INTO `users` VALUES (13, 'fb_lu', 'H0401', '陆佳', 'lu.jia@smartminute.local', '13800004001', '8300', '餐饮经理', '餐饮管理', '全职', '行政班', '餐饮办公室', '2022-10-16', 5, '陆军', '13900004001', '负责餐饮经营、宴会协调与服务标准落地', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 4);
INSERT INTO `users` VALUES (14, 'restaurant_wu', 'H0402', '吴昊', 'wu.hao@smartminute.local', '13800004002', '8301', '餐厅主管', '餐厅服务', '全职', '中班', '全日制餐厅', '2023-03-11', 13, '吴梅', '13900004002', '负责餐厅接待、翻台协调与员工培训', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 4);
INSERT INTO `users` VALUES (15, 'banquet_ma', 'H0403', '马悦', 'ma.yue@smartminute.local', '13800004003', '8302', '宴会销售协调', '宴会服务', '全职', '行政班', '宴会厅', '2023-12-01', 13, '马强', '13900004003', '负责会议宴会执行、菜单确认与现场协调', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 4);
INSERT INTO `users` VALUES (16, 'chef_xu', 'H0404', '许磊', 'xu.lei@smartminute.local', '13800004004', '8303', '厨师长', '厨房管理', '全职', '早班', '后厨', '2022-08-09', 13, '许芳', '13900004004', '负责菜单研发、出品质量与厨房安全卫生', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 4);
INSERT INTO `users` VALUES (17, 'sales_zhao', 'H0501', '赵婧', 'zhao.jing@smartminute.local', '13800005001', '8500', '市场销售经理', '市场销售', '全职', '行政班', '销售办公室', '2023-01-09', 4, '赵明', '13900005001', '负责企业客户、旅行社渠道与会议客源开发', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 5);
INSERT INTO `users` VALUES (18, 'corp_yang', 'H0502', '杨帆', 'yang.fan@smartminute.local', '13800005002', '8501', '客户经理', '企业客户', '全职', '行政班', '销售办公室', '2023-06-26', 17, '杨华', '13900005002', '维护协议客户、跟进合同与客户拜访', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 5);
INSERT INTO `users` VALUES (19, 'res_he', 'H0601', '何雨', 'he.yu@smartminute.local', '13800006001', '8600', '预订主管', '预订管理', '全职', '行政班', '预订中心', '2023-04-18', 5, '何敏', '13900006001', '负责订房确认、渠道订单与超售预警', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 6);
INSERT INTO `users` VALUES (20, 'revenue_tang', 'H0602', '唐睿', 'tang.rui@smartminute.local', '13800006002', '8601', '收益分析师', '收益管理', '全职', '行政班', '收益办公室', '2024-01-08', 19, '唐洁', '13900006002', '负责房价策略、入住率分析与竞品监测', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 6);
INSERT INTO `users` VALUES (21, 'eng_qian', 'H0701', '钱凯', 'qian.kai@smartminute.local', '13800007001', '8700', '工程安保经理', '工程安保管理', '全职', '行政班', '工程值班室', '2022-12-05', 5, '钱莉', '13900007001', '负责设施维护、消防巡检与安全事件管理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 7);
INSERT INTO `users` VALUES (22, 'maint_deng', 'H0702', '邓超', 'deng.chao@smartminute.local', '13800007002', '8701', '维修技工', '设备维修', '全职', '中班', '工程值班室', '2023-09-13', 21, '邓芳', '13900007002', '负责空调、给排水、照明与客房报修处理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 7);
INSERT INTO `users` VALUES (23, 'security_feng', 'H0703', '冯浩', 'feng.hao@smartminute.local', '13800007003', '8702', '安保主管', '安全巡检', '全职', '夜班', '监控中心', '2023-10-19', 21, '冯丽', '13900007003', '负责夜间巡逻、监控值守与消防通道检查', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 7);
INSERT INTO `users` VALUES (24, 'finance_liu', 'H0801', '刘敏', 'liu.min@smartminute.local', '13800008001', '8800', '财务经理', '财务管理', '全职', '行政班', '财务办公室', '2022-07-01', 4, '刘洋', '13900008001', '负责收入审核、预算控制与财务报表', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 8);
INSERT INTO `users` VALUES (25, 'cashier_xie', 'H0802', '谢娜', 'xie.na@smartminute.local', '13800008002', '8801', '收入审计', '收入审核', '全职', '行政班', '财务办公室', '2023-11-02', 24, '谢伟', '13900008002', '负责夜审数据、账单核对与收款异常跟进', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 8);
INSERT INTO `users` VALUES (26, 'hr_gao', 'H0901', '高琳', 'gao.lin@smartminute.local', '13800009001', '8900', '人力资源经理', '人力资源管理', '全职', '行政班', '人事办公室', '2022-09-21', 4, '高强', '13900009001', '负责招聘、培训、考勤与员工关系管理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 9);
INSERT INTO `users` VALUES (27, 'train_peng', 'H0902', '彭雪', 'peng.xue@smartminute.local', '13800009002', '8901', '培训专员', '员工培训', '全职', '行政班', '培训室', '2024-03-18', 26, '彭勇', '13900009002', '负责新员工入职培训与服务礼仪课程', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 9);
INSERT INTO `users` VALUES (28, 'purchase_han', 'H1001', '韩磊', 'han.lei@smartminute.local', '13800010001', '9000', '采购主管', '采购管理', '全职', '行政班', '采购办公室', '2023-02-14', 5, '韩梅', '13900010001', '负责供应商询价、采购申请与到货验收', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 10);
INSERT INTO `users` VALUES (29, 'spa_jiang', 'H1101', '蒋琪', 'jiang.qi@smartminute.local', '13800011001', '9100', '康乐水疗主管', '康乐服务', '全职', '中班', '康乐中心', '2023-05-25', 5, '蒋华', '13900011001', '负责健身房、泳池、水疗预约与安全管理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 11);
INSERT INTO `users` VALUES (30, 'it_shen', 'H1201', '沈皓', 'shen.hao@smartminute.local', '13800012001', '9200', 'IT工程师', '信息技术支持', '全职', '行政班', 'IT机房', '2023-03-06', 1, '沈敏', '13900012001', '负责PMS、门锁、网络、音视频设备运维', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 12);
INSERT INTO `users` VALUES (31, 'crm_ye', 'H1301', '叶安', 'ye.an@smartminute.local', '13800013001', '9300', '会员运营专员', '会员服务', '全职', '行政班', '宾客体验办公室', '2024-02-22', 8, '叶莉', '13900013001', '负责会员资料维护、满意度回访与积分问题处理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 13);
INSERT INTO `users` VALUES (32, 'night_hu', 'H0204', '胡泽', 'hu.ze@smartminute.local', '13800002004', '8104', '夜班前台', '夜间接待', '全职', '夜班', '前台大堂', '2024-04-20', 6, '胡敏', '13900002004', '负责夜间入住、账务初核与突发客需处理', '$pbkdf2-sha256$29000$JETo/Z9T6v2fE6J0bg1BiA$jloYgwF8Qbz9K/scshqkKX6OsgO8gcvL5uQ69gyzU2Y', 1, 2);
INSERT INTO `users` VALUES (33, 'dash_manager', 'M001', '陈经理', 'dash_manager@smartminute.local', '1380000001', NULL, '运营经理', '运营经理', '正式', '综合班', '总经办', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 1);
INSERT INTO `users` VALUES (34, 'dash_front', 'F001', '李前台', 'dash_front@smartminute.local', '1380000001', NULL, '前厅主管', '前厅主管', '正式', '综合班', '前厅部', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 2);
INSERT INTO `users` VALUES (35, 'dash_room', 'R001', '赵客房', 'dash_room@smartminute.local', '1380000001', NULL, '客房领班', '客房领班', '正式', '综合班', '客房部', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 3);
INSERT INTO `users` VALUES (36, 'dash_food', 'D001', '周餐饮', 'dash_food@smartminute.local', '1380000001', NULL, '餐饮主管', '餐饮主管', '正式', '综合班', '餐饮部', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 4);
INSERT INTO `users` VALUES (37, 'dash_engineer', 'E001', '吴工程', 'dash_engineer@smartminute.local', '1380000001', NULL, '工程技工', '工程技工', '正式', '综合班', '工程部', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 19);
INSERT INTO `users` VALUES (38, 'dash_security', 'S001', '钱安保', 'dash_security@smartminute.local', '1380000001', NULL, '安保员', '安保员', '正式', '综合班', '安保部', NULL, NULL, NULL, NULL, NULL, '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', 1, 20);

SET FOREIGN_KEY_CHECKS = 1;

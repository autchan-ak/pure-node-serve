/*
 Navicat Premium Data Transfer

 Source Server         : 阿坤-pure-admin
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : 192.168.217.30:3306
 Source Schema         : pure-admin

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 06/03/2025 13:07:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for pure_depts
-- ----------------------------
DROP TABLE IF EXISTS `pure_depts`;
CREATE TABLE `pure_depts`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '上级部门ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部门名称',
  `leader` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部门负责人',
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部门电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部门邮箱',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态 0:禁用 1:启用',
  `remark` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_depts
-- ----------------------------
INSERT INTO `pure_depts` VALUES (1, 0, '顶级部门', '阿坤', '', '', 0, 1, '', '2024-10-20 01:49:34', '2024-10-21 09:31:30', NULL);
INSERT INTO `pure_depts` VALUES (2, 0, '顶级部门', '', '', '', 0, 0, '', '2024-10-20 01:49:54', '2024-10-20 16:54:09', NULL);
INSERT INTO `pure_depts` VALUES (3, 1, '测试', '', '', '', 0, 1, '', '2024-10-20 01:51:33', '2024-10-20 01:51:33', NULL);

-- ----------------------------
-- Table structure for pure_files
-- ----------------------------
DROP TABLE IF EXISTS `pure_files`;
CREATE TABLE `pure_files`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '上传用户',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件地址',
  `ext` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件后缀',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名称',
  `size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件大小',
  `hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '备注',
  `mimetype` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统附件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_files
-- ----------------------------
INSERT INTO `pure_files` VALUES ('22fc85e8-ffc9-4f1e-9083-00307b4989ab', '1', '/jpeg/2024-11-09/5475ae4c0663d675a43588c87f7e02ef.jpeg', 'jpeg', '巴旦木.jpeg', '12.91K', '908fd29bdaebba2ebc57525cdf8de56c3555caa52a28bf47520f636702c169ca', NULL, 'image/jpeg', '2024-11-09 20:01:06', NULL);
INSERT INTO `pure_files` VALUES ('51a94ee7-74ab-46ff-b7ab-7efa11a1889b', '1', '/mp3/2024-11-09/4aa0ece9b26595be7f54605d1c34af2b.mp3', 'mp3', '串烧歌曲.mp3', '2.56M', '84f83bae45fc5b8c17941aa06e3d0ba09d3f86d078d5dc480bae5e18f02656b4', NULL, 'audio/mpeg', '2024-11-09 19:55:26', NULL);
INSERT INTO `pure_files` VALUES ('8bd29d83-178d-4104-bed7-1d9785dde98d', '1', '/blob/2024-11-10/fa3ee94e087857775f6e1f60376fc22d.blob', 'blob', 'blob', '134.01K', 'b53f28250f356fee3ad1f213bd4d5376dbff9369e264d023e0783637598a6c63', NULL, 'image/png', '2024-11-10 21:05:07', NULL);
INSERT INTO `pure_files` VALUES ('c9656127-14c4-4ecd-8e1f-afe82bfc4039', '1', '/pdf/2024-11-09/ab08a30a83498f115bcad75c44495f5e.pdf', 'pdf', '腾讯云TCA认证-云架构.pdf', '588.21K', '7da54b52242736725fb5cc4b3a6114e87e20256495b22772e2fee2a72696cac8', NULL, 'application/pdf', '2024-11-09 19:55:58', NULL);
INSERT INTO `pure_files` VALUES ('fecfe124-626c-4e77-bc13-03a4a5f07fa6', '1', '/mp4/2024-11-09/5cc57ae61310ef3fbd6a02aed867926e.mp4', 'mp4', '令人羡慕的胸.mp4', '1.68M', '39b5157860399e7a17480fd3259c2d2a373d7f92a8386ff27b520dcbcf297c38', NULL, 'video/mp4', '2024-11-09 19:54:34', NULL);

-- ----------------------------
-- Table structure for pure_menus
-- ----------------------------
DROP TABLE IF EXISTS `pure_menus`;
CREATE TABLE `pure_menus`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu_type` int(1) NULL DEFAULT NULL COMMENT '菜单类型 0:菜单 1:iframe 2:外链 3:按钮',
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '父级ID',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单名称',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由名称',
  `path` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由路径',
  `component` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `rank` int(10) NULL DEFAULT NULL COMMENT '排序',
  `redirect` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '重定向路径',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `auths` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `extra_icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '右侧图标',
  `enter_transition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '进入动画',
  `leave_transition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '离开动画',
  `active_path` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '激活菜单',
  `frame_src` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'iframe路径',
  `frame_loading` tinyint(1) NULL DEFAULT NULL COMMENT '加载动画 0:开启 1:关闭',
  `show_link` tinyint(1) NULL DEFAULT NULL COMMENT '显示 0:开启 1:关闭',
  `show_parent` tinyint(1) NULL DEFAULT NULL COMMENT '显示父级 0:开启 1:关闭',
  `keep_alive` tinyint(1) NULL DEFAULT NULL COMMENT '缓存 0:开启 1:关闭',
  `hidden_tag` tinyint(1) NULL DEFAULT NULL COMMENT '隐藏标签 0:开启 1:关闭',
  `fixed_tag` tinyint(1) NULL DEFAULT NULL COMMENT '固定标签 0:开启 1:关闭',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_menus
-- ----------------------------
INSERT INTO `pure_menus` VALUES (1, 0, 0, '系统管理', 'SysManagement', 'system', '', 13, '', 'ri:settings-3-line', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 19:30:46', '2024-11-24 21:51:02', NULL);
INSERT INTO `pure_menus` VALUES (2, 0, 1, '用户管理', 'SystemUser', 'system/user/index', '', 99, '', 'ri:admin-line', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 19:33:06', '2024-10-22 18:20:49', NULL);
INSERT INTO `pure_menus` VALUES (3, 0, 1, '菜单管理', 'SystemMenu', '/system/menu/index', NULL, NULL, NULL, 'ep:menu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-19 19:33:41', '2024-10-19 19:33:43', NULL);
INSERT INTO `pure_menus` VALUES (4, 3, 2, '修改', '', '', '', 99, '', '', 'sys:user:edit', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 21:57:00', '2024-10-19 21:57:00', NULL);
INSERT INTO `pure_menus` VALUES (5, 3, 3, '修改', '', '', '', 99, '', '', 'sys:menu:edit', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 21:57:00', '2024-10-19 21:57:00', NULL);
INSERT INTO `pure_menus` VALUES (6, 3, 3, '新增', '', '', '', 99, '', '', 'sys:menu:add', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:07:35', '2024-10-19 22:07:35', NULL);
INSERT INTO `pure_menus` VALUES (7, 3, 3, '删除', '', '', '', 99, '', '', 'sys:menu:delete', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (8, 3, 2, '删除', '', '', '', 99, '', '', 'sys:user:delete', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (9, 3, 2, '新增', '', '', '', 99, '', '', 'sys:user:add', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:07:35', '2024-10-19 22:07:35', NULL);
INSERT INTO `pure_menus` VALUES (10, 0, 1, '角色管理', 'SystemRole', 'system/role/index', '', 99, '', 'ri:admin-fill', NULL, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-19 22:27:29', '2024-10-19 22:27:29', NULL);
INSERT INTO `pure_menus` VALUES (11, 3, 10, '删除', '', '', '', 99, '', '', 'sys:role:delete', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (12, 3, 10, '新增', '', '', '', 99, '', '', 'sys:role:add', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (13, 3, 10, '修改', '', '', '', 99, '', '', 'sys:role:edit', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (14, 0, 1, '部门管理', 'SystemDept', '/system/dept/index', NULL, 99, NULL, 'ri:git-branch-line', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-19 23:15:02', '2024-10-19 23:15:02', NULL);
INSERT INTO `pure_menus` VALUES (15, 3, 14, '删除', '', '', '', 99, '', '', 'sys:dept:delete', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (16, 3, 14, '新增', '', '', '', 99, '', '', 'sys:dept:add', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (17, 3, 14, '修改', '', '', '', 99, '', '', 'sys:dept:edit', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-19 22:09:23', '2024-10-19 22:14:24', NULL);
INSERT INTO `pure_menus` VALUES (18, 0, 0, '系统监控', 'PureMonitor', 'monitor', '', 11, '', 'ep:monitor', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-23 11:53:14', '2024-12-11 16:35:08', NULL);
INSERT INTO `pure_menus` VALUES (19, 0, 18, '登录日志', 'logs-login', 'monitor/logs/login/index', '/monitor/logs/login/index', 99, '', 'ri:window-line', '', NULL, '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-25 16:17:46', '2024-10-25 16:21:01', NULL);
INSERT INTO `pure_menus` VALUES (20, 0, 18, '在线用户', 'monitorOnlineUser', 'monitor/online/index', '', 99, '', 'ri:user-voice-line', '', 'svg-hot', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-25 16:33:00', '2024-10-25 16:34:54', NULL);
INSERT INTO `pure_menus` VALUES (21, 0, 18, '系统附件', 'system-files', 'monitor/files/index', '', 99, '', 'ep:files', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-25 16:34:43', '2024-10-29 15:31:16', NULL);
INSERT INTO `pure_menus` VALUES (22, 0, 18, '系统日志', 'logs-system', 'monitor/logs/system/index', '', 99, '', 'ri:file-search-line', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-25 16:35:50', '2024-10-25 16:35:50', NULL);
INSERT INTO `pure_menus` VALUES (23, 0, 18, '操作日志', 'logs-operation', 'monitor/logs/operation/index', '', 99, '', 'ri:history-fill', '', '', '', '', '', '', 1, 1, 0, 0, 0, 0, '2024-10-25 16:35:50', '2024-10-25 16:35:50', NULL);

-- ----------------------------
-- Table structure for pure_notices
-- ----------------------------
DROP TABLE IF EXISTS `pure_notices`;
CREATE TABLE `pure_notices`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `from_user` int(11) NOT NULL COMMENT '来自用户ID',
  `to_user` int(11) NOT NULL COMMENT '发送给用户ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息标题',
  `subtitle` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '消息副标题',
  `type` int(11) NOT NULL COMMENT '消息分类 1:通知 2:消息 3:待办',
  `status` int(11) NULL DEFAULT 0 COMMENT '消息类型 0:primary 1:success 2:warning 3:info 4:danger',
  `content` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '消息内容',
  `read` tinyint(1) NULL DEFAULT 0 COMMENT '是否已读 0:未读 1:已读',
  `spare1` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备用字段',
  `spare2` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备用字段',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '消息通知表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_notices
-- ----------------------------
INSERT INTO `pure_notices` VALUES (1, 2, 1, '跳转至Gitee', NULL, 1, 0, NULL, 1, NULL, NULL, 'https://gitee.com/', '2024-11-04 09:23:19', '2024-11-04 09:23:22', '2024-12-16 00:25:45');
INSERT INTO `pure_notices` VALUES (2, 2, 1, '超多文本的消息', NULL, 2, 0, '请将鼠标移动到此处，以便测试超长的消息在此处将如何处理。本例中设置的描述最大行数为2，超过2行的描述内容将被省略并且可以通过tooltip查看完整内容', 1, NULL, NULL, NULL, '2024-11-04 09:23:19', '2024-11-04 09:23:22', '2024-12-16 00:25:51');
INSERT INTO `pure_notices` VALUES (3, 2, 1, '啥也不是33', NULL, 1, 0, NULL, 1, NULL, NULL, NULL, '2024-11-04 09:23:19', '2024-11-04 09:23:22', NULL);
INSERT INTO `pure_notices` VALUES (4, 2, 1, '新功能开发', '进行中', 2, 0, '请将鼠标移动到此处，以便测试超长的消息在此处将如何处理。本例中设置的描述最大行数为2，超过2行的描述内容将被省略并且可以通过tooltip查看完整内容', 0, NULL, NULL, NULL, '2024-11-04 09:23:19', '2024-11-04 09:23:22', NULL);
INSERT INTO `pure_notices` VALUES (5, 1, 2, '啥也不是55', NULL, 2, 0, NULL, 0, NULL, NULL, NULL, '2024-11-04 09:23:19', '2024-11-04 09:23:22', NULL);
INSERT INTO `pure_notices` VALUES (6, 2, 1, '啥也不是66', NULL, 2, 0, NULL, 1, NULL, NULL, NULL, '2024-11-09 09:23:19', '2024-11-04 09:23:22', NULL);

-- ----------------------------
-- Table structure for pure_role_menus
-- ----------------------------
DROP TABLE IF EXISTS `pure_role_menus`;
CREATE TABLE `pure_role_menus`  (
  `role_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE,
  UNIQUE INDEX `pure_role_menus_menu_id_role_id_unique`(`role_id`, `menu_id`) USING BTREE,
  INDEX `menu_id`(`menu_id`) USING BTREE,
  CONSTRAINT `pure_role_menus_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `pure_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pure_role_menus_ibfk_2` FOREIGN KEY (`menu_id`) REFERENCES `pure_menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色-菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_role_menus
-- ----------------------------
INSERT INTO `pure_role_menus` VALUES (1, 1);
INSERT INTO `pure_role_menus` VALUES (1, 2);
INSERT INTO `pure_role_menus` VALUES (1, 3);
INSERT INTO `pure_role_menus` VALUES (1, 4);
INSERT INTO `pure_role_menus` VALUES (1, 5);
INSERT INTO `pure_role_menus` VALUES (1, 6);
INSERT INTO `pure_role_menus` VALUES (1, 7);
INSERT INTO `pure_role_menus` VALUES (1, 8);
INSERT INTO `pure_role_menus` VALUES (1, 9);
INSERT INTO `pure_role_menus` VALUES (1, 10);
INSERT INTO `pure_role_menus` VALUES (1, 11);
INSERT INTO `pure_role_menus` VALUES (1, 12);
INSERT INTO `pure_role_menus` VALUES (1, 13);
INSERT INTO `pure_role_menus` VALUES (1, 14);
INSERT INTO `pure_role_menus` VALUES (1, 15);
INSERT INTO `pure_role_menus` VALUES (1, 16);
INSERT INTO `pure_role_menus` VALUES (1, 17);
INSERT INTO `pure_role_menus` VALUES (1, 18);
INSERT INTO `pure_role_menus` VALUES (1, 19);
INSERT INTO `pure_role_menus` VALUES (1, 20);
INSERT INTO `pure_role_menus` VALUES (1, 21);
INSERT INTO `pure_role_menus` VALUES (1, 22);
INSERT INTO `pure_role_menus` VALUES (1, 23);

-- ----------------------------
-- Table structure for pure_roles
-- ----------------------------
DROP TABLE IF EXISTS `pure_roles`;
CREATE TABLE `pure_roles`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色标识',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态 0:禁用 1:启用',
  `remark` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_roles
-- ----------------------------
INSERT INTO `pure_roles` VALUES (1, '超级管理员', 'admin', 1, '超级管理员拥有最高权限', '2024-10-01 23:16:33', '2024-10-25 22:54:07', NULL);
INSERT INTO `pure_roles` VALUES (2, '测试', 'test', 0, '', '2024-10-20 16:04:12', '2024-10-20 16:04:12', NULL);

-- ----------------------------
-- Table structure for pure_user_depts
-- ----------------------------
DROP TABLE IF EXISTS `pure_user_depts`;
CREATE TABLE `pure_user_depts`  (
  `user_id` int(11) NOT NULL,
  `dept_id` int(11) NOT NULL,
  PRIMARY KEY (`user_id`, `dept_id`) USING BTREE,
  UNIQUE INDEX `pure_user_depts_dept_id_user_id_unique`(`user_id`, `dept_id`) USING BTREE,
  INDEX `dept_id`(`dept_id`) USING BTREE,
  CONSTRAINT `pure_user_depts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `pure_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pure_user_depts_ibfk_2` FOREIGN KEY (`dept_id`) REFERENCES `pure_depts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户-部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_user_depts
-- ----------------------------
INSERT INTO `pure_user_depts` VALUES (1, 1);
INSERT INTO `pure_user_depts` VALUES (3, 1);
INSERT INTO `pure_user_depts` VALUES (2, 3);

-- ----------------------------
-- Table structure for pure_user_roles
-- ----------------------------
DROP TABLE IF EXISTS `pure_user_roles`;
CREATE TABLE `pure_user_roles`  (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE,
  UNIQUE INDEX `pure_user_roles_role_id_user_id_unique`(`user_id`, `role_id`) USING BTREE,
  INDEX `role_id`(`role_id`) USING BTREE,
  CONSTRAINT `pure_user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `pure_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pure_user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `pure_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户-角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_user_roles
-- ----------------------------
INSERT INTO `pure_user_roles` VALUES (1, 1);
INSERT INTO `pure_user_roles` VALUES (1, 2);
INSERT INTO `pure_user_roles` VALUES (3, 2);

-- ----------------------------
-- Table structure for pure_users
-- ----------------------------
DROP TABLE IF EXISTS `pure_users`;
CREATE TABLE `pure_users`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '账号',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'https://avatars.githubusercontent.com/u/44761321' COMMENT '头像',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `sex` int(11) NULL DEFAULT NULL COMMENT '性别 0:女 1:男',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态 0:禁用 1:启用',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `remark` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pure_users
-- ----------------------------
INSERT INTO `pure_users` VALUES (1, 'admin', '管理员', 'http://127.0.0.1:30001/api/public/v1/getFiles?id=8bd29d83-178d-4104-bed7-1d9785dde98d', '13333333333', 'autchan@163.com', 1, 1, '53ef23c5893678ec42a554d4e79e34d4', '', '我就是我，不一样的烟火~~', '2024-10-20 03:41:08', '2024-12-14 00:07:31', NULL);
INSERT INTO `pure_users` VALUES (2, 'common', '普通用户', 'https://avatars.githubusercontent.com/u/44761321', '', '', 0, 1, '067ba2d03635cb83464bdf10a0b0619f', '', NULL, '2024-10-20 03:47:38', '2024-10-23 09:32:07', NULL);
INSERT INTO `pure_users` VALUES (3, 'test', '测试', 'https://avatars.githubusercontent.com/u/44761321', '', '', 0, 1, 'c321e679ca7adc32afeae1c2f1e04501', '', NULL, '2024-10-26 18:21:33', '2024-10-26 18:31:15', NULL);

SET FOREIGN_KEY_CHECKS = 1;

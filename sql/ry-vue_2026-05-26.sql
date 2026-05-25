# ************************************************************
# Sequel Ace SQL dump
# 版本号： 20100
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# 主机: localhost (MySQL 9.6.0)
# 数据库: ry-vue
# 生成时间: 2026-05-25 17:11:17 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# 转储表 gen_table
# ------------------------------------------------------------

DROP TABLE IF EXISTS `gen_table`;

CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能作者',
  `form_col_num` int DEFAULT '1' COMMENT '表单布局（单列 双列 三列）',
  `gen_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表';



# 转储表 gen_table_column
# ------------------------------------------------------------

DROP TABLE IF EXISTS `gen_table_column`;

CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表字段';



# 转储表 ht_customer
# ------------------------------------------------------------

DROP TABLE IF EXISTS `ht_customer`;

CREATE TABLE `ht_customer` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户ID',
  `customer_name` varchar(50) DEFAULT NULL COMMENT '客户姓名',
  `customer_phone` varchar(20) DEFAULT NULL COMMENT '客户电话',
  `customer_address` varchar(255) DEFAULT NULL COMMENT '客户地址',
  `customer_type` varchar(20) DEFAULT NULL COMMENT '客户类型（装修公司/散户/门市/其他）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0正常 1删除）',
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客户信息表';

LOCK TABLES `ht_customer` WRITE;
/*!40000 ALTER TABLE `ht_customer` DISABLE KEYS */;

INSERT INTO `ht_customer` (`customer_id`, `customer_name`, `customer_phone`, `customer_address`, `customer_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`, `del_flag`)
VALUES
	(100,'名舍装饰','188888888888','城南体育场旁边','装修公司','','2026-05-26 00:12:21','',NULL,'蒋云','0'),
	(101,'巧斧整装','199999999999','山阳大道1号','装修公司','','2026-05-26 00:40:34','',NULL,'巧斧','0');

/*!40000 ALTER TABLE `ht_customer` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 ht_order_item
# ------------------------------------------------------------

DROP TABLE IF EXISTS `ht_order_item`;

CREATE TABLE `ht_order_item` (
  `item_id` bigint NOT NULL AUTO_INCREMENT COMMENT '子项ID',
  `order_no` varchar(50) DEFAULT NULL COMMENT '订单编号',
  `item_type` varchar(20) DEFAULT NULL COMMENT '子项类型（产品订单/其他订单）',
  `product_type` varchar(50) DEFAULT NULL COMMENT '产品类型',
  `model` varchar(100) DEFAULT NULL COMMENT '产品型号',
  `price_unit` varchar(20) DEFAULT NULL COMMENT '计价方式',
  `price` decimal(10,2) DEFAULT NULL COMMENT '单价',
  `quantity` int DEFAULT NULL COMMENT '数量',
  `total_price` decimal(12,2) DEFAULT NULL COMMENT '小计',
  `location` varchar(100) DEFAULT NULL COMMENT '安装位置',
  `width` varchar(20) DEFAULT NULL COMMENT '宽度（mm）',
  `height` varchar(20) DEFAULT NULL COMMENT '高度（mm）',
  `wall_thickness` varchar(20) DEFAULT NULL COMMENT '墙厚（mm）',
  `ym_track_type` varchar(50) DEFAULT NULL COMMENT '移门轨道类型',
  `ym_panel_count` varchar(50) DEFAULT NULL COMMENT '移门扇数',
  `ym_color` varchar(50) DEFAULT NULL COMMENT '移门颜色',
  `ym_glass_type` varchar(100) DEFAULT NULL COMMENT '移门玻璃类型',
  `pkm_cover_type` varchar(50) DEFAULT NULL COMMENT '平开门包套类型',
  `pkm_color` varchar(50) DEFAULT NULL COMMENT '平开门颜色',
  `pkm_glass_type` varchar(100) DEFAULT NULL COMMENT '平开门玻璃类型',
  `ly_shape` varchar(50) DEFAULT NULL COMMENT '淋浴房形状',
  `ly_color` varchar(50) DEFAULT NULL COMMENT '淋浴房颜色',
  `ly_glass_type` varchar(100) DEFAULT NULL COMMENT '淋浴房玻璃类型',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0正常 1删除）',
  PRIMARY KEY (`item_id`),
  KEY `idx_order_no` (`order_no`),
  KEY `idx_product_type` (`product_type`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单子项表';



# 转储表 ht_product_price
# ------------------------------------------------------------

DROP TABLE IF EXISTS `ht_product_price`;

CREATE TABLE `ht_product_price` (
  `price_id` bigint NOT NULL AUTO_INCREMENT COMMENT '价格ID',
  `product_type` varchar(50) DEFAULT NULL COMMENT '产品类型（移门/平开门/淋浴房）',
  `customer_id` bigint DEFAULT NULL COMMENT '客户ID，为空则为默认价格',
  `model` varchar(100) DEFAULT NULL COMMENT '产品型号',
  `price_unit` varchar(20) DEFAULT NULL COMMENT '计价方式（按平方/按套）',
  `unit_price` decimal(10,2) DEFAULT NULL COMMENT '单价',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0正常 1删除）',
  PRIMARY KEY (`price_id`),
  KEY `idx_product_type` (`product_type`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_model` (`model`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='产品价格表';

LOCK TABLES `ht_product_price` WRITE;
/*!40000 ALTER TABLE `ht_product_price` DISABLE KEYS */;

INSERT INTO `ht_product_price` (`price_id`, `product_type`, `customer_id`, `model`, `price_unit`, `unit_price`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`, `del_flag`)
VALUES
	(100,'移门',101,'16*40-地轨-两扇','按平方',280.00,'','2026-05-26 00:42:17','',NULL,'暂无','0'),
	(101,'平开门',100,'16*40-复古平开门','按套',1300.00,'','2026-05-26 00:43:44','','2026-05-26 00:59:28','复古平开门','0'),
	(102,'淋浴房',100,'圆弧','按套',880.00,'','2026-05-26 00:59:49','',NULL,NULL,'0'),
	(103,'移门',NULL,'16*40-地轨-两扇','按平方',260.00,'','2026-05-26 01:06:16','',NULL,NULL,'0');

/*!40000 ALTER TABLE `ht_product_price` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 ht_sale_order
# ------------------------------------------------------------

DROP TABLE IF EXISTS `ht_sale_order`;

CREATE TABLE `ht_sale_order` (
  `sale_order_id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(50) DEFAULT NULL COMMENT '订单编号',
  `customer_id` bigint DEFAULT NULL COMMENT '客户ID',
  `customer_name` varchar(50) DEFAULT NULL COMMENT '客户名称',
  `customer_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `address` varchar(255) DEFAULT NULL COMMENT '安装地址',
  `total_amount` decimal(12,2) DEFAULT NULL COMMENT '合计金额',
  `status` varchar(20) DEFAULT NULL COMMENT '订单状态',
  `confirm_time` datetime DEFAULT NULL COMMENT '确认时间',
  `deposit` decimal(12,2) DEFAULT '0.00' COMMENT '定金（预留）',
  `balance` decimal(12,2) DEFAULT '0.00' COMMENT '尾款（预留）',
  `remaining` decimal(12,2) DEFAULT '0.00' COMMENT '剩余金额（预留）',
  `payment_images` varchar(500) DEFAULT NULL COMMENT '支付截图（预留）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0正常 1删除）',
  PRIMARY KEY (`sale_order_id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_status` (`status`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='销售订单表';

LOCK TABLES `ht_sale_order` WRITE;
/*!40000 ALTER TABLE `ht_sale_order` DISABLE KEYS */;

INSERT INTO `ht_sale_order` (`sale_order_id`, `order_no`, `customer_id`, `customer_name`, `customer_phone`, `address`, `total_amount`, `status`, `confirm_time`, `deposit`, `balance`, `remaining`, `payment_images`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`, `del_flag`)
VALUES
	(100,'SO20260526005101',NULL,'1',NULL,NULL,0.00,'已取消',NULL,0.00,0.00,0.00,NULL,'','2026-05-26 00:51:02','','2026-05-26 00:51:25',NULL,'1'),
	(101,'SO20260526005102',NULL,'1',NULL,NULL,0.00,'已取消',NULL,0.00,0.00,0.00,NULL,'','2026-05-26 00:51:03','','2026-05-26 00:51:21',NULL,'1');

/*!40000 ALTER TABLE `ht_sale_order` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_config
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_config`;

CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参数配置表';

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;

INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'主框架页-默认皮肤样式名称','sys.index.skinName','skin-blue','Y','admin','2026-05-10 00:05:51','',NULL,'蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),
	(2,'用户管理-账号初始密码','sys.user.initPassword','123456','Y','admin','2026-05-10 00:05:51','',NULL,'初始化密码 123456'),
	(3,'主框架页-侧边栏主题','sys.index.sideTheme','theme-dark','Y','admin','2026-05-10 00:05:51','',NULL,'深色主题theme-dark，浅色主题theme-light'),
	(4,'账号自助-验证码开关','sys.account.captchaEnabled','false','Y','admin','2026-05-10 00:05:51','admin','2026-05-25 22:58:28','是否开启验证码功能（true开启，false关闭）'),
	(5,'账号自助-是否开启用户注册功能','sys.account.registerUser','false','Y','admin','2026-05-10 00:05:51','',NULL,'是否开启注册用户功能（true开启，false关闭）'),
	(6,'用户登录-黑名单列表','sys.login.blackIPList','','Y','admin','2026-05-10 00:05:51','',NULL,'设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）'),
	(7,'用户管理-初始密码修改策略','sys.account.initPasswordModify','1','Y','admin','2026-05-10 00:05:51','',NULL,'0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框'),
	(8,'用户管理-账号密码更新周期','sys.account.passwordValidateDays','0','Y','admin','2026-05-10 00:05:51','',NULL,'密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框'),
	(9,'用户管理-密码字符范围','sys.account.chrtype','0','Y','admin','2026-05-10 00:05:51','',NULL,'默认任意字符范围，0任意（密码可以输入任意字符），1数字（密码只能为0-9数字），2英文字母（密码只能为a-z和A-Z字母），3字母和数字（密码必须包含字母，数字）,4字母数字和特殊字符（目前支持的特殊字符包括：~!@#$%^&*()-=_+）');

/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_dept
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dept`;

CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门表';

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;

INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`)
VALUES
	(100,0,'0','若依科技',0,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(101,100,'0,100','深圳总公司',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(102,100,'0,100','长沙分公司',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(103,101,'0,100,101','研发部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(104,101,'0,100,101','市场部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(105,101,'0,100,101','测试部门',3,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(106,101,'0,100,101','财务部门',4,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(107,101,'0,100,101','运维部门',5,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(108,102,'0,100,102','市场部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL),
	(109,102,'0,100,102','财务部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-05-10 00:05:51','',NULL);

/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_dict_data
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dict_data`;

CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典数据表';

LOCK TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;

INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,1,'男','0','sys_user_sex','','','Y','0','admin','2026-05-10 00:05:51','',NULL,'性别男'),
	(2,2,'女','1','sys_user_sex','','','N','0','admin','2026-05-10 00:05:51','',NULL,'性别女'),
	(3,3,'未知','2','sys_user_sex','','','N','0','admin','2026-05-10 00:05:51','',NULL,'性别未知'),
	(4,1,'显示','0','sys_show_hide','','primary','Y','0','admin','2026-05-10 00:05:51','',NULL,'显示菜单'),
	(5,2,'隐藏','1','sys_show_hide','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'隐藏菜单'),
	(6,1,'正常','0','sys_normal_disable','','primary','Y','0','admin','2026-05-10 00:05:51','',NULL,'正常状态'),
	(7,2,'停用','1','sys_normal_disable','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'停用状态'),
	(8,1,'正常','0','sys_job_status','','primary','Y','0','admin','2026-05-10 00:05:51','',NULL,'正常状态'),
	(9,2,'暂停','1','sys_job_status','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'停用状态'),
	(10,1,'默认','DEFAULT','sys_job_group','','','Y','0','admin','2026-05-10 00:05:51','',NULL,'默认分组'),
	(11,2,'系统','SYSTEM','sys_job_group','','','N','0','admin','2026-05-10 00:05:51','',NULL,'系统分组'),
	(12,1,'是','Y','sys_yes_no','','primary','Y','0','admin','2026-05-10 00:05:51','',NULL,'系统默认是'),
	(13,2,'否','N','sys_yes_no','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'系统默认否'),
	(14,1,'通知','1','sys_notice_type','','warning','Y','0','admin','2026-05-10 00:05:51','',NULL,'通知'),
	(15,2,'公告','2','sys_notice_type','','success','N','0','admin','2026-05-10 00:05:51','',NULL,'公告'),
	(16,1,'正常','0','sys_notice_status','','primary','Y','0','admin','2026-05-10 00:05:51','',NULL,'正常状态'),
	(17,2,'关闭','1','sys_notice_status','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'关闭状态'),
	(18,99,'其他','0','sys_oper_type','','info','N','0','admin','2026-05-10 00:05:51','',NULL,'其他操作'),
	(19,1,'新增','1','sys_oper_type','','info','N','0','admin','2026-05-10 00:05:51','',NULL,'新增操作'),
	(20,2,'修改','2','sys_oper_type','','info','N','0','admin','2026-05-10 00:05:51','',NULL,'修改操作'),
	(21,3,'删除','3','sys_oper_type','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'删除操作'),
	(22,4,'授权','4','sys_oper_type','','primary','N','0','admin','2026-05-10 00:05:51','',NULL,'授权操作'),
	(23,5,'导出','5','sys_oper_type','','warning','N','0','admin','2026-05-10 00:05:51','',NULL,'导出操作'),
	(24,6,'导入','6','sys_oper_type','','warning','N','0','admin','2026-05-10 00:05:51','',NULL,'导入操作'),
	(25,7,'强退','7','sys_oper_type','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'强退操作'),
	(26,8,'生成代码','8','sys_oper_type','','warning','N','0','admin','2026-05-10 00:05:51','',NULL,'生成操作'),
	(27,9,'清空数据','9','sys_oper_type','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'清空操作'),
	(28,1,'成功','0','sys_common_status','','primary','N','0','admin','2026-05-10 00:05:51','',NULL,'正常状态'),
	(29,2,'失败','1','sys_common_status','','danger','N','0','admin','2026-05-10 00:05:51','',NULL,'停用状态'),
	(100,1,'移门','移门','ht_product_type','','primary','Y','0','admin','2026-05-25 22:07:27','',NULL,'移门产品'),
	(101,2,'平开门','平开门','ht_product_type','','success','N','0','admin','2026-05-25 22:07:27','',NULL,'平开门产品'),
	(102,3,'淋浴房','淋浴房','ht_product_type','','warning','N','0','admin','2026-05-25 22:07:27','',NULL,'淋浴房产品'),
	(103,1,'待确认','待确认','ht_order_status','','default','Y','0','admin','2026-05-25 22:07:27','',NULL,'初始状态'),
	(104,2,'已确认','已确认','ht_order_status','','primary','N','0','admin','2026-05-25 22:07:27','',NULL,'已确认'),
	(105,3,'生产中','生产中','ht_order_status','','info','N','0','admin','2026-05-25 22:07:27','',NULL,'生产中'),
	(106,4,'待安装','待安装','ht_order_status','','warning','N','0','admin','2026-05-25 22:07:27','',NULL,'待安装'),
	(107,5,'已完成','已完成','ht_order_status','','success','N','0','admin','2026-05-25 22:07:27','',NULL,'已完成'),
	(108,6,'已取消','已取消','ht_order_status','','danger','N','0','admin','2026-05-25 22:07:27','',NULL,'已取消'),
	(109,1,'按平方','按平方','ht_price_unit','','primary','Y','0','admin','2026-05-25 22:07:27','',NULL,'按平方计价'),
	(110,2,'按套','按套','ht_price_unit','','success','N','0','admin','2026-05-25 22:07:27','',NULL,'按套计价'),
	(121,1,'装修公司','装修公司','ht_customer_type','','default','N','0','admin','2026-05-25 23:56:15','',NULL,'装修公司'),
	(122,2,'散户','散户','ht_customer_type','','default','N','0','admin','2026-05-25 23:56:15','',NULL,'散户');

/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_dict_type
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dict_type`;

CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典类型表';

LOCK TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;

INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'用户性别','sys_user_sex','0','admin','2026-05-10 00:05:51','',NULL,'用户性别列表'),
	(2,'菜单状态','sys_show_hide','0','admin','2026-05-10 00:05:51','',NULL,'菜单状态列表'),
	(3,'系统开关','sys_normal_disable','0','admin','2026-05-10 00:05:51','',NULL,'系统开关列表'),
	(4,'任务状态','sys_job_status','0','admin','2026-05-10 00:05:51','',NULL,'任务状态列表'),
	(5,'任务分组','sys_job_group','0','admin','2026-05-10 00:05:51','',NULL,'任务分组列表'),
	(6,'系统是否','sys_yes_no','0','admin','2026-05-10 00:05:51','',NULL,'系统是否列表'),
	(7,'通知类型','sys_notice_type','0','admin','2026-05-10 00:05:51','',NULL,'通知类型列表'),
	(8,'通知状态','sys_notice_status','0','admin','2026-05-10 00:05:51','',NULL,'通知状态列表'),
	(9,'操作类型','sys_oper_type','0','admin','2026-05-10 00:05:51','',NULL,'操作类型列表'),
	(10,'系统状态','sys_common_status','0','admin','2026-05-10 00:05:51','',NULL,'登录状态列表'),
	(120,'客户类型','ht_customer_type','0','admin','2026-05-25 23:55:43','',NULL,'客户类型字典'),
	(121,'产品类型','ht_product_type','0','admin','2026-05-26 00:16:45','',NULL,'产品类型字典'),
	(122,'订单状态','ht_order_status','0','admin','2026-05-26 00:07:08','',NULL,'订单状态字典'),
	(123,'计价方式','ht_price_unit','0','admin','2026-05-26 00:07:09','',NULL,'计价方式字典');

/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_job
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_job`;

CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度表';

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;

INSERT INTO `sys_job` (`job_id`, `job_name`, `job_group`, `invoke_target`, `cron_expression`, `misfire_policy`, `concurrent`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'系统默认（无参）','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1','admin','2026-05-10 00:05:51','',NULL,''),
	(2,'系统默认（有参）','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1','admin','2026-05-10 00:05:51','',NULL,''),
	(3,'系统默认（多参）','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1','admin','2026-05-10 00:05:51','',NULL,'');

/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_job_log
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_job_log`;

CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `start_time` datetime DEFAULT NULL COMMENT '执行开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '执行结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度日志表';



# 转储表 sys_logininfor
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_logininfor`;

CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`),
  KEY `idx_sys_logininfor_s` (`status`),
  KEY `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统访问记录';

LOCK TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;

INSERT INTO `sys_logininfor` (`info_id`, `user_name`, `ipaddr`, `login_location`, `browser`, `os`, `status`, `msg`, `login_time`)
VALUES
	(100,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-10 00:26:53'),
	(101,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-10 01:04:56'),
	(102,'admin','127.0.0.1','内网IP','TraeCN 1.107.1','Mac OS 10.15.7','1','验证码错误','2026-05-10 02:00:14'),
	(103,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-10 02:00:14'),
	(104,'admin','127.0.0.1','内网IP','TraeCN 1.107.1','Mac OS 10.15.7','0','登录成功','2026-05-10 02:00:21'),
	(105,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','1','验证码错误','2026-05-10 22:46:18'),
	(106,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-10 22:46:25'),
	(107,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 22:19:36'),
	(108,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 22:24:34'),
	(109,'admin','127.0.0.1','内网IP','Curl 8.7.1','','1','验证码已失效','2026-05-25 22:27:22'),
	(110,'admin','127.0.0.1','内网IP','Curl 8.7.1','','1','验证码错误','2026-05-25 22:27:36'),
	(111,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 22:56:41'),
	(112,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 22:56:56'),
	(113,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','退出成功','2026-05-25 22:58:34'),
	(114,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 22:58:41'),
	(115,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-25 23:11:39'),
	(116,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','退出成功','2026-05-25 23:11:39'),
	(117,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','退出成功','2026-05-26 00:03:01'),
	(118,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-26 00:03:01'),
	(119,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','登录成功','2026-05-26 00:49:26'),
	(120,'admin','127.0.0.1','内网IP','Chrome 147','Mac OS >=10.15.7','0','退出成功','2026-05-26 00:49:26');

/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_menu
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_menu`;

CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由名称',
  `is_frame` int DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2027 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;

INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'系统管理',0,1,'system',NULL,'','',1,0,'M','0','0','','system','admin','2026-05-10 00:05:51','',NULL,'系统管理目录'),
	(2,'系统监控',0,2,'monitor',NULL,'','',1,0,'M','0','0','','monitor','admin','2026-05-10 00:05:51','',NULL,'系统监控目录'),
	(3,'系统工具',0,3,'tool',NULL,'','',1,0,'M','0','0','','tool','admin','2026-05-10 00:05:51','',NULL,'系统工具目录'),
	(4,'若依官网',0,4,'http://ruoyi.vip',NULL,'','',0,0,'M','0','0','','guide','admin','2026-05-10 00:05:51','',NULL,'若依官网地址'),
	(100,'用户管理',1,1,'user','system/user/index','','',1,0,'C','0','0','system:user:list','user','admin','2026-05-10 00:05:51','',NULL,'用户管理菜单'),
	(101,'角色管理',1,2,'role','system/role/index','','',1,0,'C','0','0','system:role:list','peoples','admin','2026-05-10 00:05:51','',NULL,'角色管理菜单'),
	(102,'菜单管理',1,3,'menu','system/menu/index','','',1,0,'C','0','0','system:menu:list','tree-table','admin','2026-05-10 00:05:51','',NULL,'菜单管理菜单'),
	(103,'部门管理',1,4,'dept','system/dept/index','','',1,0,'C','0','0','system:dept:list','tree','admin','2026-05-10 00:05:51','',NULL,'部门管理菜单'),
	(104,'岗位管理',1,5,'post','system/post/index','','',1,0,'C','0','0','system:post:list','post','admin','2026-05-10 00:05:51','',NULL,'岗位管理菜单'),
	(105,'字典管理',1,6,'dict','system/dict/index','','',1,0,'C','0','0','system:dict:list','dict','admin','2026-05-10 00:05:51','',NULL,'字典管理菜单'),
	(106,'参数设置',1,7,'config','system/config/index','','',1,0,'C','0','0','system:config:list','edit','admin','2026-05-10 00:05:51','',NULL,'参数设置菜单'),
	(107,'通知公告',1,8,'notice','system/notice/index','','',1,0,'C','0','0','system:notice:list','message','admin','2026-05-10 00:05:51','',NULL,'通知公告菜单'),
	(108,'日志管理',1,9,'log','','','',1,0,'M','0','0','','log','admin','2026-05-10 00:05:51','',NULL,'日志管理菜单'),
	(109,'在线用户',2,1,'online','monitor/online/index','','',1,0,'C','0','0','monitor:online:list','online','admin','2026-05-10 00:05:51','',NULL,'在线用户菜单'),
	(110,'定时任务',2,2,'job','monitor/job/index','','',1,0,'C','0','0','monitor:job:list','job','admin','2026-05-10 00:05:51','',NULL,'定时任务菜单'),
	(111,'数据监控',2,3,'druid','monitor/druid/index','','',1,0,'C','0','0','monitor:druid:list','druid','admin','2026-05-10 00:05:51','',NULL,'数据监控菜单'),
	(112,'服务监控',2,4,'server','monitor/server/index','','',1,0,'C','0','0','monitor:server:list','server','admin','2026-05-10 00:05:51','',NULL,'服务监控菜单'),
	(113,'缓存监控',2,5,'cache','monitor/cache/index','','',1,0,'C','0','0','monitor:cache:list','redis','admin','2026-05-10 00:05:51','',NULL,'缓存监控菜单'),
	(114,'缓存列表',2,6,'cacheList','monitor/cache/list','','',1,0,'C','0','0','monitor:cache:list','redis-list','admin','2026-05-10 00:05:51','',NULL,'缓存列表菜单'),
	(115,'表单构建',3,1,'build','tool/build/index','','',1,0,'C','0','0','tool:build:list','build','admin','2026-05-10 00:05:51','',NULL,'表单构建菜单'),
	(116,'代码生成',3,2,'gen','tool/gen/index','','',1,0,'C','0','0','tool:gen:list','code','admin','2026-05-10 00:05:51','',NULL,'代码生成菜单'),
	(117,'系统接口',3,3,'swagger','tool/swagger/index','','',1,0,'C','0','0','tool:swagger:list','swagger','admin','2026-05-10 00:05:51','',NULL,'系统接口菜单'),
	(500,'操作日志',108,1,'operlog','monitor/operlog/index','','',1,0,'C','0','0','monitor:operlog:list','form','admin','2026-05-10 00:05:51','',NULL,'操作日志菜单'),
	(501,'登录日志',108,2,'logininfor','monitor/logininfor/index','','',1,0,'C','0','0','monitor:logininfor:list','logininfor','admin','2026-05-10 00:05:51','',NULL,'登录日志菜单'),
	(1000,'用户查询',100,1,'','','','',1,0,'F','0','0','system:user:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1001,'用户新增',100,2,'','','','',1,0,'F','0','0','system:user:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1002,'用户修改',100,3,'','','','',1,0,'F','0','0','system:user:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1003,'用户删除',100,4,'','','','',1,0,'F','0','0','system:user:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1004,'用户导出',100,5,'','','','',1,0,'F','0','0','system:user:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1005,'用户导入',100,6,'','','','',1,0,'F','0','0','system:user:import','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1006,'重置密码',100,7,'','','','',1,0,'F','0','0','system:user:resetPwd','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1007,'角色查询',101,1,'','','','',1,0,'F','0','0','system:role:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1008,'角色新增',101,2,'','','','',1,0,'F','0','0','system:role:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1009,'角色修改',101,3,'','','','',1,0,'F','0','0','system:role:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1010,'角色删除',101,4,'','','','',1,0,'F','0','0','system:role:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1011,'角色导出',101,5,'','','','',1,0,'F','0','0','system:role:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1012,'菜单查询',102,1,'','','','',1,0,'F','0','0','system:menu:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1013,'菜单新增',102,2,'','','','',1,0,'F','0','0','system:menu:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1014,'菜单修改',102,3,'','','','',1,0,'F','0','0','system:menu:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1015,'菜单删除',102,4,'','','','',1,0,'F','0','0','system:menu:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1016,'部门查询',103,1,'','','','',1,0,'F','0','0','system:dept:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1017,'部门新增',103,2,'','','','',1,0,'F','0','0','system:dept:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1018,'部门修改',103,3,'','','','',1,0,'F','0','0','system:dept:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1019,'部门删除',103,4,'','','','',1,0,'F','0','0','system:dept:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1020,'岗位查询',104,1,'','','','',1,0,'F','0','0','system:post:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1021,'岗位新增',104,2,'','','','',1,0,'F','0','0','system:post:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1022,'岗位修改',104,3,'','','','',1,0,'F','0','0','system:post:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1023,'岗位删除',104,4,'','','','',1,0,'F','0','0','system:post:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1024,'岗位导出',104,5,'','','','',1,0,'F','0','0','system:post:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1025,'字典查询',105,1,'#','','','',1,0,'F','0','0','system:dict:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1026,'字典新增',105,2,'#','','','',1,0,'F','0','0','system:dict:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1027,'字典修改',105,3,'#','','','',1,0,'F','0','0','system:dict:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1028,'字典删除',105,4,'#','','','',1,0,'F','0','0','system:dict:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1029,'字典导出',105,5,'#','','','',1,0,'F','0','0','system:dict:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1030,'参数查询',106,1,'#','','','',1,0,'F','0','0','system:config:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1031,'参数新增',106,2,'#','','','',1,0,'F','0','0','system:config:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1032,'参数修改',106,3,'#','','','',1,0,'F','0','0','system:config:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1033,'参数删除',106,4,'#','','','',1,0,'F','0','0','system:config:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1034,'参数导出',106,5,'#','','','',1,0,'F','0','0','system:config:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1035,'公告查询',107,1,'#','','','',1,0,'F','0','0','system:notice:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1036,'公告新增',107,2,'#','','','',1,0,'F','0','0','system:notice:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1037,'公告修改',107,3,'#','','','',1,0,'F','0','0','system:notice:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1038,'公告删除',107,4,'#','','','',1,0,'F','0','0','system:notice:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1039,'操作查询',500,1,'#','','','',1,0,'F','0','0','monitor:operlog:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1040,'操作删除',500,2,'#','','','',1,0,'F','0','0','monitor:operlog:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1041,'日志导出',500,3,'#','','','',1,0,'F','0','0','monitor:operlog:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1042,'登录查询',501,1,'#','','','',1,0,'F','0','0','monitor:logininfor:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1043,'登录删除',501,2,'#','','','',1,0,'F','0','0','monitor:logininfor:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1044,'日志导出',501,3,'#','','','',1,0,'F','0','0','monitor:logininfor:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1045,'账户解锁',501,4,'#','','','',1,0,'F','0','0','monitor:logininfor:unlock','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1046,'在线查询',109,1,'#','','','',1,0,'F','0','0','monitor:online:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1047,'批量强退',109,2,'#','','','',1,0,'F','0','0','monitor:online:batchLogout','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1048,'单条强退',109,3,'#','','','',1,0,'F','0','0','monitor:online:forceLogout','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1049,'任务查询',110,1,'#','','','',1,0,'F','0','0','monitor:job:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1050,'任务新增',110,2,'#','','','',1,0,'F','0','0','monitor:job:add','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1051,'任务修改',110,3,'#','','','',1,0,'F','0','0','monitor:job:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1052,'任务删除',110,4,'#','','','',1,0,'F','0','0','monitor:job:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1053,'状态修改',110,5,'#','','','',1,0,'F','0','0','monitor:job:changeStatus','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1054,'任务导出',110,6,'#','','','',1,0,'F','0','0','monitor:job:export','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1055,'生成查询',116,1,'#','','','',1,0,'F','0','0','tool:gen:query','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1056,'生成修改',116,2,'#','','','',1,0,'F','0','0','tool:gen:edit','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1057,'生成删除',116,3,'#','','','',1,0,'F','0','0','tool:gen:remove','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1058,'导入代码',116,4,'#','','','',1,0,'F','0','0','tool:gen:import','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1059,'预览代码',116,5,'#','','','',1,0,'F','0','0','tool:gen:preview','#','admin','2026-05-10 00:05:51','',NULL,''),
	(1060,'生成代码',116,6,'#','','','',1,0,'F','0','0','tool:gen:code','#','admin','2026-05-10 00:05:51','',NULL,''),
	(2000,'门窗管理',0,5,'ht',NULL,'','',1,0,'M','0','0','','door','admin','2026-05-10 22:51:47','',NULL,'门窗管理目录'),
	(2001,'客户管理',2000,1,'customer','ht/customer/index','','Customer',1,0,'C','0','0','ht:customer:list','user','admin','2026-05-10 22:51:26','',NULL,'客户管理菜单'),
	(2002,'客户查询',2001,1,'#','','','',1,0,'F','0','0','ht:customer:query','#','admin','2026-05-10 22:51:40','',NULL,''),
	(2003,'客户新增',2001,2,'#','','','',1,0,'F','0','0','ht:customer:add','#','admin','2026-05-10 22:51:40','',NULL,''),
	(2004,'客户修改',2001,3,'#','','','',1,0,'F','0','0','ht:customer:edit','#','admin','2026-05-10 22:51:40','',NULL,''),
	(2005,'客户删除',2001,4,'#','','','',1,0,'F','0','0','ht:customer:remove','#','admin','2026-05-10 22:51:40','',NULL,''),
	(2006,'客户导出',2001,5,'#','','','',1,0,'F','0','0','ht:customer:export','#','admin','2026-05-10 22:51:40','',NULL,''),
	(2010,'产品价格',2000,1,'product','ht/product/index','','Product',1,0,'C','0','0','ht:product:list','money','admin','2026-05-25 22:01:38','',NULL,'产品价格管理菜单'),
	(2011,'产品查询',2010,1,'#','','','',1,0,'F','0','0','ht:product:query','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2012,'产品新增',2010,2,'#','','','',1,0,'F','0','0','ht:product:add','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2013,'产品修改',2010,3,'#','','','',1,0,'F','0','0','ht:product:edit','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2014,'产品删除',2010,4,'#','','','',1,0,'F','0','0','ht:product:remove','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2015,'产品导出',2010,5,'#','','','',1,0,'F','0','0','ht:product:export','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2020,'销售订单',2000,2,'saleOrder','ht/saleOrder/index','','SaleOrder',1,0,'C','0','0','ht:saleOrder:list','shopping-cart','admin','2026-05-25 22:01:38','',NULL,'销售订单管理菜单'),
	(2021,'订单查询',2020,1,'#','','','',1,0,'F','0','0','ht:saleOrder:query','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2022,'订单新增',2020,2,'#','','','',1,0,'F','0','0','ht:saleOrder:add','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2023,'订单修改',2020,3,'#','','','',1,0,'F','0','0','ht:saleOrder:edit','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2024,'订单取消',2020,4,'#','','','',1,0,'F','0','0','ht:saleOrder:edit','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2025,'订单删除',2020,5,'#','','','',1,0,'F','0','0','ht:saleOrder:remove','#','admin','2026-05-25 22:01:38','',NULL,''),
	(2026,'订单导出',2020,6,'#','','','',1,0,'F','0','0','ht:saleOrder:export','#','admin','2026-05-25 22:01:38','',NULL,'');

/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_notice
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_notice`;

CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知公告表';

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;

INSERT INTO `sys_notice` (`notice_id`, `notice_title`, `notice_type`, `notice_content`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'温馨提醒：2018-07-01 若依新版本发布啦','2',X'E696B0E78988E69CACE58685E5AEB9','0','admin','2026-05-10 00:05:51','',NULL,'管理员'),
	(2,'维护通知：2018-07-01 若依系统凌晨维护','1',X'E7BBB4E68AA4E58685E5AEB9','0','admin','2026-05-10 00:05:51','',NULL,'管理员'),
	(3,'若依开源框架介绍','1',X'3C703E3C7370616E207374796C653D22636F6C6F723A20726762283233302C20302C2030293B223EE9A1B9E79BAEE4BB8BE7BB8D3C2F7370616E3E3C2F703E3C703E3C666F6E7420636F6C6F723D2223333333333333223E52756F5969E5BC80E6BA90E9A1B9E79BAEE698AFE4B8BAE4BC81E4B89AE794A8E688B7E5AE9AE588B6E79A84E5908EE58FB0E8849AE6898BE69EB6E6A186E69EB6EFBC8CE4B8BAE4BC81E4B89AE68993E980A0E79A84E4B880E7AB99E5BC8FE8A7A3E586B3E696B9E6A188EFBC8CE9998DE4BD8EE4BC81E4B89AE5BC80E58F91E68890E69CACEFBC8CE68F90E58D87E5BC80E58F91E69588E78E87E38082E4B8BBE8A681E58C85E68BACE794A8E688B7E7AEA1E79086E38081E8A792E889B2E7AEA1E79086E38081E983A8E997A8E7AEA1E79086E38081E88F9CE58D95E7AEA1E79086E38081E58F82E695B0E7AEA1E79086E38081E5AD97E585B8E7AEA1E79086E380813C2F666F6E743E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE5B297E4BD8DE7AEA1E790863C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE38081E5AE9AE697B6E4BBBBE58AA13C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE380813C2F7370616E3E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE69C8DE58AA1E79B91E68EA7E38081E799BBE5BD95E697A5E5BF97E38081E6938DE4BD9CE697A5E5BF97E38081E4BBA3E7A081E7949FE68890E7AD89E58A9FE883BDE38082E585B6E4B8ADEFBC8CE8BF98E694AFE68C81E5A49AE695B0E68DAEE6BA90E38081E695B0E68DAEE69D83E99990E38081E59BBDE99985E58C96E380815265646973E7BC93E5AD98E38081446F636B6572E983A8E7BDB2E38081E6BB91E58AA8E9AA8CE8AF81E7A081E38081E7ACACE4B889E696B9E8AEA4E8AF81E799BBE5BD95E38081E58886E5B883E5BC8FE4BA8BE58AA1E380813C2F7370616E3E3C666F6E7420636F6C6F723D2223333333333333223EE58886E5B883E5BC8FE69687E4BBB6E5AD98E582A83C2F666F6E743E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE38081E58886E5BA93E58886E8A1A8E5A484E79086E7AD89E68A80E69CAFE789B9E782B9E380823C2F7370616E3E3C2F703E3C703E3C696D67207372633D2268747470733A2F2F666F727564612E67697465652E636F6D2F696D616765732F313737333933313834383334323433393033322F61346432323331335F313831353039352E706E6722207374796C653D2277696474683A20363470783B223E3C62723E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A20726762283233302C20302C2030293B223EE5AE98E7BD91E58F8AE6BC94E7A4BA3C2F7370616E3E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE88BA5E4BE9DE5AE98E7BD91E59CB0E59D80EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F72756F79692E7669703C2F613E3C6120687265663D22687474703A2F2F72756F79692E76697022207461726765743D225F626C616E6B223E3C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE88BA5E4BE9DE69687E6A1A3E59CB0E59D80EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F646F632E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F646F632E72756F79692E7669703C2F613E3C62723E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E4B88DE58886E7A6BBE78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F64656D6F2E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F64656D6F2E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E58886E7A6BBE78988E69CACE38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F7675652E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F7675652E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E5BEAEE69C8DE58AA1E78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F636C6F75642E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F636C6F75642E72756F79692E7669703C2F613E3C2F703E3C703E3C7370616E207374796C653D22636F6C6F723A207267622835312C2035312C203531293B223EE6BC94E7A4BAE59CB0E59D80E38090E7A7BBE58AA8E7ABAFE78988E38091EFBC9A266E6273703B3C2F7370616E3E3C6120687265663D22687474703A2F2F68352E72756F79692E76697022207461726765743D225F626C616E6B223E687474703A2F2F68352E72756F79692E7669703C2F613E3C2F703E3C703E3C6272207374796C653D22636F6C6F723A207267622834382C2034392C203531293B20666F6E742D66616D696C793A202671756F743B48656C766574696361204E6575652671756F743B2C2048656C7665746963612C20417269616C2C2073616E732D73657269663B20666F6E742D73697A653A20313270783B223E3C2F703E','0','admin','2026-05-10 00:05:51','',NULL,'管理员');

/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_notice_read
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_notice_read`;

CREATE TABLE `sys_notice_read` (
  `read_id` bigint NOT NULL AUTO_INCREMENT COMMENT '已读主键',
  `notice_id` int NOT NULL COMMENT '公告id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `read_time` datetime NOT NULL COMMENT '阅读时间',
  PRIMARY KEY (`read_id`),
  UNIQUE KEY `uk_user_notice` (`user_id`,`notice_id`) COMMENT '同一用户同一公告只记录一次'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公告已读记录表';



# 转储表 sys_oper_log
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_oper_log`;

CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint DEFAULT '0' COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`),
  KEY `idx_sys_oper_log_bt` (`business_type`),
  KEY `idx_sys_oper_log_s` (`status`),
  KEY `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='操作日志记录';

LOCK TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;

INSERT INTO `sys_oper_log` (`oper_id`, `title`, `business_type`, `method`, `request_method`, `operator_type`, `oper_name`, `dept_name`, `oper_url`, `oper_ip`, `oper_location`, `oper_param`, `json_result`, `status`, `error_msg`, `oper_time`, `cost_time`)
VALUES
	(100,'参数管理',2,'com.ruoyi.web.controller.system.SysConfigController.edit()','PUT',1,'admin','研发部门','/system/config','127.0.0.1','内网IP','{\"configId\":4,\"configKey\":\"sys.account.captchaEnabled\",\"configName\":\"账号自助-验证码开关\",\"configType\":\"Y\",\"configValue\":\"false\",\"createBy\":\"admin\",\"createTime\":\"2026-05-10 00:05:51\",\"params\":{},\"remark\":\"是否开启验证码功能（true开启，false关闭）\",\"updateBy\":\"admin\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-25 22:58:29',163),
	(101,'字典类型',9,'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:02:07',175),
	(102,'字典类型',9,'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:02:07',82),
	(103,'字典类型',9,'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:02:07',64),
	(104,'字典类型',9,'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:02:08',47),
	(105,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/133','127.0.0.1','内网IP','[133] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:07:46',74),
	(106,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/132','127.0.0.1','内网IP','[132] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:07:48',46),
	(107,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/130','127.0.0.1','内网IP','[130] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:06',43),
	(108,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/126','127.0.0.1','内网IP','[126] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:13',38),
	(109,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/127','127.0.0.1','内网IP','[127] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:16',21),
	(110,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/128','127.0.0.1','内网IP','[128] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:18',27),
	(111,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/129','127.0.0.1','内网IP','[129] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:21',28),
	(112,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/131','127.0.0.1','内网IP','[131] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:08:23',29),
	(113,'客户管理',1,'com.ruoyi.ht.controller.HtCustomerController.add()','POST',1,'admin','研发部门','/ht/customer','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:12:20\",\"customerAddress\":\"城南体育场旁边\",\"customerId\":100,\"customerName\":\"名舍装饰\",\"customerPhone\":\"188888888888\",\"customerType\":\"装修公司\",\"params\":{},\"remark\":\"蒋云\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:12:20',170),
	(114,'字典类型',9,'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:14:48',82),
	(115,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/123','127.0.0.1','内网IP','[123] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:17:02',33),
	(116,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/125','127.0.0.1','内网IP','[125] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:17:04',37),
	(117,'字典类型',3,'com.ruoyi.web.controller.system.SysDictDataController.remove()','DELETE',1,'admin','研发部门','/system/dict/data/124','127.0.0.1','内网IP','[124] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:17:06',43),
	(118,'客户管理',1,'com.ruoyi.ht.controller.HtCustomerController.add()','POST',1,'admin','研发部门','/ht/customer','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:40:33\",\"customerAddress\":\"山阳大道1号\",\"customerId\":101,\"customerName\":\"巧斧整装\",\"customerPhone\":\"199999999999\",\"customerType\":\"装修公司\",\"params\":{},\"remark\":\"巧斧\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:40:34',656),
	(119,'产品价格',1,'com.ruoyi.ht.controller.HtProductPriceController.add()','POST',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:42:17\",\"customerId\":101,\"model\":\"16*40-地轨-两扇\",\"params\":{},\"priceId\":100,\"priceUnit\":\"按平方\",\"productType\":\"移门\",\"remark\":\"暂无\",\"unitPrice\":280} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:42:17',183),
	(120,'产品价格',1,'com.ruoyi.ht.controller.HtProductPriceController.add()','POST',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:43:43\",\"customerId\":101,\"model\":\"16*40-复古平开门\",\"params\":{},\"priceId\":101,\"priceUnit\":\"按套\",\"productType\":\"平开门\",\"remark\":\"复古平开门\",\"unitPrice\":1300} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:43:43',52),
	(121,'销售订单',1,'com.ruoyi.ht.controller.HtSaleOrderController.add()','POST',1,'admin','研发部门','/ht/saleOrder','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:51:02\",\"customerName\":\"1\",\"orderItemList\":[],\"orderNo\":\"SO20260526005102\",\"params\":{},\"saleOrderId\":101,\"status\":\"待确认\",\"totalAmount\":0} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:51:02',173),
	(122,'销售订单',1,'com.ruoyi.ht.controller.HtSaleOrderController.add()','POST',1,'admin','研发部门','/ht/saleOrder','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:51:01\",\"customerName\":\"1\",\"orderItemList\":[],\"orderNo\":\"SO20260526005101\",\"params\":{},\"saleOrderId\":100,\"status\":\"待确认\",\"totalAmount\":0} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:51:02',1295),
	(123,'销售订单',2,'com.ruoyi.ht.controller.HtSaleOrderController.cancel()','PUT',1,'admin','研发部门','/ht/saleOrder/cancel/101','127.0.0.1','内网IP','101 ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:51:21',51),
	(124,'销售订单',2,'com.ruoyi.ht.controller.HtSaleOrderController.cancel()','PUT',1,'admin','研发部门','/ht/saleOrder/cancel/100','127.0.0.1','内网IP','100 ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:51:25',25),
	(125,'产品价格',2,'com.ruoyi.ht.controller.HtProductPriceController.edit()','PUT',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2026-05-26 00:43:44\",\"customerId\":101,\"delFlag\":\"0\",\"model\":\"16*40-复古平开门\",\"params\":{},\"priceId\":101,\"priceUnit\":\"按套\",\"productType\":\"平开门\",\"remark\":\"复古平开门\",\"unitPrice\":1300,\"updateBy\":\"\",\"updateTime\":\"2026-05-26 00:55:46\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:55:47',131),
	(126,'产品价格',2,'com.ruoyi.ht.controller.HtProductPriceController.edit()','PUT',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2026-05-26 00:43:44\",\"customerId\":100,\"customerName\":\"巧斧整装\",\"delFlag\":\"0\",\"model\":\"16*40-复古平开门\",\"params\":{},\"priceId\":101,\"priceUnit\":\"按套\",\"productType\":\"平开门\",\"remark\":\"复古平开门\",\"unitPrice\":1300,\"updateBy\":\"\",\"updateTime\":\"2026-05-26 00:59:27\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:59:28',127),
	(127,'产品价格',1,'com.ruoyi.ht.controller.HtProductPriceController.add()','POST',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 00:59:49\",\"customerId\":100,\"model\":\"圆弧\",\"params\":{},\"priceId\":102,\"priceUnit\":\"按套\",\"productType\":\"淋浴房\",\"unitPrice\":880} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 00:59:49',43),
	(128,'客户管理',1,'com.ruoyi.ht.controller.HtCustomerController.add()','POST',1,'admin','研发部门','/ht/customer','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 01:04:26\",\"customerAddress\":\"312\",\"customerId\":102,\"customerName\":\"3213\",\"customerPhone\":\"312\",\"customerType\":\"装修公司\",\"params\":{},\"remark\":\"321\"} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 01:04:27',661),
	(129,'客户管理',3,'com.ruoyi.ht.controller.HtCustomerController.remove()','DELETE',1,'admin','研发部门','/ht/customer/102','127.0.0.1','内网IP','[102] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 01:04:38',44),
	(130,'产品价格',1,'com.ruoyi.ht.controller.HtProductPriceController.add()','POST',1,'admin','研发部门','/ht/product','127.0.0.1','内网IP','{\"createTime\":\"2026-05-26 01:06:16\",\"model\":\"16*40-地轨-两扇\",\"params\":{},\"priceId\":103,\"priceUnit\":\"按平方\",\"productType\":\"移门\",\"unitPrice\":260} ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 01:06:16',98),
	(131,'销售订单',3,'com.ruoyi.ht.controller.HtSaleOrderController.remove()','DELETE',1,'admin','研发部门','/ht/saleOrder/101,100','127.0.0.1','内网IP','[101,100] ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-05-26 01:07:55',107);

/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_post
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_post`;

CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='岗位信息表';

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;

INSERT INTO `sys_post` (`post_id`, `post_code`, `post_name`, `post_sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'ceo','董事长',1,'0','admin','2026-05-10 00:05:51','',NULL,''),
	(2,'se','项目经理',2,'0','admin','2026-05-10 00:05:51','',NULL,''),
	(3,'hr','人力资源',3,'0','admin','2026-05-10 00:05:51','',NULL,''),
	(4,'user','普通员工',4,'0','admin','2026-05-10 00:05:51','',NULL,'');

/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_role
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role`;

CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色信息表';

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;

INSERT INTO `sys_role` (`role_id`, `role_name`, `role_key`, `role_sort`, `data_scope`, `menu_check_strictly`, `dept_check_strictly`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'超级管理员','admin',1,'1',1,1,'0','0','admin','2026-05-10 00:05:51','',NULL,'超级管理员'),
	(2,'普通角色','common',2,'2',1,1,'0','0','admin','2026-05-10 00:05:51','',NULL,'普通角色');

/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_role_dept
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role_dept`;

CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和部门关联表';

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;

INSERT INTO `sys_role_dept` (`role_id`, `dept_id`)
VALUES
	(2,100),
	(2,101),
	(2,105);

/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_role_menu
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role_menu`;

CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和菜单关联表';

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;

INSERT INTO `sys_role_menu` (`role_id`, `menu_id`)
VALUES
	(1,1),
	(1,2),
	(1,3),
	(1,4),
	(1,100),
	(1,101),
	(1,102),
	(1,103),
	(1,104),
	(1,105),
	(1,106),
	(1,107),
	(1,108),
	(1,109),
	(1,110),
	(1,111),
	(1,112),
	(1,113),
	(1,114),
	(1,115),
	(1,116),
	(1,117),
	(1,500),
	(1,501),
	(1,1000),
	(1,1001),
	(1,1002),
	(1,1003),
	(1,1004),
	(1,1005),
	(1,1006),
	(1,1007),
	(1,1008),
	(1,1009),
	(1,1010),
	(1,1011),
	(1,1012),
	(1,1013),
	(1,1014),
	(1,1015),
	(1,1016),
	(1,1017),
	(1,1018),
	(1,1019),
	(1,1020),
	(1,1021),
	(1,1022),
	(1,1023),
	(1,1024),
	(1,1025),
	(1,1026),
	(1,1027),
	(1,1028),
	(1,1029),
	(1,1030),
	(1,1031),
	(1,1032),
	(1,1033),
	(1,1034),
	(1,1035),
	(1,1036),
	(1,1037),
	(1,1038),
	(1,1039),
	(1,1040),
	(1,1041),
	(1,1042),
	(1,1043),
	(1,1044),
	(1,1045),
	(1,1046),
	(1,1047),
	(1,1048),
	(1,1049),
	(1,1050),
	(1,1051),
	(1,1052),
	(1,1053),
	(1,1054),
	(1,1055),
	(1,1056),
	(1,1057),
	(1,1058),
	(1,1059),
	(1,1060),
	(1,2000),
	(1,2001),
	(1,2002),
	(1,2003),
	(1,2004),
	(1,2005),
	(1,2006),
	(1,2010),
	(1,2011),
	(1,2012),
	(1,2013),
	(1,2014),
	(1,2015),
	(1,2020),
	(1,2021),
	(1,2022),
	(1,2023),
	(1,2024),
	(1,2025),
	(1,2026),
	(2,1),
	(2,2),
	(2,3),
	(2,4),
	(2,100),
	(2,101),
	(2,102),
	(2,103),
	(2,104),
	(2,105),
	(2,106),
	(2,107),
	(2,108),
	(2,109),
	(2,110),
	(2,111),
	(2,112),
	(2,113),
	(2,114),
	(2,115),
	(2,116),
	(2,117),
	(2,500),
	(2,501),
	(2,1000),
	(2,1001),
	(2,1002),
	(2,1003),
	(2,1004),
	(2,1005),
	(2,1006),
	(2,1007),
	(2,1008),
	(2,1009),
	(2,1010),
	(2,1011),
	(2,1012),
	(2,1013),
	(2,1014),
	(2,1015),
	(2,1016),
	(2,1017),
	(2,1018),
	(2,1019),
	(2,1020),
	(2,1021),
	(2,1022),
	(2,1023),
	(2,1024),
	(2,1025),
	(2,1026),
	(2,1027),
	(2,1028),
	(2,1029),
	(2,1030),
	(2,1031),
	(2,1032),
	(2,1033),
	(2,1034),
	(2,1035),
	(2,1036),
	(2,1037),
	(2,1038),
	(2,1039),
	(2,1040),
	(2,1041),
	(2,1042),
	(2,1043),
	(2,1044),
	(2,1045),
	(2,1046),
	(2,1047),
	(2,1048),
	(2,1049),
	(2,1050),
	(2,1051),
	(2,1052),
	(2,1053),
	(2,1054),
	(2,1055),
	(2,1056),
	(2,1057),
	(2,1058),
	(2,1059),
	(2,1060);

/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_user
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user`;

CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) COLLATE utf8mb4_general_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户信息表';

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;

INSERT INTO `sys_user` (`user_id`, `dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,103,'admin','若依','00','ry@163.com','15888888888','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-05-26 00:49:20','2026-05-10 00:05:51','admin','2026-05-10 00:05:51','',NULL,'管理员'),
	(2,105,'ry','若依','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-05-10 00:05:51','2026-05-10 00:05:51','admin','2026-05-10 00:05:51','',NULL,'测试员');

/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_user_post
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user_post`;

CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户与岗位关联表';

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;

INSERT INTO `sys_user_post` (`user_id`, `post_id`)
VALUES
	(1,1),
	(2,2);

/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;


# 转储表 sys_user_role
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user_role`;

CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户和角色关联表';

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;

INSERT INTO `sys_user_role` (`user_id`, `role_id`)
VALUES
	(1,1),
	(2,2);

/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;



/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

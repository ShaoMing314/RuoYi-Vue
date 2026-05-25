-- 产品与订单模块建表语句
-- 表名前缀：ht_（华唐）

-- 产品价格表
DROP TABLE IF EXISTS ht_product_price;
CREATE TABLE ht_product_price (
    price_id          BIGINT         NOT NULL AUTO_INCREMENT    COMMENT '价格ID',
    product_type      VARCHAR(50)    DEFAULT NULL               COMMENT '产品类型（移门/平开门/淋浴房）',
    customer_id       BIGINT         DEFAULT NULL               COMMENT '客户ID，为空则为默认价格',
    model             VARCHAR(100)   DEFAULT NULL               COMMENT '产品型号',
    price_unit        VARCHAR(20)    DEFAULT NULL               COMMENT '计价方式（按平方/按套）',
    unit_price        DECIMAL(10,2)  DEFAULT NULL               COMMENT '单价',
    create_by         VARCHAR(64)    DEFAULT ''                 COMMENT '创建者',
    create_time       DATETIME       DEFAULT NULL               COMMENT '创建时间',
    update_by         VARCHAR(64)    DEFAULT ''                 COMMENT '更新者',
    update_time       DATETIME       DEFAULT NULL               COMMENT '更新时间',
    remark            VARCHAR(500)   DEFAULT NULL               COMMENT '备注',
    del_flag          CHAR(1)        DEFAULT '0'               COMMENT '删除标志（0正常 1删除）',
    PRIMARY KEY (price_id),
    KEY idx_product_type (product_type),
    KEY idx_customer_id (customer_id),
    KEY idx_model (model)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='产品价格表';

-- 销售订单表
DROP TABLE IF EXISTS ht_sale_order;
CREATE TABLE ht_sale_order (
    sale_order_id     BIGINT         NOT NULL AUTO_INCREMENT    COMMENT '订单ID',
    order_no          VARCHAR(50)    DEFAULT NULL               COMMENT '订单编号',
    customer_id       BIGINT         DEFAULT NULL               COMMENT '客户ID',
    customer_name     VARCHAR(50)    DEFAULT NULL               COMMENT '客户名称',
    customer_phone    VARCHAR(20)    DEFAULT NULL               COMMENT '联系电话',
    address           VARCHAR(255)   DEFAULT NULL               COMMENT '安装地址',
    total_amount      DECIMAL(12,2)  DEFAULT NULL               COMMENT '合计金额',
    status            VARCHAR(20)    DEFAULT NULL               COMMENT '订单状态',
    confirm_time      DATETIME       DEFAULT NULL               COMMENT '确认时间',
    deposit           DECIMAL(12,2)  DEFAULT 0.00              COMMENT '定金（预留）',
    balance           DECIMAL(12,2)  DEFAULT 0.00              COMMENT '尾款（预留）',
    remaining         DECIMAL(12,2)  DEFAULT 0.00              COMMENT '剩余金额（预留）',
    payment_images    VARCHAR(500)   DEFAULT NULL               COMMENT '支付截图（预留）',
    create_by         VARCHAR(64)    DEFAULT ''                 COMMENT '创建者',
    create_time       DATETIME       DEFAULT NULL               COMMENT '创建时间',
    update_by         VARCHAR(64)    DEFAULT ''                 COMMENT '更新者',
    update_time       DATETIME       DEFAULT NULL               COMMENT '更新时间',
    remark            VARCHAR(500)   DEFAULT NULL               COMMENT '备注',
    del_flag          CHAR(1)        DEFAULT '0'               COMMENT '删除标志（0正常 1删除）',
    PRIMARY KEY (sale_order_id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_status (status),
    KEY idx_customer_id (customer_id),
    KEY idx_create_time (create_time)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='销售订单表';

-- 订单子项表
DROP TABLE IF EXISTS ht_order_item;
CREATE TABLE ht_order_item (
    item_id           BIGINT         NOT NULL AUTO_INCREMENT    COMMENT '子项ID',
    order_no          VARCHAR(50)    DEFAULT NULL               COMMENT '订单编号',
    item_type         VARCHAR(20)    DEFAULT NULL               COMMENT '子项类型（产品订单/其他订单）',
    product_type      VARCHAR(50)    DEFAULT NULL               COMMENT '产品类型',
    model             VARCHAR(100)   DEFAULT NULL               COMMENT '产品型号',
    price_unit        VARCHAR(20)    DEFAULT NULL               COMMENT '计价方式',
    price             DECIMAL(10,2)  DEFAULT NULL               COMMENT '单价',
    quantity          INT            DEFAULT NULL               COMMENT '数量',
    total_price       DECIMAL(12,2)  DEFAULT NULL               COMMENT '小计',
    location          VARCHAR(100)   DEFAULT NULL               COMMENT '安装位置',
    width             VARCHAR(20)    DEFAULT NULL               COMMENT '宽度（mm）',
    height            VARCHAR(20)    DEFAULT NULL               COMMENT '高度（mm）',
    wall_thickness    VARCHAR(20)    DEFAULT NULL               COMMENT '墙厚（mm）',
    ym_track_type     VARCHAR(50)    DEFAULT NULL               COMMENT '移门轨道类型',
    ym_panel_count    VARCHAR(50)    DEFAULT NULL               COMMENT '移门扇数',
    ym_color          VARCHAR(50)    DEFAULT NULL               COMMENT '移门颜色',
    ym_glass_type     VARCHAR(100)   DEFAULT NULL               COMMENT '移门玻璃类型',
    pkm_cover_type    VARCHAR(50)    DEFAULT NULL               COMMENT '平开门包套类型',
    pkm_color         VARCHAR(50)    DEFAULT NULL               COMMENT '平开门颜色',
    pkm_glass_type    VARCHAR(100)   DEFAULT NULL               COMMENT '平开门玻璃类型',
    ly_shape          VARCHAR(50)    DEFAULT NULL               COMMENT '淋浴房形状',
    ly_color          VARCHAR(50)    DEFAULT NULL               COMMENT '淋浴房颜色',
    ly_glass_type     VARCHAR(100)   DEFAULT NULL               COMMENT '淋浴房玻璃类型',
    create_by         VARCHAR(64)    DEFAULT ''                 COMMENT '创建者',
    create_time       DATETIME       DEFAULT NULL               COMMENT '创建时间',
    update_by         VARCHAR(64)    DEFAULT ''                 COMMENT '更新者',
    update_time       DATETIME       DEFAULT NULL               COMMENT '更新时间',
    remark            VARCHAR(500)   DEFAULT NULL               COMMENT '备注',
    del_flag          CHAR(1)        DEFAULT '0'               COMMENT '删除标志（0正常 1删除）',
    PRIMARY KEY (item_id),
    KEY idx_order_no (order_no),
    KEY idx_product_type (product_type)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='订单子项表';

-- 产品类型字典数据（字典类型：ht_product_type）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark) VALUES
(1, '移门', '移门', 'ht_product_type', '', 'primary', 'Y', '0', 'admin', sysdate(), '移门产品'),
(2, '平开门', '平开门', 'ht_product_type', '', 'success', 'N', '0', 'admin', sysdate(), '平开门产品'),
(3, '淋浴房', '淋浴房', 'ht_product_type', '', 'warning', 'N', '0', 'admin', sysdate(), '淋浴房产品');

-- 订单状态字典数据（字典类型：ht_order_status）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark) VALUES
(1, '待确认', '待确认', 'ht_order_status', '', 'default', 'Y', '0', 'admin', sysdate(), '初始状态'),
(2, '已确认', '已确认', 'ht_order_status', '', 'primary', 'N', '0', 'admin', sysdate(), '已确认'),
(3, '生产中', '生产中', 'ht_order_status', '', 'info', 'N', '0', 'admin', sysdate(), '生产中'),
(4, '待安装', '待安装', 'ht_order_status', '', 'warning', 'N', '0', 'admin', sysdate(), '待安装'),
(5, '已完成', '已完成', 'ht_order_status', '', 'success', 'N', '0', 'admin', sysdate(), '已完成'),
(6, '已取消', '已取消', 'ht_order_status', '', 'danger', 'N', '0', 'admin', sysdate(), '已取消');

-- 计价方式字典数据（字典类型：ht_price_unit）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark) VALUES
(1, '按平方', '按平方', 'ht_price_unit', '', 'primary', 'Y', '0', 'admin', sysdate(), '按平方计价'),
(2, '按套', '按套', 'ht_price_unit', '', 'success', 'N', '0', 'admin', sysdate(), '按套计价');

-- 产品价格管理菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark) VALUES
(2010, '产品价格', 2000, 1, 'product', 'ht/product/index', '', 'Product', 1, 0, 'C', '0', '0', 'ht:product:list', 'money', 'admin', sysdate(), '产品价格管理菜单');

-- 产品价格管理按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark) VALUES
(2011, '产品查询', 2010, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:query', '#', 'admin', sysdate(), ''),
(2012, '产品新增', 2010, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:add', '#', 'admin', sysdate(), ''),
(2013, '产品修改', 2010, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:edit', '#', 'admin', sysdate(), ''),
(2014, '产品删除', 2010, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:remove', '#', 'admin', sysdate(), ''),
(2015, '产品导出', 2010, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:export', '#', 'admin', sysdate(), '');

-- 销售订单管理菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark) VALUES
(2020, '销售订单', 2000, 2, 'saleOrder', 'ht/saleOrder/index', '', 'SaleOrder', 1, 0, 'C', '0', '0', 'ht:saleOrder:list', 'shopping-cart', 'admin', sysdate(), '销售订单管理菜单');

-- 销售订单管理按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark) VALUES
(2021, '订单查询', 2020, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:query', '#', 'admin', sysdate(), ''),
(2022, '订单新增', 2020, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:add', '#', 'admin', sysdate(), ''),
(2023, '订单修改', 2020, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:edit', '#', 'admin', sysdate(), ''),
(2024, '订单取消', 2020, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:cancel', '#', 'admin', sysdate(), ''),
(2025, '订单删除', 2020, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:remove', '#', 'admin', sysdate(), ''),
(2026, '订单导出', 2020, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:export', '#', 'admin', sysdate(), '');

-- 客户管理建表语句
-- 表名前缀：ht_（华唐）

DROP TABLE IF EXISTS ht_customer;
CREATE TABLE ht_customer (
    customer_id       BIGINT         NOT NULL AUTO_INCREMENT    COMMENT '客户ID',
    customer_name     VARCHAR(50)    DEFAULT NULL               COMMENT '客户姓名',
    customer_phone    VARCHAR(20)    DEFAULT NULL               COMMENT '客户电话',
    customer_address  VARCHAR(255)   DEFAULT NULL               COMMENT '客户地址',
    customer_type     VARCHAR(20)    DEFAULT NULL               COMMENT '客户类型（装修公司/散户/门市/其他）',
    create_by         VARCHAR(64)    DEFAULT ''                 COMMENT '创建者',
    create_time       DATETIME       DEFAULT NULL               COMMENT '创建时间',
    update_by         VARCHAR(64)    DEFAULT ''                 COMMENT '更新者',
    update_time       DATETIME       DEFAULT NULL               COMMENT '更新时间',
    remark            VARCHAR(500)   DEFAULT NULL               COMMENT '备注',
    del_flag          CHAR(1)        DEFAULT '0'               COMMENT '删除标志（0正常 1删除）',
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='客户信息表';

-- 客户类型字典数据（字典类型：ht_customer_type）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark) VALUES
(1, '装修公司', 'decoration', 'ht_customer_type', '', 'primary', 'Y', '0', 'admin', sysdate(), '装修公司客户'),
(2, '散户', 'individual', 'ht_customer_type', '', 'success', 'N', '0', 'admin', sysdate(), '个人客户'),
(3, '门市', 'shop', 'ht_customer_type', '', 'warning', 'N', '0', 'admin', sysdate(), '门窗销售门店'),
(4, '其他', 'other', 'ht_customer_type', '', 'info', 'N', '0', 'admin', sysdate(), '其他类型客户');


-- 生成客户管理菜单
-- 客户管理菜单（二级菜单，parent_id=2000）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2001, '客户管理', 2000, 1, 'customer', 'ht/customer/index', '', 'Customer', 1, 0, 'C', '0', '0', 'ht:customer:list', 'user', 'admin', sysdate(), '客户管理菜单');

-- 客户管理按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES
(2002, '客户查询', 2001, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:customer:query', '#', 'admin', sysdate(), ''),
(2003, '客户新增', 2001, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:customer:add', '#', 'admin', sysdate(), ''),
(2004, '客户修改', 2001, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:customer:edit', '#', 'admin', sysdate(), ''),
(2005, '客户删除', 2001, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:customer:remove', '#', 'admin', sysdate(), ''),
(2006, '客户导出', 2001, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:customer:export', '#', 'admin', sysdate(), '');
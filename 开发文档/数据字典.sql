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

-- 门窗管理目录（如果不存在则插入）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
SELECT 2000, '门窗管理', 0, 5, 'ht', NULL, '', '', 1, 0, 'M', '0', '0', '', 'door', 'admin', sysdate(), '门窗管理目录'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 2000);

-- 产品价格管理菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2010, '产品价格', 2000, 1, 'product', 'ht/product/index', '', 'Product', 1, 0, 'C', '0', '0', 'ht:product:list', 'money', 'admin', sysdate(), '产品价格管理菜单');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2011, '产品查询', 2010, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:query', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2012, '产品新增', 2010, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:add', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2013, '产品修改', 2010, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:edit', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2014, '产品删除', 2010, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:remove', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2015, '产品导出', 2010, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:product:export', '#', 'admin', sysdate(), '');

-- 销售订单管理菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2020, '销售订单', 2000, 2, 'saleOrder', 'ht/saleOrder/index', '', 'SaleOrder', 1, 0, 'C', '0', '0', 'ht:saleOrder:list', 'shopping-cart', 'admin', sysdate(), '销售订单管理菜单');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2021, '订单查询', 2020, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:query', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2022, '订单新增', 2020, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:add', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2023, '订单修改', 2020, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:edit', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2024, '订单取消', 2020, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:edit', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2025, '订单删除', 2020, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:remove', '#', 'admin', sysdate(), '');

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2026, '订单导出', 2020, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'ht:saleOrder:export', '#', 'admin', sysdate(), '');

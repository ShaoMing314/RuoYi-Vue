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
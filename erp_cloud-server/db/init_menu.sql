-- ============================================================
-- 代码生成器产出的菜单注册 SQL（三级结构：系统 → 业务域 → 页面）
-- 目标工程需存在 sys_menu / sys_role_menu（字段：parent_id,name,path,component,perms,type,sort,status,deleted）
-- 生成时间：2026-12-22 14:15:18
-- 父菜单 ID：0    授权角色 ID：1
-- ============================================================

START TRANSACTION;

-- 【一级】智企云 ERP 企业资源计划系统
SET @dir_sys_erp_cloud = (SELECT id FROM sys_menu WHERE parent_id = 0 AND name = '智企云 ERP 企业资源计划系统' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT 0, '智企云 ERP 企业资源计划系统', '/erp_cloud', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_sys_erp_cloud IS NULL;
SET @dir_sys_erp_cloud = COALESCE(@dir_sys_erp_cloud, LAST_INSERT_ID());

-- 【二级】其他
SET @dir_grp_other = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '其他' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '其他', '/erp_cloud/other', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_other IS NULL;
SET @dir_grp_other = COALESCE(@dir_grp_other, LAST_INSERT_ID());

-- 【二级】计费管理
SET @dir_grp_charge = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '计费管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '计费管理', '/erp_cloud/charge', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_charge IS NULL;
SET @dir_grp_charge = COALESCE(@dir_grp_charge, LAST_INSERT_ID());

-- 【二级】基础资料
SET @dir_grp_base = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '基础资料' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '基础资料', '/erp_cloud/base', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_base IS NULL;
SET @dir_grp_base = COALESCE(@dir_grp_base, LAST_INSERT_ID());

-- 【二级】订单管理
SET @dir_grp_order = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '订单管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '订单管理', '/erp_cloud/order', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_order IS NULL;
SET @dir_grp_order = COALESCE(@dir_grp_order, LAST_INSERT_ID());

-- 【二级】流程管理
SET @dir_grp_flow = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '流程管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '流程管理', '/erp_cloud/flow', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_flow IS NULL;
SET @dir_grp_flow = COALESCE(@dir_grp_flow, LAST_INSERT_ID());

-- 【二级】系统管理
SET @dir_grp_system = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '系统管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '系统管理', '/erp_cloud/system', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_system IS NULL;
SET @dir_grp_system = COALESCE(@dir_grp_system, LAST_INSERT_ID());

-- 【二级】产品管理
SET @dir_grp_product = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '产品管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '产品管理', '/erp_cloud/product', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_product IS NULL;
SET @dir_grp_product = COALESCE(@dir_grp_product, LAST_INSERT_ID());

-- 【二级】客户管理
SET @dir_grp_customer = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '客户管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '客户管理', '/erp_cloud/customer', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_customer IS NULL;
SET @dir_grp_customer = COALESCE(@dir_grp_customer, LAST_INSERT_ID());

-- 【二级】库存管理
SET @dir_grp_stock = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '库存管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '库存管理', '/erp_cloud/stock', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_stock IS NULL;
SET @dir_grp_stock = COALESCE(@dir_grp_stock, LAST_INSERT_ID());

-- 【二级】入库管理
SET @dir_grp_inbound = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '入库管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '入库管理', '/erp_cloud/inbound', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_inbound IS NULL;
SET @dir_grp_inbound = COALESCE(@dir_grp_inbound, LAST_INSERT_ID());

-- 【二级】出库管理
SET @dir_grp_outbound = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '出库管理' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '出库管理', '/erp_cloud/outbound', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_outbound IS NULL;
SET @dir_grp_outbound = COALESCE(@dir_grp_outbound, LAST_INSERT_ID());

-- 【二级】调度作业
SET @dir_grp_dispatch = (SELECT id FROM sys_menu WHERE parent_id = @dir_sys_erp_cloud AND name = '调度作业' AND type = 1 AND deleted = 0 LIMIT 1);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
SELECT @dir_sys_erp_cloud, '调度作业', '/erp_cloud/dispatch', NULL, NULL, 1, 1, 1, 0 FROM DUAL
WHERE @dir_grp_dispatch IS NULL;
SET @dir_grp_dispatch = COALESCE(@dir_grp_dispatch, LAST_INSERT_ID());

-- ===== 三级：页面 =====
-- 智企云 ERP 企业资源计划系统 / 其他 / 公司档案（erp_company）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '公司档案', '/erp_cloud/other/erp_company/list', 'erp_company/index', 'erp_cloud_erp_company:list', 2, 1, 1, 0);
SET @menu_erp_company = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company, '新增', NULL, NULL, 'erp_cloud_erp_company:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company, '修改', NULL, NULL, 'erp_cloud_erp_company:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company, '删除', NULL, NULL, 'erp_cloud_erp_company:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_company, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 组织架构（erp_org）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '组织架构', '/erp_cloud/other/erp_org/list', 'erp_org/index', 'erp_cloud_erp_org:list', 2, 1, 1, 0);
SET @menu_erp_org = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org, '新增', NULL, NULL, 'erp_cloud_erp_org:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org, '修改', NULL, NULL, 'erp_cloud_erp_org:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org, '删除', NULL, NULL, 'erp_cloud_erp_org:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_org, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 部门档案（erp_department）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '部门档案', '/erp_cloud/other/erp_department/list', 'erp_department/index', 'erp_cloud_erp_department:list', 2, 1, 1, 0);
SET @menu_erp_department = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_department, '新增', NULL, NULL, 'erp_cloud_erp_department:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_department, '修改', NULL, NULL, 'erp_cloud_erp_department:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_department, '删除', NULL, NULL, 'erp_cloud_erp_department:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_department, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 岗位档案（erp_position）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '岗位档案', '/erp_cloud/other/erp_position/list', 'erp_position/index', 'erp_cloud_erp_position:list', 2, 1, 1, 0);
SET @menu_erp_position = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_position, '新增', NULL, NULL, 'erp_cloud_erp_position:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_position, '修改', NULL, NULL, 'erp_cloud_erp_position:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_position, '删除', NULL, NULL, 'erp_cloud_erp_position:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_position, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 币种档案（erp_currency）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '币种档案', '/erp_cloud/other/erp_currency/list', 'erp_currency/index', 'erp_cloud_erp_currency:list', 2, 1, 1, 0);
SET @menu_erp_currency = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_currency, '新增', NULL, NULL, 'erp_cloud_erp_currency:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_currency, '修改', NULL, NULL, 'erp_cloud_erp_currency:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_currency, '删除', NULL, NULL, 'erp_cloud_erp_currency:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_currency, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 汇率表（erp_exchange_rate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '汇率表', '/erp_cloud/charge/erp_exchange_rate/list', 'erp_exchange_rate/index', 'erp_cloud_erp_exchange_rate:list', 2, 1, 1, 0);
SET @menu_erp_exchange_rate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_exchange_rate, '新增', NULL, NULL, 'erp_cloud_erp_exchange_rate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_exchange_rate, '修改', NULL, NULL, 'erp_cloud_erp_exchange_rate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_exchange_rate, '删除', NULL, NULL, 'erp_cloud_erp_exchange_rate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_exchange_rate, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 业务日历（erp_calendar）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '业务日历', '/erp_cloud/other/erp_calendar/list', 'erp_calendar/index', 'erp_cloud_erp_calendar:list', 2, 1, 1, 0);
SET @menu_erp_calendar = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_calendar, '新增', NULL, NULL, 'erp_cloud_erp_calendar:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_calendar, '修改', NULL, NULL, 'erp_cloud_erp_calendar:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_calendar, '删除', NULL, NULL, 'erp_cloud_erp_calendar:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_calendar, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会计期间（erp_fiscal_period）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会计期间', '/erp_cloud/other/erp_fiscal_period/list', 'erp_fiscal_period/index', 'erp_cloud_erp_fiscal_period:list', 2, 1, 1, 0);
SET @menu_erp_fiscal_period = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fiscal_period, '新增', NULL, NULL, 'erp_cloud_erp_fiscal_period:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fiscal_period, '修改', NULL, NULL, 'erp_cloud_erp_fiscal_period:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fiscal_period, '删除', NULL, NULL, 'erp_cloud_erp_fiscal_period:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fiscal_period, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 税率表（erp_tax_rate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '税率表', '/erp_cloud/charge/erp_tax_rate/list', 'erp_tax_rate/index', 'erp_cloud_erp_tax_rate:list', 2, 1, 1, 0);
SET @menu_erp_tax_rate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tax_rate, '新增', NULL, NULL, 'erp_cloud_erp_tax_rate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tax_rate, '修改', NULL, NULL, 'erp_cloud_erp_tax_rate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tax_rate, '删除', NULL, NULL, 'erp_cloud_erp_tax_rate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tax_rate, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 计量单位（erp_unit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '计量单位', '/erp_cloud/base/erp_unit/list', 'erp_unit/index', 'erp_cloud_erp_unit:list', 2, 1, 1, 0);
SET @menu_erp_unit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit, '新增', NULL, NULL, 'erp_cloud_erp_unit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit, '修改', NULL, NULL, 'erp_cloud_erp_unit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit, '删除', NULL, NULL, 'erp_cloud_erp_unit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_unit, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 单位换算（erp_unit_convert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '单位换算', '/erp_cloud/base/erp_unit_convert/list', 'erp_unit_convert/index', 'erp_cloud_erp_unit_convert:list', 2, 1, 1, 0);
SET @menu_erp_unit_convert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit_convert, '新增', NULL, NULL, 'erp_cloud_erp_unit_convert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit_convert, '修改', NULL, NULL, 'erp_cloud_erp_unit_convert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_unit_convert, '删除', NULL, NULL, 'erp_cloud_erp_unit_convert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_unit_convert, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 国家地区（erp_country）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '国家地区', '/erp_cloud/other/erp_country/list', 'erp_country/index', 'erp_cloud_erp_country:list', 2, 1, 1, 0);
SET @menu_erp_country = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_country, '新增', NULL, NULL, 'erp_cloud_erp_country:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_country, '修改', NULL, NULL, 'erp_cloud_erp_country:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_country, '删除', NULL, NULL, 'erp_cloud_erp_country:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_country, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 省市区域（erp_region）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '省市区域', '/erp_cloud/other/erp_region/list', 'erp_region/index', 'erp_cloud_erp_region:list', 2, 1, 1, 0);
SET @menu_erp_region = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_region, '新增', NULL, NULL, 'erp_cloud_erp_region:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_region, '修改', NULL, NULL, 'erp_cloud_erp_region:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_region, '删除', NULL, NULL, 'erp_cloud_erp_region:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_region, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 地址簿（erp_address）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '地址簿', '/erp_cloud/base/erp_address/list', 'erp_address/index', 'erp_cloud_erp_address:list', 2, 1, 1, 0);
SET @menu_erp_address = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_address, '新增', NULL, NULL, 'erp_cloud_erp_address:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_address, '修改', NULL, NULL, 'erp_cloud_erp_address:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_address, '删除', NULL, NULL, 'erp_cloud_erp_address:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_address, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 银行档案（erp_bank）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '银行档案', '/erp_cloud/other/erp_bank/list', 'erp_bank/index', 'erp_cloud_erp_bank:list', 2, 1, 1, 0);
SET @menu_erp_bank = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank, '新增', NULL, NULL, 'erp_cloud_erp_bank:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank, '修改', NULL, NULL, 'erp_cloud_erp_bank:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank, '删除', NULL, NULL, 'erp_cloud_erp_bank:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bank, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 开户行档案（erp_bank_branch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '开户行档案', '/erp_cloud/other/erp_bank_branch/list', 'erp_bank_branch/index', 'erp_cloud_erp_bank_branch:list', 2, 1, 1, 0);
SET @menu_erp_bank_branch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank_branch, '新增', NULL, NULL, 'erp_cloud_erp_bank_branch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank_branch, '修改', NULL, NULL, 'erp_cloud_erp_bank_branch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bank_branch, '删除', NULL, NULL, 'erp_cloud_erp_bank_branch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bank_branch, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 收付款方式（erp_payment_method）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '收付款方式', '/erp_cloud/charge/erp_payment_method/list', 'erp_payment_method/index', 'erp_cloud_erp_payment_method:list', 2, 1, 1, 0);
SET @menu_erp_payment_method = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_payment_method, '新增', NULL, NULL, 'erp_cloud_erp_payment_method:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_payment_method, '修改', NULL, NULL, 'erp_cloud_erp_payment_method:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_payment_method, '删除', NULL, NULL, 'erp_cloud_erp_payment_method:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_payment_method, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 结算条件（erp_settlement_term）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '结算条件', '/erp_cloud/charge/erp_settlement_term/list', 'erp_settlement_term/index', 'erp_cloud_erp_settlement_term:list', 2, 1, 1, 0);
SET @menu_erp_settlement_term = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_settlement_term, '新增', NULL, NULL, 'erp_cloud_erp_settlement_term:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_settlement_term, '修改', NULL, NULL, 'erp_cloud_erp_settlement_term:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_settlement_term, '删除', NULL, NULL, 'erp_cloud_erp_settlement_term:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_settlement_term, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 单据类型（erp_document_type）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '单据类型', '/erp_cloud/order/erp_document_type/list', 'erp_document_type/index', 'erp_cloud_erp_document_type:list', 2, 1, 1, 0);
SET @menu_erp_document_type = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_document_type, '新增', NULL, NULL, 'erp_cloud_erp_document_type:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_document_type, '修改', NULL, NULL, 'erp_cloud_erp_document_type:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_document_type, '删除', NULL, NULL, 'erp_cloud_erp_document_type:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_document_type, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 编码规则（erp_number_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '编码规则', '/erp_cloud/base/erp_number_rule/list', 'erp_number_rule/index', 'erp_cloud_erp_number_rule:list', 2, 1, 1, 0);
SET @menu_erp_number_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_number_rule, '新增', NULL, NULL, 'erp_cloud_erp_number_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_number_rule, '修改', NULL, NULL, 'erp_cloud_erp_number_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_number_rule, '删除', NULL, NULL, 'erp_cloud_erp_number_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_number_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 审批流程（erp_approval_flow）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '审批流程', '/erp_cloud/flow/erp_approval_flow/list', 'erp_approval_flow/index', 'erp_cloud_erp_approval_flow:list', 2, 1, 1, 0);
SET @menu_erp_approval_flow = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_flow, '新增', NULL, NULL, 'erp_cloud_erp_approval_flow:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_flow, '修改', NULL, NULL, 'erp_cloud_erp_approval_flow:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_flow, '删除', NULL, NULL, 'erp_cloud_erp_approval_flow:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_approval_flow, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 审批节点（erp_approval_node）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '审批节点', '/erp_cloud/flow/erp_approval_node/list', 'erp_approval_node/index', 'erp_cloud_erp_approval_node:list', 2, 1, 1, 0);
SET @menu_erp_approval_node = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_node, '新增', NULL, NULL, 'erp_cloud_erp_approval_node:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_node, '修改', NULL, NULL, 'erp_cloud_erp_approval_node:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_approval_node, '删除', NULL, NULL, 'erp_cloud_erp_approval_node:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_approval_node, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 附件类型（erp_attachment_type）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '附件类型', '/erp_cloud/base/erp_attachment_type/list', 'erp_attachment_type/index', 'erp_cloud_erp_attachment_type:list', 2, 1, 1, 0);
SET @menu_erp_attachment_type = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_attachment_type, '新增', NULL, NULL, 'erp_cloud_erp_attachment_type:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_attachment_type, '修改', NULL, NULL, 'erp_cloud_erp_attachment_type:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_attachment_type, '删除', NULL, NULL, 'erp_cloud_erp_attachment_type:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_attachment_type, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 数据字典（erp_dictionary）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '数据字典', '/erp_cloud/system/erp_dictionary/list', 'erp_dictionary/index', 'erp_cloud_erp_dictionary:list', 2, 1, 1, 0);
SET @menu_erp_dictionary = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary, '新增', NULL, NULL, 'erp_cloud_erp_dictionary:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary, '修改', NULL, NULL, 'erp_cloud_erp_dictionary:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary, '删除', NULL, NULL, 'erp_cloud_erp_dictionary:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_dictionary, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 字典明细（erp_dictionary_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '字典明细', '/erp_cloud/system/erp_dictionary_item/list', 'erp_dictionary_item/index', 'erp_cloud_erp_dictionary_item:list', 2, 1, 1, 0);
SET @menu_erp_dictionary_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary_item, '新增', NULL, NULL, 'erp_cloud_erp_dictionary_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary_item, '修改', NULL, NULL, 'erp_cloud_erp_dictionary_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_dictionary_item, '删除', NULL, NULL, 'erp_cloud_erp_dictionary_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_dictionary_item, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 系统参数（erp_parameter）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '系统参数', '/erp_cloud/base/erp_parameter/list', 'erp_parameter/index', 'erp_cloud_erp_parameter:list', 2, 1, 1, 0);
SET @menu_erp_parameter = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_parameter, '新增', NULL, NULL, 'erp_cloud_erp_parameter:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_parameter, '修改', NULL, NULL, 'erp_cloud_erp_parameter:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_parameter, '删除', NULL, NULL, 'erp_cloud_erp_parameter:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_parameter, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 节假日（erp_holiday）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '节假日', '/erp_cloud/other/erp_holiday/list', 'erp_holiday/index', 'erp_cloud_erp_holiday:list', 2, 1, 1, 0);
SET @menu_erp_holiday = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_holiday, '新增', NULL, NULL, 'erp_cloud_erp_holiday:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_holiday, '修改', NULL, NULL, 'erp_cloud_erp_holiday:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_holiday, '删除', NULL, NULL, 'erp_cloud_erp_holiday:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_holiday, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工作日历（erp_work_calendar）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工作日历', '/erp_cloud/other/erp_work_calendar/list', 'erp_work_calendar/index', 'erp_cloud_erp_work_calendar:list', 2, 1, 1, 0);
SET @menu_erp_work_calendar = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_work_calendar, '新增', NULL, NULL, 'erp_cloud_erp_work_calendar:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_work_calendar, '修改', NULL, NULL, 'erp_cloud_erp_work_calendar:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_work_calendar, '删除', NULL, NULL, 'erp_cloud_erp_work_calendar:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_work_calendar, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 班次档案（erp_shift）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '班次档案', '/erp_cloud/other/erp_shift/list', 'erp_shift/index', 'erp_cloud_erp_shift:list', 2, 1, 1, 0);
SET @menu_erp_shift = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_shift, '新增', NULL, NULL, 'erp_cloud_erp_shift:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_shift, '修改', NULL, NULL, 'erp_cloud_erp_shift:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_shift, '删除', NULL, NULL, 'erp_cloud_erp_shift:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_shift, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本中心（erp_cost_center）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本中心', '/erp_cloud/charge/erp_cost_center/list', 'erp_cost_center/index', 'erp_cloud_erp_cost_center:list', 2, 1, 1, 0);
SET @menu_erp_cost_center = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center, '新增', NULL, NULL, 'erp_cloud_erp_cost_center:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center, '修改', NULL, NULL, 'erp_cloud_erp_cost_center:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center, '删除', NULL, NULL, 'erp_cloud_erp_cost_center:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_center, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 利润中心（erp_profit_center）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '利润中心', '/erp_cloud/other/erp_profit_center/list', 'erp_profit_center/index', 'erp_cloud_erp_profit_center:list', 2, 1, 1, 0);
SET @menu_erp_profit_center = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_profit_center, '新增', NULL, NULL, 'erp_cloud_erp_profit_center:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_profit_center, '修改', NULL, NULL, 'erp_cloud_erp_profit_center:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_profit_center, '删除', NULL, NULL, 'erp_cloud_erp_profit_center:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_profit_center, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 业务单元（erp_business_unit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '业务单元', '/erp_cloud/base/erp_business_unit/list', 'erp_business_unit/index', 'erp_cloud_erp_business_unit:list', 2, 1, 1, 0);
SET @menu_erp_business_unit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_business_unit, '新增', NULL, NULL, 'erp_cloud_erp_business_unit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_business_unit, '修改', NULL, NULL, 'erp_cloud_erp_business_unit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_business_unit, '删除', NULL, NULL, 'erp_cloud_erp_business_unit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_business_unit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工厂站点（erp_site）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工厂站点', '/erp_cloud/other/erp_site/list', 'erp_site/index', 'erp_cloud_erp_site:list', 2, 1, 1, 0);
SET @menu_erp_site = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_site, '新增', NULL, NULL, 'erp_cloud_erp_site:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_site, '修改', NULL, NULL, 'erp_cloud_erp_site:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_site, '删除', NULL, NULL, 'erp_cloud_erp_site:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_site, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 车间档案（erp_workshop）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '车间档案', '/erp_cloud/other/erp_workshop/list', 'erp_workshop/index', 'erp_cloud_erp_workshop:list', 2, 1, 1, 0);
SET @menu_erp_workshop = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workshop, '新增', NULL, NULL, 'erp_cloud_erp_workshop:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workshop, '修改', NULL, NULL, 'erp_cloud_erp_workshop:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workshop, '删除', NULL, NULL, 'erp_cloud_erp_workshop:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_workshop, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产线档案（erp_production_line）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产线档案', '/erp_cloud/product/erp_production_line/list', 'erp_production_line/index', 'erp_cloud_erp_production_line:list', 2, 1, 1, 0);
SET @menu_erp_production_line = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_production_line, '新增', NULL, NULL, 'erp_cloud_erp_production_line:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_production_line, '修改', NULL, NULL, 'erp_cloud_erp_production_line:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_production_line, '删除', NULL, NULL, 'erp_cloud_erp_production_line:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_production_line, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工位档案（erp_workstation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工位档案', '/erp_cloud/other/erp_workstation/list', 'erp_workstation/index', 'erp_cloud_erp_workstation:list', 2, 1, 1, 0);
SET @menu_erp_workstation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workstation, '新增', NULL, NULL, 'erp_cloud_erp_workstation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workstation, '修改', NULL, NULL, 'erp_cloud_erp_workstation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workstation, '删除', NULL, NULL, 'erp_cloud_erp_workstation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_workstation, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 仓库档案（erp_warehouse）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '仓库档案', '/erp_cloud/base/erp_warehouse/list', 'erp_warehouse/index', 'erp_cloud_erp_warehouse:list', 2, 1, 1, 0);
SET @menu_erp_warehouse = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_warehouse, '新增', NULL, NULL, 'erp_cloud_erp_warehouse:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_warehouse, '修改', NULL, NULL, 'erp_cloud_erp_warehouse:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_warehouse, '删除', NULL, NULL, 'erp_cloud_erp_warehouse:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_warehouse, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 库位档案（erp_location）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '库位档案', '/erp_cloud/base/erp_location/list', 'erp_location/index', 'erp_cloud_erp_location:list', 2, 1, 1, 0);
SET @menu_erp_location = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_location, '新增', NULL, NULL, 'erp_cloud_erp_location:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_location, '修改', NULL, NULL, 'erp_cloud_erp_location:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_location, '删除', NULL, NULL, 'erp_cloud_erp_location:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_location, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 组织映射（erp_org_mapping）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '组织映射', '/erp_cloud/other/erp_org_mapping/list', 'erp_org_mapping/index', 'erp_cloud_erp_org_mapping:list', 2, 1, 1, 0);
SET @menu_erp_org_mapping = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org_mapping, '新增', NULL, NULL, 'erp_cloud_erp_org_mapping:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org_mapping, '修改', NULL, NULL, 'erp_cloud_erp_org_mapping:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_org_mapping, '删除', NULL, NULL, 'erp_cloud_erp_org_mapping:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_org_mapping, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 公司授权（erp_company_auth）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '公司授权', '/erp_cloud/other/erp_company_auth/list', 'erp_company_auth/index', 'erp_cloud_erp_company_auth:list', 2, 1, 1, 0);
SET @menu_erp_company_auth = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company_auth, '新增', NULL, NULL, 'erp_cloud_erp_company_auth:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company_auth, '修改', NULL, NULL, 'erp_cloud_erp_company_auth:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_company_auth, '删除', NULL, NULL, 'erp_cloud_erp_company_auth:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_company_auth, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 数据权限范围（erp_data_scope）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '数据权限范围', '/erp_cloud/other/erp_data_scope/list', 'erp_data_scope/index', 'erp_cloud_erp_data_scope:list', 2, 1, 1, 0);
SET @menu_erp_data_scope = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_data_scope, '新增', NULL, NULL, 'erp_cloud_erp_data_scope:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_data_scope, '修改', NULL, NULL, 'erp_cloud_erp_data_scope:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_data_scope, '删除', NULL, NULL, 'erp_cloud_erp_data_scope:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_data_scope, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 审计配置（erp_audit_config）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '审计配置', '/erp_cloud/other/erp_audit_config/list', 'erp_audit_config/index', 'erp_cloud_erp_audit_config:list', 2, 1, 1, 0);
SET @menu_erp_audit_config = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_audit_config, '新增', NULL, NULL, 'erp_cloud_erp_audit_config:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_audit_config, '修改', NULL, NULL, 'erp_cloud_erp_audit_config:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_audit_config, '删除', NULL, NULL, 'erp_cloud_erp_audit_config:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_audit_config, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 打印模板（erp_print_template）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '打印模板', '/erp_cloud/other/erp_print_template/list', 'erp_print_template/index', 'erp_cloud_erp_print_template:list', 2, 1, 1, 0);
SET @menu_erp_print_template = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_print_template, '新增', NULL, NULL, 'erp_cloud_erp_print_template:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_print_template, '修改', NULL, NULL, 'erp_cloud_erp_print_template:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_print_template, '删除', NULL, NULL, 'erp_cloud_erp_print_template:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_print_template, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 单据流水号（erp_code_sequence）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '单据流水号', '/erp_cloud/order/erp_code_sequence/list', 'erp_code_sequence/index', 'erp_cloud_erp_code_sequence:list', 2, 1, 1, 0);
SET @menu_erp_code_sequence = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_code_sequence, '新增', NULL, NULL, 'erp_cloud_erp_code_sequence:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_code_sequence, '修改', NULL, NULL, 'erp_cloud_erp_code_sequence:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_code_sequence, '删除', NULL, NULL, 'erp_cloud_erp_code_sequence:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_code_sequence, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 法人实体（erp_legal_entity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '法人实体', '/erp_cloud/other/erp_legal_entity/list', 'erp_legal_entity/index', 'erp_cloud_erp_legal_entity:list', 2, 1, 1, 0);
SET @menu_erp_legal_entity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_legal_entity, '新增', NULL, NULL, 'erp_cloud_erp_legal_entity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_legal_entity, '修改', NULL, NULL, 'erp_cloud_erp_legal_entity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_legal_entity, '删除', NULL, NULL, 'erp_cloud_erp_legal_entity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_legal_entity, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料分类（erp_material_category）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料分类', '/erp_cloud/product/erp_material_category/list', 'erp_material_category/index', 'erp_cloud_erp_material_category:list', 2, 1, 1, 0);
SET @menu_erp_material_category = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_category, '新增', NULL, NULL, 'erp_cloud_erp_material_category:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_category, '修改', NULL, NULL, 'erp_cloud_erp_material_category:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_category, '删除', NULL, NULL, 'erp_cloud_erp_material_category:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_category, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料档案（erp_material）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料档案', '/erp_cloud/product/erp_material/list', 'erp_material/index', 'erp_cloud_erp_material:list', 2, 1, 1, 0);
SET @menu_erp_material = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material, '新增', NULL, NULL, 'erp_cloud_erp_material:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material, '修改', NULL, NULL, 'erp_cloud_erp_material:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material, '删除', NULL, NULL, 'erp_cloud_erp_material:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料规格（erp_material_spec）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料规格', '/erp_cloud/product/erp_material_spec/list', 'erp_material_spec/index', 'erp_cloud_erp_material_spec:list', 2, 1, 1, 0);
SET @menu_erp_material_spec = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_spec, '新增', NULL, NULL, 'erp_cloud_erp_material_spec:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_spec, '修改', NULL, NULL, 'erp_cloud_erp_material_spec:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_spec, '删除', NULL, NULL, 'erp_cloud_erp_material_spec:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_spec, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料计量（erp_material_unit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料计量', '/erp_cloud/product/erp_material_unit/list', 'erp_material_unit/index', 'erp_cloud_erp_material_unit:list', 2, 1, 1, 0);
SET @menu_erp_material_unit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_unit, '新增', NULL, NULL, 'erp_cloud_erp_material_unit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_unit, '修改', NULL, NULL, 'erp_cloud_erp_material_unit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_unit, '删除', NULL, NULL, 'erp_cloud_erp_material_unit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_unit, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料标准价（erp_material_price）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料标准价', '/erp_cloud/product/erp_material_price/list', 'erp_material_price/index', 'erp_cloud_erp_material_price:list', 2, 1, 1, 0);
SET @menu_erp_material_price = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price, '新增', NULL, NULL, 'erp_cloud_erp_material_price:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price, '修改', NULL, NULL, 'erp_cloud_erp_material_price:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price, '删除', NULL, NULL, 'erp_cloud_erp_material_price:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_price, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料价格历史（erp_material_price_history）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料价格历史', '/erp_cloud/product/erp_material_price_history/list', 'erp_material_price_history/index', 'erp_cloud_erp_material_price_history:list', 2, 1, 1, 0);
SET @menu_erp_material_price_history = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price_history, '新增', NULL, NULL, 'erp_cloud_erp_material_price_history:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price_history, '修改', NULL, NULL, 'erp_cloud_erp_material_price_history:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_price_history, '删除', NULL, NULL, 'erp_cloud_erp_material_price_history:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_price_history, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 替代物料（erp_material_substitute）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '替代物料', '/erp_cloud/product/erp_material_substitute/list', 'erp_material_substitute/index', 'erp_cloud_erp_material_substitute:list', 2, 1, 1, 0);
SET @menu_erp_material_substitute = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_substitute, '新增', NULL, NULL, 'erp_cloud_erp_material_substitute:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_substitute, '修改', NULL, NULL, 'erp_cloud_erp_material_substitute:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_substitute, '删除', NULL, NULL, 'erp_cloud_erp_material_substitute:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_substitute, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料BOM标识（erp_material_bom_flag）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料BOM标识', '/erp_cloud/product/erp_material_bom_flag/list', 'erp_material_bom_flag/index', 'erp_cloud_erp_material_bom_flag:list', 2, 1, 1, 0);
SET @menu_erp_material_bom_flag = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_bom_flag, '新增', NULL, NULL, 'erp_cloud_erp_material_bom_flag:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_bom_flag, '修改', NULL, NULL, 'erp_cloud_erp_material_bom_flag:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_material_bom_flag, '删除', NULL, NULL, 'erp_cloud_erp_material_bom_flag:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_material_bom_flag, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品档案（erp_product）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品档案', '/erp_cloud/product/erp_product/list', 'erp_product/index', 'erp_cloud_erp_product:list', 2, 1, 1, 0);
SET @menu_erp_product = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product, '新增', NULL, NULL, 'erp_cloud_erp_product:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product, '修改', NULL, NULL, 'erp_cloud_erp_product:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product, '删除', NULL, NULL, 'erp_cloud_erp_product:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品分类（erp_product_category）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品分类', '/erp_cloud/product/erp_product_category/list', 'erp_product_category/index', 'erp_cloud_erp_product_category:list', 2, 1, 1, 0);
SET @menu_erp_product_category = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_category, '新增', NULL, NULL, 'erp_cloud_erp_product_category:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_category, '修改', NULL, NULL, 'erp_cloud_erp_product_category:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_category, '删除', NULL, NULL, 'erp_cloud_erp_product_category:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_category, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品规格（erp_product_spec）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品规格', '/erp_cloud/product/erp_product_spec/list', 'erp_product_spec/index', 'erp_cloud_erp_product_spec:list', 2, 1, 1, 0);
SET @menu_erp_product_spec = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_spec, '新增', NULL, NULL, 'erp_cloud_erp_product_spec:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_spec, '修改', NULL, NULL, 'erp_cloud_erp_product_spec:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_spec, '删除', NULL, NULL, 'erp_cloud_erp_product_spec:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_spec, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品图片（erp_product_image）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品图片', '/erp_cloud/product/erp_product_image/list', 'erp_product_image/index', 'erp_cloud_erp_product_image:list', 2, 1, 1, 0);
SET @menu_erp_product_image = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_image, '新增', NULL, NULL, 'erp_cloud_erp_product_image:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_image, '修改', NULL, NULL, 'erp_cloud_erp_product_image:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_image, '删除', NULL, NULL, 'erp_cloud_erp_product_image:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_image, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品包装（erp_product_package）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品包装', '/erp_cloud/product/erp_product_package/list', 'erp_product_package/index', 'erp_cloud_erp_product_package:list', 2, 1, 1, 0);
SET @menu_erp_product_package = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_package, '新增', NULL, NULL, 'erp_cloud_erp_product_package:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_package, '修改', NULL, NULL, 'erp_cloud_erp_product_package:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_package, '删除', NULL, NULL, 'erp_cloud_erp_product_package:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_package, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品条码（erp_product_barcode）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品条码', '/erp_cloud/product/erp_product_barcode/list', 'erp_product_barcode/index', 'erp_cloud_erp_product_barcode:list', 2, 1, 1, 0);
SET @menu_erp_product_barcode = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_barcode, '新增', NULL, NULL, 'erp_cloud_erp_product_barcode:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_barcode, '修改', NULL, NULL, 'erp_cloud_erp_product_barcode:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_barcode, '删除', NULL, NULL, 'erp_cloud_erp_product_barcode:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_barcode, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品序列号（erp_product_serial）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品序列号', '/erp_cloud/product/erp_product_serial/list', 'erp_product_serial/index', 'erp_cloud_erp_product_serial:list', 2, 1, 1, 0);
SET @menu_erp_product_serial = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_serial, '新增', NULL, NULL, 'erp_cloud_erp_product_serial:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_serial, '修改', NULL, NULL, 'erp_cloud_erp_product_serial:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_serial, '删除', NULL, NULL, 'erp_cloud_erp_product_serial:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_serial, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品生命周期（erp_product_lifecycle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品生命周期', '/erp_cloud/product/erp_product_lifecycle/list', 'erp_product_lifecycle/index', 'erp_cloud_erp_product_lifecycle:list', 2, 1, 1, 0);
SET @menu_erp_product_lifecycle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_lifecycle, '新增', NULL, NULL, 'erp_cloud_erp_product_lifecycle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_lifecycle, '修改', NULL, NULL, 'erp_cloud_erp_product_lifecycle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_lifecycle, '删除', NULL, NULL, 'erp_cloud_erp_product_lifecycle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_lifecycle, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品版本（erp_product_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品版本', '/erp_cloud/product/erp_product_version/list', 'erp_product_version/index', 'erp_cloud_erp_product_version:list', 2, 1, 1, 0);
SET @menu_erp_product_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_version, '新增', NULL, NULL, 'erp_cloud_erp_product_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_version, '修改', NULL, NULL, 'erp_cloud_erp_product_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_version, '删除', NULL, NULL, 'erp_cloud_erp_product_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_version, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品配方（erp_product_recipe）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品配方', '/erp_cloud/product/erp_product_recipe/list', 'erp_product_recipe/index', 'erp_cloud_erp_product_recipe:list', 2, 1, 1, 0);
SET @menu_erp_product_recipe = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_recipe, '新增', NULL, NULL, 'erp_cloud_erp_product_recipe:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_recipe, '修改', NULL, NULL, 'erp_cloud_erp_product_recipe:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_recipe, '删除', NULL, NULL, 'erp_cloud_erp_product_recipe:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_recipe, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品属性（erp_product_attribute）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品属性', '/erp_cloud/product/erp_product_attribute/list', 'erp_product_attribute/index', 'erp_cloud_erp_product_attribute:list', 2, 1, 1, 0);
SET @menu_erp_product_attribute = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute, '新增', NULL, NULL, 'erp_cloud_erp_product_attribute:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute, '修改', NULL, NULL, 'erp_cloud_erp_product_attribute:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute, '删除', NULL, NULL, 'erp_cloud_erp_product_attribute:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_attribute, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品属性值（erp_product_attribute_value）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品属性值', '/erp_cloud/product/erp_product_attribute_value/list', 'erp_product_attribute_value/index', 'erp_cloud_erp_product_attribute_value:list', 2, 1, 1, 0);
SET @menu_erp_product_attribute_value = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute_value, '新增', NULL, NULL, 'erp_cloud_erp_product_attribute_value:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute_value, '修改', NULL, NULL, 'erp_cloud_erp_product_attribute_value:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_product_attribute_value, '删除', NULL, NULL, 'erp_cloud_erp_product_attribute_value:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_product_attribute_value, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 品牌档案（erp_brand）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '品牌档案', '/erp_cloud/other/erp_brand/list', 'erp_brand/index', 'erp_cloud_erp_brand:list', 2, 1, 1, 0);
SET @menu_erp_brand = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_brand, '新增', NULL, NULL, 'erp_cloud_erp_brand:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_brand, '修改', NULL, NULL, 'erp_cloud_erp_brand:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_brand, '删除', NULL, NULL, 'erp_cloud_erp_brand:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_brand, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商品牌（erp_supplier_brand）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商品牌', '/erp_cloud/customer/erp_supplier_brand/list', 'erp_supplier_brand/index', 'erp_cloud_erp_supplier_brand:list', 2, 1, 1, 0);
SET @menu_erp_supplier_brand = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_brand, '新增', NULL, NULL, 'erp_cloud_erp_supplier_brand:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_brand, '修改', NULL, NULL, 'erp_cloud_erp_supplier_brand:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_brand, '删除', NULL, NULL, 'erp_cloud_erp_supplier_brand:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_brand, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料组（erp_item_group）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料组', '/erp_cloud/product/erp_item_group/list', 'erp_item_group/index', 'erp_cloud_erp_item_group:list', 2, 1, 1, 0);
SET @menu_erp_item_group = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_group, '新增', NULL, NULL, 'erp_cloud_erp_item_group:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_group, '修改', NULL, NULL, 'erp_cloud_erp_item_group:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_group, '删除', NULL, NULL, 'erp_cloud_erp_item_group:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_group, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料税务属性（erp_item_tax）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料税务属性', '/erp_cloud/product/erp_item_tax/list', 'erp_item_tax/index', 'erp_cloud_erp_item_tax:list', 2, 1, 1, 0);
SET @menu_erp_item_tax = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_tax, '新增', NULL, NULL, 'erp_cloud_erp_item_tax:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_tax, '修改', NULL, NULL, 'erp_cloud_erp_item_tax:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_tax, '删除', NULL, NULL, 'erp_cloud_erp_item_tax:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_tax, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料质量属性（erp_item_quality）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料质量属性', '/erp_cloud/product/erp_item_quality/list', 'erp_item_quality/index', 'erp_cloud_erp_item_quality:list', 2, 1, 1, 0);
SET @menu_erp_item_quality = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_quality, '新增', NULL, NULL, 'erp_cloud_erp_item_quality:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_quality, '修改', NULL, NULL, 'erp_cloud_erp_item_quality:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_quality, '删除', NULL, NULL, 'erp_cloud_erp_item_quality:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_quality, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料存储属性（erp_item_storage）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料存储属性', '/erp_cloud/product/erp_item_storage/list', 'erp_item_storage/index', 'erp_cloud_erp_item_storage:list', 2, 1, 1, 0);
SET @menu_erp_item_storage = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_storage, '新增', NULL, NULL, 'erp_cloud_erp_item_storage:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_storage, '修改', NULL, NULL, 'erp_cloud_erp_item_storage:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_storage, '删除', NULL, NULL, 'erp_cloud_erp_item_storage:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_storage, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料计划属性（erp_item_planning）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料计划属性', '/erp_cloud/product/erp_item_planning/list', 'erp_item_planning/index', 'erp_cloud_erp_item_planning:list', 2, 1, 1, 0);
SET @menu_erp_item_planning = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_planning, '新增', NULL, NULL, 'erp_cloud_erp_item_planning:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_planning, '修改', NULL, NULL, 'erp_cloud_erp_item_planning:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_planning, '删除', NULL, NULL, 'erp_cloud_erp_item_planning:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_planning, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料成本属性（erp_item_costing）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料成本属性', '/erp_cloud/product/erp_item_costing/list', 'erp_item_costing/index', 'erp_cloud_erp_item_costing:list', 2, 1, 1, 0);
SET @menu_erp_item_costing = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_costing, '新增', NULL, NULL, 'erp_cloud_erp_item_costing:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_costing, '修改', NULL, NULL, 'erp_cloud_erp_item_costing:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_costing, '删除', NULL, NULL, 'erp_cloud_erp_item_costing:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_costing, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 物料安全库存（erp_item_safety_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '物料安全库存', '/erp_cloud/stock/erp_item_safety_stock/list', 'erp_item_safety_stock/index', 'erp_cloud_erp_item_safety_stock:list', 2, 1, 1, 0);
SET @menu_erp_item_safety_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_safety_stock, '新增', NULL, NULL, 'erp_cloud_erp_item_safety_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_safety_stock, '修改', NULL, NULL, 'erp_cloud_erp_item_safety_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_safety_stock, '删除', NULL, NULL, 'erp_cloud_erp_item_safety_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_safety_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料提前期（erp_item_leadtime）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料提前期', '/erp_cloud/product/erp_item_leadtime/list', 'erp_item_leadtime/index', 'erp_cloud_erp_item_leadtime:list', 2, 1, 1, 0);
SET @menu_erp_item_leadtime = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_leadtime, '新增', NULL, NULL, 'erp_cloud_erp_item_leadtime:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_leadtime, '修改', NULL, NULL, 'erp_cloud_erp_item_leadtime:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_leadtime, '删除', NULL, NULL, 'erp_cloud_erp_item_leadtime:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_leadtime, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料批次规则（erp_item_lot）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料批次规则', '/erp_cloud/product/erp_item_lot/list', 'erp_item_lot/index', 'erp_cloud_erp_item_lot:list', 2, 1, 1, 0);
SET @menu_erp_item_lot = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_lot, '新增', NULL, NULL, 'erp_cloud_erp_item_lot:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_lot, '修改', NULL, NULL, 'erp_cloud_erp_item_lot:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_lot, '删除', NULL, NULL, 'erp_cloud_erp_item_lot:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_lot, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料效期规则（erp_item_expiry）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料效期规则', '/erp_cloud/product/erp_item_expiry/list', 'erp_item_expiry/index', 'erp_cloud_erp_item_expiry:list', 2, 1, 1, 0);
SET @menu_erp_item_expiry = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_expiry, '新增', NULL, NULL, 'erp_cloud_erp_item_expiry:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_expiry, '修改', NULL, NULL, 'erp_cloud_erp_item_expiry:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_expiry, '删除', NULL, NULL, 'erp_cloud_erp_item_expiry:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_expiry, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料来源（erp_item_origin）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料来源', '/erp_cloud/product/erp_item_origin/list', 'erp_item_origin/index', 'erp_cloud_erp_item_origin:list', 2, 1, 1, 0);
SET @menu_erp_item_origin = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_origin, '新增', NULL, NULL, 'erp_cloud_erp_item_origin:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_origin, '修改', NULL, NULL, 'erp_cloud_erp_item_origin:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_origin, '删除', NULL, NULL, 'erp_cloud_erp_item_origin:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_origin, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 危险品属性（erp_item_hazard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '危险品属性', '/erp_cloud/base/erp_item_hazard/list', 'erp_item_hazard/index', 'erp_cloud_erp_item_hazard:list', 2, 1, 1, 0);
SET @menu_erp_item_hazard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_hazard, '新增', NULL, NULL, 'erp_cloud_erp_item_hazard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_hazard, '修改', NULL, NULL, 'erp_cloud_erp_item_hazard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_hazard, '删除', NULL, NULL, 'erp_cloud_erp_item_hazard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_hazard, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 环保合规（erp_item_rohs）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '环保合规', '/erp_cloud/other/erp_item_rohs/list', 'erp_item_rohs/index', 'erp_cloud_erp_item_rohs:list', 2, 1, 1, 0);
SET @menu_erp_item_rohs = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_rohs, '新增', NULL, NULL, 'erp_cloud_erp_item_rohs:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_rohs, '修改', NULL, NULL, 'erp_cloud_erp_item_rohs:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_rohs, '删除', NULL, NULL, 'erp_cloud_erp_item_rohs:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_rohs, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料证书（erp_item_certificate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料证书', '/erp_cloud/product/erp_item_certificate/list', 'erp_item_certificate/index', 'erp_cloud_erp_item_certificate:list', 2, 1, 1, 0);
SET @menu_erp_item_certificate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_certificate, '新增', NULL, NULL, 'erp_cloud_erp_item_certificate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_certificate, '修改', NULL, NULL, 'erp_cloud_erp_item_certificate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_certificate, '删除', NULL, NULL, 'erp_cloud_erp_item_certificate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_certificate, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料文档（erp_item_document）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料文档', '/erp_cloud/product/erp_item_document/list', 'erp_item_document/index', 'erp_cloud_erp_item_document:list', 2, 1, 1, 0);
SET @menu_erp_item_document = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_document, '新增', NULL, NULL, 'erp_cloud_erp_item_document:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_document, '修改', NULL, NULL, 'erp_cloud_erp_item_document:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_document, '删除', NULL, NULL, 'erp_cloud_erp_item_document:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_document, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料变更（erp_item_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料变更', '/erp_cloud/product/erp_item_change/list', 'erp_item_change/index', 'erp_cloud_erp_item_change:list', 2, 1, 1, 0);
SET @menu_erp_item_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_change, '新增', NULL, NULL, 'erp_cloud_erp_item_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_change, '修改', NULL, NULL, 'erp_cloud_erp_item_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_change, '删除', NULL, NULL, 'erp_cloud_erp_item_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_change, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料审批（erp_item_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料审批', '/erp_cloud/product/erp_item_approval/list', 'erp_item_approval/index', 'erp_cloud_erp_item_approval:list', 2, 1, 1, 0);
SET @menu_erp_item_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_approval, '新增', NULL, NULL, 'erp_cloud_erp_item_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_approval, '修改', NULL, NULL, 'erp_cloud_erp_item_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_approval, '删除', NULL, NULL, 'erp_cloud_erp_item_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料价目表（erp_item_price_list）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料价目表', '/erp_cloud/product/erp_item_price_list/list', 'erp_item_price_list/index', 'erp_cloud_erp_item_price_list:list', 2, 1, 1, 0);
SET @menu_erp_item_price_list = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_price_list, '新增', NULL, NULL, 'erp_cloud_erp_item_price_list:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_price_list, '修改', NULL, NULL, 'erp_cloud_erp_item_price_list:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_price_list, '删除', NULL, NULL, 'erp_cloud_erp_item_price_list:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_price_list, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料折扣（erp_item_discount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料折扣', '/erp_cloud/product/erp_item_discount/list', 'erp_item_discount/index', 'erp_cloud_erp_item_discount:list', 2, 1, 1, 0);
SET @menu_erp_item_discount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_discount, '新增', NULL, NULL, 'erp_cloud_erp_item_discount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_discount, '修改', NULL, NULL, 'erp_cloud_erp_item_discount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_discount, '删除', NULL, NULL, 'erp_cloud_erp_item_discount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_discount, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料套件（erp_item_bundle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料套件', '/erp_cloud/product/erp_item_bundle/list', 'erp_item_bundle/index', 'erp_cloud_erp_item_bundle:list', 2, 1, 1, 0);
SET @menu_erp_item_bundle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_bundle, '新增', NULL, NULL, 'erp_cloud_erp_item_bundle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_bundle, '修改', NULL, NULL, 'erp_cloud_erp_item_bundle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_bundle, '删除', NULL, NULL, 'erp_cloud_erp_item_bundle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_bundle, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料打包清单（erp_item_kit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料打包清单', '/erp_cloud/product/erp_item_kit/list', 'erp_item_kit/index', 'erp_cloud_erp_item_kit:list', 2, 1, 1, 0);
SET @menu_erp_item_kit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_kit, '新增', NULL, NULL, 'erp_cloud_erp_item_kit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_kit, '修改', NULL, NULL, 'erp_cloud_erp_item_kit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_kit, '删除', NULL, NULL, 'erp_cloud_erp_item_kit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_kit, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料转换（erp_item_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料转换', '/erp_cloud/product/erp_item_transfer/list', 'erp_item_transfer/index', 'erp_cloud_erp_item_transfer:list', 2, 1, 1, 0);
SET @menu_erp_item_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_transfer, '新增', NULL, NULL, 'erp_cloud_erp_item_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_transfer, '修改', NULL, NULL, 'erp_cloud_erp_item_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_transfer, '删除', NULL, NULL, 'erp_cloud_erp_item_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 物料归档（erp_item_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '物料归档', '/erp_cloud/product/erp_item_archive/list', 'erp_item_archive/index', 'erp_cloud_erp_item_archive:list', 2, 1, 1, 0);
SET @menu_erp_item_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_archive, '新增', NULL, NULL, 'erp_cloud_erp_item_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_archive, '修改', NULL, NULL, 'erp_cloud_erp_item_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_item_archive, '删除', NULL, NULL, 'erp_cloud_erp_item_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_item_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户档案（erp_customer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户档案', '/erp_cloud/customer/erp_customer/list', 'erp_customer/index', 'erp_cloud_erp_customer:list', 2, 1, 1, 0);
SET @menu_erp_customer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer, '新增', NULL, NULL, 'erp_cloud_erp_customer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer, '修改', NULL, NULL, 'erp_cloud_erp_customer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer, '删除', NULL, NULL, 'erp_cloud_erp_customer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户分组（erp_customer_group）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户分组', '/erp_cloud/customer/erp_customer_group/list', 'erp_customer_group/index', 'erp_cloud_erp_customer_group:list', 2, 1, 1, 0);
SET @menu_erp_customer_group = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_group, '新增', NULL, NULL, 'erp_cloud_erp_customer_group:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_group, '修改', NULL, NULL, 'erp_cloud_erp_customer_group:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_group, '删除', NULL, NULL, 'erp_cloud_erp_customer_group:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_group, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户等级（erp_customer_level）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户等级', '/erp_cloud/customer/erp_customer_level/list', 'erp_customer_level/index', 'erp_cloud_erp_customer_level:list', 2, 1, 1, 0);
SET @menu_erp_customer_level = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_level, '新增', NULL, NULL, 'erp_cloud_erp_customer_level:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_level, '修改', NULL, NULL, 'erp_cloud_erp_customer_level:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_level, '删除', NULL, NULL, 'erp_cloud_erp_customer_level:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_level, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户联系人（erp_customer_contact）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户联系人', '/erp_cloud/customer/erp_customer_contact/list', 'erp_customer_contact/index', 'erp_cloud_erp_customer_contact:list', 2, 1, 1, 0);
SET @menu_erp_customer_contact = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contact, '新增', NULL, NULL, 'erp_cloud_erp_customer_contact:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contact, '修改', NULL, NULL, 'erp_cloud_erp_customer_contact:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contact, '删除', NULL, NULL, 'erp_cloud_erp_customer_contact:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_contact, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户地址（erp_customer_address）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户地址', '/erp_cloud/customer/erp_customer_address/list', 'erp_customer_address/index', 'erp_cloud_erp_customer_address:list', 2, 1, 1, 0);
SET @menu_erp_customer_address = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_address, '新增', NULL, NULL, 'erp_cloud_erp_customer_address:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_address, '修改', NULL, NULL, 'erp_cloud_erp_customer_address:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_address, '删除', NULL, NULL, 'erp_cloud_erp_customer_address:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_address, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户银行（erp_customer_bank）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户银行', '/erp_cloud/customer/erp_customer_bank/list', 'erp_customer_bank/index', 'erp_cloud_erp_customer_bank:list', 2, 1, 1, 0);
SET @menu_erp_customer_bank = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_bank, '新增', NULL, NULL, 'erp_cloud_erp_customer_bank:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_bank, '修改', NULL, NULL, 'erp_cloud_erp_customer_bank:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_bank, '删除', NULL, NULL, 'erp_cloud_erp_customer_bank:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_bank, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户信用（erp_customer_credit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户信用', '/erp_cloud/customer/erp_customer_credit/list', 'erp_customer_credit/index', 'erp_cloud_erp_customer_credit:list', 2, 1, 1, 0);
SET @menu_erp_customer_credit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit, '新增', NULL, NULL, 'erp_cloud_erp_customer_credit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit, '修改', NULL, NULL, 'erp_cloud_erp_customer_credit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit, '删除', NULL, NULL, 'erp_cloud_erp_customer_credit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_credit, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户信用额度（erp_customer_credit_limit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户信用额度', '/erp_cloud/customer/erp_customer_credit_limit/list', 'erp_customer_credit_limit/index', 'erp_cloud_erp_customer_credit_limit:list', 2, 1, 1, 0);
SET @menu_erp_customer_credit_limit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit_limit, '新增', NULL, NULL, 'erp_cloud_erp_customer_credit_limit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit_limit, '修改', NULL, NULL, 'erp_cloud_erp_customer_credit_limit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_credit_limit, '删除', NULL, NULL, 'erp_cloud_erp_customer_credit_limit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_credit_limit, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户应收余额（erp_customer_ar）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户应收余额', '/erp_cloud/customer/erp_customer_ar/list', 'erp_customer_ar/index', 'erp_cloud_erp_customer_ar:list', 2, 1, 1, 0);
SET @menu_erp_customer_ar = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_ar, '新增', NULL, NULL, 'erp_cloud_erp_customer_ar:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_ar, '修改', NULL, NULL, 'erp_cloud_erp_customer_ar:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_ar, '删除', NULL, NULL, 'erp_cloud_erp_customer_ar:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_ar, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户结算方式（erp_customer_settlement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户结算方式', '/erp_cloud/customer/erp_customer_settlement/list', 'erp_customer_settlement/index', 'erp_cloud_erp_customer_settlement:list', 2, 1, 1, 0);
SET @menu_erp_customer_settlement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_settlement, '新增', NULL, NULL, 'erp_cloud_erp_customer_settlement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_settlement, '修改', NULL, NULL, 'erp_cloud_erp_customer_settlement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_settlement, '删除', NULL, NULL, 'erp_cloud_erp_customer_settlement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_settlement, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户税务信息（erp_customer_tax）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户税务信息', '/erp_cloud/customer/erp_customer_tax/list', 'erp_customer_tax/index', 'erp_cloud_erp_customer_tax:list', 2, 1, 1, 0);
SET @menu_erp_customer_tax = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_tax, '新增', NULL, NULL, 'erp_cloud_erp_customer_tax:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_tax, '修改', NULL, NULL, 'erp_cloud_erp_customer_tax:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_tax, '删除', NULL, NULL, 'erp_cloud_erp_customer_tax:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_tax, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户合同（erp_customer_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户合同', '/erp_cloud/customer/erp_customer_contract/list', 'erp_customer_contract/index', 'erp_cloud_erp_customer_contract:list', 2, 1, 1, 0);
SET @menu_erp_customer_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contract, '新增', NULL, NULL, 'erp_cloud_erp_customer_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contract, '修改', NULL, NULL, 'erp_cloud_erp_customer_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_contract, '删除', NULL, NULL, 'erp_cloud_erp_customer_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户拜访（erp_customer_visit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户拜访', '/erp_cloud/customer/erp_customer_visit/list', 'erp_customer_visit/index', 'erp_cloud_erp_customer_visit:list', 2, 1, 1, 0);
SET @menu_erp_customer_visit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_visit, '新增', NULL, NULL, 'erp_cloud_erp_customer_visit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_visit, '修改', NULL, NULL, 'erp_cloud_erp_customer_visit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_visit, '删除', NULL, NULL, 'erp_cloud_erp_customer_visit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_visit, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户投诉（erp_customer_complaint）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户投诉', '/erp_cloud/customer/erp_customer_complaint/list', 'erp_customer_complaint/index', 'erp_cloud_erp_customer_complaint:list', 2, 1, 1, 0);
SET @menu_erp_customer_complaint = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_complaint, '新增', NULL, NULL, 'erp_cloud_erp_customer_complaint:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_complaint, '修改', NULL, NULL, 'erp_cloud_erp_customer_complaint:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_complaint, '删除', NULL, NULL, 'erp_cloud_erp_customer_complaint:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_complaint, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户退货记录（erp_customer_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户退货记录', '/erp_cloud/customer/erp_customer_return/list', 'erp_customer_return/index', 'erp_cloud_erp_customer_return:list', 2, 1, 1, 0);
SET @menu_erp_customer_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_return, '新增', NULL, NULL, 'erp_cloud_erp_customer_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_return, '修改', NULL, NULL, 'erp_cloud_erp_customer_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_return, '删除', NULL, NULL, 'erp_cloud_erp_customer_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_return, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户准入审批（erp_customer_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户准入审批', '/erp_cloud/customer/erp_customer_approval/list', 'erp_customer_approval/index', 'erp_cloud_erp_customer_approval:list', 2, 1, 1, 0);
SET @menu_erp_customer_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_approval, '新增', NULL, NULL, 'erp_cloud_erp_customer_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_approval, '修改', NULL, NULL, 'erp_cloud_erp_customer_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_approval, '删除', NULL, NULL, 'erp_cloud_erp_customer_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户变更（erp_customer_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户变更', '/erp_cloud/customer/erp_customer_change/list', 'erp_customer_change/index', 'erp_cloud_erp_customer_change:list', 2, 1, 1, 0);
SET @menu_erp_customer_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_change, '新增', NULL, NULL, 'erp_cloud_erp_customer_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_change, '修改', NULL, NULL, 'erp_cloud_erp_customer_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_change, '删除', NULL, NULL, 'erp_cloud_erp_customer_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_change, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户归档（erp_customer_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户归档', '/erp_cloud/customer/erp_customer_archive/list', 'erp_customer_archive/index', 'erp_cloud_erp_customer_archive:list', 2, 1, 1, 0);
SET @menu_erp_customer_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_archive, '新增', NULL, NULL, 'erp_cloud_erp_customer_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_archive, '修改', NULL, NULL, 'erp_cloud_erp_customer_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_archive, '删除', NULL, NULL, 'erp_cloud_erp_customer_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户黑名单（erp_customer_blacklist）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户黑名单', '/erp_cloud/customer/erp_customer_blacklist/list', 'erp_customer_blacklist/index', 'erp_cloud_erp_customer_blacklist:list', 2, 1, 1, 0);
SET @menu_erp_customer_blacklist = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_blacklist, '新增', NULL, NULL, 'erp_cloud_erp_customer_blacklist:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_blacklist, '修改', NULL, NULL, 'erp_cloud_erp_customer_blacklist:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_blacklist, '删除', NULL, NULL, 'erp_cloud_erp_customer_blacklist:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_blacklist, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户白名单（erp_customer_whitelist）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户白名单', '/erp_cloud/customer/erp_customer_whitelist/list', 'erp_customer_whitelist/index', 'erp_cloud_erp_customer_whitelist:list', 2, 1, 1, 0);
SET @menu_erp_customer_whitelist = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_whitelist, '新增', NULL, NULL, 'erp_cloud_erp_customer_whitelist:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_whitelist, '修改', NULL, NULL, 'erp_cloud_erp_customer_whitelist:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_customer_whitelist, '删除', NULL, NULL, 'erp_cloud_erp_customer_whitelist:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_customer_whitelist, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商档案（erp_supplier）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商档案', '/erp_cloud/customer/erp_supplier/list', 'erp_supplier/index', 'erp_cloud_erp_supplier:list', 2, 1, 1, 0);
SET @menu_erp_supplier = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier, '新增', NULL, NULL, 'erp_cloud_erp_supplier:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier, '修改', NULL, NULL, 'erp_cloud_erp_supplier:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier, '删除', NULL, NULL, 'erp_cloud_erp_supplier:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商分组（erp_supplier_group）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商分组', '/erp_cloud/customer/erp_supplier_group/list', 'erp_supplier_group/index', 'erp_cloud_erp_supplier_group:list', 2, 1, 1, 0);
SET @menu_erp_supplier_group = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_group, '新增', NULL, NULL, 'erp_cloud_erp_supplier_group:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_group, '修改', NULL, NULL, 'erp_cloud_erp_supplier_group:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_group, '删除', NULL, NULL, 'erp_cloud_erp_supplier_group:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_group, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商等级（erp_supplier_level）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商等级', '/erp_cloud/customer/erp_supplier_level/list', 'erp_supplier_level/index', 'erp_cloud_erp_supplier_level:list', 2, 1, 1, 0);
SET @menu_erp_supplier_level = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_level, '新增', NULL, NULL, 'erp_cloud_erp_supplier_level:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_level, '修改', NULL, NULL, 'erp_cloud_erp_supplier_level:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_level, '删除', NULL, NULL, 'erp_cloud_erp_supplier_level:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_level, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商联系人（erp_supplier_contact）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商联系人', '/erp_cloud/customer/erp_supplier_contact/list', 'erp_supplier_contact/index', 'erp_cloud_erp_supplier_contact:list', 2, 1, 1, 0);
SET @menu_erp_supplier_contact = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contact, '新增', NULL, NULL, 'erp_cloud_erp_supplier_contact:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contact, '修改', NULL, NULL, 'erp_cloud_erp_supplier_contact:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contact, '删除', NULL, NULL, 'erp_cloud_erp_supplier_contact:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_contact, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商地址（erp_supplier_address）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商地址', '/erp_cloud/customer/erp_supplier_address/list', 'erp_supplier_address/index', 'erp_cloud_erp_supplier_address:list', 2, 1, 1, 0);
SET @menu_erp_supplier_address = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_address, '新增', NULL, NULL, 'erp_cloud_erp_supplier_address:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_address, '修改', NULL, NULL, 'erp_cloud_erp_supplier_address:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_address, '删除', NULL, NULL, 'erp_cloud_erp_supplier_address:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_address, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商银行（erp_supplier_bank）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商银行', '/erp_cloud/customer/erp_supplier_bank/list', 'erp_supplier_bank/index', 'erp_cloud_erp_supplier_bank:list', 2, 1, 1, 0);
SET @menu_erp_supplier_bank = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_bank, '新增', NULL, NULL, 'erp_cloud_erp_supplier_bank:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_bank, '修改', NULL, NULL, 'erp_cloud_erp_supplier_bank:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_bank, '删除', NULL, NULL, 'erp_cloud_erp_supplier_bank:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_bank, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商资质（erp_supplier_qualification）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商资质', '/erp_cloud/customer/erp_supplier_qualification/list', 'erp_supplier_qualification/index', 'erp_cloud_erp_supplier_qualification:list', 2, 1, 1, 0);
SET @menu_erp_supplier_qualification = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_qualification, '新增', NULL, NULL, 'erp_cloud_erp_supplier_qualification:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_qualification, '修改', NULL, NULL, 'erp_cloud_erp_supplier_qualification:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_qualification, '删除', NULL, NULL, 'erp_cloud_erp_supplier_qualification:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_qualification, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商信用（erp_supplier_credit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商信用', '/erp_cloud/customer/erp_supplier_credit/list', 'erp_supplier_credit/index', 'erp_cloud_erp_supplier_credit:list', 2, 1, 1, 0);
SET @menu_erp_supplier_credit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_credit, '新增', NULL, NULL, 'erp_cloud_erp_supplier_credit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_credit, '修改', NULL, NULL, 'erp_cloud_erp_supplier_credit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_credit, '删除', NULL, NULL, 'erp_cloud_erp_supplier_credit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_credit, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商应付余额（erp_supplier_ap）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商应付余额', '/erp_cloud/customer/erp_supplier_ap/list', 'erp_supplier_ap/index', 'erp_cloud_erp_supplier_ap:list', 2, 1, 1, 0);
SET @menu_erp_supplier_ap = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_ap, '新增', NULL, NULL, 'erp_cloud_erp_supplier_ap:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_ap, '修改', NULL, NULL, 'erp_cloud_erp_supplier_ap:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_ap, '删除', NULL, NULL, 'erp_cloud_erp_supplier_ap:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_ap, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商税务信息（erp_supplier_tax）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商税务信息', '/erp_cloud/customer/erp_supplier_tax/list', 'erp_supplier_tax/index', 'erp_cloud_erp_supplier_tax:list', 2, 1, 1, 0);
SET @menu_erp_supplier_tax = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_tax, '新增', NULL, NULL, 'erp_cloud_erp_supplier_tax:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_tax, '修改', NULL, NULL, 'erp_cloud_erp_supplier_tax:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_tax, '删除', NULL, NULL, 'erp_cloud_erp_supplier_tax:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_tax, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商合同（erp_supplier_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商合同', '/erp_cloud/customer/erp_supplier_contract/list', 'erp_supplier_contract/index', 'erp_cloud_erp_supplier_contract:list', 2, 1, 1, 0);
SET @menu_erp_supplier_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contract, '新增', NULL, NULL, 'erp_cloud_erp_supplier_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contract, '修改', NULL, NULL, 'erp_cloud_erp_supplier_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_contract, '删除', NULL, NULL, 'erp_cloud_erp_supplier_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商评估（erp_supplier_eval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商评估', '/erp_cloud/customer/erp_supplier_eval/list', 'erp_supplier_eval/index', 'erp_cloud_erp_supplier_eval:list', 2, 1, 1, 0);
SET @menu_erp_supplier_eval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_eval, '新增', NULL, NULL, 'erp_cloud_erp_supplier_eval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_eval, '修改', NULL, NULL, 'erp_cloud_erp_supplier_eval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_eval, '删除', NULL, NULL, 'erp_cloud_erp_supplier_eval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_eval, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商审核（erp_supplier_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商审核', '/erp_cloud/customer/erp_supplier_audit/list', 'erp_supplier_audit/index', 'erp_cloud_erp_supplier_audit:list', 2, 1, 1, 0);
SET @menu_erp_supplier_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_audit, '新增', NULL, NULL, 'erp_cloud_erp_supplier_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_audit, '修改', NULL, NULL, 'erp_cloud_erp_supplier_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_audit, '删除', NULL, NULL, 'erp_cloud_erp_supplier_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商变更（erp_supplier_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商变更', '/erp_cloud/customer/erp_supplier_change/list', 'erp_supplier_change/index', 'erp_cloud_erp_supplier_change:list', 2, 1, 1, 0);
SET @menu_erp_supplier_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_change, '新增', NULL, NULL, 'erp_cloud_erp_supplier_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_change, '修改', NULL, NULL, 'erp_cloud_erp_supplier_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_change, '删除', NULL, NULL, 'erp_cloud_erp_supplier_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_change, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商归档（erp_supplier_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商归档', '/erp_cloud/customer/erp_supplier_archive/list', 'erp_supplier_archive/index', 'erp_cloud_erp_supplier_archive:list', 2, 1, 1, 0);
SET @menu_erp_supplier_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_archive, '新增', NULL, NULL, 'erp_cloud_erp_supplier_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_archive, '修改', NULL, NULL, 'erp_cloud_erp_supplier_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_archive, '删除', NULL, NULL, 'erp_cloud_erp_supplier_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商黑名单（erp_supplier_blacklist）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商黑名单', '/erp_cloud/customer/erp_supplier_blacklist/list', 'erp_supplier_blacklist/index', 'erp_cloud_erp_supplier_blacklist:list', 2, 1, 1, 0);
SET @menu_erp_supplier_blacklist = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_blacklist, '新增', NULL, NULL, 'erp_cloud_erp_supplier_blacklist:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_blacklist, '修改', NULL, NULL, 'erp_cloud_erp_supplier_blacklist:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_supplier_blacklist, '删除', NULL, NULL, 'erp_cloud_erp_supplier_blacklist:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_supplier_blacklist, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合作伙伴（erp_partner）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合作伙伴', '/erp_cloud/other/erp_partner/list', 'erp_partner/index', 'erp_cloud_erp_partner:list', 2, 1, 1, 0);
SET @menu_erp_partner = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner, '新增', NULL, NULL, 'erp_cloud_erp_partner:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner, '修改', NULL, NULL, 'erp_cloud_erp_partner:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner, '删除', NULL, NULL, 'erp_cloud_erp_partner:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_partner, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合作协议（erp_partner_agreement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合作协议', '/erp_cloud/other/erp_partner_agreement/list', 'erp_partner_agreement/index', 'erp_cloud_erp_partner_agreement:list', 2, 1, 1, 0);
SET @menu_erp_partner_agreement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_agreement, '新增', NULL, NULL, 'erp_cloud_erp_partner_agreement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_agreement, '修改', NULL, NULL, 'erp_cloud_erp_partner_agreement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_agreement, '删除', NULL, NULL, 'erp_cloud_erp_partner_agreement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_partner_agreement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合作分成（erp_partner_share）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合作分成', '/erp_cloud/other/erp_partner_share/list', 'erp_partner_share/index', 'erp_cloud_erp_partner_share:list', 2, 1, 1, 0);
SET @menu_erp_partner_share = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_share, '新增', NULL, NULL, 'erp_cloud_erp_partner_share:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_share, '修改', NULL, NULL, 'erp_cloud_erp_partner_share:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_share, '删除', NULL, NULL, 'erp_cloud_erp_partner_share:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_partner_share, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合作伙伴联系人（erp_partner_contact）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合作伙伴联系人', '/erp_cloud/other/erp_partner_contact/list', 'erp_partner_contact/index', 'erp_cloud_erp_partner_contact:list', 2, 1, 1, 0);
SET @menu_erp_partner_contact = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_contact, '新增', NULL, NULL, 'erp_cloud_erp_partner_contact:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_contact, '修改', NULL, NULL, 'erp_cloud_erp_partner_contact:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_partner_contact, '删除', NULL, NULL, 'erp_cloud_erp_partner_contact:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_partner_contact, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会计科目（erp_gl_account）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会计科目', '/erp_cloud/other/erp_gl_account/list', 'erp_gl_account/index', 'erp_cloud_erp_gl_account:list', 2, 1, 1, 0);
SET @menu_erp_gl_account = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account, '新增', NULL, NULL, 'erp_cloud_erp_gl_account:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account, '修改', NULL, NULL, 'erp_cloud_erp_gl_account:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account, '删除', NULL, NULL, 'erp_cloud_erp_gl_account:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_account, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 科目组（erp_gl_account_group）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '科目组', '/erp_cloud/other/erp_gl_account_group/list', 'erp_gl_account_group/index', 'erp_cloud_erp_gl_account_group:list', 2, 1, 1, 0);
SET @menu_erp_gl_account_group = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_group, '新增', NULL, NULL, 'erp_cloud_erp_gl_account_group:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_group, '修改', NULL, NULL, 'erp_cloud_erp_gl_account_group:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_group, '删除', NULL, NULL, 'erp_cloud_erp_gl_account_group:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_account_group, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会计期间（erp_gl_period）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会计期间', '/erp_cloud/other/erp_gl_period/list', 'erp_gl_period/index', 'erp_cloud_erp_gl_period:list', 2, 1, 1, 0);
SET @menu_erp_gl_period = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period, '新增', NULL, NULL, 'erp_cloud_erp_gl_period:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period, '修改', NULL, NULL, 'erp_cloud_erp_gl_period:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period, '删除', NULL, NULL, 'erp_cloud_erp_gl_period:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_period, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 总账（erp_gl_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '总账', '/erp_cloud/other/erp_gl_ledger/list', 'erp_gl_ledger/index', 'erp_cloud_erp_gl_ledger:list', 2, 1, 1, 0);
SET @menu_erp_gl_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_ledger, '新增', NULL, NULL, 'erp_cloud_erp_gl_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_ledger, '修改', NULL, NULL, 'erp_cloud_erp_gl_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_ledger, '删除', NULL, NULL, 'erp_cloud_erp_gl_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 明细账（erp_gl_subledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '明细账', '/erp_cloud/other/erp_gl_subledger/list', 'erp_gl_subledger/index', 'erp_cloud_erp_gl_subledger:list', 2, 1, 1, 0);
SET @menu_erp_gl_subledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_subledger, '新增', NULL, NULL, 'erp_cloud_erp_gl_subledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_subledger, '修改', NULL, NULL, 'erp_cloud_erp_gl_subledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_subledger, '删除', NULL, NULL, 'erp_cloud_erp_gl_subledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_subledger, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 日记账（erp_gl_journal）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '日记账', '/erp_cloud/other/erp_gl_journal/list', 'erp_gl_journal/index', 'erp_cloud_erp_gl_journal:list', 2, 1, 1, 0);
SET @menu_erp_gl_journal = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_journal, '新增', NULL, NULL, 'erp_cloud_erp_gl_journal:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_journal, '修改', NULL, NULL, 'erp_cloud_erp_gl_journal:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_journal, '删除', NULL, NULL, 'erp_cloud_erp_gl_journal:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_journal, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会计凭证（erp_gl_voucher）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会计凭证', '/erp_cloud/other/erp_gl_voucher/list', 'erp_gl_voucher/index', 'erp_cloud_erp_gl_voucher:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 凭证分录（erp_gl_voucher_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '凭证分录', '/erp_cloud/other/erp_gl_voucher_item/list', 'erp_gl_voucher_item/index', 'erp_cloud_erp_gl_voucher_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_item, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 凭证类型（erp_gl_voucher_type）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '凭证类型', '/erp_cloud/base/erp_gl_voucher_type/list', 'erp_gl_voucher_type/index', 'erp_cloud_erp_gl_voucher_type:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_type = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_type, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_type:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_type, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_type:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_type, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_type:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_type, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 凭证模板（erp_gl_voucher_template）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '凭证模板', '/erp_cloud/other/erp_gl_voucher_template/list', 'erp_gl_voucher_template/index', 'erp_cloud_erp_gl_voucher_template:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_template = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_template, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_template:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_template, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_template:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_template, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_template:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_template, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 凭证审批（erp_gl_voucher_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '凭证审批', '/erp_cloud/flow/erp_gl_voucher_approval/list', 'erp_gl_voucher_approval/index', 'erp_cloud_erp_gl_voucher_approval:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_approval, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_approval, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_approval, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 凭证附件（erp_gl_voucher_attach）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '凭证附件', '/erp_cloud/other/erp_gl_voucher_attach/list', 'erp_gl_voucher_attach/index', 'erp_cloud_erp_gl_voucher_attach:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_attach = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_attach, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_attach:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_attach, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_attach:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_attach, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_attach:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_attach, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 凭证冲销（erp_gl_voucher_reverse）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '凭证冲销', '/erp_cloud/other/erp_gl_voucher_reverse/list', 'erp_gl_voucher_reverse/index', 'erp_cloud_erp_gl_voucher_reverse:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_reverse = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_reverse, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_reverse:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_reverse, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_reverse:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_reverse, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_reverse:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_reverse, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 科目余额（erp_gl_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '科目余额', '/erp_cloud/other/erp_gl_balance/list', 'erp_gl_balance/index', 'erp_cloud_erp_gl_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 试算平衡（erp_gl_trial_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '试算平衡', '/erp_cloud/other/erp_gl_trial_balance/list', 'erp_gl_trial_balance/index', 'erp_cloud_erp_gl_trial_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_trial_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_trial_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_trial_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_trial_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_trial_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_trial_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_trial_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_trial_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 期末结账（erp_gl_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '期末结账', '/erp_cloud/other/erp_gl_period_close/list', 'erp_gl_period_close/index', 'erp_cloud_erp_gl_period_close:list', 2, 1, 1, 0);
SET @menu_erp_gl_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_close, '新增', NULL, NULL, 'erp_cloud_erp_gl_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_close, '修改', NULL, NULL, 'erp_cloud_erp_gl_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_close, '删除', NULL, NULL, 'erp_cloud_erp_gl_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 结账检查（erp_gl_close_check）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '结账检查', '/erp_cloud/other/erp_gl_close_check/list', 'erp_gl_close_check/index', 'erp_cloud_erp_gl_close_check:list', 2, 1, 1, 0);
SET @menu_erp_gl_close_check = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_close_check, '新增', NULL, NULL, 'erp_cloud_erp_gl_close_check:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_close_check, '修改', NULL, NULL, 'erp_cloud_erp_gl_close_check:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_close_check, '删除', NULL, NULL, 'erp_cloud_erp_gl_close_check:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_close_check, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 结转损益（erp_gl_carry_forward）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '结转损益', '/erp_cloud/other/erp_gl_carry_forward/list', 'erp_gl_carry_forward/index', 'erp_cloud_erp_gl_carry_forward:list', 2, 1, 1, 0);
SET @menu_erp_gl_carry_forward = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_carry_forward, '新增', NULL, NULL, 'erp_cloud_erp_gl_carry_forward:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_carry_forward, '修改', NULL, NULL, 'erp_cloud_erp_gl_carry_forward:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_carry_forward, '删除', NULL, NULL, 'erp_cloud_erp_gl_carry_forward:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_carry_forward, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 汇兑损益（erp_gl_exchange_diff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '汇兑损益', '/erp_cloud/other/erp_gl_exchange_diff/list', 'erp_gl_exchange_diff/index', 'erp_cloud_erp_gl_exchange_diff:list', 2, 1, 1, 0);
SET @menu_erp_gl_exchange_diff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_exchange_diff, '新增', NULL, NULL, 'erp_cloud_erp_gl_exchange_diff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_exchange_diff, '修改', NULL, NULL, 'erp_cloud_erp_gl_exchange_diff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_exchange_diff, '删除', NULL, NULL, 'erp_cloud_erp_gl_exchange_diff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_exchange_diff, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 账项调整（erp_gl_adjust）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '账项调整', '/erp_cloud/other/erp_gl_adjust/list', 'erp_gl_adjust/index', 'erp_cloud_erp_gl_adjust:list', 2, 1, 1, 0);
SET @menu_erp_gl_adjust = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_adjust, '新增', NULL, NULL, 'erp_cloud_erp_gl_adjust:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_adjust, '修改', NULL, NULL, 'erp_cloud_erp_gl_adjust:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_adjust, '删除', NULL, NULL, 'erp_cloud_erp_gl_adjust:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_adjust, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 总账对账（erp_gl_reconcile）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '总账对账', '/erp_cloud/other/erp_gl_reconcile/list', 'erp_gl_reconcile/index', 'erp_cloud_erp_gl_reconcile:list', 2, 1, 1, 0);
SET @menu_erp_gl_reconcile = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile, '新增', NULL, NULL, 'erp_cloud_erp_gl_reconcile:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile, '修改', NULL, NULL, 'erp_cloud_erp_gl_reconcile:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile, '删除', NULL, NULL, 'erp_cloud_erp_gl_reconcile:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_reconcile, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 对账差异（erp_gl_reconcile_diff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '对账差异', '/erp_cloud/other/erp_gl_reconcile_diff/list', 'erp_gl_reconcile_diff/index', 'erp_cloud_erp_gl_reconcile_diff:list', 2, 1, 1, 0);
SET @menu_erp_gl_reconcile_diff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile_diff, '新增', NULL, NULL, 'erp_cloud_erp_gl_reconcile_diff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile_diff, '修改', NULL, NULL, 'erp_cloud_erp_gl_reconcile_diff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reconcile_diff, '删除', NULL, NULL, 'erp_cloud_erp_gl_reconcile_diff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_reconcile_diff, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 现金流量（erp_gl_cashflow）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '现金流量', '/erp_cloud/flow/erp_gl_cashflow/list', 'erp_gl_cashflow/index', 'erp_cloud_erp_gl_cashflow:list', 2, 1, 1, 0);
SET @menu_erp_gl_cashflow = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow, '新增', NULL, NULL, 'erp_cloud_erp_gl_cashflow:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow, '修改', NULL, NULL, 'erp_cloud_erp_gl_cashflow:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow, '删除', NULL, NULL, 'erp_cloud_erp_gl_cashflow:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_cashflow, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 现金流量明细（erp_gl_cashflow_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '现金流量明细', '/erp_cloud/flow/erp_gl_cashflow_item/list', 'erp_gl_cashflow_item/index', 'erp_cloud_erp_gl_cashflow_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_cashflow_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_cashflow_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_cashflow_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cashflow_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_cashflow_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_cashflow_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 财务预算（erp_gl_budget）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '财务预算', '/erp_cloud/other/erp_gl_budget/list', 'erp_gl_budget/index', 'erp_cloud_erp_gl_budget:list', 2, 1, 1, 0);
SET @menu_erp_gl_budget = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget, '新增', NULL, NULL, 'erp_cloud_erp_gl_budget:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget, '修改', NULL, NULL, 'erp_cloud_erp_gl_budget:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget, '删除', NULL, NULL, 'erp_cloud_erp_gl_budget:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_budget, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预算明细（erp_gl_budget_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预算明细', '/erp_cloud/other/erp_gl_budget_item/list', 'erp_gl_budget_item/index', 'erp_cloud_erp_gl_budget_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_budget_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_budget_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_budget_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_budget_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_budget_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预算控制（erp_gl_budget_control）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预算控制', '/erp_cloud/other/erp_gl_budget_control/list', 'erp_gl_budget_control/index', 'erp_cloud_erp_gl_budget_control:list', 2, 1, 1, 0);
SET @menu_erp_gl_budget_control = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_control, '新增', NULL, NULL, 'erp_cloud_erp_gl_budget_control:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_control, '修改', NULL, NULL, 'erp_cloud_erp_gl_budget_control:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_control, '删除', NULL, NULL, 'erp_cloud_erp_gl_budget_control:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_budget_control, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预算执行（erp_gl_budget_exec）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预算执行', '/erp_cloud/other/erp_gl_budget_exec/list', 'erp_gl_budget_exec/index', 'erp_cloud_erp_gl_budget_exec:list', 2, 1, 1, 0);
SET @menu_erp_gl_budget_exec = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_exec, '新增', NULL, NULL, 'erp_cloud_erp_gl_budget_exec:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_exec, '修改', NULL, NULL, 'erp_cloud_erp_gl_budget_exec:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_budget_exec, '删除', NULL, NULL, 'erp_cloud_erp_gl_budget_exec:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_budget_exec, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本中心余额（erp_gl_cost_center_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本中心余额', '/erp_cloud/charge/erp_gl_cost_center_balance/list', 'erp_gl_cost_center_balance/index', 'erp_cloud_erp_gl_cost_center_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_cost_center_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cost_center_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_cost_center_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cost_center_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_cost_center_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cost_center_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_cost_center_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_cost_center_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 利润中心余额（erp_gl_profit_center_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '利润中心余额', '/erp_cloud/other/erp_gl_profit_center_balance/list', 'erp_gl_profit_center_balance/index', 'erp_cloud_erp_gl_profit_center_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_profit_center_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_profit_center_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_profit_center_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_profit_center_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_profit_center_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_profit_center_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_profit_center_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_profit_center_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 核算维度（erp_gl_dimension）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '核算维度', '/erp_cloud/other/erp_gl_dimension/list', 'erp_gl_dimension/index', 'erp_cloud_erp_gl_dimension:list', 2, 1, 1, 0);
SET @menu_erp_gl_dimension = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension, '新增', NULL, NULL, 'erp_cloud_erp_gl_dimension:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension, '修改', NULL, NULL, 'erp_cloud_erp_gl_dimension:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension, '删除', NULL, NULL, 'erp_cloud_erp_gl_dimension:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_dimension, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维度值（erp_gl_dimension_value）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维度值', '/erp_cloud/other/erp_gl_dimension_value/list', 'erp_gl_dimension_value/index', 'erp_cloud_erp_gl_dimension_value:list', 2, 1, 1, 0);
SET @menu_erp_gl_dimension_value = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension_value, '新增', NULL, NULL, 'erp_cloud_erp_gl_dimension_value:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension_value, '修改', NULL, NULL, 'erp_cloud_erp_gl_dimension_value:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_dimension_value, '删除', NULL, NULL, 'erp_cloud_erp_gl_dimension_value:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_dimension_value, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 财务报表（erp_gl_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '财务报表', '/erp_cloud/other/erp_gl_report/list', 'erp_gl_report/index', 'erp_cloud_erp_gl_report:list', 2, 1, 1, 0);
SET @menu_erp_gl_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report, '新增', NULL, NULL, 'erp_cloud_erp_gl_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report, '修改', NULL, NULL, 'erp_cloud_erp_gl_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report, '删除', NULL, NULL, 'erp_cloud_erp_gl_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表项目（erp_gl_report_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表项目', '/erp_cloud/other/erp_gl_report_item/list', 'erp_gl_report_item/index', 'erp_cloud_erp_gl_report_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_report_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_report_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_report_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_report_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_report_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_report_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产负债表（erp_gl_bs）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产负债表', '/erp_cloud/other/erp_gl_bs/list', 'erp_gl_bs/index', 'erp_cloud_erp_gl_bs:list', 2, 1, 1, 0);
SET @menu_erp_gl_bs = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_bs, '新增', NULL, NULL, 'erp_cloud_erp_gl_bs:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_bs, '修改', NULL, NULL, 'erp_cloud_erp_gl_bs:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_bs, '删除', NULL, NULL, 'erp_cloud_erp_gl_bs:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_bs, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 利润表（erp_gl_is）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '利润表', '/erp_cloud/other/erp_gl_is/list', 'erp_gl_is/index', 'erp_cloud_erp_gl_is:list', 2, 1, 1, 0);
SET @menu_erp_gl_is = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_is, '新增', NULL, NULL, 'erp_cloud_erp_gl_is:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_is, '修改', NULL, NULL, 'erp_cloud_erp_gl_is:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_is, '删除', NULL, NULL, 'erp_cloud_erp_gl_is:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_is, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 现金流量表（erp_gl_cf）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '现金流量表', '/erp_cloud/other/erp_gl_cf/list', 'erp_gl_cf/index', 'erp_cloud_erp_gl_cf:list', 2, 1, 1, 0);
SET @menu_erp_gl_cf = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cf, '新增', NULL, NULL, 'erp_cloud_erp_gl_cf:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cf, '修改', NULL, NULL, 'erp_cloud_erp_gl_cf:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_cf, '删除', NULL, NULL, 'erp_cloud_erp_gl_cf:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_cf, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 财务审计（erp_gl_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '财务审计', '/erp_cloud/other/erp_gl_audit/list', 'erp_gl_audit/index', 'erp_cloud_erp_gl_audit:list', 2, 1, 1, 0);
SET @menu_erp_gl_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit, '新增', NULL, NULL, 'erp_cloud_erp_gl_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit, '修改', NULL, NULL, 'erp_cloud_erp_gl_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit, '删除', NULL, NULL, 'erp_cloud_erp_gl_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 审计明细（erp_gl_audit_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '审计明细', '/erp_cloud/other/erp_gl_audit_item/list', 'erp_gl_audit_item/index', 'erp_cloud_erp_gl_audit_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_audit_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_audit_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_audit_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_audit_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_audit_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_audit_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 账期锁定（erp_gl_lock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '账期锁定', '/erp_cloud/other/erp_gl_lock/list', 'erp_gl_lock/index', 'erp_cloud_erp_gl_lock:list', 2, 1, 1, 0);
SET @menu_erp_gl_lock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_lock, '新增', NULL, NULL, 'erp_cloud_erp_gl_lock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_lock, '修改', NULL, NULL, 'erp_cloud_erp_gl_lock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_lock, '删除', NULL, NULL, 'erp_cloud_erp_gl_lock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_lock, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 反结账（erp_gl_reopen）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '反结账', '/erp_cloud/other/erp_gl_reopen/list', 'erp_gl_reopen/index', 'erp_cloud_erp_gl_reopen:list', 2, 1, 1, 0);
SET @menu_erp_gl_reopen = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reopen, '新增', NULL, NULL, 'erp_cloud_erp_gl_reopen:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reopen, '修改', NULL, NULL, 'erp_cloud_erp_gl_reopen:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reopen, '删除', NULL, NULL, 'erp_cloud_erp_gl_reopen:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_reopen, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 期间报表（erp_gl_period_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '期间报表', '/erp_cloud/other/erp_gl_period_report/list', 'erp_gl_period_report/index', 'erp_cloud_erp_gl_period_report:list', 2, 1, 1, 0);
SET @menu_erp_gl_period_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_report, '新增', NULL, NULL, 'erp_cloud_erp_gl_period_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_report, '修改', NULL, NULL, 'erp_cloud_erp_gl_period_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_period_report, '删除', NULL, NULL, 'erp_cloud_erp_gl_period_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_period_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 科目变更史（erp_gl_account_history）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '科目变更史', '/erp_cloud/other/erp_gl_account_history/list', 'erp_gl_account_history/index', 'erp_cloud_erp_gl_account_history:list', 2, 1, 1, 0);
SET @menu_erp_gl_account_history = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_history, '新增', NULL, NULL, 'erp_cloud_erp_gl_account_history:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_history, '修改', NULL, NULL, 'erp_cloud_erp_gl_account_history:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_history, '删除', NULL, NULL, 'erp_cloud_erp_gl_account_history:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_account_history, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 辅助核算余额（erp_gl_aux_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '辅助核算余额', '/erp_cloud/other/erp_gl_aux_balance/list', 'erp_gl_aux_balance/index', 'erp_cloud_erp_gl_aux_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_aux_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_aux_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_aux_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_aux_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_aux_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_aux_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_aux_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_aux_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 内部往来（erp_gl_intercompany）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '内部往来', '/erp_cloud/other/erp_gl_intercompany/list', 'erp_gl_intercompany/index', 'erp_cloud_erp_gl_intercompany:list', 2, 1, 1, 0);
SET @menu_erp_gl_intercompany = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_intercompany, '新增', NULL, NULL, 'erp_cloud_erp_gl_intercompany:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_intercompany, '修改', NULL, NULL, 'erp_cloud_erp_gl_intercompany:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_intercompany, '删除', NULL, NULL, 'erp_cloud_erp_gl_intercompany:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_intercompany, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合并抵消（erp_gl_elimination）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合并抵消', '/erp_cloud/other/erp_gl_elimination/list', 'erp_gl_elimination/index', 'erp_cloud_erp_gl_elimination:list', 2, 1, 1, 0);
SET @menu_erp_gl_elimination = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_elimination, '新增', NULL, NULL, 'erp_cloud_erp_gl_elimination:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_elimination, '修改', NULL, NULL, 'erp_cloud_erp_gl_elimination:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_elimination, '删除', NULL, NULL, 'erp_cloud_erp_gl_elimination:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_elimination, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合并报表（erp_gl_consolidation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合并报表', '/erp_cloud/other/erp_gl_consolidation/list', 'erp_gl_consolidation/index', 'erp_cloud_erp_gl_consolidation:list', 2, 1, 1, 0);
SET @menu_erp_gl_consolidation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_consolidation, '新增', NULL, NULL, 'erp_cloud_erp_gl_consolidation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_consolidation, '修改', NULL, NULL, 'erp_cloud_erp_gl_consolidation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_consolidation, '删除', NULL, NULL, 'erp_cloud_erp_gl_consolidation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_consolidation, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 纳税申报（erp_gl_tax_declare）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '纳税申报', '/erp_cloud/other/erp_gl_tax_declare/list', 'erp_gl_tax_declare/index', 'erp_cloud_erp_gl_tax_declare:list', 2, 1, 1, 0);
SET @menu_erp_gl_tax_declare = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_declare, '新增', NULL, NULL, 'erp_cloud_erp_gl_tax_declare:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_declare, '修改', NULL, NULL, 'erp_cloud_erp_gl_tax_declare:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_declare, '删除', NULL, NULL, 'erp_cloud_erp_gl_tax_declare:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_tax_declare, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 税项明细（erp_gl_tax_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '税项明细', '/erp_cloud/other/erp_gl_tax_item/list', 'erp_gl_tax_item/index', 'erp_cloud_erp_gl_tax_item:list', 2, 1, 1, 0);
SET @menu_erp_gl_tax_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_item, '新增', NULL, NULL, 'erp_cloud_erp_gl_tax_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_item, '修改', NULL, NULL, 'erp_cloud_erp_gl_tax_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_tax_item, '删除', NULL, NULL, 'erp_cloud_erp_gl_tax_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_tax_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发票登记（erp_gl_invoice_register）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发票登记', '/erp_cloud/other/erp_gl_invoice_register/list', 'erp_gl_invoice_register/index', 'erp_cloud_erp_gl_invoice_register:list', 2, 1, 1, 0);
SET @menu_erp_gl_invoice_register = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_invoice_register, '新增', NULL, NULL, 'erp_cloud_erp_gl_invoice_register:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_invoice_register, '修改', NULL, NULL, 'erp_cloud_erp_gl_invoice_register:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_invoice_register, '删除', NULL, NULL, 'erp_cloud_erp_gl_invoice_register:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_invoice_register, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 凭证批量（erp_gl_voucher_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '凭证批量', '/erp_cloud/product/erp_gl_voucher_batch/list', 'erp_gl_voucher_batch/index', 'erp_cloud_erp_gl_voucher_batch:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_batch, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_batch, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_batch, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 冲销批次（erp_gl_reversal_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '冲销批次', '/erp_cloud/product/erp_gl_reversal_batch/list', 'erp_gl_reversal_batch/index', 'erp_cloud_erp_gl_reversal_batch:list', 2, 1, 1, 0);
SET @menu_erp_gl_reversal_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reversal_batch, '新增', NULL, NULL, 'erp_cloud_erp_gl_reversal_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reversal_batch, '修改', NULL, NULL, 'erp_cloud_erp_gl_reversal_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_reversal_batch, '删除', NULL, NULL, 'erp_cloud_erp_gl_reversal_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_reversal_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 总账同步（erp_gl_sync）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '总账同步', '/erp_cloud/other/erp_gl_sync/list', 'erp_gl_sync/index', 'erp_cloud_erp_gl_sync:list', 2, 1, 1, 0);
SET @menu_erp_gl_sync = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_sync, '新增', NULL, NULL, 'erp_cloud_erp_gl_sync:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_sync, '修改', NULL, NULL, 'erp_cloud_erp_gl_sync:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_sync, '删除', NULL, NULL, 'erp_cloud_erp_gl_sync:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_sync, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 科目期末余额（erp_gl_account_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '科目期末余额', '/erp_cloud/other/erp_gl_account_balance/list', 'erp_gl_account_balance/index', 'erp_cloud_erp_gl_account_balance:list', 2, 1, 1, 0);
SET @menu_erp_gl_account_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_balance, '新增', NULL, NULL, 'erp_cloud_erp_gl_account_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_balance, '修改', NULL, NULL, 'erp_cloud_erp_gl_account_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_account_balance, '删除', NULL, NULL, 'erp_cloud_erp_gl_account_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_account_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收发票（erp_ar_invoice）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收发票', '/erp_cloud/other/erp_ar_invoice/list', 'erp_ar_invoice/index', 'erp_cloud_erp_ar_invoice:list', 2, 1, 1, 0);
SET @menu_erp_ar_invoice = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice, '新增', NULL, NULL, 'erp_cloud_erp_ar_invoice:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice, '修改', NULL, NULL, 'erp_cloud_erp_ar_invoice:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice, '删除', NULL, NULL, 'erp_cloud_erp_ar_invoice:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_invoice, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收发票明细（erp_ar_invoice_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收发票明细', '/erp_cloud/other/erp_ar_invoice_item/list', 'erp_ar_invoice_item/index', 'erp_cloud_erp_ar_invoice_item:list', 2, 1, 1, 0);
SET @menu_erp_ar_invoice_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice_item, '新增', NULL, NULL, 'erp_cloud_erp_ar_invoice_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice_item, '修改', NULL, NULL, 'erp_cloud_erp_ar_invoice_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_invoice_item, '删除', NULL, NULL, 'erp_cloud_erp_ar_invoice_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_invoice_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收单（erp_ar_bill）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收单', '/erp_cloud/other/erp_ar_bill/list', 'erp_ar_bill/index', 'erp_cloud_erp_ar_bill:list', 2, 1, 1, 0);
SET @menu_erp_ar_bill = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bill, '新增', NULL, NULL, 'erp_cloud_erp_ar_bill:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bill, '修改', NULL, NULL, 'erp_cloud_erp_ar_bill:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bill, '删除', NULL, NULL, 'erp_cloud_erp_ar_bill:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_bill, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 收款单（erp_ar_receipt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '收款单', '/erp_cloud/inbound/erp_ar_receipt/list', 'erp_ar_receipt/index', 'erp_cloud_erp_ar_receipt:list', 2, 1, 1, 0);
SET @menu_erp_ar_receipt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt, '新增', NULL, NULL, 'erp_cloud_erp_ar_receipt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt, '修改', NULL, NULL, 'erp_cloud_erp_ar_receipt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt, '删除', NULL, NULL, 'erp_cloud_erp_ar_receipt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_receipt, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 收款明细（erp_ar_receipt_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '收款明细', '/erp_cloud/inbound/erp_ar_receipt_item/list', 'erp_ar_receipt_item/index', 'erp_cloud_erp_ar_receipt_item:list', 2, 1, 1, 0);
SET @menu_erp_ar_receipt_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt_item, '新增', NULL, NULL, 'erp_cloud_erp_ar_receipt_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt_item, '修改', NULL, NULL, 'erp_cloud_erp_ar_receipt_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_receipt_item, '删除', NULL, NULL, 'erp_cloud_erp_ar_receipt_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_receipt_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 贷项通知单（erp_ar_credit_note）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '贷项通知单', '/erp_cloud/other/erp_ar_credit_note/list', 'erp_ar_credit_note/index', 'erp_cloud_erp_ar_credit_note:list', 2, 1, 1, 0);
SET @menu_erp_ar_credit_note = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_note, '新增', NULL, NULL, 'erp_cloud_erp_ar_credit_note:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_note, '修改', NULL, NULL, 'erp_cloud_erp_ar_credit_note:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_note, '删除', NULL, NULL, 'erp_cloud_erp_ar_credit_note:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_credit_note, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 借项通知单（erp_ar_debit_note）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '借项通知单', '/erp_cloud/other/erp_ar_debit_note/list', 'erp_ar_debit_note/index', 'erp_cloud_erp_ar_debit_note:list', 2, 1, 1, 0);
SET @menu_erp_ar_debit_note = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_debit_note, '新增', NULL, NULL, 'erp_cloud_erp_ar_debit_note:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_debit_note, '修改', NULL, NULL, 'erp_cloud_erp_ar_debit_note:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_debit_note, '删除', NULL, NULL, 'erp_cloud_erp_ar_debit_note:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_debit_note, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预收款（erp_ar_advance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预收款', '/erp_cloud/other/erp_ar_advance/list', 'erp_ar_advance/index', 'erp_cloud_erp_ar_advance:list', 2, 1, 1, 0);
SET @menu_erp_ar_advance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_advance, '新增', NULL, NULL, 'erp_cloud_erp_ar_advance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_advance, '修改', NULL, NULL, 'erp_cloud_erp_ar_advance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_advance, '删除', NULL, NULL, 'erp_cloud_erp_ar_advance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_advance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收核销（erp_ar_offset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收核销', '/erp_cloud/other/erp_ar_offset/list', 'erp_ar_offset/index', 'erp_cloud_erp_ar_offset:list', 2, 1, 1, 0);
SET @menu_erp_ar_offset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset, '新增', NULL, NULL, 'erp_cloud_erp_ar_offset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset, '修改', NULL, NULL, 'erp_cloud_erp_ar_offset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset, '删除', NULL, NULL, 'erp_cloud_erp_ar_offset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_offset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 核销明细（erp_ar_offset_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '核销明细', '/erp_cloud/other/erp_ar_offset_item/list', 'erp_ar_offset_item/index', 'erp_cloud_erp_ar_offset_item:list', 2, 1, 1, 0);
SET @menu_erp_ar_offset_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset_item, '新增', NULL, NULL, 'erp_cloud_erp_ar_offset_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset_item, '修改', NULL, NULL, 'erp_cloud_erp_ar_offset_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_offset_item, '删除', NULL, NULL, 'erp_cloud_erp_ar_offset_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_offset_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收账龄（erp_ar_aging）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收账龄', '/erp_cloud/other/erp_ar_aging/list', 'erp_ar_aging/index', 'erp_cloud_erp_ar_aging:list', 2, 1, 1, 0);
SET @menu_erp_ar_aging = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_aging, '新增', NULL, NULL, 'erp_cloud_erp_ar_aging:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_aging, '修改', NULL, NULL, 'erp_cloud_erp_ar_aging:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_aging, '删除', NULL, NULL, 'erp_cloud_erp_ar_aging:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_aging, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 催款记录（erp_ar_dunning）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '催款记录', '/erp_cloud/other/erp_ar_dunning/list', 'erp_ar_dunning/index', 'erp_cloud_erp_ar_dunning:list', 2, 1, 1, 0);
SET @menu_erp_ar_dunning = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning, '新增', NULL, NULL, 'erp_cloud_erp_ar_dunning:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning, '修改', NULL, NULL, 'erp_cloud_erp_ar_dunning:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning, '删除', NULL, NULL, 'erp_cloud_erp_ar_dunning:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_dunning, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 催款级别（erp_ar_dunning_level）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '催款级别', '/erp_cloud/other/erp_ar_dunning_level/list', 'erp_ar_dunning_level/index', 'erp_cloud_erp_ar_dunning_level:list', 2, 1, 1, 0);
SET @menu_erp_ar_dunning_level = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning_level, '新增', NULL, NULL, 'erp_cloud_erp_ar_dunning_level:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning_level, '修改', NULL, NULL, 'erp_cloud_erp_ar_dunning_level:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dunning_level, '删除', NULL, NULL, 'erp_cloud_erp_ar_dunning_level:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_dunning_level, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 坏账计提（erp_ar_bad_debt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '坏账计提', '/erp_cloud/other/erp_ar_bad_debt/list', 'erp_ar_bad_debt/index', 'erp_cloud_erp_ar_bad_debt:list', 2, 1, 1, 0);
SET @menu_erp_ar_bad_debt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt, '新增', NULL, NULL, 'erp_cloud_erp_ar_bad_debt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt, '修改', NULL, NULL, 'erp_cloud_erp_ar_bad_debt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt, '删除', NULL, NULL, 'erp_cloud_erp_ar_bad_debt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_bad_debt, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 坏账核销（erp_ar_bad_debt_writeoff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '坏账核销', '/erp_cloud/other/erp_ar_bad_debt_writeoff/list', 'erp_ar_bad_debt_writeoff/index', 'erp_cloud_erp_ar_bad_debt_writeoff:list', 2, 1, 1, 0);
SET @menu_erp_ar_bad_debt_writeoff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt_writeoff, '新增', NULL, NULL, 'erp_cloud_erp_ar_bad_debt_writeoff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt_writeoff, '修改', NULL, NULL, 'erp_cloud_erp_ar_bad_debt_writeoff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_bad_debt_writeoff, '删除', NULL, NULL, 'erp_cloud_erp_ar_bad_debt_writeoff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_bad_debt_writeoff, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 坏账准备（erp_ar_provision）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '坏账准备', '/erp_cloud/other/erp_ar_provision/list', 'erp_ar_provision/index', 'erp_cloud_erp_ar_provision:list', 2, 1, 1, 0);
SET @menu_erp_ar_provision = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_provision, '新增', NULL, NULL, 'erp_cloud_erp_ar_provision:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_provision, '修改', NULL, NULL, 'erp_cloud_erp_ar_provision:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_provision, '删除', NULL, NULL, 'erp_cloud_erp_ar_provision:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_provision, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 信用检查（erp_ar_credit_check）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '信用检查', '/erp_cloud/other/erp_ar_credit_check/list', 'erp_ar_credit_check/index', 'erp_cloud_erp_ar_credit_check:list', 2, 1, 1, 0);
SET @menu_erp_ar_credit_check = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_check, '新增', NULL, NULL, 'erp_cloud_erp_ar_credit_check:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_check, '修改', NULL, NULL, 'erp_cloud_erp_ar_credit_check:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_check, '删除', NULL, NULL, 'erp_cloud_erp_ar_credit_check:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_credit_check, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 信用冻结（erp_ar_credit_hold）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '信用冻结', '/erp_cloud/other/erp_ar_credit_hold/list', 'erp_ar_credit_hold/index', 'erp_cloud_erp_ar_credit_hold:list', 2, 1, 1, 0);
SET @menu_erp_ar_credit_hold = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_hold, '新增', NULL, NULL, 'erp_cloud_erp_ar_credit_hold:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_hold, '修改', NULL, NULL, 'erp_cloud_erp_ar_credit_hold:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_credit_hold, '删除', NULL, NULL, 'erp_cloud_erp_ar_credit_hold:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_credit_hold, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收争议（erp_ar_dispute）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收争议', '/erp_cloud/other/erp_ar_dispute/list', 'erp_ar_dispute/index', 'erp_cloud_erp_ar_dispute:list', 2, 1, 1, 0);
SET @menu_erp_ar_dispute = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute, '新增', NULL, NULL, 'erp_cloud_erp_ar_dispute:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute, '修改', NULL, NULL, 'erp_cloud_erp_ar_dispute:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute, '删除', NULL, NULL, 'erp_cloud_erp_ar_dispute:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_dispute, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 争议处理（erp_ar_dispute_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '争议处理', '/erp_cloud/other/erp_ar_dispute_handle/list', 'erp_ar_dispute_handle/index', 'erp_cloud_erp_ar_dispute_handle:list', 2, 1, 1, 0);
SET @menu_erp_ar_dispute_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute_handle, '新增', NULL, NULL, 'erp_cloud_erp_ar_dispute_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute_handle, '修改', NULL, NULL, 'erp_cloud_erp_ar_dispute_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_dispute_handle, '删除', NULL, NULL, 'erp_cloud_erp_ar_dispute_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_dispute_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退款单（erp_ar_refund）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退款单', '/erp_cloud/other/erp_ar_refund/list', 'erp_ar_refund/index', 'erp_cloud_erp_ar_refund:list', 2, 1, 1, 0);
SET @menu_erp_ar_refund = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_refund, '新增', NULL, NULL, 'erp_cloud_erp_ar_refund:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_refund, '修改', NULL, NULL, 'erp_cloud_erp_ar_refund:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_refund, '删除', NULL, NULL, 'erp_cloud_erp_ar_refund:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_refund, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 现金折扣（erp_ar_discount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '现金折扣', '/erp_cloud/other/erp_ar_discount/list', 'erp_ar_discount/index', 'erp_cloud_erp_ar_discount:list', 2, 1, 1, 0);
SET @menu_erp_ar_discount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_discount, '新增', NULL, NULL, 'erp_cloud_erp_ar_discount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_discount, '修改', NULL, NULL, 'erp_cloud_erp_ar_discount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_discount, '删除', NULL, NULL, 'erp_cloud_erp_ar_discount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_discount, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 滞纳金（erp_ar_late_fee）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '滞纳金', '/erp_cloud/charge/erp_ar_late_fee/list', 'erp_ar_late_fee/index', 'erp_cloud_erp_ar_late_fee:list', 2, 1, 1, 0);
SET @menu_erp_ar_late_fee = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_late_fee, '新增', NULL, NULL, 'erp_cloud_erp_ar_late_fee:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_late_fee, '修改', NULL, NULL, 'erp_cloud_erp_ar_late_fee:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_late_fee, '删除', NULL, NULL, 'erp_cloud_erp_ar_late_fee:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_late_fee, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 债权转让（erp_ar_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '债权转让', '/erp_cloud/other/erp_ar_transfer/list', 'erp_ar_transfer/index', 'erp_cloud_erp_ar_transfer:list', 2, 1, 1, 0);
SET @menu_erp_ar_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_transfer, '新增', NULL, NULL, 'erp_cloud_erp_ar_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_transfer, '修改', NULL, NULL, 'erp_cloud_erp_ar_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_transfer, '删除', NULL, NULL, 'erp_cloud_erp_ar_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保理业务（erp_ar_factor）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保理业务', '/erp_cloud/other/erp_ar_factor/list', 'erp_ar_factor/index', 'erp_cloud_erp_ar_factor:list', 2, 1, 1, 0);
SET @menu_erp_ar_factor = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_factor, '新增', NULL, NULL, 'erp_cloud_erp_ar_factor:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_factor, '修改', NULL, NULL, 'erp_cloud_erp_ar_factor:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_factor, '删除', NULL, NULL, 'erp_cloud_erp_ar_factor:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_factor, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 汇兑调整（erp_ar_currency_gain）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '汇兑调整', '/erp_cloud/other/erp_ar_currency_gain/list', 'erp_ar_currency_gain/index', 'erp_cloud_erp_ar_currency_gain:list', 2, 1, 1, 0);
SET @menu_erp_ar_currency_gain = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_currency_gain, '新增', NULL, NULL, 'erp_cloud_erp_ar_currency_gain:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_currency_gain, '修改', NULL, NULL, 'erp_cloud_erp_ar_currency_gain:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_currency_gain, '删除', NULL, NULL, 'erp_cloud_erp_ar_currency_gain:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_currency_gain, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 对账单（erp_ar_statement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '对账单', '/erp_cloud/charge/erp_ar_statement/list', 'erp_ar_statement/index', 'erp_cloud_erp_ar_statement:list', 2, 1, 1, 0);
SET @menu_erp_ar_statement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement, '新增', NULL, NULL, 'erp_cloud_erp_ar_statement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement, '修改', NULL, NULL, 'erp_cloud_erp_ar_statement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement, '删除', NULL, NULL, 'erp_cloud_erp_ar_statement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_statement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 对账明细（erp_ar_statement_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '对账明细', '/erp_cloud/other/erp_ar_statement_item/list', 'erp_ar_statement_item/index', 'erp_cloud_erp_ar_statement_item:list', 2, 1, 1, 0);
SET @menu_erp_ar_statement_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement_item, '新增', NULL, NULL, 'erp_cloud_erp_ar_statement_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement_item, '修改', NULL, NULL, 'erp_cloud_erp_ar_statement_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_statement_item, '删除', NULL, NULL, 'erp_cloud_erp_ar_statement_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_statement_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收确认（erp_ar_confirm）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收确认', '/erp_cloud/other/erp_ar_confirm/list', 'erp_ar_confirm/index', 'erp_cloud_erp_ar_confirm:list', 2, 1, 1, 0);
SET @menu_erp_ar_confirm = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_confirm, '新增', NULL, NULL, 'erp_cloud_erp_ar_confirm:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_confirm, '修改', NULL, NULL, 'erp_cloud_erp_ar_confirm:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_confirm, '删除', NULL, NULL, 'erp_cloud_erp_ar_confirm:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_confirm, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 应收审批（erp_ar_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '应收审批', '/erp_cloud/flow/erp_ar_approval/list', 'erp_ar_approval/index', 'erp_cloud_erp_ar_approval:list', 2, 1, 1, 0);
SET @menu_erp_ar_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_approval, '新增', NULL, NULL, 'erp_cloud_erp_ar_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_approval, '修改', NULL, NULL, 'erp_cloud_erp_ar_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_approval, '删除', NULL, NULL, 'erp_cloud_erp_ar_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收凭证（erp_ar_voucher）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收凭证', '/erp_cloud/other/erp_ar_voucher/list', 'erp_ar_voucher/index', 'erp_cloud_erp_ar_voucher:list', 2, 1, 1, 0);
SET @menu_erp_ar_voucher = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_voucher, '新增', NULL, NULL, 'erp_cloud_erp_ar_voucher:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_voucher, '修改', NULL, NULL, 'erp_cloud_erp_ar_voucher:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_voucher, '删除', NULL, NULL, 'erp_cloud_erp_ar_voucher:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_voucher, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收结账（erp_ar_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收结账', '/erp_cloud/other/erp_ar_period_close/list', 'erp_ar_period_close/index', 'erp_cloud_erp_ar_period_close:list', 2, 1, 1, 0);
SET @menu_erp_ar_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_period_close, '新增', NULL, NULL, 'erp_cloud_erp_ar_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_period_close, '修改', NULL, NULL, 'erp_cloud_erp_ar_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_period_close, '删除', NULL, NULL, 'erp_cloud_erp_ar_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收报表（erp_ar_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收报表', '/erp_cloud/other/erp_ar_report/list', 'erp_ar_report/index', 'erp_cloud_erp_ar_report:list', 2, 1, 1, 0);
SET @menu_erp_ar_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_report, '新增', NULL, NULL, 'erp_cloud_erp_ar_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_report, '修改', NULL, NULL, 'erp_cloud_erp_ar_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_report, '删除', NULL, NULL, 'erp_cloud_erp_ar_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_report, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户余额（erp_ar_customer_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户余额', '/erp_cloud/customer/erp_ar_customer_balance/list', 'erp_ar_customer_balance/index', 'erp_cloud_erp_ar_customer_balance:list', 2, 1, 1, 0);
SET @menu_erp_ar_customer_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_customer_balance, '新增', NULL, NULL, 'erp_cloud_erp_ar_customer_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_customer_balance, '修改', NULL, NULL, 'erp_cloud_erp_ar_customer_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_customer_balance, '删除', NULL, NULL, 'erp_cloud_erp_ar_customer_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_customer_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 销售结算（erp_ar_sales_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '销售结算', '/erp_cloud/charge/erp_ar_sales_settle/list', 'erp_ar_sales_settle/index', 'erp_cloud_erp_ar_sales_settle:list', 2, 1, 1, 0);
SET @menu_erp_ar_sales_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_sales_settle, '新增', NULL, NULL, 'erp_cloud_erp_ar_sales_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_sales_settle, '修改', NULL, NULL, 'erp_cloud_erp_ar_sales_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_sales_settle, '删除', NULL, NULL, 'erp_cloud_erp_ar_sales_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_sales_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 分期收款（erp_ar_installment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '分期收款', '/erp_cloud/other/erp_ar_installment/list', 'erp_ar_installment/index', 'erp_cloud_erp_ar_installment:list', 2, 1, 1, 0);
SET @menu_erp_ar_installment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment, '新增', NULL, NULL, 'erp_cloud_erp_ar_installment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment, '修改', NULL, NULL, 'erp_cloud_erp_ar_installment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment, '删除', NULL, NULL, 'erp_cloud_erp_ar_installment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_installment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 分期计划（erp_ar_installment_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '分期计划', '/erp_cloud/other/erp_ar_installment_plan/list', 'erp_ar_installment_plan/index', 'erp_cloud_erp_ar_installment_plan:list', 2, 1, 1, 0);
SET @menu_erp_ar_installment_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment_plan, '新增', NULL, NULL, 'erp_cloud_erp_ar_installment_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment_plan, '修改', NULL, NULL, 'erp_cloud_erp_ar_installment_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_installment_plan, '删除', NULL, NULL, 'erp_cloud_erp_ar_installment_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_installment_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 收款担保（erp_ar_guarantee）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '收款担保', '/erp_cloud/other/erp_ar_guarantee/list', 'erp_ar_guarantee/index', 'erp_cloud_erp_ar_guarantee:list', 2, 1, 1, 0);
SET @menu_erp_ar_guarantee = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_guarantee, '新增', NULL, NULL, 'erp_cloud_erp_ar_guarantee:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_guarantee, '修改', NULL, NULL, 'erp_cloud_erp_ar_guarantee:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_guarantee, '删除', NULL, NULL, 'erp_cloud_erp_ar_guarantee:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_guarantee, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 到期提醒（erp_ar_remind）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '到期提醒', '/erp_cloud/other/erp_ar_remind/list', 'erp_ar_remind/index', 'erp_cloud_erp_ar_remind:list', 2, 1, 1, 0);
SET @menu_erp_ar_remind = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_remind, '新增', NULL, NULL, 'erp_cloud_erp_ar_remind:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_remind, '修改', NULL, NULL, 'erp_cloud_erp_ar_remind:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_remind, '删除', NULL, NULL, 'erp_cloud_erp_ar_remind:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_remind, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收导出（erp_ar_export）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收导出', '/erp_cloud/other/erp_ar_export/list', 'erp_ar_export/index', 'erp_cloud_erp_ar_export:list', 2, 1, 1, 0);
SET @menu_erp_ar_export = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_export, '新增', NULL, NULL, 'erp_cloud_erp_ar_export:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_export, '修改', NULL, NULL, 'erp_cloud_erp_ar_export:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ar_export, '删除', NULL, NULL, 'erp_cloud_erp_ar_export:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ar_export, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付发票（erp_ap_invoice）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付发票', '/erp_cloud/other/erp_ap_invoice/list', 'erp_ap_invoice/index', 'erp_cloud_erp_ap_invoice:list', 2, 1, 1, 0);
SET @menu_erp_ap_invoice = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice, '新增', NULL, NULL, 'erp_cloud_erp_ap_invoice:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice, '修改', NULL, NULL, 'erp_cloud_erp_ap_invoice:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice, '删除', NULL, NULL, 'erp_cloud_erp_ap_invoice:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_invoice, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付发票明细（erp_ap_invoice_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付发票明细', '/erp_cloud/other/erp_ap_invoice_item/list', 'erp_ap_invoice_item/index', 'erp_cloud_erp_ap_invoice_item:list', 2, 1, 1, 0);
SET @menu_erp_ap_invoice_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice_item, '新增', NULL, NULL, 'erp_cloud_erp_ap_invoice_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice_item, '修改', NULL, NULL, 'erp_cloud_erp_ap_invoice_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_invoice_item, '删除', NULL, NULL, 'erp_cloud_erp_ap_invoice_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_invoice_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付单（erp_ap_bill）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付单', '/erp_cloud/other/erp_ap_bill/list', 'erp_ap_bill/index', 'erp_cloud_erp_ap_bill:list', 2, 1, 1, 0);
SET @menu_erp_ap_bill = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bill, '新增', NULL, NULL, 'erp_cloud_erp_ap_bill:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bill, '修改', NULL, NULL, 'erp_cloud_erp_ap_bill:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bill, '删除', NULL, NULL, 'erp_cloud_erp_ap_bill:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_bill, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 付款单（erp_ap_payment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '付款单', '/erp_cloud/charge/erp_ap_payment/list', 'erp_ap_payment/index', 'erp_cloud_erp_ap_payment:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 付款明细（erp_ap_payment_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '付款明细', '/erp_cloud/charge/erp_ap_payment_item/list', 'erp_ap_payment_item/index', 'erp_cloud_erp_ap_payment_item:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_item, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_item, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_item, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 预付款（erp_ap_prepayment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '预付款', '/erp_cloud/charge/erp_ap_prepayment/list', 'erp_ap_prepayment/index', 'erp_cloud_erp_ap_prepayment:list', 2, 1, 1, 0);
SET @menu_erp_ap_prepayment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_prepayment, '新增', NULL, NULL, 'erp_cloud_erp_ap_prepayment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_prepayment, '修改', NULL, NULL, 'erp_cloud_erp_ap_prepayment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_prepayment, '删除', NULL, NULL, 'erp_cloud_erp_ap_prepayment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_prepayment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付核销（erp_ap_offset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付核销', '/erp_cloud/other/erp_ap_offset/list', 'erp_ap_offset/index', 'erp_cloud_erp_ap_offset:list', 2, 1, 1, 0);
SET @menu_erp_ap_offset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset, '新增', NULL, NULL, 'erp_cloud_erp_ap_offset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset, '修改', NULL, NULL, 'erp_cloud_erp_ap_offset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset, '删除', NULL, NULL, 'erp_cloud_erp_ap_offset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_offset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 核销明细（erp_ap_offset_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '核销明细', '/erp_cloud/other/erp_ap_offset_item/list', 'erp_ap_offset_item/index', 'erp_cloud_erp_ap_offset_item:list', 2, 1, 1, 0);
SET @menu_erp_ap_offset_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset_item, '新增', NULL, NULL, 'erp_cloud_erp_ap_offset_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset_item, '修改', NULL, NULL, 'erp_cloud_erp_ap_offset_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_offset_item, '删除', NULL, NULL, 'erp_cloud_erp_ap_offset_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_offset_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付账龄（erp_ap_aging）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付账龄', '/erp_cloud/other/erp_ap_aging/list', 'erp_ap_aging/index', 'erp_cloud_erp_ap_aging:list', 2, 1, 1, 0);
SET @menu_erp_ap_aging = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging, '新增', NULL, NULL, 'erp_cloud_erp_ap_aging:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging, '修改', NULL, NULL, 'erp_cloud_erp_ap_aging:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging, '删除', NULL, NULL, 'erp_cloud_erp_ap_aging:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_aging, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 到期应付（erp_ap_due）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '到期应付', '/erp_cloud/other/erp_ap_due/list', 'erp_ap_due/index', 'erp_cloud_erp_ap_due:list', 2, 1, 1, 0);
SET @menu_erp_ap_due = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_due, '新增', NULL, NULL, 'erp_cloud_erp_ap_due:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_due, '修改', NULL, NULL, 'erp_cloud_erp_ap_due:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_due, '删除', NULL, NULL, 'erp_cloud_erp_ap_due:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_due, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 付款计划（erp_ap_payment_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '付款计划', '/erp_cloud/charge/erp_ap_payment_plan/list', 'erp_ap_payment_plan/index', 'erp_cloud_erp_ap_payment_plan:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_plan, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_plan, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_plan, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 付款批次（erp_ap_payment_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '付款批次', '/erp_cloud/product/erp_ap_payment_batch/list', 'erp_ap_payment_batch/index', 'erp_cloud_erp_ap_payment_batch:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_batch, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_batch, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_batch, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 付款审批（erp_ap_payment_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '付款审批', '/erp_cloud/flow/erp_ap_payment_approval/list', 'erp_ap_payment_approval/index', 'erp_cloud_erp_ap_payment_approval:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_approval, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_approval, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_approval, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 扣款单（erp_ap_deduction）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '扣款单', '/erp_cloud/other/erp_ap_deduction/list', 'erp_ap_deduction/index', 'erp_cloud_erp_ap_deduction:list', 2, 1, 1, 0);
SET @menu_erp_ap_deduction = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction, '新增', NULL, NULL, 'erp_cloud_erp_ap_deduction:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction, '修改', NULL, NULL, 'erp_cloud_erp_ap_deduction:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction, '删除', NULL, NULL, 'erp_cloud_erp_ap_deduction:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_deduction, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 扣款明细（erp_ap_deduction_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '扣款明细', '/erp_cloud/other/erp_ap_deduction_item/list', 'erp_ap_deduction_item/index', 'erp_cloud_erp_ap_deduction_item:list', 2, 1, 1, 0);
SET @menu_erp_ap_deduction_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction_item, '新增', NULL, NULL, 'erp_cloud_erp_ap_deduction_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction_item, '修改', NULL, NULL, 'erp_cloud_erp_ap_deduction_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_deduction_item, '删除', NULL, NULL, 'erp_cloud_erp_ap_deduction_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_deduction_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 贷项通知（erp_ap_credit_note）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '贷项通知', '/erp_cloud/other/erp_ap_credit_note/list', 'erp_ap_credit_note/index', 'erp_cloud_erp_ap_credit_note:list', 2, 1, 1, 0);
SET @menu_erp_ap_credit_note = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_credit_note, '新增', NULL, NULL, 'erp_cloud_erp_ap_credit_note:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_credit_note, '修改', NULL, NULL, 'erp_cloud_erp_ap_credit_note:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_credit_note, '删除', NULL, NULL, 'erp_cloud_erp_ap_credit_note:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_credit_note, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 借项通知（erp_ap_debit_note）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '借项通知', '/erp_cloud/other/erp_ap_debit_note/list', 'erp_ap_debit_note/index', 'erp_cloud_erp_ap_debit_note:list', 2, 1, 1, 0);
SET @menu_erp_ap_debit_note = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_debit_note, '新增', NULL, NULL, 'erp_cloud_erp_ap_debit_note:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_debit_note, '修改', NULL, NULL, 'erp_cloud_erp_ap_debit_note:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_debit_note, '删除', NULL, NULL, 'erp_cloud_erp_ap_debit_note:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_debit_note, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付争议（erp_ap_dispute）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付争议', '/erp_cloud/other/erp_ap_dispute/list', 'erp_ap_dispute/index', 'erp_cloud_erp_ap_dispute:list', 2, 1, 1, 0);
SET @menu_erp_ap_dispute = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute, '新增', NULL, NULL, 'erp_cloud_erp_ap_dispute:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute, '修改', NULL, NULL, 'erp_cloud_erp_ap_dispute:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute, '删除', NULL, NULL, 'erp_cloud_erp_ap_dispute:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_dispute, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 争议处理（erp_ap_dispute_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '争议处理', '/erp_cloud/other/erp_ap_dispute_handle/list', 'erp_ap_dispute_handle/index', 'erp_cloud_erp_ap_dispute_handle:list', 2, 1, 1, 0);
SET @menu_erp_ap_dispute_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute_handle, '新增', NULL, NULL, 'erp_cloud_erp_ap_dispute_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute_handle, '修改', NULL, NULL, 'erp_cloud_erp_ap_dispute_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_dispute_handle, '删除', NULL, NULL, 'erp_cloud_erp_ap_dispute_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_dispute_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退款收回（erp_ap_refund）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退款收回', '/erp_cloud/other/erp_ap_refund/list', 'erp_ap_refund/index', 'erp_cloud_erp_ap_refund:list', 2, 1, 1, 0);
SET @menu_erp_ap_refund = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_refund, '新增', NULL, NULL, 'erp_cloud_erp_ap_refund:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_refund, '修改', NULL, NULL, 'erp_cloud_erp_ap_refund:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_refund, '删除', NULL, NULL, 'erp_cloud_erp_ap_refund:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_refund, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 代扣代缴（erp_ap_withholding）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '代扣代缴', '/erp_cloud/other/erp_ap_withholding/list', 'erp_ap_withholding/index', 'erp_cloud_erp_ap_withholding:list', 2, 1, 1, 0);
SET @menu_erp_ap_withholding = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_withholding, '新增', NULL, NULL, 'erp_cloud_erp_ap_withholding:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_withholding, '修改', NULL, NULL, 'erp_cloud_erp_ap_withholding:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_withholding, '删除', NULL, NULL, 'erp_cloud_erp_ap_withholding:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_withholding, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预扣税（erp_ap_tax_withhold）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预扣税', '/erp_cloud/other/erp_ap_tax_withhold/list', 'erp_ap_tax_withhold/index', 'erp_cloud_erp_ap_tax_withhold:list', 2, 1, 1, 0);
SET @menu_erp_ap_tax_withhold = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_tax_withhold, '新增', NULL, NULL, 'erp_cloud_erp_ap_tax_withhold:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_tax_withhold, '修改', NULL, NULL, 'erp_cloud_erp_ap_tax_withhold:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_tax_withhold, '删除', NULL, NULL, 'erp_cloud_erp_ap_tax_withhold:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_tax_withhold, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 汇兑调整（erp_ap_currency_gain）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '汇兑调整', '/erp_cloud/other/erp_ap_currency_gain/list', 'erp_ap_currency_gain/index', 'erp_cloud_erp_ap_currency_gain:list', 2, 1, 1, 0);
SET @menu_erp_ap_currency_gain = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_currency_gain, '新增', NULL, NULL, 'erp_cloud_erp_ap_currency_gain:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_currency_gain, '修改', NULL, NULL, 'erp_cloud_erp_ap_currency_gain:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_currency_gain, '删除', NULL, NULL, 'erp_cloud_erp_ap_currency_gain:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_currency_gain, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商对账单（erp_ap_statement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商对账单', '/erp_cloud/customer/erp_ap_statement/list', 'erp_ap_statement/index', 'erp_cloud_erp_ap_statement:list', 2, 1, 1, 0);
SET @menu_erp_ap_statement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement, '新增', NULL, NULL, 'erp_cloud_erp_ap_statement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement, '修改', NULL, NULL, 'erp_cloud_erp_ap_statement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement, '删除', NULL, NULL, 'erp_cloud_erp_ap_statement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_statement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 对账明细（erp_ap_statement_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '对账明细', '/erp_cloud/other/erp_ap_statement_item/list', 'erp_ap_statement_item/index', 'erp_cloud_erp_ap_statement_item:list', 2, 1, 1, 0);
SET @menu_erp_ap_statement_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement_item, '新增', NULL, NULL, 'erp_cloud_erp_ap_statement_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement_item, '修改', NULL, NULL, 'erp_cloud_erp_ap_statement_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_statement_item, '删除', NULL, NULL, 'erp_cloud_erp_ap_statement_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_statement_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付确认（erp_ap_confirm）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付确认', '/erp_cloud/other/erp_ap_confirm/list', 'erp_ap_confirm/index', 'erp_cloud_erp_ap_confirm:list', 2, 1, 1, 0);
SET @menu_erp_ap_confirm = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_confirm, '新增', NULL, NULL, 'erp_cloud_erp_ap_confirm:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_confirm, '修改', NULL, NULL, 'erp_cloud_erp_ap_confirm:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_confirm, '删除', NULL, NULL, 'erp_cloud_erp_ap_confirm:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_confirm, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 应付审批（erp_ap_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '应付审批', '/erp_cloud/flow/erp_ap_approval/list', 'erp_ap_approval/index', 'erp_cloud_erp_ap_approval:list', 2, 1, 1, 0);
SET @menu_erp_ap_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_approval, '新增', NULL, NULL, 'erp_cloud_erp_ap_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_approval, '修改', NULL, NULL, 'erp_cloud_erp_ap_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_approval, '删除', NULL, NULL, 'erp_cloud_erp_ap_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付凭证（erp_ap_voucher）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付凭证', '/erp_cloud/other/erp_ap_voucher/list', 'erp_ap_voucher/index', 'erp_cloud_erp_ap_voucher:list', 2, 1, 1, 0);
SET @menu_erp_ap_voucher = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_voucher, '新增', NULL, NULL, 'erp_cloud_erp_ap_voucher:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_voucher, '修改', NULL, NULL, 'erp_cloud_erp_ap_voucher:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_voucher, '删除', NULL, NULL, 'erp_cloud_erp_ap_voucher:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_voucher, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付结账（erp_ap_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付结账', '/erp_cloud/other/erp_ap_period_close/list', 'erp_ap_period_close/index', 'erp_cloud_erp_ap_period_close:list', 2, 1, 1, 0);
SET @menu_erp_ap_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_period_close, '新增', NULL, NULL, 'erp_cloud_erp_ap_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_period_close, '修改', NULL, NULL, 'erp_cloud_erp_ap_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_period_close, '删除', NULL, NULL, 'erp_cloud_erp_ap_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付报表（erp_ap_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付报表', '/erp_cloud/other/erp_ap_report/list', 'erp_ap_report/index', 'erp_cloud_erp_ap_report:list', 2, 1, 1, 0);
SET @menu_erp_ap_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_report, '新增', NULL, NULL, 'erp_cloud_erp_ap_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_report, '修改', NULL, NULL, 'erp_cloud_erp_ap_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_report, '删除', NULL, NULL, 'erp_cloud_erp_ap_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_report, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商余额（erp_ap_supplier_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商余额', '/erp_cloud/customer/erp_ap_supplier_balance/list', 'erp_ap_supplier_balance/index', 'erp_cloud_erp_ap_supplier_balance:list', 2, 1, 1, 0);
SET @menu_erp_ap_supplier_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_supplier_balance, '新增', NULL, NULL, 'erp_cloud_erp_ap_supplier_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_supplier_balance, '修改', NULL, NULL, 'erp_cloud_erp_ap_supplier_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_supplier_balance, '删除', NULL, NULL, 'erp_cloud_erp_ap_supplier_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_supplier_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 采购结算（erp_ap_purchase_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '采购结算', '/erp_cloud/charge/erp_ap_purchase_settle/list', 'erp_ap_purchase_settle/index', 'erp_cloud_erp_ap_purchase_settle:list', 2, 1, 1, 0);
SET @menu_erp_ap_purchase_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_purchase_settle, '新增', NULL, NULL, 'erp_cloud_erp_ap_purchase_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_purchase_settle, '修改', NULL, NULL, 'erp_cloud_erp_ap_purchase_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_purchase_settle, '删除', NULL, NULL, 'erp_cloud_erp_ap_purchase_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_purchase_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 付款担保（erp_ap_guarantee）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '付款担保', '/erp_cloud/other/erp_ap_guarantee/list', 'erp_ap_guarantee/index', 'erp_cloud_erp_ap_guarantee:list', 2, 1, 1, 0);
SET @menu_erp_ap_guarantee = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_guarantee, '新增', NULL, NULL, 'erp_cloud_erp_ap_guarantee:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_guarantee, '修改', NULL, NULL, 'erp_cloud_erp_ap_guarantee:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_guarantee, '删除', NULL, NULL, 'erp_cloud_erp_ap_guarantee:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_guarantee, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 到期提醒（erp_ap_remind）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '到期提醒', '/erp_cloud/other/erp_ap_remind/list', 'erp_ap_remind/index', 'erp_cloud_erp_ap_remind:list', 2, 1, 1, 0);
SET @menu_erp_ap_remind = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_remind, '新增', NULL, NULL, 'erp_cloud_erp_ap_remind:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_remind, '修改', NULL, NULL, 'erp_cloud_erp_ap_remind:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_remind, '删除', NULL, NULL, 'erp_cloud_erp_ap_remind:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_remind, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 银行付款文件（erp_ap_bank_file）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '银行付款文件', '/erp_cloud/other/erp_ap_bank_file/list', 'erp_ap_bank_file/index', 'erp_cloud_erp_ap_bank_file:list', 2, 1, 1, 0);
SET @menu_erp_ap_bank_file = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bank_file, '新增', NULL, NULL, 'erp_cloud_erp_ap_bank_file:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bank_file, '修改', NULL, NULL, 'erp_cloud_erp_ap_bank_file:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_bank_file, '删除', NULL, NULL, 'erp_cloud_erp_ap_bank_file:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_bank_file, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 付款结果（erp_ap_payment_result）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '付款结果', '/erp_cloud/charge/erp_ap_payment_result/list', 'erp_ap_payment_result/index', 'erp_cloud_erp_ap_payment_result:list', 2, 1, 1, 0);
SET @menu_erp_ap_payment_result = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_result, '新增', NULL, NULL, 'erp_cloud_erp_ap_payment_result:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_result, '修改', NULL, NULL, 'erp_cloud_erp_ap_payment_result:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_payment_result, '删除', NULL, NULL, 'erp_cloud_erp_ap_payment_result:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_payment_result, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 付款退回（erp_ap_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '付款退回', '/erp_cloud/other/erp_ap_return/list', 'erp_ap_return/index', 'erp_cloud_erp_ap_return:list', 2, 1, 1, 0);
SET @menu_erp_ap_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_return, '新增', NULL, NULL, 'erp_cloud_erp_ap_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_return, '修改', NULL, NULL, 'erp_cloud_erp_ap_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_return, '删除', NULL, NULL, 'erp_cloud_erp_ap_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预付核销（erp_ap_advance_offset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预付核销', '/erp_cloud/other/erp_ap_advance_offset/list', 'erp_ap_advance_offset/index', 'erp_cloud_erp_ap_advance_offset:list', 2, 1, 1, 0);
SET @menu_erp_ap_advance_offset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_advance_offset, '新增', NULL, NULL, 'erp_cloud_erp_ap_advance_offset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_advance_offset, '修改', NULL, NULL, 'erp_cloud_erp_ap_advance_offset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_advance_offset, '删除', NULL, NULL, 'erp_cloud_erp_ap_advance_offset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_advance_offset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付导出（erp_ap_export）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付导出', '/erp_cloud/other/erp_ap_export/list', 'erp_ap_export/index', 'erp_cloud_erp_ap_export:list', 2, 1, 1, 0);
SET @menu_erp_ap_export = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_export, '新增', NULL, NULL, 'erp_cloud_erp_ap_export:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_export, '修改', NULL, NULL, 'erp_cloud_erp_ap_export:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_export, '删除', NULL, NULL, 'erp_cloud_erp_ap_export:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_export, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付账龄明细（erp_ap_aging_detail）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付账龄明细', '/erp_cloud/other/erp_ap_aging_detail/list', 'erp_ap_aging_detail/index', 'erp_cloud_erp_ap_aging_detail:list', 2, 1, 1, 0);
SET @menu_erp_ap_aging_detail = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging_detail, '新增', NULL, NULL, 'erp_cloud_erp_ap_aging_detail:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging_detail, '修改', NULL, NULL, 'erp_cloud_erp_ap_aging_detail:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_ap_aging_detail, '删除', NULL, NULL, 'erp_cloud_erp_ap_aging_detail:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_ap_aging_detail, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产类别（erp_fa_category）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产类别', '/erp_cloud/other/erp_fa_category/list', 'erp_fa_category/index', 'erp_cloud_erp_fa_category:list', 2, 1, 1, 0);
SET @menu_erp_fa_category = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_category, '新增', NULL, NULL, 'erp_cloud_erp_fa_category:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_category, '修改', NULL, NULL, 'erp_cloud_erp_fa_category:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_category, '删除', NULL, NULL, 'erp_cloud_erp_fa_category:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_category, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产卡片（erp_fa_asset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产卡片', '/erp_cloud/other/erp_fa_asset/list', 'erp_fa_asset/index', 'erp_cloud_erp_fa_asset:list', 2, 1, 1, 0);
SET @menu_erp_fa_asset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset, '新增', NULL, NULL, 'erp_cloud_erp_fa_asset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset, '修改', NULL, NULL, 'erp_cloud_erp_fa_asset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset, '删除', NULL, NULL, 'erp_cloud_erp_fa_asset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_asset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产明细（erp_fa_asset_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产明细', '/erp_cloud/other/erp_fa_asset_item/list', 'erp_fa_asset_item/index', 'erp_cloud_erp_fa_asset_item:list', 2, 1, 1, 0);
SET @menu_erp_fa_asset_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset_item, '新增', NULL, NULL, 'erp_cloud_erp_fa_asset_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset_item, '修改', NULL, NULL, 'erp_cloud_erp_fa_asset_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_asset_item, '删除', NULL, NULL, 'erp_cloud_erp_fa_asset_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_asset_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产购置（erp_fa_purchase）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产购置', '/erp_cloud/other/erp_fa_purchase/list', 'erp_fa_purchase/index', 'erp_cloud_erp_fa_purchase:list', 2, 1, 1, 0);
SET @menu_erp_fa_purchase = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_purchase, '新增', NULL, NULL, 'erp_cloud_erp_fa_purchase:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_purchase, '修改', NULL, NULL, 'erp_cloud_erp_fa_purchase:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_purchase, '删除', NULL, NULL, 'erp_cloud_erp_fa_purchase:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_purchase, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 资产验收（erp_fa_receipt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '资产验收', '/erp_cloud/inbound/erp_fa_receipt/list', 'erp_fa_receipt/index', 'erp_cloud_erp_fa_receipt:list', 2, 1, 1, 0);
SET @menu_erp_fa_receipt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_receipt, '新增', NULL, NULL, 'erp_cloud_erp_fa_receipt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_receipt, '修改', NULL, NULL, 'erp_cloud_erp_fa_receipt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_receipt, '删除', NULL, NULL, 'erp_cloud_erp_fa_receipt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_receipt, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 资产调拨（erp_fa_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '资产调拨', '/erp_cloud/stock/erp_fa_transfer/list', 'erp_fa_transfer/index', 'erp_cloud_erp_fa_transfer:list', 2, 1, 1, 0);
SET @menu_erp_fa_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_transfer, '新增', NULL, NULL, 'erp_cloud_erp_fa_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_transfer, '修改', NULL, NULL, 'erp_cloud_erp_fa_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_transfer, '删除', NULL, NULL, 'erp_cloud_erp_fa_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产变更（erp_fa_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产变更', '/erp_cloud/other/erp_fa_change/list', 'erp_fa_change/index', 'erp_cloud_erp_fa_change:list', 2, 1, 1, 0);
SET @menu_erp_fa_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_change, '新增', NULL, NULL, 'erp_cloud_erp_fa_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_change, '修改', NULL, NULL, 'erp_cloud_erp_fa_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_change, '删除', NULL, NULL, 'erp_cloud_erp_fa_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产处置（erp_fa_disposal）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产处置', '/erp_cloud/other/erp_fa_disposal/list', 'erp_fa_disposal/index', 'erp_cloud_erp_fa_disposal:list', 2, 1, 1, 0);
SET @menu_erp_fa_disposal = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_disposal, '新增', NULL, NULL, 'erp_cloud_erp_fa_disposal:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_disposal, '修改', NULL, NULL, 'erp_cloud_erp_fa_disposal:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_disposal, '删除', NULL, NULL, 'erp_cloud_erp_fa_disposal:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_disposal, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产报废（erp_fa_scrap）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产报废', '/erp_cloud/other/erp_fa_scrap/list', 'erp_fa_scrap/index', 'erp_cloud_erp_fa_scrap:list', 2, 1, 1, 0);
SET @menu_erp_fa_scrap = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_scrap, '新增', NULL, NULL, 'erp_cloud_erp_fa_scrap:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_scrap, '修改', NULL, NULL, 'erp_cloud_erp_fa_scrap:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_scrap, '删除', NULL, NULL, 'erp_cloud_erp_fa_scrap:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_scrap, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产出售（erp_fa_sale）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产出售', '/erp_cloud/other/erp_fa_sale/list', 'erp_fa_sale/index', 'erp_cloud_erp_fa_sale:list', 2, 1, 1, 0);
SET @menu_erp_fa_sale = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_sale, '新增', NULL, NULL, 'erp_cloud_erp_fa_sale:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_sale, '修改', NULL, NULL, 'erp_cloud_erp_fa_sale:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_sale, '删除', NULL, NULL, 'erp_cloud_erp_fa_sale:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_sale, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产租赁（erp_fa_lease）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产租赁', '/erp_cloud/other/erp_fa_lease/list', 'erp_fa_lease/index', 'erp_cloud_erp_fa_lease:list', 2, 1, 1, 0);
SET @menu_erp_fa_lease = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease, '新增', NULL, NULL, 'erp_cloud_erp_fa_lease:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease, '修改', NULL, NULL, 'erp_cloud_erp_fa_lease:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease, '删除', NULL, NULL, 'erp_cloud_erp_fa_lease:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_lease, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 租金支付（erp_fa_lease_payment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '租金支付', '/erp_cloud/charge/erp_fa_lease_payment/list', 'erp_fa_lease_payment/index', 'erp_cloud_erp_fa_lease_payment:list', 2, 1, 1, 0);
SET @menu_erp_fa_lease_payment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease_payment, '新增', NULL, NULL, 'erp_cloud_erp_fa_lease_payment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease_payment, '修改', NULL, NULL, 'erp_cloud_erp_fa_lease_payment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_lease_payment, '删除', NULL, NULL, 'erp_cloud_erp_fa_lease_payment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_lease_payment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 折旧计提（erp_fa_depreciation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '折旧计提', '/erp_cloud/other/erp_fa_depreciation/list', 'erp_fa_depreciation/index', 'erp_cloud_erp_fa_depreciation:list', 2, 1, 1, 0);
SET @menu_erp_fa_depreciation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation, '新增', NULL, NULL, 'erp_cloud_erp_fa_depreciation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation, '修改', NULL, NULL, 'erp_cloud_erp_fa_depreciation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation, '删除', NULL, NULL, 'erp_cloud_erp_fa_depreciation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_depreciation, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 折旧规则（erp_fa_depreciation_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '折旧规则', '/erp_cloud/other/erp_fa_depreciation_rule/list', 'erp_fa_depreciation_rule/index', 'erp_cloud_erp_fa_depreciation_rule:list', 2, 1, 1, 0);
SET @menu_erp_fa_depreciation_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_rule, '新增', NULL, NULL, 'erp_cloud_erp_fa_depreciation_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_rule, '修改', NULL, NULL, 'erp_cloud_erp_fa_depreciation_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_rule, '删除', NULL, NULL, 'erp_cloud_erp_fa_depreciation_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_depreciation_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 折旧明细（erp_fa_depreciation_detail）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '折旧明细', '/erp_cloud/other/erp_fa_depreciation_detail/list', 'erp_fa_depreciation_detail/index', 'erp_cloud_erp_fa_depreciation_detail:list', 2, 1, 1, 0);
SET @menu_erp_fa_depreciation_detail = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_detail, '新增', NULL, NULL, 'erp_cloud_erp_fa_depreciation_detail:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_detail, '修改', NULL, NULL, 'erp_cloud_erp_fa_depreciation_detail:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_detail, '删除', NULL, NULL, 'erp_cloud_erp_fa_depreciation_detail:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_depreciation_detail, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 减值准备（erp_fa_impairment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '减值准备', '/erp_cloud/other/erp_fa_impairment/list', 'erp_fa_impairment/index', 'erp_cloud_erp_fa_impairment:list', 2, 1, 1, 0);
SET @menu_erp_fa_impairment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_impairment, '新增', NULL, NULL, 'erp_cloud_erp_fa_impairment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_impairment, '修改', NULL, NULL, 'erp_cloud_erp_fa_impairment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_impairment, '删除', NULL, NULL, 'erp_cloud_erp_fa_impairment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_impairment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维修记录（erp_fa_repair）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维修记录', '/erp_cloud/other/erp_fa_repair/list', 'erp_fa_repair/index', 'erp_cloud_erp_fa_repair:list', 2, 1, 1, 0);
SET @menu_erp_fa_repair = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_repair, '新增', NULL, NULL, 'erp_cloud_erp_fa_repair:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_repair, '修改', NULL, NULL, 'erp_cloud_erp_fa_repair:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_repair, '删除', NULL, NULL, 'erp_cloud_erp_fa_repair:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_repair, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保养计划（erp_fa_maintenance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保养计划', '/erp_cloud/other/erp_fa_maintenance/list', 'erp_fa_maintenance/index', 'erp_cloud_erp_fa_maintenance:list', 2, 1, 1, 0);
SET @menu_erp_fa_maintenance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_maintenance, '新增', NULL, NULL, 'erp_cloud_erp_fa_maintenance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_maintenance, '修改', NULL, NULL, 'erp_cloud_erp_fa_maintenance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_maintenance, '删除', NULL, NULL, 'erp_cloud_erp_fa_maintenance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_maintenance, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 资产盘点（erp_fa_inspection）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '资产盘点', '/erp_cloud/stock/erp_fa_inspection/list', 'erp_fa_inspection/index', 'erp_cloud_erp_fa_inspection:list', 2, 1, 1, 0);
SET @menu_erp_fa_inspection = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection, '新增', NULL, NULL, 'erp_cloud_erp_fa_inspection:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection, '修改', NULL, NULL, 'erp_cloud_erp_fa_inspection:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection, '删除', NULL, NULL, 'erp_cloud_erp_fa_inspection:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_inspection, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 盘点明细（erp_fa_inspection_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '盘点明细', '/erp_cloud/stock/erp_fa_inspection_item/list', 'erp_fa_inspection_item/index', 'erp_cloud_erp_fa_inspection_item:list', 2, 1, 1, 0);
SET @menu_erp_fa_inspection_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection_item, '新增', NULL, NULL, 'erp_cloud_erp_fa_inspection_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection_item, '修改', NULL, NULL, 'erp_cloud_erp_fa_inspection_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inspection_item, '删除', NULL, NULL, 'erp_cloud_erp_fa_inspection_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_inspection_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 盘盈盘亏（erp_fa_inventory_diff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '盘盈盘亏', '/erp_cloud/stock/erp_fa_inventory_diff/list', 'erp_fa_inventory_diff/index', 'erp_cloud_erp_fa_inventory_diff:list', 2, 1, 1, 0);
SET @menu_erp_fa_inventory_diff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inventory_diff, '新增', NULL, NULL, 'erp_cloud_erp_fa_inventory_diff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inventory_diff, '修改', NULL, NULL, 'erp_cloud_erp_fa_inventory_diff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_inventory_diff, '删除', NULL, NULL, 'erp_cloud_erp_fa_inventory_diff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_inventory_diff, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 资产位置（erp_fa_location）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '资产位置', '/erp_cloud/base/erp_fa_location/list', 'erp_fa_location/index', 'erp_cloud_erp_fa_location:list', 2, 1, 1, 0);
SET @menu_erp_fa_location = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_location, '新增', NULL, NULL, 'erp_cloud_erp_fa_location:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_location, '修改', NULL, NULL, 'erp_cloud_erp_fa_location:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_location, '删除', NULL, NULL, 'erp_cloud_erp_fa_location:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_location, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保管人（erp_fa_custodian）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保管人', '/erp_cloud/other/erp_fa_custodian/list', 'erp_fa_custodian/index', 'erp_cloud_erp_fa_custodian:list', 2, 1, 1, 0);
SET @menu_erp_fa_custodian = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_custodian, '新增', NULL, NULL, 'erp_cloud_erp_fa_custodian:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_custodian, '修改', NULL, NULL, 'erp_cloud_erp_fa_custodian:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_custodian, '删除', NULL, NULL, 'erp_cloud_erp_fa_custodian:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_custodian, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产保险（erp_fa_insurance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产保险', '/erp_cloud/other/erp_fa_insurance/list', 'erp_fa_insurance/index', 'erp_cloud_erp_fa_insurance:list', 2, 1, 1, 0);
SET @menu_erp_fa_insurance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_insurance, '新增', NULL, NULL, 'erp_cloud_erp_fa_insurance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_insurance, '修改', NULL, NULL, 'erp_cloud_erp_fa_insurance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_insurance, '删除', NULL, NULL, 'erp_cloud_erp_fa_insurance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_insurance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质保信息（erp_fa_warranty）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质保信息', '/erp_cloud/other/erp_fa_warranty/list', 'erp_fa_warranty/index', 'erp_cloud_erp_fa_warranty:list', 2, 1, 1, 0);
SET @menu_erp_fa_warranty = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_warranty, '新增', NULL, NULL, 'erp_cloud_erp_fa_warranty:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_warranty, '修改', NULL, NULL, 'erp_cloud_erp_fa_warranty:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_warranty, '删除', NULL, NULL, 'erp_cloud_erp_fa_warranty:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_warranty, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产标签（erp_fa_tag）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产标签', '/erp_cloud/other/erp_fa_tag/list', 'erp_fa_tag/index', 'erp_cloud_erp_fa_tag:list', 2, 1, 1, 0);
SET @menu_erp_fa_tag = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_tag, '新增', NULL, NULL, 'erp_cloud_erp_fa_tag:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_tag, '修改', NULL, NULL, 'erp_cloud_erp_fa_tag:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_tag, '删除', NULL, NULL, 'erp_cloud_erp_fa_tag:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_tag, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产台账（erp_fa_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产台账', '/erp_cloud/other/erp_fa_ledger/list', 'erp_fa_ledger/index', 'erp_cloud_erp_fa_ledger:list', 2, 1, 1, 0);
SET @menu_erp_fa_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_ledger, '新增', NULL, NULL, 'erp_cloud_erp_fa_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_ledger, '修改', NULL, NULL, 'erp_cloud_erp_fa_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_ledger, '删除', NULL, NULL, 'erp_cloud_erp_fa_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产凭证（erp_fa_voucher）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产凭证', '/erp_cloud/other/erp_fa_voucher/list', 'erp_fa_voucher/index', 'erp_cloud_erp_fa_voucher:list', 2, 1, 1, 0);
SET @menu_erp_fa_voucher = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_voucher, '新增', NULL, NULL, 'erp_cloud_erp_fa_voucher:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_voucher, '修改', NULL, NULL, 'erp_cloud_erp_fa_voucher:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_voucher, '删除', NULL, NULL, 'erp_cloud_erp_fa_voucher:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_voucher, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产结账（erp_fa_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产结账', '/erp_cloud/other/erp_fa_period_close/list', 'erp_fa_period_close/index', 'erp_cloud_erp_fa_period_close:list', 2, 1, 1, 0);
SET @menu_erp_fa_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_period_close, '新增', NULL, NULL, 'erp_cloud_erp_fa_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_period_close, '修改', NULL, NULL, 'erp_cloud_erp_fa_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_period_close, '删除', NULL, NULL, 'erp_cloud_erp_fa_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产报表（erp_fa_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产报表', '/erp_cloud/other/erp_fa_report/list', 'erp_fa_report/index', 'erp_cloud_erp_fa_report:list', 2, 1, 1, 0);
SET @menu_erp_fa_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_report, '新增', NULL, NULL, 'erp_cloud_erp_fa_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_report, '修改', NULL, NULL, 'erp_cloud_erp_fa_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_report, '删除', NULL, NULL, 'erp_cloud_erp_fa_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 在建工程（erp_fa_cip）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '在建工程', '/erp_cloud/other/erp_fa_cip/list', 'erp_fa_cip/index', 'erp_cloud_erp_fa_cip:list', 2, 1, 1, 0);
SET @menu_erp_fa_cip = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip, '新增', NULL, NULL, 'erp_cloud_erp_fa_cip:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip, '修改', NULL, NULL, 'erp_cloud_erp_fa_cip:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip, '删除', NULL, NULL, 'erp_cloud_erp_fa_cip:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_cip, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 转固单（erp_fa_cip_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '转固单', '/erp_cloud/other/erp_fa_cip_transfer/list', 'erp_fa_cip_transfer/index', 'erp_cloud_erp_fa_cip_transfer:list', 2, 1, 1, 0);
SET @menu_erp_fa_cip_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip_transfer, '新增', NULL, NULL, 'erp_cloud_erp_fa_cip_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip_transfer, '修改', NULL, NULL, 'erp_cloud_erp_fa_cip_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_cip_transfer, '删除', NULL, NULL, 'erp_cloud_erp_fa_cip_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_cip_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 资产审批（erp_fa_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '资产审批', '/erp_cloud/flow/erp_fa_approval/list', 'erp_fa_approval/index', 'erp_cloud_erp_fa_approval:list', 2, 1, 1, 0);
SET @menu_erp_fa_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_approval, '新增', NULL, NULL, 'erp_cloud_erp_fa_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_approval, '修改', NULL, NULL, 'erp_cloud_erp_fa_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_approval, '删除', NULL, NULL, 'erp_cloud_erp_fa_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 折旧调整（erp_fa_depreciation_adjust）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '折旧调整', '/erp_cloud/other/erp_fa_depreciation_adjust/list', 'erp_fa_depreciation_adjust/index', 'erp_cloud_erp_fa_depreciation_adjust:list', 2, 1, 1, 0);
SET @menu_erp_fa_depreciation_adjust = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_adjust, '新增', NULL, NULL, 'erp_cloud_erp_fa_depreciation_adjust:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_adjust, '修改', NULL, NULL, 'erp_cloud_erp_fa_depreciation_adjust:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_depreciation_adjust, '删除', NULL, NULL, 'erp_cloud_erp_fa_depreciation_adjust:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_depreciation_adjust, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产归档（erp_fa_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产归档', '/erp_cloud/other/erp_fa_archive/list', 'erp_fa_archive/index', 'erp_cloud_erp_fa_archive:list', 2, 1, 1, 0);
SET @menu_erp_fa_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_archive, '新增', NULL, NULL, 'erp_cloud_erp_fa_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_archive, '修改', NULL, NULL, 'erp_cloud_erp_fa_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_fa_archive, '删除', NULL, NULL, 'erp_cloud_erp_fa_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_fa_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金账户（erp_tb_account）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金账户', '/erp_cloud/other/erp_tb_account/list', 'erp_tb_account/index', 'erp_cloud_erp_tb_account:list', 2, 1, 1, 0);
SET @menu_erp_tb_account = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_account, '新增', NULL, NULL, 'erp_cloud_erp_tb_account:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_account, '修改', NULL, NULL, 'erp_cloud_erp_tb_account:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_account, '删除', NULL, NULL, 'erp_cloud_erp_tb_account:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_account, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 账户余额（erp_tb_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '账户余额', '/erp_cloud/other/erp_tb_balance/list', 'erp_tb_balance/index', 'erp_cloud_erp_tb_balance:list', 2, 1, 1, 0);
SET @menu_erp_tb_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_balance, '新增', NULL, NULL, 'erp_cloud_erp_tb_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_balance, '修改', NULL, NULL, 'erp_cloud_erp_tb_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_balance, '删除', NULL, NULL, 'erp_cloud_erp_tb_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 资金收入（erp_tb_receipt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '资金收入', '/erp_cloud/inbound/erp_tb_receipt/list', 'erp_tb_receipt/index', 'erp_cloud_erp_tb_receipt:list', 2, 1, 1, 0);
SET @menu_erp_tb_receipt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_receipt, '新增', NULL, NULL, 'erp_cloud_erp_tb_receipt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_receipt, '修改', NULL, NULL, 'erp_cloud_erp_tb_receipt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_receipt, '删除', NULL, NULL, 'erp_cloud_erp_tb_receipt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_receipt, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 资金支出（erp_tb_payment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '资金支出', '/erp_cloud/charge/erp_tb_payment/list', 'erp_tb_payment/index', 'erp_cloud_erp_tb_payment:list', 2, 1, 1, 0);
SET @menu_erp_tb_payment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_payment, '新增', NULL, NULL, 'erp_cloud_erp_tb_payment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_payment, '修改', NULL, NULL, 'erp_cloud_erp_tb_payment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_payment, '删除', NULL, NULL, 'erp_cloud_erp_tb_payment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_payment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 内部转账（erp_tb_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '内部转账', '/erp_cloud/other/erp_tb_transfer/list', 'erp_tb_transfer/index', 'erp_cloud_erp_tb_transfer:list', 2, 1, 1, 0);
SET @menu_erp_tb_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_transfer, '新增', NULL, NULL, 'erp_cloud_erp_tb_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_transfer, '修改', NULL, NULL, 'erp_cloud_erp_tb_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_transfer, '删除', NULL, NULL, 'erp_cloud_erp_tb_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 现金日记账（erp_tb_cash）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '现金日记账', '/erp_cloud/other/erp_tb_cash/list', 'erp_tb_cash/index', 'erp_cloud_erp_tb_cash:list', 2, 1, 1, 0);
SET @menu_erp_tb_cash = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash, '新增', NULL, NULL, 'erp_cloud_erp_tb_cash:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash, '修改', NULL, NULL, 'erp_cloud_erp_tb_cash:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash, '删除', NULL, NULL, 'erp_cloud_erp_tb_cash:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_cash, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 银行流水（erp_tb_bank_statement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '银行流水', '/erp_cloud/other/erp_tb_bank_statement/list', 'erp_tb_bank_statement/index', 'erp_cloud_erp_tb_bank_statement:list', 2, 1, 1, 0);
SET @menu_erp_tb_bank_statement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_statement, '新增', NULL, NULL, 'erp_cloud_erp_tb_bank_statement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_statement, '修改', NULL, NULL, 'erp_cloud_erp_tb_bank_statement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_statement, '删除', NULL, NULL, 'erp_cloud_erp_tb_bank_statement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bank_statement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 银行对账（erp_tb_bank_reconcile）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '银行对账', '/erp_cloud/other/erp_tb_bank_reconcile/list', 'erp_tb_bank_reconcile/index', 'erp_cloud_erp_tb_bank_reconcile:list', 2, 1, 1, 0);
SET @menu_erp_tb_bank_reconcile = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile, '新增', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile, '修改', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile, '删除', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bank_reconcile, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 对账明细（erp_tb_bank_reconcile_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '对账明细', '/erp_cloud/other/erp_tb_bank_reconcile_item/list', 'erp_tb_bank_reconcile_item/index', 'erp_cloud_erp_tb_bank_reconcile_item:list', 2, 1, 1, 0);
SET @menu_erp_tb_bank_reconcile_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile_item, '新增', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile_item, '修改', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_reconcile_item, '删除', NULL, NULL, 'erp_cloud_erp_tb_bank_reconcile_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bank_reconcile_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 未达账项（erp_tb_bank_unmatched）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '未达账项', '/erp_cloud/other/erp_tb_bank_unmatched/list', 'erp_tb_bank_unmatched/index', 'erp_cloud_erp_tb_bank_unmatched:list', 2, 1, 1, 0);
SET @menu_erp_tb_bank_unmatched = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_unmatched, '新增', NULL, NULL, 'erp_cloud_erp_tb_bank_unmatched:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_unmatched, '修改', NULL, NULL, 'erp_cloud_erp_tb_bank_unmatched:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bank_unmatched, '删除', NULL, NULL, 'erp_cloud_erp_tb_bank_unmatched:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bank_unmatched, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 现金盘点（erp_tb_cash_count）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '现金盘点', '/erp_cloud/stock/erp_tb_cash_count/list', 'erp_tb_cash_count/index', 'erp_cloud_erp_tb_cash_count:list', 2, 1, 1, 0);
SET @menu_erp_tb_cash_count = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_count, '新增', NULL, NULL, 'erp_cloud_erp_tb_cash_count:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_count, '修改', NULL, NULL, 'erp_cloud_erp_tb_cash_count:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_count, '删除', NULL, NULL, 'erp_cloud_erp_tb_cash_count:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_cash_count, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 现金长短款（erp_tb_cash_surplus）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '现金长短款', '/erp_cloud/other/erp_tb_cash_surplus/list', 'erp_tb_cash_surplus/index', 'erp_cloud_erp_tb_cash_surplus:list', 2, 1, 1, 0);
SET @menu_erp_tb_cash_surplus = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_surplus, '新增', NULL, NULL, 'erp_cloud_erp_tb_cash_surplus:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_surplus, '修改', NULL, NULL, 'erp_cloud_erp_tb_cash_surplus:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_cash_surplus, '删除', NULL, NULL, 'erp_cloud_erp_tb_cash_surplus:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_cash_surplus, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 支票管理（erp_tb_check）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '支票管理', '/erp_cloud/other/erp_tb_check/list', 'erp_tb_check/index', 'erp_cloud_erp_tb_check:list', 2, 1, 1, 0);
SET @menu_erp_tb_check = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check, '新增', NULL, NULL, 'erp_cloud_erp_tb_check:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check, '修改', NULL, NULL, 'erp_cloud_erp_tb_check:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check, '删除', NULL, NULL, 'erp_cloud_erp_tb_check:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_check, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 支票登记（erp_tb_check_register）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '支票登记', '/erp_cloud/other/erp_tb_check_register/list', 'erp_tb_check_register/index', 'erp_cloud_erp_tb_check_register:list', 2, 1, 1, 0);
SET @menu_erp_tb_check_register = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check_register, '新增', NULL, NULL, 'erp_cloud_erp_tb_check_register:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check_register, '修改', NULL, NULL, 'erp_cloud_erp_tb_check_register:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_check_register, '删除', NULL, NULL, 'erp_cloud_erp_tb_check_register:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_check_register, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 票据管理（erp_tb_bill_note）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '票据管理', '/erp_cloud/other/erp_tb_bill_note/list', 'erp_tb_bill_note/index', 'erp_cloud_erp_tb_bill_note:list', 2, 1, 1, 0);
SET @menu_erp_tb_bill_note = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_note, '新增', NULL, NULL, 'erp_cloud_erp_tb_bill_note:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_note, '修改', NULL, NULL, 'erp_cloud_erp_tb_bill_note:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_note, '删除', NULL, NULL, 'erp_cloud_erp_tb_bill_note:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bill_note, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应收票据（erp_tb_bill_receive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应收票据', '/erp_cloud/other/erp_tb_bill_receive/list', 'erp_tb_bill_receive/index', 'erp_cloud_erp_tb_bill_receive:list', 2, 1, 1, 0);
SET @menu_erp_tb_bill_receive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_receive, '新增', NULL, NULL, 'erp_cloud_erp_tb_bill_receive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_receive, '修改', NULL, NULL, 'erp_cloud_erp_tb_bill_receive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_receive, '删除', NULL, NULL, 'erp_cloud_erp_tb_bill_receive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bill_receive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 应付票据（erp_tb_bill_pay）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '应付票据', '/erp_cloud/other/erp_tb_bill_pay/list', 'erp_tb_bill_pay/index', 'erp_cloud_erp_tb_bill_pay:list', 2, 1, 1, 0);
SET @menu_erp_tb_bill_pay = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_pay, '新增', NULL, NULL, 'erp_cloud_erp_tb_bill_pay:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_pay, '修改', NULL, NULL, 'erp_cloud_erp_tb_bill_pay:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_pay, '删除', NULL, NULL, 'erp_cloud_erp_tb_bill_pay:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bill_pay, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 票据贴现（erp_tb_bill_discount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '票据贴现', '/erp_cloud/other/erp_tb_bill_discount/list', 'erp_tb_bill_discount/index', 'erp_cloud_erp_tb_bill_discount:list', 2, 1, 1, 0);
SET @menu_erp_tb_bill_discount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_discount, '新增', NULL, NULL, 'erp_cloud_erp_tb_bill_discount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_discount, '修改', NULL, NULL, 'erp_cloud_erp_tb_bill_discount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_discount, '删除', NULL, NULL, 'erp_cloud_erp_tb_bill_discount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bill_discount, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 票据背书（erp_tb_bill_endorsement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '票据背书', '/erp_cloud/other/erp_tb_bill_endorsement/list', 'erp_tb_bill_endorsement/index', 'erp_cloud_erp_tb_bill_endorsement:list', 2, 1, 1, 0);
SET @menu_erp_tb_bill_endorsement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_endorsement, '新增', NULL, NULL, 'erp_cloud_erp_tb_bill_endorsement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_endorsement, '修改', NULL, NULL, 'erp_cloud_erp_tb_bill_endorsement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_bill_endorsement, '删除', NULL, NULL, 'erp_cloud_erp_tb_bill_endorsement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_bill_endorsement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 借款合同（erp_tb_loan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '借款合同', '/erp_cloud/other/erp_tb_loan/list', 'erp_tb_loan/index', 'erp_cloud_erp_tb_loan:list', 2, 1, 1, 0);
SET @menu_erp_tb_loan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan, '新增', NULL, NULL, 'erp_cloud_erp_tb_loan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan, '修改', NULL, NULL, 'erp_cloud_erp_tb_loan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan, '删除', NULL, NULL, 'erp_cloud_erp_tb_loan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_loan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 提款记录（erp_tb_loan_draw）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '提款记录', '/erp_cloud/other/erp_tb_loan_draw/list', 'erp_tb_loan_draw/index', 'erp_cloud_erp_tb_loan_draw:list', 2, 1, 1, 0);
SET @menu_erp_tb_loan_draw = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_draw, '新增', NULL, NULL, 'erp_cloud_erp_tb_loan_draw:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_draw, '修改', NULL, NULL, 'erp_cloud_erp_tb_loan_draw:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_draw, '删除', NULL, NULL, 'erp_cloud_erp_tb_loan_draw:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_loan_draw, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 还款记录（erp_tb_loan_repay）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '还款记录', '/erp_cloud/other/erp_tb_loan_repay/list', 'erp_tb_loan_repay/index', 'erp_cloud_erp_tb_loan_repay:list', 2, 1, 1, 0);
SET @menu_erp_tb_loan_repay = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_repay, '新增', NULL, NULL, 'erp_cloud_erp_tb_loan_repay:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_repay, '修改', NULL, NULL, 'erp_cloud_erp_tb_loan_repay:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_loan_repay, '删除', NULL, NULL, 'erp_cloud_erp_tb_loan_repay:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_loan_repay, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 利息计提（erp_tb_interest）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '利息计提', '/erp_cloud/other/erp_tb_interest/list', 'erp_tb_interest/index', 'erp_cloud_erp_tb_interest:list', 2, 1, 1, 0);
SET @menu_erp_tb_interest = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_interest, '新增', NULL, NULL, 'erp_cloud_erp_tb_interest:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_interest, '修改', NULL, NULL, 'erp_cloud_erp_tb_interest:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_interest, '删除', NULL, NULL, 'erp_cloud_erp_tb_interest:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_interest, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 授信额度（erp_tb_credit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '授信额度', '/erp_cloud/other/erp_tb_credit/list', 'erp_tb_credit/index', 'erp_cloud_erp_tb_credit:list', 2, 1, 1, 0);
SET @menu_erp_tb_credit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_credit, '新增', NULL, NULL, 'erp_cloud_erp_tb_credit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_credit, '修改', NULL, NULL, 'erp_cloud_erp_tb_credit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_credit, '删除', NULL, NULL, 'erp_cloud_erp_tb_credit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_credit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 外汇交易（erp_tb_fx）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '外汇交易', '/erp_cloud/other/erp_tb_fx/list', 'erp_tb_fx/index', 'erp_cloud_erp_tb_fx:list', 2, 1, 1, 0);
SET @menu_erp_tb_fx = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx, '新增', NULL, NULL, 'erp_cloud_erp_tb_fx:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx, '修改', NULL, NULL, 'erp_cloud_erp_tb_fx:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx, '删除', NULL, NULL, 'erp_cloud_erp_tb_fx:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fx, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 外汇头寸（erp_tb_fx_position）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '外汇头寸', '/erp_cloud/other/erp_tb_fx_position/list', 'erp_tb_fx_position/index', 'erp_cloud_erp_tb_fx_position:list', 2, 1, 1, 0);
SET @menu_erp_tb_fx_position = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_position, '新增', NULL, NULL, 'erp_cloud_erp_tb_fx_position:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_position, '修改', NULL, NULL, 'erp_cloud_erp_tb_fx_position:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_position, '删除', NULL, NULL, 'erp_cloud_erp_tb_fx_position:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fx_position, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 外汇结算（erp_tb_fx_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '外汇结算', '/erp_cloud/charge/erp_tb_fx_settle/list', 'erp_tb_fx_settle/index', 'erp_cloud_erp_tb_fx_settle:list', 2, 1, 1, 0);
SET @menu_erp_tb_fx_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_settle, '新增', NULL, NULL, 'erp_cloud_erp_tb_fx_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_settle, '修改', NULL, NULL, 'erp_cloud_erp_tb_fx_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fx_settle, '删除', NULL, NULL, 'erp_cloud_erp_tb_fx_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fx_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金计划（erp_tb_fund_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金计划', '/erp_cloud/other/erp_tb_fund_plan/list', 'erp_tb_fund_plan/index', 'erp_cloud_erp_tb_fund_plan:list', 2, 1, 1, 0);
SET @menu_erp_tb_fund_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_plan, '新增', NULL, NULL, 'erp_cloud_erp_tb_fund_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_plan, '修改', NULL, NULL, 'erp_cloud_erp_tb_fund_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_plan, '删除', NULL, NULL, 'erp_cloud_erp_tb_fund_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fund_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金归集（erp_tb_fund_pool）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金归集', '/erp_cloud/other/erp_tb_fund_pool/list', 'erp_tb_fund_pool/index', 'erp_cloud_erp_tb_fund_pool:list', 2, 1, 1, 0);
SET @menu_erp_tb_fund_pool = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_pool, '新增', NULL, NULL, 'erp_cloud_erp_tb_fund_pool:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_pool, '修改', NULL, NULL, 'erp_cloud_erp_tb_fund_pool:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_pool, '删除', NULL, NULL, 'erp_cloud_erp_tb_fund_pool:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fund_pool, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金预测（erp_tb_fund_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金预测', '/erp_cloud/other/erp_tb_fund_forecast/list', 'erp_tb_fund_forecast/index', 'erp_cloud_erp_tb_fund_forecast:list', 2, 1, 1, 0);
SET @menu_erp_tb_fund_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_forecast, '新增', NULL, NULL, 'erp_cloud_erp_tb_fund_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_forecast, '修改', NULL, NULL, 'erp_cloud_erp_tb_fund_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_forecast, '删除', NULL, NULL, 'erp_cloud_erp_tb_fund_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fund_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 资金审批（erp_tb_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '资金审批', '/erp_cloud/flow/erp_tb_approval/list', 'erp_tb_approval/index', 'erp_cloud_erp_tb_approval:list', 2, 1, 1, 0);
SET @menu_erp_tb_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_approval, '新增', NULL, NULL, 'erp_cloud_erp_tb_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_approval, '修改', NULL, NULL, 'erp_cloud_erp_tb_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_approval, '删除', NULL, NULL, 'erp_cloud_erp_tb_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金凭证（erp_tb_voucher）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金凭证', '/erp_cloud/other/erp_tb_voucher/list', 'erp_tb_voucher/index', 'erp_cloud_erp_tb_voucher:list', 2, 1, 1, 0);
SET @menu_erp_tb_voucher = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_voucher, '新增', NULL, NULL, 'erp_cloud_erp_tb_voucher:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_voucher, '修改', NULL, NULL, 'erp_cloud_erp_tb_voucher:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_voucher, '删除', NULL, NULL, 'erp_cloud_erp_tb_voucher:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_voucher, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金报表（erp_tb_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金报表', '/erp_cloud/other/erp_tb_report/list', 'erp_tb_report/index', 'erp_cloud_erp_tb_report:list', 2, 1, 1, 0);
SET @menu_erp_tb_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_report, '新增', NULL, NULL, 'erp_cloud_erp_tb_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_report, '修改', NULL, NULL, 'erp_cloud_erp_tb_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_report, '删除', NULL, NULL, 'erp_cloud_erp_tb_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金结账（erp_tb_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金结账', '/erp_cloud/other/erp_tb_period_close/list', 'erp_tb_period_close/index', 'erp_cloud_erp_tb_period_close:list', 2, 1, 1, 0);
SET @menu_erp_tb_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_period_close, '新增', NULL, NULL, 'erp_cloud_erp_tb_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_period_close, '修改', NULL, NULL, 'erp_cloud_erp_tb_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_period_close, '删除', NULL, NULL, 'erp_cloud_erp_tb_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资金日报（erp_tb_fund_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资金日报', '/erp_cloud/other/erp_tb_fund_report/list', 'erp_tb_fund_report/index', 'erp_cloud_erp_tb_fund_report:list', 2, 1, 1, 0);
SET @menu_erp_tb_fund_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_report, '新增', NULL, NULL, 'erp_cloud_erp_tb_fund_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_report, '修改', NULL, NULL, 'erp_cloud_erp_tb_fund_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tb_fund_report, '删除', NULL, NULL, 'erp_cloud_erp_tb_fund_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tb_fund_report, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本要素（erp_cost_element）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本要素', '/erp_cloud/charge/erp_cost_element/list', 'erp_cost_element/index', 'erp_cloud_erp_cost_element:list', 2, 1, 1, 0);
SET @menu_erp_cost_element = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_element, '新增', NULL, NULL, 'erp_cloud_erp_cost_element:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_element, '修改', NULL, NULL, 'erp_cloud_erp_cost_element:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_element, '删除', NULL, NULL, 'erp_cloud_erp_cost_element:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_element, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本归集（erp_cost_center_alloc）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本归集', '/erp_cloud/charge/erp_cost_center_alloc/list', 'erp_cost_center_alloc/index', 'erp_cloud_erp_cost_center_alloc:list', 2, 1, 1, 0);
SET @menu_erp_cost_center_alloc = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_alloc, '新增', NULL, NULL, 'erp_cloud_erp_cost_center_alloc:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_alloc, '修改', NULL, NULL, 'erp_cloud_erp_cost_center_alloc:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_alloc, '删除', NULL, NULL, 'erp_cloud_erp_cost_center_alloc:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_center_alloc, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本对象（erp_cost_object）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本对象', '/erp_cloud/charge/erp_cost_object/list', 'erp_cost_object/index', 'erp_cloud_erp_cost_object:list', 2, 1, 1, 0);
SET @menu_erp_cost_object = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_object, '新增', NULL, NULL, 'erp_cloud_erp_cost_object:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_object, '修改', NULL, NULL, 'erp_cloud_erp_cost_object:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_object, '删除', NULL, NULL, 'erp_cloud_erp_cost_object:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_object, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本动因（erp_cost_driver）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本动因', '/erp_cloud/charge/erp_cost_driver/list', 'erp_cost_driver/index', 'erp_cloud_erp_cost_driver:list', 2, 1, 1, 0);
SET @menu_erp_cost_driver = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_driver, '新增', NULL, NULL, 'erp_cloud_erp_cost_driver:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_driver, '修改', NULL, NULL, 'erp_cloud_erp_cost_driver:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_driver, '删除', NULL, NULL, 'erp_cloud_erp_cost_driver:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_driver, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 费用分配（erp_cost_allocation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '费用分配', '/erp_cloud/charge/erp_cost_allocation/list', 'erp_cost_allocation/index', 'erp_cloud_erp_cost_allocation:list', 2, 1, 1, 0);
SET @menu_erp_cost_allocation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation, '新增', NULL, NULL, 'erp_cloud_erp_cost_allocation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation, '修改', NULL, NULL, 'erp_cloud_erp_cost_allocation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation, '删除', NULL, NULL, 'erp_cloud_erp_cost_allocation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_allocation, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 分配规则（erp_cost_allocation_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '分配规则', '/erp_cloud/charge/erp_cost_allocation_rule/list', 'erp_cost_allocation_rule/index', 'erp_cloud_erp_cost_allocation_rule:list', 2, 1, 1, 0);
SET @menu_erp_cost_allocation_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation_rule, '新增', NULL, NULL, 'erp_cloud_erp_cost_allocation_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation_rule, '修改', NULL, NULL, 'erp_cloud_erp_cost_allocation_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_allocation_rule, '删除', NULL, NULL, 'erp_cloud_erp_cost_allocation_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_allocation_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 标准成本（erp_cost_standard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '标准成本', '/erp_cloud/charge/erp_cost_standard/list', 'erp_cost_standard/index', 'erp_cloud_erp_cost_standard:list', 2, 1, 1, 0);
SET @menu_erp_cost_standard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard, '新增', NULL, NULL, 'erp_cloud_erp_cost_standard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard, '修改', NULL, NULL, 'erp_cloud_erp_cost_standard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard, '删除', NULL, NULL, 'erp_cloud_erp_cost_standard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_standard, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 标准成本明细（erp_cost_standard_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '标准成本明细', '/erp_cloud/charge/erp_cost_standard_item/list', 'erp_cost_standard_item/index', 'erp_cloud_erp_cost_standard_item:list', 2, 1, 1, 0);
SET @menu_erp_cost_standard_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard_item, '新增', NULL, NULL, 'erp_cloud_erp_cost_standard_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard_item, '修改', NULL, NULL, 'erp_cloud_erp_cost_standard_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_standard_item, '删除', NULL, NULL, 'erp_cloud_erp_cost_standard_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_standard_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 实际成本（erp_cost_actual）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '实际成本', '/erp_cloud/charge/erp_cost_actual/list', 'erp_cost_actual/index', 'erp_cloud_erp_cost_actual:list', 2, 1, 1, 0);
SET @menu_erp_cost_actual = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual, '新增', NULL, NULL, 'erp_cloud_erp_cost_actual:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual, '修改', NULL, NULL, 'erp_cloud_erp_cost_actual:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual, '删除', NULL, NULL, 'erp_cloud_erp_cost_actual:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_actual, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 实际成本明细（erp_cost_actual_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '实际成本明细', '/erp_cloud/charge/erp_cost_actual_item/list', 'erp_cost_actual_item/index', 'erp_cloud_erp_cost_actual_item:list', 2, 1, 1, 0);
SET @menu_erp_cost_actual_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual_item, '新增', NULL, NULL, 'erp_cloud_erp_cost_actual_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual_item, '修改', NULL, NULL, 'erp_cloud_erp_cost_actual_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_actual_item, '删除', NULL, NULL, 'erp_cloud_erp_cost_actual_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_actual_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本核算单（erp_cost_calculate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本核算单', '/erp_cloud/charge/erp_cost_calculate/list', 'erp_cost_calculate/index', 'erp_cloud_erp_cost_calculate:list', 2, 1, 1, 0);
SET @menu_erp_cost_calculate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate, '新增', NULL, NULL, 'erp_cloud_erp_cost_calculate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate, '修改', NULL, NULL, 'erp_cloud_erp_cost_calculate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate, '删除', NULL, NULL, 'erp_cloud_erp_cost_calculate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_calculate, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 核算明细（erp_cost_calculate_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '核算明细', '/erp_cloud/charge/erp_cost_calculate_item/list', 'erp_cost_calculate_item/index', 'erp_cloud_erp_cost_calculate_item:list', 2, 1, 1, 0);
SET @menu_erp_cost_calculate_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate_item, '新增', NULL, NULL, 'erp_cloud_erp_cost_calculate_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate_item, '修改', NULL, NULL, 'erp_cloud_erp_cost_calculate_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_calculate_item, '删除', NULL, NULL, 'erp_cloud_erp_cost_calculate_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_calculate_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 材料成本（erp_cost_material）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '材料成本', '/erp_cloud/charge/erp_cost_material/list', 'erp_cost_material/index', 'erp_cloud_erp_cost_material:list', 2, 1, 1, 0);
SET @menu_erp_cost_material = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_material, '新增', NULL, NULL, 'erp_cloud_erp_cost_material:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_material, '修改', NULL, NULL, 'erp_cloud_erp_cost_material:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_material, '删除', NULL, NULL, 'erp_cloud_erp_cost_material:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_material, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 人工成本（erp_cost_labor）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '人工成本', '/erp_cloud/charge/erp_cost_labor/list', 'erp_cost_labor/index', 'erp_cloud_erp_cost_labor:list', 2, 1, 1, 0);
SET @menu_erp_cost_labor = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_labor, '新增', NULL, NULL, 'erp_cloud_erp_cost_labor:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_labor, '修改', NULL, NULL, 'erp_cloud_erp_cost_labor:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_labor, '删除', NULL, NULL, 'erp_cloud_erp_cost_labor:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_labor, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 制造费用（erp_cost_overhead）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '制造费用', '/erp_cloud/charge/erp_cost_overhead/list', 'erp_cost_overhead/index', 'erp_cloud_erp_cost_overhead:list', 2, 1, 1, 0);
SET @menu_erp_cost_overhead = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_overhead, '新增', NULL, NULL, 'erp_cloud_erp_cost_overhead:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_overhead, '修改', NULL, NULL, 'erp_cloud_erp_cost_overhead:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_overhead, '删除', NULL, NULL, 'erp_cloud_erp_cost_overhead:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_overhead, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 委外成本（erp_cost_outsource）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '委外成本', '/erp_cloud/charge/erp_cost_outsource/list', 'erp_cost_outsource/index', 'erp_cloud_erp_cost_outsource:list', 2, 1, 1, 0);
SET @menu_erp_cost_outsource = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_outsource, '新增', NULL, NULL, 'erp_cloud_erp_cost_outsource:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_outsource, '修改', NULL, NULL, 'erp_cloud_erp_cost_outsource:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_outsource, '删除', NULL, NULL, 'erp_cloud_erp_cost_outsource:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_outsource, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 在制品成本（erp_cost_wip）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '在制品成本', '/erp_cloud/charge/erp_cost_wip/list', 'erp_cost_wip/index', 'erp_cloud_erp_cost_wip:list', 2, 1, 1, 0);
SET @menu_erp_cost_wip = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_wip, '新增', NULL, NULL, 'erp_cloud_erp_cost_wip:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_wip, '修改', NULL, NULL, 'erp_cloud_erp_cost_wip:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_wip, '删除', NULL, NULL, 'erp_cloud_erp_cost_wip:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_wip, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 完工成本（erp_cost_finished）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '完工成本', '/erp_cloud/charge/erp_cost_finished/list', 'erp_cost_finished/index', 'erp_cloud_erp_cost_finished:list', 2, 1, 1, 0);
SET @menu_erp_cost_finished = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_finished, '新增', NULL, NULL, 'erp_cloud_erp_cost_finished:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_finished, '修改', NULL, NULL, 'erp_cloud_erp_cost_finished:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_finished, '删除', NULL, NULL, 'erp_cloud_erp_cost_finished:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_finished, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本差异（erp_cost_variance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本差异', '/erp_cloud/charge/erp_cost_variance/list', 'erp_cost_variance/index', 'erp_cloud_erp_cost_variance:list', 2, 1, 1, 0);
SET @menu_erp_cost_variance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance, '新增', NULL, NULL, 'erp_cloud_erp_cost_variance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance, '修改', NULL, NULL, 'erp_cloud_erp_cost_variance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance, '删除', NULL, NULL, 'erp_cloud_erp_cost_variance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_variance, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 差异分析（erp_cost_variance_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '差异分析', '/erp_cloud/charge/erp_cost_variance_analysis/list', 'erp_cost_variance_analysis/index', 'erp_cloud_erp_cost_variance_analysis:list', 2, 1, 1, 0);
SET @menu_erp_cost_variance_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance_analysis, '新增', NULL, NULL, 'erp_cloud_erp_cost_variance_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance_analysis, '修改', NULL, NULL, 'erp_cloud_erp_cost_variance_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_variance_analysis, '删除', NULL, NULL, 'erp_cloud_erp_cost_variance_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_variance_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 存货单价（erp_cost_price）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '存货单价', '/erp_cloud/charge/erp_cost_price/list', 'erp_cost_price/index', 'erp_cloud_erp_cost_price:list', 2, 1, 1, 0);
SET @menu_erp_cost_price = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_price, '新增', NULL, NULL, 'erp_cloud_erp_cost_price:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_price, '修改', NULL, NULL, 'erp_cloud_erp_cost_price:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_price, '删除', NULL, NULL, 'erp_cloud_erp_cost_price:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_price, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 存货计价（erp_cost_valuation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '存货计价', '/erp_cloud/charge/erp_cost_valuation/list', 'erp_cost_valuation/index', 'erp_cloud_erp_cost_valuation:list', 2, 1, 1, 0);
SET @menu_erp_cost_valuation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_valuation, '新增', NULL, NULL, 'erp_cloud_erp_cost_valuation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_valuation, '修改', NULL, NULL, 'erp_cloud_erp_cost_valuation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_valuation, '删除', NULL, NULL, 'erp_cloud_erp_cost_valuation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_valuation, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 计价方法（erp_cost_method）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '计价方法', '/erp_cloud/charge/erp_cost_method/list', 'erp_cost_method/index', 'erp_cloud_erp_cost_method:list', 2, 1, 1, 0);
SET @menu_erp_cost_method = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_method, '新增', NULL, NULL, 'erp_cloud_erp_cost_method:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_method, '修改', NULL, NULL, 'erp_cloud_erp_cost_method:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_method, '删除', NULL, NULL, 'erp_cloud_erp_cost_method:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_method, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本结转（erp_cost_move）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本结转', '/erp_cloud/charge/erp_cost_move/list', 'erp_cost_move/index', 'erp_cloud_erp_cost_move:list', 2, 1, 1, 0);
SET @menu_erp_cost_move = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move, '新增', NULL, NULL, 'erp_cloud_erp_cost_move:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move, '修改', NULL, NULL, 'erp_cloud_erp_cost_move:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move, '删除', NULL, NULL, 'erp_cloud_erp_cost_move:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_move, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 结转明细（erp_cost_move_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '结转明细', '/erp_cloud/charge/erp_cost_move_item/list', 'erp_cost_move_item/index', 'erp_cloud_erp_cost_move_item:list', 2, 1, 1, 0);
SET @menu_erp_cost_move_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move_item, '新增', NULL, NULL, 'erp_cloud_erp_cost_move_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move_item, '修改', NULL, NULL, 'erp_cloud_erp_cost_move_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_move_item, '删除', NULL, NULL, 'erp_cloud_erp_cost_move_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_move_item, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 产品成本（erp_cost_by_product）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '产品成本', '/erp_cloud/product/erp_cost_by_product/list', 'erp_cost_by_product/index', 'erp_cloud_erp_cost_by_product:list', 2, 1, 1, 0);
SET @menu_erp_cost_by_product = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_product, '新增', NULL, NULL, 'erp_cloud_erp_cost_by_product:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_product, '修改', NULL, NULL, 'erp_cloud_erp_cost_by_product:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_product, '删除', NULL, NULL, 'erp_cloud_erp_cost_by_product:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_by_product, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单成本（erp_cost_by_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单成本', '/erp_cloud/order/erp_cost_by_order/list', 'erp_cost_by_order/index', 'erp_cloud_erp_cost_by_order:list', 2, 1, 1, 0);
SET @menu_erp_cost_by_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_order, '新增', NULL, NULL, 'erp_cloud_erp_cost_by_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_order, '修改', NULL, NULL, 'erp_cloud_erp_cost_by_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_order, '删除', NULL, NULL, 'erp_cloud_erp_cost_by_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_by_order, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 批次成本（erp_cost_by_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '批次成本', '/erp_cloud/product/erp_cost_by_batch/list', 'erp_cost_by_batch/index', 'erp_cloud_erp_cost_by_batch:list', 2, 1, 1, 0);
SET @menu_erp_cost_by_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_batch, '新增', NULL, NULL, 'erp_cloud_erp_cost_by_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_batch, '修改', NULL, NULL, 'erp_cloud_erp_cost_by_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_by_batch, '删除', NULL, NULL, 'erp_cloud_erp_cost_by_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_by_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本报表（erp_cost_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本报表', '/erp_cloud/charge/erp_cost_report/list', 'erp_cost_report/index', 'erp_cloud_erp_cost_report:list', 2, 1, 1, 0);
SET @menu_erp_cost_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report, '新增', NULL, NULL, 'erp_cloud_erp_cost_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report, '修改', NULL, NULL, 'erp_cloud_erp_cost_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report, '删除', NULL, NULL, 'erp_cloud_erp_cost_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_report, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本报表明细（erp_cost_report_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本报表明细', '/erp_cloud/charge/erp_cost_report_item/list', 'erp_cost_report_item/index', 'erp_cloud_erp_cost_report_item:list', 2, 1, 1, 0);
SET @menu_erp_cost_report_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report_item, '新增', NULL, NULL, 'erp_cloud_erp_cost_report_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report_item, '修改', NULL, NULL, 'erp_cloud_erp_cost_report_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_report_item, '删除', NULL, NULL, 'erp_cloud_erp_cost_report_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_report_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本结账（erp_cost_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本结账', '/erp_cloud/charge/erp_cost_period_close/list', 'erp_cost_period_close/index', 'erp_cloud_erp_cost_period_close:list', 2, 1, 1, 0);
SET @menu_erp_cost_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_period_close, '新增', NULL, NULL, 'erp_cloud_erp_cost_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_period_close, '修改', NULL, NULL, 'erp_cloud_erp_cost_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_period_close, '删除', NULL, NULL, 'erp_cloud_erp_cost_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 成本审批（erp_cost_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '成本审批', '/erp_cloud/flow/erp_cost_approval/list', 'erp_cost_approval/index', 'erp_cloud_erp_cost_approval:list', 2, 1, 1, 0);
SET @menu_erp_cost_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_approval, '新增', NULL, NULL, 'erp_cloud_erp_cost_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_approval, '修改', NULL, NULL, 'erp_cloud_erp_cost_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_approval, '删除', NULL, NULL, 'erp_cloud_erp_cost_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本调整（erp_cost_adjust）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本调整', '/erp_cloud/charge/erp_cost_adjust/list', 'erp_cost_adjust/index', 'erp_cloud_erp_cost_adjust:list', 2, 1, 1, 0);
SET @menu_erp_cost_adjust = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_adjust, '新增', NULL, NULL, 'erp_cloud_erp_cost_adjust:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_adjust, '修改', NULL, NULL, 'erp_cloud_erp_cost_adjust:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_adjust, '删除', NULL, NULL, 'erp_cloud_erp_cost_adjust:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_adjust, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本模拟（erp_cost_simulation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本模拟', '/erp_cloud/charge/erp_cost_simulation/list', 'erp_cost_simulation/index', 'erp_cloud_erp_cost_simulation:list', 2, 1, 1, 0);
SET @menu_erp_cost_simulation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_simulation, '新增', NULL, NULL, 'erp_cloud_erp_cost_simulation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_simulation, '修改', NULL, NULL, 'erp_cloud_erp_cost_simulation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_simulation, '删除', NULL, NULL, 'erp_cloud_erp_cost_simulation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_simulation, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本预算（erp_cost_budget）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本预算', '/erp_cloud/charge/erp_cost_budget/list', 'erp_cost_budget/index', 'erp_cloud_erp_cost_budget:list', 2, 1, 1, 0);
SET @menu_erp_cost_budget = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_budget, '新增', NULL, NULL, 'erp_cloud_erp_cost_budget:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_budget, '修改', NULL, NULL, 'erp_cloud_erp_cost_budget:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_budget, '删除', NULL, NULL, 'erp_cloud_erp_cost_budget:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_budget, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本预测（erp_cost_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本预测', '/erp_cloud/charge/erp_cost_forecast/list', 'erp_cost_forecast/index', 'erp_cloud_erp_cost_forecast:list', 2, 1, 1, 0);
SET @menu_erp_cost_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_forecast, '新增', NULL, NULL, 'erp_cloud_erp_cost_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_forecast, '修改', NULL, NULL, 'erp_cloud_erp_cost_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_forecast, '删除', NULL, NULL, 'erp_cloud_erp_cost_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 作业成本（erp_cost_activity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '作业成本', '/erp_cloud/charge/erp_cost_activity/list', 'erp_cost_activity/index', 'erp_cloud_erp_cost_activity:list', 2, 1, 1, 0);
SET @menu_erp_cost_activity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity, '新增', NULL, NULL, 'erp_cloud_erp_cost_activity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity, '修改', NULL, NULL, 'erp_cloud_erp_cost_activity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity, '删除', NULL, NULL, 'erp_cloud_erp_cost_activity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_activity, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 作业动因（erp_cost_activity_driver）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '作业动因', '/erp_cloud/charge/erp_cost_activity_driver/list', 'erp_cost_activity_driver/index', 'erp_cloud_erp_cost_activity_driver:list', 2, 1, 1, 0);
SET @menu_erp_cost_activity_driver = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity_driver, '新增', NULL, NULL, 'erp_cloud_erp_cost_activity_driver:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity_driver, '修改', NULL, NULL, 'erp_cloud_erp_cost_activity_driver:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_activity_driver, '删除', NULL, NULL, 'erp_cloud_erp_cost_activity_driver:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_activity_driver, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 分步成本（erp_cost_step）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '分步成本', '/erp_cloud/charge/erp_cost_step/list', 'erp_cost_step/index', 'erp_cloud_erp_cost_step:list', 2, 1, 1, 0);
SET @menu_erp_cost_step = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_step, '新增', NULL, NULL, 'erp_cloud_erp_cost_step:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_step, '修改', NULL, NULL, 'erp_cloud_erp_cost_step:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_step, '删除', NULL, NULL, 'erp_cloud_erp_cost_step:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_step, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本中心统计（erp_cost_center_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本中心统计', '/erp_cloud/charge/erp_cost_center_stat/list', 'erp_cost_center_stat/index', 'erp_cloud_erp_cost_center_stat:list', 2, 1, 1, 0);
SET @menu_erp_cost_center_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_stat, '新增', NULL, NULL, 'erp_cloud_erp_cost_center_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_stat, '修改', NULL, NULL, 'erp_cloud_erp_cost_center_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_cost_center_stat, '删除', NULL, NULL, 'erp_cloud_erp_cost_center_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_cost_center_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购申请（erp_po_request）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购申请', '/erp_cloud/other/erp_po_request/list', 'erp_po_request/index', 'erp_cloud_erp_po_request:list', 2, 1, 1, 0);
SET @menu_erp_po_request = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request, '新增', NULL, NULL, 'erp_cloud_erp_po_request:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request, '修改', NULL, NULL, 'erp_cloud_erp_po_request:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request, '删除', NULL, NULL, 'erp_cloud_erp_po_request:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_request, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 申请明细（erp_po_request_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '申请明细', '/erp_cloud/other/erp_po_request_item/list', 'erp_po_request_item/index', 'erp_cloud_erp_po_request_item:list', 2, 1, 1, 0);
SET @menu_erp_po_request_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request_item, '新增', NULL, NULL, 'erp_cloud_erp_po_request_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request_item, '修改', NULL, NULL, 'erp_cloud_erp_po_request_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_request_item, '删除', NULL, NULL, 'erp_cloud_erp_po_request_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_request_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购计划（erp_po_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购计划', '/erp_cloud/other/erp_po_plan/list', 'erp_po_plan/index', 'erp_cloud_erp_po_plan:list', 2, 1, 1, 0);
SET @menu_erp_po_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan, '新增', NULL, NULL, 'erp_cloud_erp_po_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan, '修改', NULL, NULL, 'erp_cloud_erp_po_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan, '删除', NULL, NULL, 'erp_cloud_erp_po_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划明细（erp_po_plan_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划明细', '/erp_cloud/other/erp_po_plan_item/list', 'erp_po_plan_item/index', 'erp_cloud_erp_po_plan_item:list', 2, 1, 1, 0);
SET @menu_erp_po_plan_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan_item, '新增', NULL, NULL, 'erp_cloud_erp_po_plan_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan_item, '修改', NULL, NULL, 'erp_cloud_erp_po_plan_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_plan_item, '删除', NULL, NULL, 'erp_cloud_erp_po_plan_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_plan_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 询价单（erp_po_rfq）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '询价单', '/erp_cloud/other/erp_po_rfq/list', 'erp_po_rfq/index', 'erp_cloud_erp_po_rfq:list', 2, 1, 1, 0);
SET @menu_erp_po_rfq = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq, '新增', NULL, NULL, 'erp_cloud_erp_po_rfq:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq, '修改', NULL, NULL, 'erp_cloud_erp_po_rfq:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq, '删除', NULL, NULL, 'erp_cloud_erp_po_rfq:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_rfq, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 询价明细（erp_po_rfq_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '询价明细', '/erp_cloud/other/erp_po_rfq_item/list', 'erp_po_rfq_item/index', 'erp_cloud_erp_po_rfq_item:list', 2, 1, 1, 0);
SET @menu_erp_po_rfq_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq_item, '新增', NULL, NULL, 'erp_cloud_erp_po_rfq_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq_item, '修改', NULL, NULL, 'erp_cloud_erp_po_rfq_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_rfq_item, '删除', NULL, NULL, 'erp_cloud_erp_po_rfq_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_rfq_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 报价单（erp_po_quotation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '报价单', '/erp_cloud/charge/erp_po_quotation/list', 'erp_po_quotation/index', 'erp_cloud_erp_po_quotation:list', 2, 1, 1, 0);
SET @menu_erp_po_quotation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation, '新增', NULL, NULL, 'erp_cloud_erp_po_quotation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation, '修改', NULL, NULL, 'erp_cloud_erp_po_quotation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation, '删除', NULL, NULL, 'erp_cloud_erp_po_quotation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_quotation, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 报价明细（erp_po_quotation_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '报价明细', '/erp_cloud/charge/erp_po_quotation_item/list', 'erp_po_quotation_item/index', 'erp_cloud_erp_po_quotation_item:list', 2, 1, 1, 0);
SET @menu_erp_po_quotation_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation_item, '新增', NULL, NULL, 'erp_cloud_erp_po_quotation_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation_item, '修改', NULL, NULL, 'erp_cloud_erp_po_quotation_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quotation_item, '删除', NULL, NULL, 'erp_cloud_erp_po_quotation_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_quotation_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 比价单（erp_po_compare）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '比价单', '/erp_cloud/other/erp_po_compare/list', 'erp_po_compare/index', 'erp_cloud_erp_po_compare:list', 2, 1, 1, 0);
SET @menu_erp_po_compare = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare, '新增', NULL, NULL, 'erp_cloud_erp_po_compare:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare, '修改', NULL, NULL, 'erp_cloud_erp_po_compare:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare, '删除', NULL, NULL, 'erp_cloud_erp_po_compare:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_compare, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 比价明细（erp_po_compare_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '比价明细', '/erp_cloud/other/erp_po_compare_item/list', 'erp_po_compare_item/index', 'erp_cloud_erp_po_compare_item:list', 2, 1, 1, 0);
SET @menu_erp_po_compare_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare_item, '新增', NULL, NULL, 'erp_cloud_erp_po_compare_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare_item, '修改', NULL, NULL, 'erp_cloud_erp_po_compare_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_compare_item, '删除', NULL, NULL, 'erp_cloud_erp_po_compare_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_compare_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购合同（erp_po_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购合同', '/erp_cloud/other/erp_po_contract/list', 'erp_po_contract/index', 'erp_cloud_erp_po_contract:list', 2, 1, 1, 0);
SET @menu_erp_po_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract, '新增', NULL, NULL, 'erp_cloud_erp_po_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract, '修改', NULL, NULL, 'erp_cloud_erp_po_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract, '删除', NULL, NULL, 'erp_cloud_erp_po_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合同明细（erp_po_contract_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合同明细', '/erp_cloud/other/erp_po_contract_item/list', 'erp_po_contract_item/index', 'erp_cloud_erp_po_contract_item:list', 2, 1, 1, 0);
SET @menu_erp_po_contract_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract_item, '新增', NULL, NULL, 'erp_cloud_erp_po_contract_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract_item, '修改', NULL, NULL, 'erp_cloud_erp_po_contract_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_contract_item, '删除', NULL, NULL, 'erp_cloud_erp_po_contract_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_contract_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 采购订单（erp_po_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '采购订单', '/erp_cloud/order/erp_po_order/list', 'erp_po_order/index', 'erp_cloud_erp_po_order:list', 2, 1, 1, 0);
SET @menu_erp_po_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order, '新增', NULL, NULL, 'erp_cloud_erp_po_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order, '修改', NULL, NULL, 'erp_cloud_erp_po_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order, '删除', NULL, NULL, 'erp_cloud_erp_po_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单明细（erp_po_order_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单明细', '/erp_cloud/order/erp_po_order_item/list', 'erp_po_order_item/index', 'erp_cloud_erp_po_order_item:list', 2, 1, 1, 0);
SET @menu_erp_po_order_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_item, '新增', NULL, NULL, 'erp_cloud_erp_po_order_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_item, '修改', NULL, NULL, 'erp_cloud_erp_po_order_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_item, '删除', NULL, NULL, 'erp_cloud_erp_po_order_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单变更（erp_po_order_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单变更', '/erp_cloud/order/erp_po_order_change/list', 'erp_po_order_change/index', 'erp_cloud_erp_po_order_change:list', 2, 1, 1, 0);
SET @menu_erp_po_order_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_change, '新增', NULL, NULL, 'erp_cloud_erp_po_order_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_change, '修改', NULL, NULL, 'erp_cloud_erp_po_order_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_change, '删除', NULL, NULL, 'erp_cloud_erp_po_order_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order_change, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单取消（erp_po_order_cancel）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单取消', '/erp_cloud/order/erp_po_order_cancel/list', 'erp_po_order_cancel/index', 'erp_cloud_erp_po_order_cancel:list', 2, 1, 1, 0);
SET @menu_erp_po_order_cancel = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_cancel, '新增', NULL, NULL, 'erp_cloud_erp_po_order_cancel:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_cancel, '修改', NULL, NULL, 'erp_cloud_erp_po_order_cancel:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_cancel, '删除', NULL, NULL, 'erp_cloud_erp_po_order_cancel:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order_cancel, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单关闭（erp_po_order_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单关闭', '/erp_cloud/order/erp_po_order_close/list', 'erp_po_order_close/index', 'erp_cloud_erp_po_order_close:list', 2, 1, 1, 0);
SET @menu_erp_po_order_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_close, '新增', NULL, NULL, 'erp_cloud_erp_po_order_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_close, '修改', NULL, NULL, 'erp_cloud_erp_po_order_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_close, '删除', NULL, NULL, 'erp_cloud_erp_po_order_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order_close, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单审批（erp_po_order_approve）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单审批', '/erp_cloud/order/erp_po_order_approve/list', 'erp_po_order_approve/index', 'erp_cloud_erp_po_order_approve:list', 2, 1, 1, 0);
SET @menu_erp_po_order_approve = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_approve, '新增', NULL, NULL, 'erp_cloud_erp_po_order_approve:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_approve, '修改', NULL, NULL, 'erp_cloud_erp_po_order_approve:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_order_approve, '删除', NULL, NULL, 'erp_cloud_erp_po_order_approve:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_order_approve, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 采购收货（erp_po_receipt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '采购收货', '/erp_cloud/inbound/erp_po_receipt/list', 'erp_po_receipt/index', 'erp_cloud_erp_po_receipt:list', 2, 1, 1, 0);
SET @menu_erp_po_receipt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt, '新增', NULL, NULL, 'erp_cloud_erp_po_receipt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt, '修改', NULL, NULL, 'erp_cloud_erp_po_receipt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt, '删除', NULL, NULL, 'erp_cloud_erp_po_receipt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_receipt, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 收货明细（erp_po_receipt_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '收货明细', '/erp_cloud/inbound/erp_po_receipt_item/list', 'erp_po_receipt_item/index', 'erp_cloud_erp_po_receipt_item:list', 2, 1, 1, 0);
SET @menu_erp_po_receipt_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt_item, '新增', NULL, NULL, 'erp_cloud_erp_po_receipt_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt_item, '修改', NULL, NULL, 'erp_cloud_erp_po_receipt_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_receipt_item, '删除', NULL, NULL, 'erp_cloud_erp_po_receipt_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_receipt_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购退货（erp_po_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购退货', '/erp_cloud/other/erp_po_return/list', 'erp_po_return/index', 'erp_cloud_erp_po_return:list', 2, 1, 1, 0);
SET @menu_erp_po_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return, '新增', NULL, NULL, 'erp_cloud_erp_po_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return, '修改', NULL, NULL, 'erp_cloud_erp_po_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return, '删除', NULL, NULL, 'erp_cloud_erp_po_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退货明细（erp_po_return_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退货明细', '/erp_cloud/other/erp_po_return_item/list', 'erp_po_return_item/index', 'erp_cloud_erp_po_return_item:list', 2, 1, 1, 0);
SET @menu_erp_po_return_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return_item, '新增', NULL, NULL, 'erp_cloud_erp_po_return_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return_item, '修改', NULL, NULL, 'erp_cloud_erp_po_return_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_return_item, '删除', NULL, NULL, 'erp_cloud_erp_po_return_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_return_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购发票（erp_po_invoice）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购发票', '/erp_cloud/other/erp_po_invoice/list', 'erp_po_invoice/index', 'erp_cloud_erp_po_invoice:list', 2, 1, 1, 0);
SET @menu_erp_po_invoice = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice, '新增', NULL, NULL, 'erp_cloud_erp_po_invoice:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice, '修改', NULL, NULL, 'erp_cloud_erp_po_invoice:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice, '删除', NULL, NULL, 'erp_cloud_erp_po_invoice:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_invoice, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发票明细（erp_po_invoice_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发票明细', '/erp_cloud/other/erp_po_invoice_item/list', 'erp_po_invoice_item/index', 'erp_cloud_erp_po_invoice_item:list', 2, 1, 1, 0);
SET @menu_erp_po_invoice_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice_item, '新增', NULL, NULL, 'erp_cloud_erp_po_invoice_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice_item, '修改', NULL, NULL, 'erp_cloud_erp_po_invoice_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_invoice_item, '删除', NULL, NULL, 'erp_cloud_erp_po_invoice_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_invoice_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 采购结算（erp_po_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '采购结算', '/erp_cloud/charge/erp_po_settle/list', 'erp_po_settle/index', 'erp_cloud_erp_po_settle:list', 2, 1, 1, 0);
SET @menu_erp_po_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle, '新增', NULL, NULL, 'erp_cloud_erp_po_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle, '修改', NULL, NULL, 'erp_cloud_erp_po_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle, '删除', NULL, NULL, 'erp_cloud_erp_po_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 结算明细（erp_po_settle_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '结算明细', '/erp_cloud/charge/erp_po_settle_item/list', 'erp_po_settle_item/index', 'erp_cloud_erp_po_settle_item:list', 2, 1, 1, 0);
SET @menu_erp_po_settle_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle_item, '新增', NULL, NULL, 'erp_cloud_erp_po_settle_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle_item, '修改', NULL, NULL, 'erp_cloud_erp_po_settle_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_settle_item, '删除', NULL, NULL, 'erp_cloud_erp_po_settle_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_settle_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 送货计划（erp_po_delivery）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '送货计划', '/erp_cloud/other/erp_po_delivery/list', 'erp_po_delivery/index', 'erp_cloud_erp_po_delivery:list', 2, 1, 1, 0);
SET @menu_erp_po_delivery = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery, '新增', NULL, NULL, 'erp_cloud_erp_po_delivery:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery, '修改', NULL, NULL, 'erp_cloud_erp_po_delivery:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery, '删除', NULL, NULL, 'erp_cloud_erp_po_delivery:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_delivery, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 送货明细（erp_po_delivery_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '送货明细', '/erp_cloud/other/erp_po_delivery_item/list', 'erp_po_delivery_item/index', 'erp_cloud_erp_po_delivery_item:list', 2, 1, 1, 0);
SET @menu_erp_po_delivery_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery_item, '新增', NULL, NULL, 'erp_cloud_erp_po_delivery_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery_item, '修改', NULL, NULL, 'erp_cloud_erp_po_delivery_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_delivery_item, '删除', NULL, NULL, 'erp_cloud_erp_po_delivery_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_delivery_item, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 采购质检（erp_po_quality）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '采购质检', '/erp_cloud/base/erp_po_quality/list', 'erp_po_quality/index', 'erp_cloud_erp_po_quality:list', 2, 1, 1, 0);
SET @menu_erp_po_quality = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality, '新增', NULL, NULL, 'erp_cloud_erp_po_quality:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality, '修改', NULL, NULL, 'erp_cloud_erp_po_quality:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality, '删除', NULL, NULL, 'erp_cloud_erp_po_quality:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_quality, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 质检明细（erp_po_quality_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '质检明细', '/erp_cloud/base/erp_po_quality_item/list', 'erp_po_quality_item/index', 'erp_cloud_erp_po_quality_item:list', 2, 1, 1, 0);
SET @menu_erp_po_quality_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality_item, '新增', NULL, NULL, 'erp_cloud_erp_po_quality_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality_item, '修改', NULL, NULL, 'erp_cloud_erp_po_quality_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_quality_item, '删除', NULL, NULL, 'erp_cloud_erp_po_quality_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_quality_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购索赔（erp_po_claim）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购索赔', '/erp_cloud/other/erp_po_claim/list', 'erp_po_claim/index', 'erp_cloud_erp_po_claim:list', 2, 1, 1, 0);
SET @menu_erp_po_claim = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_claim, '新增', NULL, NULL, 'erp_cloud_erp_po_claim:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_claim, '修改', NULL, NULL, 'erp_cloud_erp_po_claim:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_claim, '删除', NULL, NULL, 'erp_cloud_erp_po_claim:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_claim, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购预付（erp_po_advance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购预付', '/erp_cloud/other/erp_po_advance/list', 'erp_po_advance/index', 'erp_cloud_erp_po_advance:list', 2, 1, 1, 0);
SET @menu_erp_po_advance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance, '新增', NULL, NULL, 'erp_cloud_erp_po_advance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance, '修改', NULL, NULL, 'erp_cloud_erp_po_advance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance, '删除', NULL, NULL, 'erp_cloud_erp_po_advance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_advance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预付核销（erp_po_advance_offset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预付核销', '/erp_cloud/other/erp_po_advance_offset/list', 'erp_po_advance_offset/index', 'erp_cloud_erp_po_advance_offset:list', 2, 1, 1, 0);
SET @menu_erp_po_advance_offset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance_offset, '新增', NULL, NULL, 'erp_cloud_erp_po_advance_offset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance_offset, '修改', NULL, NULL, 'erp_cloud_erp_po_advance_offset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_advance_offset, '删除', NULL, NULL, 'erp_cloud_erp_po_advance_offset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_advance_offset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购折扣（erp_po_discount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购折扣', '/erp_cloud/other/erp_po_discount/list', 'erp_po_discount/index', 'erp_cloud_erp_po_discount:list', 2, 1, 1, 0);
SET @menu_erp_po_discount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_discount, '新增', NULL, NULL, 'erp_cloud_erp_po_discount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_discount, '修改', NULL, NULL, 'erp_cloud_erp_po_discount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_discount, '删除', NULL, NULL, 'erp_cloud_erp_po_discount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_discount, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购运费（erp_po_freight）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购运费', '/erp_cloud/other/erp_po_freight/list', 'erp_po_freight/index', 'erp_cloud_erp_po_freight:list', 2, 1, 1, 0);
SET @menu_erp_po_freight = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_freight, '新增', NULL, NULL, 'erp_cloud_erp_po_freight:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_freight, '修改', NULL, NULL, 'erp_cloud_erp_po_freight:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_freight, '删除', NULL, NULL, 'erp_cloud_erp_po_freight:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_freight, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购税金（erp_po_tax）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购税金', '/erp_cloud/other/erp_po_tax/list', 'erp_po_tax/index', 'erp_cloud_erp_po_tax:list', 2, 1, 1, 0);
SET @menu_erp_po_tax = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_tax, '新增', NULL, NULL, 'erp_cloud_erp_po_tax:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_tax, '修改', NULL, NULL, 'erp_cloud_erp_po_tax:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_tax, '删除', NULL, NULL, 'erp_cloud_erp_po_tax:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_tax, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预算检查（erp_po_budget_check）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预算检查', '/erp_cloud/other/erp_po_budget_check/list', 'erp_po_budget_check/index', 'erp_cloud_erp_po_budget_check:list', 2, 1, 1, 0);
SET @menu_erp_po_budget_check = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_budget_check, '新增', NULL, NULL, 'erp_cloud_erp_po_budget_check:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_budget_check, '修改', NULL, NULL, 'erp_cloud_erp_po_budget_check:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_budget_check, '删除', NULL, NULL, 'erp_cloud_erp_po_budget_check:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_budget_check, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 采购审批（erp_po_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '采购审批', '/erp_cloud/flow/erp_po_approval/list', 'erp_po_approval/index', 'erp_cloud_erp_po_approval:list', 2, 1, 1, 0);
SET @menu_erp_po_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_approval, '新增', NULL, NULL, 'erp_cloud_erp_po_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_approval, '修改', NULL, NULL, 'erp_cloud_erp_po_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_approval, '删除', NULL, NULL, 'erp_cloud_erp_po_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购变更（erp_po_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购变更', '/erp_cloud/other/erp_po_change/list', 'erp_po_change/index', 'erp_cloud_erp_po_change:list', 2, 1, 1, 0);
SET @menu_erp_po_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_change, '新增', NULL, NULL, 'erp_cloud_erp_po_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_change, '修改', NULL, NULL, 'erp_cloud_erp_po_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_change, '删除', NULL, NULL, 'erp_cloud_erp_po_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购归档（erp_po_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购归档', '/erp_cloud/other/erp_po_archive/list', 'erp_po_archive/index', 'erp_cloud_erp_po_archive:list', 2, 1, 1, 0);
SET @menu_erp_po_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_archive, '新增', NULL, NULL, 'erp_cloud_erp_po_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_archive, '修改', NULL, NULL, 'erp_cloud_erp_po_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_archive, '删除', NULL, NULL, 'erp_cloud_erp_po_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 交期提醒（erp_po_remind）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '交期提醒', '/erp_cloud/other/erp_po_remind/list', 'erp_po_remind/index', 'erp_cloud_erp_po_remind:list', 2, 1, 1, 0);
SET @menu_erp_po_remind = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_remind, '新增', NULL, NULL, 'erp_cloud_erp_po_remind:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_remind, '修改', NULL, NULL, 'erp_cloud_erp_po_remind:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_remind, '删除', NULL, NULL, 'erp_cloud_erp_po_remind:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_remind, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购异常（erp_po_exception）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购异常', '/erp_cloud/other/erp_po_exception/list', 'erp_po_exception/index', 'erp_cloud_erp_po_exception:list', 2, 1, 1, 0);
SET @menu_erp_po_exception = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_exception, '新增', NULL, NULL, 'erp_cloud_erp_po_exception:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_exception, '修改', NULL, NULL, 'erp_cloud_erp_po_exception:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_exception, '删除', NULL, NULL, 'erp_cloud_erp_po_exception:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_exception, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购统计（erp_po_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购统计', '/erp_cloud/other/erp_po_stat/list', 'erp_po_stat/index', 'erp_cloud_erp_po_stat:list', 2, 1, 1, 0);
SET @menu_erp_po_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_stat, '新增', NULL, NULL, 'erp_cloud_erp_po_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_stat, '修改', NULL, NULL, 'erp_cloud_erp_po_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_stat, '删除', NULL, NULL, 'erp_cloud_erp_po_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 采购价历史（erp_po_price_history）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '采购价历史', '/erp_cloud/charge/erp_po_price_history/list', 'erp_po_price_history/index', 'erp_cloud_erp_po_price_history:list', 2, 1, 1, 0);
SET @menu_erp_po_price_history = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_price_history, '新增', NULL, NULL, 'erp_cloud_erp_po_price_history:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_price_history, '修改', NULL, NULL, 'erp_cloud_erp_po_price_history:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_price_history, '删除', NULL, NULL, 'erp_cloud_erp_po_price_history:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_price_history, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商评估（erp_po_supplier_eval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商评估', '/erp_cloud/customer/erp_po_supplier_eval/list', 'erp_po_supplier_eval/index', 'erp_cloud_erp_po_supplier_eval:list', 2, 1, 1, 0);
SET @menu_erp_po_supplier_eval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_eval, '新增', NULL, NULL, 'erp_cloud_erp_po_supplier_eval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_eval, '修改', NULL, NULL, 'erp_cloud_erp_po_supplier_eval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_eval, '删除', NULL, NULL, 'erp_cloud_erp_po_supplier_eval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_supplier_eval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购风险（erp_po_risk）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购风险', '/erp_cloud/other/erp_po_risk/list', 'erp_po_risk/index', 'erp_cloud_erp_po_risk:list', 2, 1, 1, 0);
SET @menu_erp_po_risk = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_risk, '新增', NULL, NULL, 'erp_cloud_erp_po_risk:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_risk, '修改', NULL, NULL, 'erp_cloud_erp_po_risk:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_risk, '删除', NULL, NULL, 'erp_cloud_erp_po_risk:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_risk, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购审计（erp_po_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购审计', '/erp_cloud/other/erp_po_audit/list', 'erp_po_audit/index', 'erp_cloud_erp_po_audit:list', 2, 1, 1, 0);
SET @menu_erp_po_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_audit, '新增', NULL, NULL, 'erp_cloud_erp_po_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_audit, '修改', NULL, NULL, 'erp_cloud_erp_po_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_audit, '删除', NULL, NULL, 'erp_cloud_erp_po_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 采购批次（erp_po_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '采购批次', '/erp_cloud/product/erp_po_batch/list', 'erp_po_batch/index', 'erp_cloud_erp_po_batch:list', 2, 1, 1, 0);
SET @menu_erp_po_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_batch, '新增', NULL, NULL, 'erp_cloud_erp_po_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_batch, '修改', NULL, NULL, 'erp_cloud_erp_po_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_batch, '删除', NULL, NULL, 'erp_cloud_erp_po_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购打印（erp_po_print）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购打印', '/erp_cloud/other/erp_po_print/list', 'erp_po_print/index', 'erp_cloud_erp_po_print:list', 2, 1, 1, 0);
SET @menu_erp_po_print = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_print, '新增', NULL, NULL, 'erp_cloud_erp_po_print:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_print, '修改', NULL, NULL, 'erp_cloud_erp_po_print:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_print, '删除', NULL, NULL, 'erp_cloud_erp_po_print:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_print, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商采购价（erp_po_supplier_price）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商采购价', '/erp_cloud/customer/erp_po_supplier_price/list', 'erp_po_supplier_price/index', 'erp_cloud_erp_po_supplier_price:list', 2, 1, 1, 0);
SET @menu_erp_po_supplier_price = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_price, '新增', NULL, NULL, 'erp_cloud_erp_po_supplier_price:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_price, '修改', NULL, NULL, 'erp_cloud_erp_po_supplier_price:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_po_supplier_price, '删除', NULL, NULL, 'erp_cloud_erp_po_supplier_price:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_po_supplier_price, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售询价（erp_so_inquiry）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售询价', '/erp_cloud/other/erp_so_inquiry/list', 'erp_so_inquiry/index', 'erp_cloud_erp_so_inquiry:list', 2, 1, 1, 0);
SET @menu_erp_so_inquiry = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_inquiry, '新增', NULL, NULL, 'erp_cloud_erp_so_inquiry:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_inquiry, '修改', NULL, NULL, 'erp_cloud_erp_so_inquiry:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_inquiry, '删除', NULL, NULL, 'erp_cloud_erp_so_inquiry:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_inquiry, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 销售报价（erp_so_quotation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '销售报价', '/erp_cloud/charge/erp_so_quotation/list', 'erp_so_quotation/index', 'erp_cloud_erp_so_quotation:list', 2, 1, 1, 0);
SET @menu_erp_so_quotation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation, '新增', NULL, NULL, 'erp_cloud_erp_so_quotation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation, '修改', NULL, NULL, 'erp_cloud_erp_so_quotation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation, '删除', NULL, NULL, 'erp_cloud_erp_so_quotation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_quotation, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 报价明细（erp_so_quotation_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '报价明细', '/erp_cloud/charge/erp_so_quotation_item/list', 'erp_so_quotation_item/index', 'erp_cloud_erp_so_quotation_item:list', 2, 1, 1, 0);
SET @menu_erp_so_quotation_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation_item, '新增', NULL, NULL, 'erp_cloud_erp_so_quotation_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation_item, '修改', NULL, NULL, 'erp_cloud_erp_so_quotation_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_quotation_item, '删除', NULL, NULL, 'erp_cloud_erp_so_quotation_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_quotation_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 销售订单（erp_so_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '销售订单', '/erp_cloud/order/erp_so_order/list', 'erp_so_order/index', 'erp_cloud_erp_so_order:list', 2, 1, 1, 0);
SET @menu_erp_so_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order, '新增', NULL, NULL, 'erp_cloud_erp_so_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order, '修改', NULL, NULL, 'erp_cloud_erp_so_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order, '删除', NULL, NULL, 'erp_cloud_erp_so_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单明细（erp_so_order_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单明细', '/erp_cloud/order/erp_so_order_item/list', 'erp_so_order_item/index', 'erp_cloud_erp_so_order_item:list', 2, 1, 1, 0);
SET @menu_erp_so_order_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_item, '新增', NULL, NULL, 'erp_cloud_erp_so_order_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_item, '修改', NULL, NULL, 'erp_cloud_erp_so_order_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_item, '删除', NULL, NULL, 'erp_cloud_erp_so_order_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单变更（erp_so_order_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单变更', '/erp_cloud/order/erp_so_order_change/list', 'erp_so_order_change/index', 'erp_cloud_erp_so_order_change:list', 2, 1, 1, 0);
SET @menu_erp_so_order_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_change, '新增', NULL, NULL, 'erp_cloud_erp_so_order_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_change, '修改', NULL, NULL, 'erp_cloud_erp_so_order_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_change, '删除', NULL, NULL, 'erp_cloud_erp_so_order_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order_change, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单审批（erp_so_order_approve）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单审批', '/erp_cloud/order/erp_so_order_approve/list', 'erp_so_order_approve/index', 'erp_cloud_erp_so_order_approve:list', 2, 1, 1, 0);
SET @menu_erp_so_order_approve = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_approve, '新增', NULL, NULL, 'erp_cloud_erp_so_order_approve:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_approve, '修改', NULL, NULL, 'erp_cloud_erp_so_order_approve:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_approve, '删除', NULL, NULL, 'erp_cloud_erp_so_order_approve:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order_approve, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单关闭（erp_so_order_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单关闭', '/erp_cloud/order/erp_so_order_close/list', 'erp_so_order_close/index', 'erp_cloud_erp_so_order_close:list', 2, 1, 1, 0);
SET @menu_erp_so_order_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_close, '新增', NULL, NULL, 'erp_cloud_erp_so_order_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_close, '修改', NULL, NULL, 'erp_cloud_erp_so_order_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_close, '删除', NULL, NULL, 'erp_cloud_erp_so_order_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order_close, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单取消（erp_so_order_cancel）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单取消', '/erp_cloud/order/erp_so_order_cancel/list', 'erp_so_order_cancel/index', 'erp_cloud_erp_so_order_cancel:list', 2, 1, 1, 0);
SET @menu_erp_so_order_cancel = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_cancel, '新增', NULL, NULL, 'erp_cloud_erp_so_order_cancel:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_cancel, '修改', NULL, NULL, 'erp_cloud_erp_so_order_cancel:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_order_cancel, '删除', NULL, NULL, 'erp_cloud_erp_so_order_cancel:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_order_cancel, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售合同（erp_so_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售合同', '/erp_cloud/other/erp_so_contract/list', 'erp_so_contract/index', 'erp_cloud_erp_so_contract:list', 2, 1, 1, 0);
SET @menu_erp_so_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract, '新增', NULL, NULL, 'erp_cloud_erp_so_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract, '修改', NULL, NULL, 'erp_cloud_erp_so_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract, '删除', NULL, NULL, 'erp_cloud_erp_so_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合同明细（erp_so_contract_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合同明细', '/erp_cloud/other/erp_so_contract_item/list', 'erp_so_contract_item/index', 'erp_cloud_erp_so_contract_item:list', 2, 1, 1, 0);
SET @menu_erp_so_contract_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract_item, '新增', NULL, NULL, 'erp_cloud_erp_so_contract_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract_item, '修改', NULL, NULL, 'erp_cloud_erp_so_contract_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_contract_item, '删除', NULL, NULL, 'erp_cloud_erp_so_contract_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_contract_item, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 发货单（erp_so_delivery）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '发货单', '/erp_cloud/outbound/erp_so_delivery/list', 'erp_so_delivery/index', 'erp_cloud_erp_so_delivery:list', 2, 1, 1, 0);
SET @menu_erp_so_delivery = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery, '新增', NULL, NULL, 'erp_cloud_erp_so_delivery:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery, '修改', NULL, NULL, 'erp_cloud_erp_so_delivery:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery, '删除', NULL, NULL, 'erp_cloud_erp_so_delivery:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_delivery, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 发货明细（erp_so_delivery_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '发货明细', '/erp_cloud/outbound/erp_so_delivery_item/list', 'erp_so_delivery_item/index', 'erp_cloud_erp_so_delivery_item:list', 2, 1, 1, 0);
SET @menu_erp_so_delivery_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery_item, '新增', NULL, NULL, 'erp_cloud_erp_so_delivery_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery_item, '修改', NULL, NULL, 'erp_cloud_erp_so_delivery_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_delivery_item, '删除', NULL, NULL, 'erp_cloud_erp_so_delivery_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_delivery_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发运单（erp_so_shipment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发运单', '/erp_cloud/other/erp_so_shipment/list', 'erp_so_shipment/index', 'erp_cloud_erp_so_shipment:list', 2, 1, 1, 0);
SET @menu_erp_so_shipment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment, '新增', NULL, NULL, 'erp_cloud_erp_so_shipment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment, '修改', NULL, NULL, 'erp_cloud_erp_so_shipment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment, '删除', NULL, NULL, 'erp_cloud_erp_so_shipment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_shipment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发运明细（erp_so_shipment_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发运明细', '/erp_cloud/other/erp_so_shipment_item/list', 'erp_so_shipment_item/index', 'erp_cloud_erp_so_shipment_item:list', 2, 1, 1, 0);
SET @menu_erp_so_shipment_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment_item, '新增', NULL, NULL, 'erp_cloud_erp_so_shipment_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment_item, '修改', NULL, NULL, 'erp_cloud_erp_so_shipment_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_shipment_item, '删除', NULL, NULL, 'erp_cloud_erp_so_shipment_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_shipment_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售退货（erp_so_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售退货', '/erp_cloud/other/erp_so_return/list', 'erp_so_return/index', 'erp_cloud_erp_so_return:list', 2, 1, 1, 0);
SET @menu_erp_so_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return, '新增', NULL, NULL, 'erp_cloud_erp_so_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return, '修改', NULL, NULL, 'erp_cloud_erp_so_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return, '删除', NULL, NULL, 'erp_cloud_erp_so_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退货明细（erp_so_return_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退货明细', '/erp_cloud/other/erp_so_return_item/list', 'erp_so_return_item/index', 'erp_cloud_erp_so_return_item:list', 2, 1, 1, 0);
SET @menu_erp_so_return_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return_item, '新增', NULL, NULL, 'erp_cloud_erp_so_return_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return_item, '修改', NULL, NULL, 'erp_cloud_erp_so_return_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_return_item, '删除', NULL, NULL, 'erp_cloud_erp_so_return_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_return_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售发票（erp_so_invoice）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售发票', '/erp_cloud/other/erp_so_invoice/list', 'erp_so_invoice/index', 'erp_cloud_erp_so_invoice:list', 2, 1, 1, 0);
SET @menu_erp_so_invoice = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice, '新增', NULL, NULL, 'erp_cloud_erp_so_invoice:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice, '修改', NULL, NULL, 'erp_cloud_erp_so_invoice:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice, '删除', NULL, NULL, 'erp_cloud_erp_so_invoice:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_invoice, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发票明细（erp_so_invoice_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发票明细', '/erp_cloud/other/erp_so_invoice_item/list', 'erp_so_invoice_item/index', 'erp_cloud_erp_so_invoice_item:list', 2, 1, 1, 0);
SET @menu_erp_so_invoice_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice_item, '新增', NULL, NULL, 'erp_cloud_erp_so_invoice_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice_item, '修改', NULL, NULL, 'erp_cloud_erp_so_invoice_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_invoice_item, '删除', NULL, NULL, 'erp_cloud_erp_so_invoice_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_invoice_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 销售结算（erp_so_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '销售结算', '/erp_cloud/charge/erp_so_settle/list', 'erp_so_settle/index', 'erp_cloud_erp_so_settle:list', 2, 1, 1, 0);
SET @menu_erp_so_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle, '新增', NULL, NULL, 'erp_cloud_erp_so_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle, '修改', NULL, NULL, 'erp_cloud_erp_so_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle, '删除', NULL, NULL, 'erp_cloud_erp_so_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 结算明细（erp_so_settle_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '结算明细', '/erp_cloud/charge/erp_so_settle_item/list', 'erp_so_settle_item/index', 'erp_cloud_erp_so_settle_item:list', 2, 1, 1, 0);
SET @menu_erp_so_settle_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle_item, '新增', NULL, NULL, 'erp_cloud_erp_so_settle_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle_item, '修改', NULL, NULL, 'erp_cloud_erp_so_settle_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_settle_item, '删除', NULL, NULL, 'erp_cloud_erp_so_settle_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_settle_item, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 预收货款（erp_so_advance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '预收货款', '/erp_cloud/inbound/erp_so_advance/list', 'erp_so_advance/index', 'erp_cloud_erp_so_advance:list', 2, 1, 1, 0);
SET @menu_erp_so_advance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance, '新增', NULL, NULL, 'erp_cloud_erp_so_advance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance, '修改', NULL, NULL, 'erp_cloud_erp_so_advance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance, '删除', NULL, NULL, 'erp_cloud_erp_so_advance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_advance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预收核销（erp_so_advance_offset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预收核销', '/erp_cloud/other/erp_so_advance_offset/list', 'erp_so_advance_offset/index', 'erp_cloud_erp_so_advance_offset:list', 2, 1, 1, 0);
SET @menu_erp_so_advance_offset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance_offset, '新增', NULL, NULL, 'erp_cloud_erp_so_advance_offset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance_offset, '修改', NULL, NULL, 'erp_cloud_erp_so_advance_offset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_advance_offset, '删除', NULL, NULL, 'erp_cloud_erp_so_advance_offset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_advance_offset, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 销售价格（erp_so_price）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '销售价格', '/erp_cloud/charge/erp_so_price/list', 'erp_so_price/index', 'erp_cloud_erp_so_price:list', 2, 1, 1, 0);
SET @menu_erp_so_price = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price, '新增', NULL, NULL, 'erp_cloud_erp_so_price:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price, '修改', NULL, NULL, 'erp_cloud_erp_so_price:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price, '删除', NULL, NULL, 'erp_cloud_erp_so_price:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_price, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 价目表（erp_so_price_list）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '价目表', '/erp_cloud/charge/erp_so_price_list/list', 'erp_so_price_list/index', 'erp_cloud_erp_so_price_list:list', 2, 1, 1, 0);
SET @menu_erp_so_price_list = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_list, '新增', NULL, NULL, 'erp_cloud_erp_so_price_list:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_list, '修改', NULL, NULL, 'erp_cloud_erp_so_price_list:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_list, '删除', NULL, NULL, 'erp_cloud_erp_so_price_list:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_price_list, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 价目明细（erp_so_price_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '价目明细', '/erp_cloud/charge/erp_so_price_item/list', 'erp_so_price_item/index', 'erp_cloud_erp_so_price_item:list', 2, 1, 1, 0);
SET @menu_erp_so_price_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_item, '新增', NULL, NULL, 'erp_cloud_erp_so_price_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_item, '修改', NULL, NULL, 'erp_cloud_erp_so_price_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_price_item, '删除', NULL, NULL, 'erp_cloud_erp_so_price_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_price_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售折扣（erp_so_discount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售折扣', '/erp_cloud/other/erp_so_discount/list', 'erp_so_discount/index', 'erp_cloud_erp_so_discount:list', 2, 1, 1, 0);
SET @menu_erp_so_discount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_discount, '新增', NULL, NULL, 'erp_cloud_erp_so_discount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_discount, '修改', NULL, NULL, 'erp_cloud_erp_so_discount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_discount, '删除', NULL, NULL, 'erp_cloud_erp_so_discount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_discount, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 促销活动（erp_so_promotion）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '促销活动', '/erp_cloud/other/erp_so_promotion/list', 'erp_so_promotion/index', 'erp_cloud_erp_so_promotion:list', 2, 1, 1, 0);
SET @menu_erp_so_promotion = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion, '新增', NULL, NULL, 'erp_cloud_erp_so_promotion:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion, '修改', NULL, NULL, 'erp_cloud_erp_so_promotion:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion, '删除', NULL, NULL, 'erp_cloud_erp_so_promotion:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_promotion, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 促销明细（erp_so_promotion_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '促销明细', '/erp_cloud/other/erp_so_promotion_item/list', 'erp_so_promotion_item/index', 'erp_cloud_erp_so_promotion_item:list', 2, 1, 1, 0);
SET @menu_erp_so_promotion_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion_item, '新增', NULL, NULL, 'erp_cloud_erp_so_promotion_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion_item, '修改', NULL, NULL, 'erp_cloud_erp_so_promotion_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_promotion_item, '删除', NULL, NULL, 'erp_cloud_erp_so_promotion_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_promotion_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 信用检查（erp_so_credit_check）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '信用检查', '/erp_cloud/other/erp_so_credit_check/list', 'erp_so_credit_check/index', 'erp_cloud_erp_so_credit_check:list', 2, 1, 1, 0);
SET @menu_erp_so_credit_check = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_check, '新增', NULL, NULL, 'erp_cloud_erp_so_credit_check:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_check, '修改', NULL, NULL, 'erp_cloud_erp_so_credit_check:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_check, '删除', NULL, NULL, 'erp_cloud_erp_so_credit_check:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_credit_check, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 信用冻结（erp_so_credit_hold）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '信用冻结', '/erp_cloud/other/erp_so_credit_hold/list', 'erp_so_credit_hold/index', 'erp_cloud_erp_so_credit_hold:list', 2, 1, 1, 0);
SET @menu_erp_so_credit_hold = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_hold, '新增', NULL, NULL, 'erp_cloud_erp_so_credit_hold:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_hold, '修改', NULL, NULL, 'erp_cloud_erp_so_credit_hold:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_credit_hold, '删除', NULL, NULL, 'erp_cloud_erp_so_credit_hold:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_credit_hold, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售提成（erp_so_commission）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售提成', '/erp_cloud/other/erp_so_commission/list', 'erp_so_commission/index', 'erp_cloud_erp_so_commission:list', 2, 1, 1, 0);
SET @menu_erp_so_commission = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission, '新增', NULL, NULL, 'erp_cloud_erp_so_commission:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission, '修改', NULL, NULL, 'erp_cloud_erp_so_commission:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission, '删除', NULL, NULL, 'erp_cloud_erp_so_commission:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_commission, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 提成规则（erp_so_commission_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '提成规则', '/erp_cloud/other/erp_so_commission_rule/list', 'erp_so_commission_rule/index', 'erp_cloud_erp_so_commission_rule:list', 2, 1, 1, 0);
SET @menu_erp_so_commission_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission_rule, '新增', NULL, NULL, 'erp_cloud_erp_so_commission_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission_rule, '修改', NULL, NULL, 'erp_cloud_erp_so_commission_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_commission_rule, '删除', NULL, NULL, 'erp_cloud_erp_so_commission_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_commission_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售目标（erp_so_target）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售目标', '/erp_cloud/other/erp_so_target/list', 'erp_so_target/index', 'erp_cloud_erp_so_target:list', 2, 1, 1, 0);
SET @menu_erp_so_target = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target, '新增', NULL, NULL, 'erp_cloud_erp_so_target:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target, '修改', NULL, NULL, 'erp_cloud_erp_so_target:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target, '删除', NULL, NULL, 'erp_cloud_erp_so_target:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_target, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 目标明细（erp_so_target_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '目标明细', '/erp_cloud/other/erp_so_target_item/list', 'erp_so_target_item/index', 'erp_cloud_erp_so_target_item:list', 2, 1, 1, 0);
SET @menu_erp_so_target_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target_item, '新增', NULL, NULL, 'erp_cloud_erp_so_target_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target_item, '修改', NULL, NULL, 'erp_cloud_erp_so_target_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_target_item, '删除', NULL, NULL, 'erp_cloud_erp_so_target_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_target_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售预测（erp_so_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售预测', '/erp_cloud/other/erp_so_forecast/list', 'erp_so_forecast/index', 'erp_cloud_erp_so_forecast:list', 2, 1, 1, 0);
SET @menu_erp_so_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_forecast, '新增', NULL, NULL, 'erp_cloud_erp_so_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_forecast, '修改', NULL, NULL, 'erp_cloud_erp_so_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_forecast, '删除', NULL, NULL, 'erp_cloud_erp_so_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售机会（erp_so_pipeline）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售机会', '/erp_cloud/other/erp_so_pipeline/list', 'erp_so_pipeline/index', 'erp_cloud_erp_so_pipeline:list', 2, 1, 1, 0);
SET @menu_erp_so_pipeline = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_pipeline, '新增', NULL, NULL, 'erp_cloud_erp_so_pipeline:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_pipeline, '修改', NULL, NULL, 'erp_cloud_erp_so_pipeline:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_pipeline, '删除', NULL, NULL, 'erp_cloud_erp_so_pipeline:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_pipeline, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 销售审批（erp_so_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '销售审批', '/erp_cloud/flow/erp_so_approval/list', 'erp_so_approval/index', 'erp_cloud_erp_so_approval:list', 2, 1, 1, 0);
SET @menu_erp_so_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_approval, '新增', NULL, NULL, 'erp_cloud_erp_so_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_approval, '修改', NULL, NULL, 'erp_cloud_erp_so_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_approval, '删除', NULL, NULL, 'erp_cloud_erp_so_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售变更（erp_so_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售变更', '/erp_cloud/other/erp_so_change/list', 'erp_so_change/index', 'erp_cloud_erp_so_change:list', 2, 1, 1, 0);
SET @menu_erp_so_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_change, '新增', NULL, NULL, 'erp_cloud_erp_so_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_change, '修改', NULL, NULL, 'erp_cloud_erp_so_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_change, '删除', NULL, NULL, 'erp_cloud_erp_so_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售归档（erp_so_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售归档', '/erp_cloud/other/erp_so_archive/list', 'erp_so_archive/index', 'erp_cloud_erp_so_archive:list', 2, 1, 1, 0);
SET @menu_erp_so_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_archive, '新增', NULL, NULL, 'erp_cloud_erp_so_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_archive, '修改', NULL, NULL, 'erp_cloud_erp_so_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_archive, '删除', NULL, NULL, 'erp_cloud_erp_so_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 发货提醒（erp_so_remind）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '发货提醒', '/erp_cloud/outbound/erp_so_remind/list', 'erp_so_remind/index', 'erp_cloud_erp_so_remind:list', 2, 1, 1, 0);
SET @menu_erp_so_remind = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_remind, '新增', NULL, NULL, 'erp_cloud_erp_so_remind:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_remind, '修改', NULL, NULL, 'erp_cloud_erp_so_remind:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_remind, '删除', NULL, NULL, 'erp_cloud_erp_so_remind:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_remind, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售异常（erp_so_exception）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售异常', '/erp_cloud/other/erp_so_exception/list', 'erp_so_exception/index', 'erp_cloud_erp_so_exception:list', 2, 1, 1, 0);
SET @menu_erp_so_exception = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_exception, '新增', NULL, NULL, 'erp_cloud_erp_so_exception:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_exception, '修改', NULL, NULL, 'erp_cloud_erp_so_exception:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_exception, '删除', NULL, NULL, 'erp_cloud_erp_so_exception:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_exception, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售统计（erp_so_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售统计', '/erp_cloud/other/erp_so_stat/list', 'erp_so_stat/index', 'erp_cloud_erp_so_stat:list', 2, 1, 1, 0);
SET @menu_erp_so_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_stat, '新增', NULL, NULL, 'erp_cloud_erp_so_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_stat, '修改', NULL, NULL, 'erp_cloud_erp_so_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_stat, '删除', NULL, NULL, 'erp_cloud_erp_so_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售审计（erp_so_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售审计', '/erp_cloud/other/erp_so_audit/list', 'erp_so_audit/index', 'erp_cloud_erp_so_audit:list', 2, 1, 1, 0);
SET @menu_erp_so_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_audit, '新增', NULL, NULL, 'erp_cloud_erp_so_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_audit, '修改', NULL, NULL, 'erp_cloud_erp_so_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_audit, '删除', NULL, NULL, 'erp_cloud_erp_so_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售打印（erp_so_print）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售打印', '/erp_cloud/other/erp_so_print/list', 'erp_so_print/index', 'erp_cloud_erp_so_print:list', 2, 1, 1, 0);
SET @menu_erp_so_print = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_print, '新增', NULL, NULL, 'erp_cloud_erp_so_print:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_print, '修改', NULL, NULL, 'erp_cloud_erp_so_print:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_print, '删除', NULL, NULL, 'erp_cloud_erp_so_print:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_print, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 赠品单（erp_so_gift）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '赠品单', '/erp_cloud/other/erp_so_gift/list', 'erp_so_gift/index', 'erp_cloud_erp_so_gift:list', 2, 1, 1, 0);
SET @menu_erp_so_gift = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_gift, '新增', NULL, NULL, 'erp_cloud_erp_so_gift:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_gift, '修改', NULL, NULL, 'erp_cloud_erp_so_gift:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_gift, '删除', NULL, NULL, 'erp_cloud_erp_so_gift:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_gift, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 样品单（erp_so_sample）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '样品单', '/erp_cloud/other/erp_so_sample/list', 'erp_so_sample/index', 'erp_cloud_erp_so_sample:list', 2, 1, 1, 0);
SET @menu_erp_so_sample = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_sample, '新增', NULL, NULL, 'erp_cloud_erp_so_sample:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_sample, '修改', NULL, NULL, 'erp_cloud_erp_so_sample:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_sample, '删除', NULL, NULL, 'erp_cloud_erp_so_sample:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_sample, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 调拨发货（erp_so_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '调拨发货', '/erp_cloud/outbound/erp_so_transfer/list', 'erp_so_transfer/index', 'erp_cloud_erp_so_transfer:list', 2, 1, 1, 0);
SET @menu_erp_so_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_transfer, '新增', NULL, NULL, 'erp_cloud_erp_so_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_transfer, '修改', NULL, NULL, 'erp_cloud_erp_so_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_transfer, '删除', NULL, NULL, 'erp_cloud_erp_so_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户专属价（erp_so_customer_price）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户专属价', '/erp_cloud/customer/erp_so_customer_price/list', 'erp_so_customer_price/index', 'erp_cloud_erp_so_customer_price:list', 2, 1, 1, 0);
SET @menu_erp_so_customer_price = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_customer_price, '新增', NULL, NULL, 'erp_cloud_erp_so_customer_price:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_customer_price, '修改', NULL, NULL, 'erp_cloud_erp_so_customer_price:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_customer_price, '删除', NULL, NULL, 'erp_cloud_erp_so_customer_price:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_customer_price, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 经销商档案（erp_so_dealer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '经销商档案', '/erp_cloud/other/erp_so_dealer/list', 'erp_so_dealer/index', 'erp_cloud_erp_so_dealer:list', 2, 1, 1, 0);
SET @menu_erp_so_dealer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_dealer, '新增', NULL, NULL, 'erp_cloud_erp_so_dealer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_dealer, '修改', NULL, NULL, 'erp_cloud_erp_so_dealer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_so_dealer, '删除', NULL, NULL, 'erp_cloud_erp_so_dealer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_so_dealer, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 即时库存（erp_inv_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '即时库存', '/erp_cloud/stock/erp_inv_stock/list', 'erp_inv_stock/index', 'erp_cloud_erp_inv_stock:list', 2, 1, 1, 0);
SET @menu_erp_inv_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock, '新增', NULL, NULL, 'erp_cloud_erp_inv_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock, '修改', NULL, NULL, 'erp_cloud_erp_inv_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock, '删除', NULL, NULL, 'erp_cloud_erp_inv_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存明细（erp_inv_stock_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存明细', '/erp_cloud/stock/erp_inv_stock_item/list', 'erp_inv_stock_item/index', 'erp_cloud_erp_inv_stock_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_stock_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_stock_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_stock_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_stock_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_stock_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 批次库存（erp_inv_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '批次库存', '/erp_cloud/stock/erp_inv_batch/list', 'erp_inv_batch/index', 'erp_cloud_erp_inv_batch:list', 2, 1, 1, 0);
SET @menu_erp_inv_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch, '新增', NULL, NULL, 'erp_cloud_erp_inv_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch, '修改', NULL, NULL, 'erp_cloud_erp_inv_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch, '删除', NULL, NULL, 'erp_cloud_erp_inv_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 序列号库存（erp_inv_serial）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '序列号库存', '/erp_cloud/stock/erp_inv_serial/list', 'erp_inv_serial/index', 'erp_cloud_erp_inv_serial:list', 2, 1, 1, 0);
SET @menu_erp_inv_serial = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial, '新增', NULL, NULL, 'erp_cloud_erp_inv_serial:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial, '修改', NULL, NULL, 'erp_cloud_erp_inv_serial:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial, '删除', NULL, NULL, 'erp_cloud_erp_inv_serial:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_serial, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库位库存（erp_inv_location_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库位库存', '/erp_cloud/stock/erp_inv_location_stock/list', 'erp_inv_location_stock/index', 'erp_cloud_erp_inv_location_stock:list', 2, 1, 1, 0);
SET @menu_erp_inv_location_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_location_stock, '新增', NULL, NULL, 'erp_cloud_erp_inv_location_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_location_stock, '修改', NULL, NULL, 'erp_cloud_erp_inv_location_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_location_stock, '删除', NULL, NULL, 'erp_cloud_erp_inv_location_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_location_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 入库单（erp_inv_in）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '入库单', '/erp_cloud/inbound/erp_inv_in/list', 'erp_inv_in/index', 'erp_cloud_erp_inv_in:list', 2, 1, 1, 0);
SET @menu_erp_inv_in = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in, '新增', NULL, NULL, 'erp_cloud_erp_inv_in:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in, '修改', NULL, NULL, 'erp_cloud_erp_inv_in:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in, '删除', NULL, NULL, 'erp_cloud_erp_inv_in:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_in, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 入库明细（erp_inv_in_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '入库明细', '/erp_cloud/inbound/erp_inv_in_item/list', 'erp_inv_in_item/index', 'erp_cloud_erp_inv_in_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_in_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_in_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_in_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_in_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_in_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_in_item, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 出库单（erp_inv_out）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '出库单', '/erp_cloud/outbound/erp_inv_out/list', 'erp_inv_out/index', 'erp_cloud_erp_inv_out:list', 2, 1, 1, 0);
SET @menu_erp_inv_out = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out, '新增', NULL, NULL, 'erp_cloud_erp_inv_out:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out, '修改', NULL, NULL, 'erp_cloud_erp_inv_out:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out, '删除', NULL, NULL, 'erp_cloud_erp_inv_out:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_out, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 出库明细（erp_inv_out_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '出库明细', '/erp_cloud/outbound/erp_inv_out_item/list', 'erp_inv_out_item/index', 'erp_cloud_erp_inv_out_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_out_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_out_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_out_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_out_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_out_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_out_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 调拨单（erp_inv_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '调拨单', '/erp_cloud/stock/erp_inv_transfer/list', 'erp_inv_transfer/index', 'erp_cloud_erp_inv_transfer:list', 2, 1, 1, 0);
SET @menu_erp_inv_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer, '新增', NULL, NULL, 'erp_cloud_erp_inv_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer, '修改', NULL, NULL, 'erp_cloud_erp_inv_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer, '删除', NULL, NULL, 'erp_cloud_erp_inv_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 调拨明细（erp_inv_transfer_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '调拨明细', '/erp_cloud/stock/erp_inv_transfer_item/list', 'erp_inv_transfer_item/index', 'erp_cloud_erp_inv_transfer_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_transfer_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_transfer_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_transfer_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transfer_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_transfer_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_transfer_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存调整（erp_inv_adjust）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存调整', '/erp_cloud/stock/erp_inv_adjust/list', 'erp_inv_adjust/index', 'erp_cloud_erp_inv_adjust:list', 2, 1, 1, 0);
SET @menu_erp_inv_adjust = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust, '新增', NULL, NULL, 'erp_cloud_erp_inv_adjust:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust, '修改', NULL, NULL, 'erp_cloud_erp_inv_adjust:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust, '删除', NULL, NULL, 'erp_cloud_erp_inv_adjust:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_adjust, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 调整明细（erp_inv_adjust_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '调整明细', '/erp_cloud/other/erp_inv_adjust_item/list', 'erp_inv_adjust_item/index', 'erp_cloud_erp_inv_adjust_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_adjust_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_adjust_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_adjust_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_adjust_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_adjust_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_adjust_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 盘点单（erp_inv_count）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '盘点单', '/erp_cloud/stock/erp_inv_count/list', 'erp_inv_count/index', 'erp_cloud_erp_inv_count:list', 2, 1, 1, 0);
SET @menu_erp_inv_count = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count, '新增', NULL, NULL, 'erp_cloud_erp_inv_count:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count, '修改', NULL, NULL, 'erp_cloud_erp_inv_count:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count, '删除', NULL, NULL, 'erp_cloud_erp_inv_count:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_count, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 盘点明细（erp_inv_count_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '盘点明细', '/erp_cloud/stock/erp_inv_count_item/list', 'erp_inv_count_item/index', 'erp_cloud_erp_inv_count_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_count_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_count_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_count_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_count_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_count_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 盘点差异（erp_inv_count_diff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '盘点差异', '/erp_cloud/stock/erp_inv_count_diff/list', 'erp_inv_count_diff/index', 'erp_cloud_erp_inv_count_diff:list', 2, 1, 1, 0);
SET @menu_erp_inv_count_diff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_diff, '新增', NULL, NULL, 'erp_cloud_erp_inv_count_diff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_diff, '修改', NULL, NULL, 'erp_cloud_erp_inv_count_diff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_count_diff, '删除', NULL, NULL, 'erp_cloud_erp_inv_count_diff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_count_diff, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存冻结（erp_inv_freeze）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存冻结', '/erp_cloud/stock/erp_inv_freeze/list', 'erp_inv_freeze/index', 'erp_cloud_erp_inv_freeze:list', 2, 1, 1, 0);
SET @menu_erp_inv_freeze = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_freeze, '新增', NULL, NULL, 'erp_cloud_erp_inv_freeze:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_freeze, '修改', NULL, NULL, 'erp_cloud_erp_inv_freeze:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_freeze, '删除', NULL, NULL, 'erp_cloud_erp_inv_freeze:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_freeze, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存解冻（erp_inv_unfreeze）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存解冻', '/erp_cloud/stock/erp_inv_unfreeze/list', 'erp_inv_unfreeze/index', 'erp_cloud_erp_inv_unfreeze:list', 2, 1, 1, 0);
SET @menu_erp_inv_unfreeze = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unfreeze, '新增', NULL, NULL, 'erp_cloud_erp_inv_unfreeze:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unfreeze, '修改', NULL, NULL, 'erp_cloud_erp_inv_unfreeze:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unfreeze, '删除', NULL, NULL, 'erp_cloud_erp_inv_unfreeze:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_unfreeze, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存锁定（erp_inv_lock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存锁定', '/erp_cloud/stock/erp_inv_lock/list', 'erp_inv_lock/index', 'erp_cloud_erp_inv_lock:list', 2, 1, 1, 0);
SET @menu_erp_inv_lock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_lock, '新增', NULL, NULL, 'erp_cloud_erp_inv_lock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_lock, '修改', NULL, NULL, 'erp_cloud_erp_inv_lock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_lock, '删除', NULL, NULL, 'erp_cloud_erp_inv_lock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_lock, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存解锁（erp_inv_unlock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存解锁', '/erp_cloud/stock/erp_inv_unlock/list', 'erp_inv_unlock/index', 'erp_cloud_erp_inv_unlock:list', 2, 1, 1, 0);
SET @menu_erp_inv_unlock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unlock, '新增', NULL, NULL, 'erp_cloud_erp_inv_unlock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unlock, '修改', NULL, NULL, 'erp_cloud_erp_inv_unlock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_unlock, '删除', NULL, NULL, 'erp_cloud_erp_inv_unlock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_unlock, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存预留（erp_inv_reserve）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存预留', '/erp_cloud/stock/erp_inv_reserve/list', 'erp_inv_reserve/index', 'erp_cloud_erp_inv_reserve:list', 2, 1, 1, 0);
SET @menu_erp_inv_reserve = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reserve, '新增', NULL, NULL, 'erp_cloud_erp_inv_reserve:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reserve, '修改', NULL, NULL, 'erp_cloud_erp_inv_reserve:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reserve, '删除', NULL, NULL, 'erp_cloud_erp_inv_reserve:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_reserve, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存分配（erp_inv_allocation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存分配', '/erp_cloud/stock/erp_inv_allocation/list', 'erp_inv_allocation/index', 'erp_cloud_erp_inv_allocation:list', 2, 1, 1, 0);
SET @menu_erp_inv_allocation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_allocation, '新增', NULL, NULL, 'erp_cloud_erp_inv_allocation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_allocation, '修改', NULL, NULL, 'erp_cloud_erp_inv_allocation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_allocation, '删除', NULL, NULL, 'erp_cloud_erp_inv_allocation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_allocation, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 领料单（erp_inv_issue）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '领料单', '/erp_cloud/other/erp_inv_issue/list', 'erp_inv_issue/index', 'erp_cloud_erp_inv_issue:list', 2, 1, 1, 0);
SET @menu_erp_inv_issue = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue, '新增', NULL, NULL, 'erp_cloud_erp_inv_issue:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue, '修改', NULL, NULL, 'erp_cloud_erp_inv_issue:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue, '删除', NULL, NULL, 'erp_cloud_erp_inv_issue:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_issue, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 领料明细（erp_inv_issue_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '领料明细', '/erp_cloud/other/erp_inv_issue_item/list', 'erp_inv_issue_item/index', 'erp_cloud_erp_inv_issue_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_issue_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_issue_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_issue_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_issue_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_issue_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_issue_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退料单（erp_inv_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退料单', '/erp_cloud/other/erp_inv_return/list', 'erp_inv_return/index', 'erp_cloud_erp_inv_return:list', 2, 1, 1, 0);
SET @menu_erp_inv_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return, '新增', NULL, NULL, 'erp_cloud_erp_inv_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return, '修改', NULL, NULL, 'erp_cloud_erp_inv_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return, '删除', NULL, NULL, 'erp_cloud_erp_inv_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退料明细（erp_inv_return_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退料明细', '/erp_cloud/other/erp_inv_return_item/list', 'erp_inv_return_item/index', 'erp_cloud_erp_inv_return_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_return_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_return_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_return_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_return_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_return_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_return_item, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 收料单（erp_inv_receive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '收料单', '/erp_cloud/inbound/erp_inv_receive/list', 'erp_inv_receive/index', 'erp_cloud_erp_inv_receive:list', 2, 1, 1, 0);
SET @menu_erp_inv_receive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive, '新增', NULL, NULL, 'erp_cloud_erp_inv_receive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive, '修改', NULL, NULL, 'erp_cloud_erp_inv_receive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive, '删除', NULL, NULL, 'erp_cloud_erp_inv_receive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_receive, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 收料明细（erp_inv_receive_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '收料明细', '/erp_cloud/inbound/erp_inv_receive_item/list', 'erp_inv_receive_item/index', 'erp_cloud_erp_inv_receive_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_receive_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_receive_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_receive_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_receive_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_receive_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_receive_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发料单（erp_inv_delivery）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发料单', '/erp_cloud/other/erp_inv_delivery/list', 'erp_inv_delivery/index', 'erp_cloud_erp_inv_delivery:list', 2, 1, 1, 0);
SET @menu_erp_inv_delivery = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery, '新增', NULL, NULL, 'erp_cloud_erp_inv_delivery:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery, '修改', NULL, NULL, 'erp_cloud_erp_inv_delivery:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery, '删除', NULL, NULL, 'erp_cloud_erp_inv_delivery:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_delivery, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发料明细（erp_inv_delivery_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发料明细', '/erp_cloud/other/erp_inv_delivery_item/list', 'erp_inv_delivery_item/index', 'erp_cloud_erp_inv_delivery_item:list', 2, 1, 1, 0);
SET @menu_erp_inv_delivery_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery_item, '新增', NULL, NULL, 'erp_cloud_erp_inv_delivery_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery_item, '修改', NULL, NULL, 'erp_cloud_erp_inv_delivery_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_delivery_item, '删除', NULL, NULL, 'erp_cloud_erp_inv_delivery_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_delivery_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 安全库存（erp_inv_safety）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '安全库存', '/erp_cloud/stock/erp_inv_safety/list', 'erp_inv_safety/index', 'erp_cloud_erp_inv_safety:list', 2, 1, 1, 0);
SET @menu_erp_inv_safety = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety, '新增', NULL, NULL, 'erp_cloud_erp_inv_safety:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety, '修改', NULL, NULL, 'erp_cloud_erp_inv_safety:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety, '删除', NULL, NULL, 'erp_cloud_erp_inv_safety:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_safety, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存预警（erp_inv_alert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存预警', '/erp_cloud/stock/erp_inv_alert/list', 'erp_inv_alert/index', 'erp_cloud_erp_inv_alert:list', 2, 1, 1, 0);
SET @menu_erp_inv_alert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_alert, '新增', NULL, NULL, 'erp_cloud_erp_inv_alert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_alert, '修改', NULL, NULL, 'erp_cloud_erp_inv_alert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_alert, '删除', NULL, NULL, 'erp_cloud_erp_inv_alert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_alert, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 补货建议（erp_inv_reorder）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '补货建议', '/erp_cloud/order/erp_inv_reorder/list', 'erp_inv_reorder/index', 'erp_cloud_erp_inv_reorder:list', 2, 1, 1, 0);
SET @menu_erp_inv_reorder = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reorder, '新增', NULL, NULL, 'erp_cloud_erp_inv_reorder:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reorder, '修改', NULL, NULL, 'erp_cloud_erp_inv_reorder:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_reorder, '删除', NULL, NULL, 'erp_cloud_erp_inv_reorder:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_reorder, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存台账（erp_inv_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存台账', '/erp_cloud/stock/erp_inv_ledger/list', 'erp_inv_ledger/index', 'erp_cloud_erp_inv_ledger:list', 2, 1, 1, 0);
SET @menu_erp_inv_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_ledger, '新增', NULL, NULL, 'erp_cloud_erp_inv_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_ledger, '修改', NULL, NULL, 'erp_cloud_erp_inv_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_ledger, '删除', NULL, NULL, 'erp_cloud_erp_inv_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存流水（erp_inv_transaction）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存流水', '/erp_cloud/stock/erp_inv_transaction/list', 'erp_inv_transaction/index', 'erp_cloud_erp_inv_transaction:list', 2, 1, 1, 0);
SET @menu_erp_inv_transaction = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transaction, '新增', NULL, NULL, 'erp_cloud_erp_inv_transaction:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transaction, '修改', NULL, NULL, 'erp_cloud_erp_inv_transaction:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_transaction, '删除', NULL, NULL, 'erp_cloud_erp_inv_transaction:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_transaction, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存估值（erp_inv_valuation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存估值', '/erp_cloud/stock/erp_inv_valuation/list', 'erp_inv_valuation/index', 'erp_cloud_erp_inv_valuation:list', 2, 1, 1, 0);
SET @menu_erp_inv_valuation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_valuation, '新增', NULL, NULL, 'erp_cloud_erp_inv_valuation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_valuation, '修改', NULL, NULL, 'erp_cloud_erp_inv_valuation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_valuation, '删除', NULL, NULL, 'erp_cloud_erp_inv_valuation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_valuation, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存成本（erp_inv_cost）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存成本', '/erp_cloud/stock/erp_inv_cost/list', 'erp_inv_cost/index', 'erp_cloud_erp_inv_cost:list', 2, 1, 1, 0);
SET @menu_erp_inv_cost = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_cost, '新增', NULL, NULL, 'erp_cloud_erp_inv_cost:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_cost, '修改', NULL, NULL, 'erp_cloud_erp_inv_cost:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_cost, '删除', NULL, NULL, 'erp_cloud_erp_inv_cost:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_cost, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存结账（erp_inv_period_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存结账', '/erp_cloud/stock/erp_inv_period_close/list', 'erp_inv_period_close/index', 'erp_cloud_erp_inv_period_close:list', 2, 1, 1, 0);
SET @menu_erp_inv_period_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_close, '新增', NULL, NULL, 'erp_cloud_erp_inv_period_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_close, '修改', NULL, NULL, 'erp_cloud_erp_inv_period_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_close, '删除', NULL, NULL, 'erp_cloud_erp_inv_period_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_period_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 期初期末（erp_inv_period_balance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '期初期末', '/erp_cloud/other/erp_inv_period_balance/list', 'erp_inv_period_balance/index', 'erp_cloud_erp_inv_period_balance:list', 2, 1, 1, 0);
SET @menu_erp_inv_period_balance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_balance, '新增', NULL, NULL, 'erp_cloud_erp_inv_period_balance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_balance, '修改', NULL, NULL, 'erp_cloud_erp_inv_period_balance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_period_balance, '删除', NULL, NULL, 'erp_cloud_erp_inv_period_balance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_period_balance, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存报表（erp_inv_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存报表', '/erp_cloud/stock/erp_inv_report/list', 'erp_inv_report/index', 'erp_cloud_erp_inv_report:list', 2, 1, 1, 0);
SET @menu_erp_inv_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_report, '新增', NULL, NULL, 'erp_cloud_erp_inv_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_report, '修改', NULL, NULL, 'erp_cloud_erp_inv_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_report, '删除', NULL, NULL, 'erp_cloud_erp_inv_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_report, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存周转（erp_inv_turnover）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存周转', '/erp_cloud/stock/erp_inv_turnover/list', 'erp_inv_turnover/index', 'erp_cloud_erp_inv_turnover:list', 2, 1, 1, 0);
SET @menu_erp_inv_turnover = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_turnover, '新增', NULL, NULL, 'erp_cloud_erp_inv_turnover:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_turnover, '修改', NULL, NULL, 'erp_cloud_erp_inv_turnover:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_turnover, '删除', NULL, NULL, 'erp_cloud_erp_inv_turnover:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_turnover, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库龄分析（erp_inv_aging）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库龄分析', '/erp_cloud/stock/erp_inv_aging/list', 'erp_inv_aging/index', 'erp_cloud_erp_inv_aging:list', 2, 1, 1, 0);
SET @menu_erp_inv_aging = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_aging, '新增', NULL, NULL, 'erp_cloud_erp_inv_aging:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_aging, '修改', NULL, NULL, 'erp_cloud_erp_inv_aging:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_aging, '删除', NULL, NULL, 'erp_cloud_erp_inv_aging:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_aging, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存审批（erp_inv_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存审批', '/erp_cloud/stock/erp_inv_approval/list', 'erp_inv_approval/index', 'erp_cloud_erp_inv_approval:list', 2, 1, 1, 0);
SET @menu_erp_inv_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_approval, '新增', NULL, NULL, 'erp_cloud_erp_inv_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_approval, '修改', NULL, NULL, 'erp_cloud_erp_inv_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_approval, '删除', NULL, NULL, 'erp_cloud_erp_inv_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存归档（erp_inv_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存归档', '/erp_cloud/stock/erp_inv_archive/list', 'erp_inv_archive/index', 'erp_cloud_erp_inv_archive:list', 2, 1, 1, 0);
SET @menu_erp_inv_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_archive, '新增', NULL, NULL, 'erp_cloud_erp_inv_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_archive, '修改', NULL, NULL, 'erp_cloud_erp_inv_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_archive, '删除', NULL, NULL, 'erp_cloud_erp_inv_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 批次追溯（erp_inv_batch_trace）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '批次追溯', '/erp_cloud/product/erp_inv_batch_trace/list', 'erp_inv_batch_trace/index', 'erp_cloud_erp_inv_batch_trace:list', 2, 1, 1, 0);
SET @menu_erp_inv_batch_trace = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_trace, '新增', NULL, NULL, 'erp_cloud_erp_inv_batch_trace:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_trace, '修改', NULL, NULL, 'erp_cloud_erp_inv_batch_trace:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_trace, '删除', NULL, NULL, 'erp_cloud_erp_inv_batch_trace:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_batch_trace, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 序列号追溯（erp_inv_serial_trace）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '序列号追溯', '/erp_cloud/other/erp_inv_serial_trace/list', 'erp_inv_serial_trace/index', 'erp_cloud_erp_inv_serial_trace:list', 2, 1, 1, 0);
SET @menu_erp_inv_serial_trace = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_trace, '新增', NULL, NULL, 'erp_cloud_erp_inv_serial_trace:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_trace, '修改', NULL, NULL, 'erp_cloud_erp_inv_serial_trace:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_trace, '删除', NULL, NULL, 'erp_cloud_erp_inv_serial_trace:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_serial_trace, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存冻结明细（erp_inv_stock_freeze）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存冻结明细', '/erp_cloud/stock/erp_inv_stock_freeze/list', 'erp_inv_stock_freeze/index', 'erp_cloud_erp_inv_stock_freeze:list', 2, 1, 1, 0);
SET @menu_erp_inv_stock_freeze = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_freeze, '新增', NULL, NULL, 'erp_cloud_erp_inv_stock_freeze:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_freeze, '修改', NULL, NULL, 'erp_cloud_erp_inv_stock_freeze:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_stock_freeze, '删除', NULL, NULL, 'erp_cloud_erp_inv_stock_freeze:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_stock_freeze, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 批次台账（erp_inv_batch_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '批次台账', '/erp_cloud/product/erp_inv_batch_ledger/list', 'erp_inv_batch_ledger/index', 'erp_cloud_erp_inv_batch_ledger:list', 2, 1, 1, 0);
SET @menu_erp_inv_batch_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_ledger, '新增', NULL, NULL, 'erp_cloud_erp_inv_batch_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_ledger, '修改', NULL, NULL, 'erp_cloud_erp_inv_batch_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_batch_ledger, '删除', NULL, NULL, 'erp_cloud_erp_inv_batch_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_batch_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 序列号台账（erp_inv_serial_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '序列号台账', '/erp_cloud/other/erp_inv_serial_ledger/list', 'erp_inv_serial_ledger/index', 'erp_cloud_erp_inv_serial_ledger:list', 2, 1, 1, 0);
SET @menu_erp_inv_serial_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_ledger, '新增', NULL, NULL, 'erp_cloud_erp_inv_serial_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_ledger, '修改', NULL, NULL, 'erp_cloud_erp_inv_serial_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_serial_ledger, '删除', NULL, NULL, 'erp_cloud_erp_inv_serial_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_serial_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 安全库存策略（erp_inv_safety_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '安全库存策略', '/erp_cloud/stock/erp_inv_safety_stock/list', 'erp_inv_safety_stock/index', 'erp_cloud_erp_inv_safety_stock:list', 2, 1, 1, 0);
SET @menu_erp_inv_safety_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety_stock, '新增', NULL, NULL, 'erp_cloud_erp_inv_safety_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety_stock, '修改', NULL, NULL, 'erp_cloud_erp_inv_safety_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_inv_safety_stock, '删除', NULL, NULL, 'erp_cloud_erp_inv_safety_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_inv_safety_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 仓库档案（erp_wms_warehouse）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '仓库档案', '/erp_cloud/base/erp_wms_warehouse/list', 'erp_wms_warehouse/index', 'erp_cloud_erp_wms_warehouse:list', 2, 1, 1, 0);
SET @menu_erp_wms_warehouse = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_warehouse, '新增', NULL, NULL, 'erp_cloud_erp_wms_warehouse:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_warehouse, '修改', NULL, NULL, 'erp_cloud_erp_wms_warehouse:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_warehouse, '删除', NULL, NULL, 'erp_cloud_erp_wms_warehouse:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_warehouse, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 库区（erp_wms_zone）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '库区', '/erp_cloud/other/erp_wms_zone/list', 'erp_wms_zone/index', 'erp_cloud_erp_wms_zone:list', 2, 1, 1, 0);
SET @menu_erp_wms_zone = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_zone, '新增', NULL, NULL, 'erp_cloud_erp_wms_zone:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_zone, '修改', NULL, NULL, 'erp_cloud_erp_wms_zone:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_zone, '删除', NULL, NULL, 'erp_cloud_erp_wms_zone:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_zone, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 库位（erp_wms_location）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '库位', '/erp_cloud/base/erp_wms_location/list', 'erp_wms_location/index', 'erp_cloud_erp_wms_location:list', 2, 1, 1, 0);
SET @menu_erp_wms_location = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_location, '新增', NULL, NULL, 'erp_cloud_erp_wms_location:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_location, '修改', NULL, NULL, 'erp_cloud_erp_wms_location:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_location, '删除', NULL, NULL, 'erp_cloud_erp_wms_location:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_location, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 货架（erp_wms_shelf）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '货架', '/erp_cloud/other/erp_wms_shelf/list', 'erp_wms_shelf/index', 'erp_cloud_erp_wms_shelf:list', 2, 1, 1, 0);
SET @menu_erp_wms_shelf = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shelf, '新增', NULL, NULL, 'erp_cloud_erp_wms_shelf:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shelf, '修改', NULL, NULL, 'erp_cloud_erp_wms_shelf:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shelf, '删除', NULL, NULL, 'erp_cloud_erp_wms_shelf:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_shelf, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 储位（erp_wms_bin）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '储位', '/erp_cloud/other/erp_wms_bin/list', 'erp_wms_bin/index', 'erp_cloud_erp_wms_bin:list', 2, 1, 1, 0);
SET @menu_erp_wms_bin = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_bin, '新增', NULL, NULL, 'erp_cloud_erp_wms_bin:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_bin, '修改', NULL, NULL, 'erp_cloud_erp_wms_bin:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_bin, '删除', NULL, NULL, 'erp_cloud_erp_wms_bin:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_bin, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 入库预约（erp_wms_inbound）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '入库预约', '/erp_cloud/inbound/erp_wms_inbound/list', 'erp_wms_inbound/index', 'erp_cloud_erp_wms_inbound:list', 2, 1, 1, 0);
SET @menu_erp_wms_inbound = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound, '新增', NULL, NULL, 'erp_cloud_erp_wms_inbound:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound, '修改', NULL, NULL, 'erp_cloud_erp_wms_inbound:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound, '删除', NULL, NULL, 'erp_cloud_erp_wms_inbound:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_inbound, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 入库预约明细（erp_wms_inbound_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '入库预约明细', '/erp_cloud/inbound/erp_wms_inbound_item/list', 'erp_wms_inbound_item/index', 'erp_cloud_erp_wms_inbound_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_inbound_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_inbound_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_inbound_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inbound_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_inbound_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_inbound_item, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 出库预约（erp_wms_outbound）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '出库预约', '/erp_cloud/outbound/erp_wms_outbound/list', 'erp_wms_outbound/index', 'erp_cloud_erp_wms_outbound:list', 2, 1, 1, 0);
SET @menu_erp_wms_outbound = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound, '新增', NULL, NULL, 'erp_cloud_erp_wms_outbound:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound, '修改', NULL, NULL, 'erp_cloud_erp_wms_outbound:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound, '删除', NULL, NULL, 'erp_cloud_erp_wms_outbound:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_outbound, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 出库预约明细（erp_wms_outbound_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '出库预约明细', '/erp_cloud/outbound/erp_wms_outbound_item/list', 'erp_wms_outbound_item/index', 'erp_cloud_erp_wms_outbound_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_outbound_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_outbound_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_outbound_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_outbound_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_outbound_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_outbound_item, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 上架单（erp_wms_putaway）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '上架单', '/erp_cloud/inbound/erp_wms_putaway/list', 'erp_wms_putaway/index', 'erp_cloud_erp_wms_putaway:list', 2, 1, 1, 0);
SET @menu_erp_wms_putaway = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway, '新增', NULL, NULL, 'erp_cloud_erp_wms_putaway:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway, '修改', NULL, NULL, 'erp_cloud_erp_wms_putaway:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway, '删除', NULL, NULL, 'erp_cloud_erp_wms_putaway:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_putaway, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 上架明细（erp_wms_putaway_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '上架明细', '/erp_cloud/inbound/erp_wms_putaway_item/list', 'erp_wms_putaway_item/index', 'erp_cloud_erp_wms_putaway_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_putaway_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_putaway_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_putaway_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_putaway_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_putaway_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_putaway_item, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 拣货单（erp_wms_picking）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '拣货单', '/erp_cloud/outbound/erp_wms_picking/list', 'erp_wms_picking/index', 'erp_cloud_erp_wms_picking:list', 2, 1, 1, 0);
SET @menu_erp_wms_picking = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking, '新增', NULL, NULL, 'erp_cloud_erp_wms_picking:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking, '修改', NULL, NULL, 'erp_cloud_erp_wms_picking:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking, '删除', NULL, NULL, 'erp_cloud_erp_wms_picking:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_picking, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 拣货明细（erp_wms_picking_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '拣货明细', '/erp_cloud/outbound/erp_wms_picking_item/list', 'erp_wms_picking_item/index', 'erp_cloud_erp_wms_picking_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_picking_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_picking_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_picking_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_picking_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_picking_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_picking_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 装箱单（erp_wms_packing）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '装箱单', '/erp_cloud/other/erp_wms_packing/list', 'erp_wms_packing/index', 'erp_cloud_erp_wms_packing:list', 2, 1, 1, 0);
SET @menu_erp_wms_packing = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing, '新增', NULL, NULL, 'erp_cloud_erp_wms_packing:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing, '修改', NULL, NULL, 'erp_cloud_erp_wms_packing:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing, '删除', NULL, NULL, 'erp_cloud_erp_wms_packing:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_packing, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 装箱明细（erp_wms_packing_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '装箱明细', '/erp_cloud/other/erp_wms_packing_item/list', 'erp_wms_packing_item/index', 'erp_cloud_erp_wms_packing_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_packing_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_packing_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_packing_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_packing_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_packing_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_packing_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 复核打包（erp_wms_repack）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '复核打包', '/erp_cloud/other/erp_wms_repack/list', 'erp_wms_repack/index', 'erp_cloud_erp_wms_repack:list', 2, 1, 1, 0);
SET @menu_erp_wms_repack = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_repack, '新增', NULL, NULL, 'erp_cloud_erp_wms_repack:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_repack, '修改', NULL, NULL, 'erp_cloud_erp_wms_repack:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_repack, '删除', NULL, NULL, 'erp_cloud_erp_wms_repack:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_repack, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 补货单（erp_wms_replenish）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '补货单', '/erp_cloud/other/erp_wms_replenish/list', 'erp_wms_replenish/index', 'erp_cloud_erp_wms_replenish:list', 2, 1, 1, 0);
SET @menu_erp_wms_replenish = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_replenish, '新增', NULL, NULL, 'erp_cloud_erp_wms_replenish:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_replenish, '修改', NULL, NULL, 'erp_cloud_erp_wms_replenish:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_replenish, '删除', NULL, NULL, 'erp_cloud_erp_wms_replenish:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_replenish, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 移库单（erp_wms_move）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '移库单', '/erp_cloud/stock/erp_wms_move/list', 'erp_wms_move/index', 'erp_cloud_erp_wms_move:list', 2, 1, 1, 0);
SET @menu_erp_wms_move = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move, '新增', NULL, NULL, 'erp_cloud_erp_wms_move:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move, '修改', NULL, NULL, 'erp_cloud_erp_wms_move:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move, '删除', NULL, NULL, 'erp_cloud_erp_wms_move:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_move, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 移库明细（erp_wms_move_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '移库明细', '/erp_cloud/stock/erp_wms_move_item/list', 'erp_wms_move_item/index', 'erp_cloud_erp_wms_move_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_move_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_move_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_move_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_move_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_move_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_move_item, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 循环盘点（erp_wms_cycle_count）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '循环盘点', '/erp_cloud/stock/erp_wms_cycle_count/list', 'erp_wms_cycle_count/index', 'erp_cloud_erp_wms_cycle_count:list', 2, 1, 1, 0);
SET @menu_erp_wms_cycle_count = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_cycle_count, '新增', NULL, NULL, 'erp_cloud_erp_wms_cycle_count:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_cycle_count, '修改', NULL, NULL, 'erp_cloud_erp_wms_cycle_count:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_cycle_count, '删除', NULL, NULL, 'erp_cloud_erp_wms_cycle_count:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_cycle_count, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 承运商（erp_wms_carrier）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '承运商', '/erp_cloud/other/erp_wms_carrier/list', 'erp_wms_carrier/index', 'erp_cloud_erp_wms_carrier:list', 2, 1, 1, 0);
SET @menu_erp_wms_carrier = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_carrier, '新增', NULL, NULL, 'erp_cloud_erp_wms_carrier:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_carrier, '修改', NULL, NULL, 'erp_cloud_erp_wms_carrier:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_carrier, '删除', NULL, NULL, 'erp_cloud_erp_wms_carrier:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_carrier, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 运单（erp_wms_waybill）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '运单', '/erp_cloud/other/erp_wms_waybill/list', 'erp_wms_waybill/index', 'erp_cloud_erp_wms_waybill:list', 2, 1, 1, 0);
SET @menu_erp_wms_waybill = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill, '新增', NULL, NULL, 'erp_cloud_erp_wms_waybill:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill, '修改', NULL, NULL, 'erp_cloud_erp_wms_waybill:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill, '删除', NULL, NULL, 'erp_cloud_erp_wms_waybill:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_waybill, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 运单明细（erp_wms_waybill_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '运单明细', '/erp_cloud/other/erp_wms_waybill_item/list', 'erp_wms_waybill_item/index', 'erp_cloud_erp_wms_waybill_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_waybill_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_waybill_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_waybill_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_waybill_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_waybill_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_waybill_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 发运计划（erp_wms_shipment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '发运计划', '/erp_cloud/other/erp_wms_shipment/list', 'erp_wms_shipment/index', 'erp_cloud_erp_wms_shipment:list', 2, 1, 1, 0);
SET @menu_erp_wms_shipment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shipment, '新增', NULL, NULL, 'erp_cloud_erp_wms_shipment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shipment, '修改', NULL, NULL, 'erp_cloud_erp_wms_shipment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_shipment, '删除', NULL, NULL, 'erp_cloud_erp_wms_shipment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_shipment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 物流轨迹（erp_wms_track）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '物流轨迹', '/erp_cloud/other/erp_wms_track/list', 'erp_wms_track/index', 'erp_cloud_erp_wms_track:list', 2, 1, 1, 0);
SET @menu_erp_wms_track = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track, '新增', NULL, NULL, 'erp_cloud_erp_wms_track:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track, '修改', NULL, NULL, 'erp_cloud_erp_wms_track:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track, '删除', NULL, NULL, 'erp_cloud_erp_wms_track:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_track, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 轨迹事件（erp_wms_track_event）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '轨迹事件', '/erp_cloud/other/erp_wms_track_event/list', 'erp_wms_track_event/index', 'erp_cloud_erp_wms_track_event:list', 2, 1, 1, 0);
SET @menu_erp_wms_track_event = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track_event, '新增', NULL, NULL, 'erp_cloud_erp_wms_track_event:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track_event, '修改', NULL, NULL, 'erp_cloud_erp_wms_track_event:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_track_event, '删除', NULL, NULL, 'erp_cloud_erp_wms_track_event:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_track_event, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 运费单（erp_wms_freight）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '运费单', '/erp_cloud/other/erp_wms_freight/list', 'erp_wms_freight/index', 'erp_cloud_erp_wms_freight:list', 2, 1, 1, 0);
SET @menu_erp_wms_freight = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight, '新增', NULL, NULL, 'erp_cloud_erp_wms_freight:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight, '修改', NULL, NULL, 'erp_cloud_erp_wms_freight:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight, '删除', NULL, NULL, 'erp_cloud_erp_wms_freight:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_freight, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 运费结算（erp_wms_freight_settle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '运费结算', '/erp_cloud/charge/erp_wms_freight_settle/list', 'erp_wms_freight_settle/index', 'erp_cloud_erp_wms_freight_settle:list', 2, 1, 1, 0);
SET @menu_erp_wms_freight_settle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight_settle, '新增', NULL, NULL, 'erp_cloud_erp_wms_freight_settle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight_settle, '修改', NULL, NULL, 'erp_cloud_erp_wms_freight_settle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_freight_settle, '删除', NULL, NULL, 'erp_cloud_erp_wms_freight_settle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_freight_settle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 货损记录（erp_wms_damage）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '货损记录', '/erp_cloud/other/erp_wms_damage/list', 'erp_wms_damage/index', 'erp_cloud_erp_wms_damage:list', 2, 1, 1, 0);
SET @menu_erp_wms_damage = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_damage, '新增', NULL, NULL, 'erp_cloud_erp_wms_damage:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_damage, '修改', NULL, NULL, 'erp_cloud_erp_wms_damage:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_damage, '删除', NULL, NULL, 'erp_cloud_erp_wms_damage:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_damage, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 物流索赔（erp_wms_claim）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '物流索赔', '/erp_cloud/other/erp_wms_claim/list', 'erp_wms_claim/index', 'erp_cloud_erp_wms_claim:list', 2, 1, 1, 0);
SET @menu_erp_wms_claim = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_claim, '新增', NULL, NULL, 'erp_cloud_erp_wms_claim:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_claim, '修改', NULL, NULL, 'erp_cloud_erp_wms_claim:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_claim, '删除', NULL, NULL, 'erp_cloud_erp_wms_claim:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_claim, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 签收回单（erp_wms_receipt_sign）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '签收回单', '/erp_cloud/inbound/erp_wms_receipt_sign/list', 'erp_wms_receipt_sign/index', 'erp_cloud_erp_wms_receipt_sign:list', 2, 1, 1, 0);
SET @menu_erp_wms_receipt_sign = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_receipt_sign, '新增', NULL, NULL, 'erp_cloud_erp_wms_receipt_sign:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_receipt_sign, '修改', NULL, NULL, 'erp_cloud_erp_wms_receipt_sign:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_receipt_sign, '删除', NULL, NULL, 'erp_cloud_erp_wms_receipt_sign:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_receipt_sign, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 条码规则（erp_wms_barcode）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '条码规则', '/erp_cloud/base/erp_wms_barcode/list', 'erp_wms_barcode/index', 'erp_cloud_erp_wms_barcode:list', 2, 1, 1, 0);
SET @menu_erp_wms_barcode = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_barcode, '新增', NULL, NULL, 'erp_cloud_erp_wms_barcode:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_barcode, '修改', NULL, NULL, 'erp_cloud_erp_wms_barcode:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_barcode, '删除', NULL, NULL, 'erp_cloud_erp_wms_barcode:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_barcode, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / RFID标签（erp_wms_rfid）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, 'RFID标签', '/erp_cloud/base/erp_wms_rfid/list', 'erp_wms_rfid/index', 'erp_cloud_erp_wms_rfid:list', 2, 1, 1, 0);
SET @menu_erp_wms_rfid = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_rfid, '新增', NULL, NULL, 'erp_cloud_erp_wms_rfid:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_rfid, '修改', NULL, NULL, 'erp_cloud_erp_wms_rfid:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_rfid, '删除', NULL, NULL, 'erp_cloud_erp_wms_rfid:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_rfid, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仓储设备（erp_wms_device）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仓储设备', '/erp_cloud/other/erp_wms_device/list', 'erp_wms_device/index', 'erp_cloud_erp_wms_device:list', 2, 1, 1, 0);
SET @menu_erp_wms_device = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_device, '新增', NULL, NULL, 'erp_cloud_erp_wms_device:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_device, '修改', NULL, NULL, 'erp_cloud_erp_wms_device:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_device, '删除', NULL, NULL, 'erp_cloud_erp_wms_device:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_device, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 仓储任务（erp_wms_task）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '仓储任务', '/erp_cloud/dispatch/erp_wms_task/list', 'erp_wms_task/index', 'erp_cloud_erp_wms_task:list', 2, 1, 1, 0);
SET @menu_erp_wms_task = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_task, '新增', NULL, NULL, 'erp_cloud_erp_wms_task:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_task, '修改', NULL, NULL, 'erp_cloud_erp_wms_task:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_task, '删除', NULL, NULL, 'erp_cloud_erp_wms_task:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_task, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仓储告警（erp_wms_alarm）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仓储告警', '/erp_cloud/other/erp_wms_alarm/list', 'erp_wms_alarm/index', 'erp_cloud_erp_wms_alarm:list', 2, 1, 1, 0);
SET @menu_erp_wms_alarm = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_alarm, '新增', NULL, NULL, 'erp_cloud_erp_wms_alarm:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_alarm, '修改', NULL, NULL, 'erp_cloud_erp_wms_alarm:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_alarm, '删除', NULL, NULL, 'erp_cloud_erp_wms_alarm:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_alarm, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仓储报表（erp_wms_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仓储报表', '/erp_cloud/other/erp_wms_report/list', 'erp_wms_report/index', 'erp_cloud_erp_wms_report:list', 2, 1, 1, 0);
SET @menu_erp_wms_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_report, '新增', NULL, NULL, 'erp_cloud_erp_wms_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_report, '修改', NULL, NULL, 'erp_cloud_erp_wms_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_report, '删除', NULL, NULL, 'erp_cloud_erp_wms_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_report, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 仓储库存（erp_wms_inventory）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '仓储库存', '/erp_cloud/stock/erp_wms_inventory/list', 'erp_wms_inventory/index', 'erp_cloud_erp_wms_inventory:list', 2, 1, 1, 0);
SET @menu_erp_wms_inventory = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inventory, '新增', NULL, NULL, 'erp_cloud_erp_wms_inventory:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inventory, '修改', NULL, NULL, 'erp_cloud_erp_wms_inventory:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_inventory, '删除', NULL, NULL, 'erp_cloud_erp_wms_inventory:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_inventory, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 波次拣货（erp_wms_wave）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '波次拣货', '/erp_cloud/outbound/erp_wms_wave/list', 'erp_wms_wave/index', 'erp_cloud_erp_wms_wave:list', 2, 1, 1, 0);
SET @menu_erp_wms_wave = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave, '新增', NULL, NULL, 'erp_cloud_erp_wms_wave:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave, '修改', NULL, NULL, 'erp_cloud_erp_wms_wave:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave, '删除', NULL, NULL, 'erp_cloud_erp_wms_wave:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_wave, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 波次明细（erp_wms_wave_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '波次明细', '/erp_cloud/other/erp_wms_wave_item/list', 'erp_wms_wave_item/index', 'erp_cloud_erp_wms_wave_item:list', 2, 1, 1, 0);
SET @menu_erp_wms_wave_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave_item, '新增', NULL, NULL, 'erp_cloud_erp_wms_wave_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave_item, '修改', NULL, NULL, 'erp_cloud_erp_wms_wave_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wms_wave_item, '删除', NULL, NULL, 'erp_cloud_erp_wms_wave_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wms_wave_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 主生产计划（erp_mps_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '主生产计划', '/erp_cloud/other/erp_mps_plan/list', 'erp_mps_plan/index', 'erp_cloud_erp_mps_plan:list', 2, 1, 1, 0);
SET @menu_erp_mps_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan, '新增', NULL, NULL, 'erp_cloud_erp_mps_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan, '修改', NULL, NULL, 'erp_cloud_erp_mps_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan, '删除', NULL, NULL, 'erp_cloud_erp_mps_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mps_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 主计划明细（erp_mps_plan_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '主计划明细', '/erp_cloud/other/erp_mps_plan_item/list', 'erp_mps_plan_item/index', 'erp_cloud_erp_mps_plan_item:list', 2, 1, 1, 0);
SET @menu_erp_mps_plan_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan_item, '新增', NULL, NULL, 'erp_cloud_erp_mps_plan_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan_item, '修改', NULL, NULL, 'erp_cloud_erp_mps_plan_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mps_plan_item, '删除', NULL, NULL, 'erp_cloud_erp_mps_plan_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mps_plan_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / MRP运算（erp_mrp_run）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'MRP运算', '/erp_cloud/other/erp_mrp_run/list', 'erp_mrp_run/index', 'erp_cloud_erp_mrp_run:list', 2, 1, 1, 0);
SET @menu_erp_mrp_run = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_run, '新增', NULL, NULL, 'erp_cloud_erp_mrp_run:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_run, '修改', NULL, NULL, 'erp_cloud_erp_mrp_run:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_run, '删除', NULL, NULL, 'erp_cloud_erp_mrp_run:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_run, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / MRP结果（erp_mrp_result）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'MRP结果', '/erp_cloud/other/erp_mrp_result/list', 'erp_mrp_result/index', 'erp_cloud_erp_mrp_result:list', 2, 1, 1, 0);
SET @menu_erp_mrp_result = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result, '新增', NULL, NULL, 'erp_cloud_erp_mrp_result:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result, '修改', NULL, NULL, 'erp_cloud_erp_mrp_result:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result, '删除', NULL, NULL, 'erp_cloud_erp_mrp_result:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_result, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 结果明细（erp_mrp_result_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '结果明细', '/erp_cloud/other/erp_mrp_result_item/list', 'erp_mrp_result_item/index', 'erp_cloud_erp_mrp_result_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_result_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_result_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_result_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_result_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_result_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_result_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 缺口清单（erp_mrp_shortage）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '缺口清单', '/erp_cloud/other/erp_mrp_shortage/list', 'erp_mrp_shortage/index', 'erp_cloud_erp_mrp_shortage:list', 2, 1, 1, 0);
SET @menu_erp_mrp_shortage = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_shortage, '新增', NULL, NULL, 'erp_cloud_erp_mrp_shortage:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_shortage, '修改', NULL, NULL, 'erp_cloud_erp_mrp_shortage:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_shortage, '删除', NULL, NULL, 'erp_cloud_erp_mrp_shortage:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_shortage, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 建议订单（erp_mrp_suggestion）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '建议订单', '/erp_cloud/order/erp_mrp_suggestion/list', 'erp_mrp_suggestion/index', 'erp_cloud_erp_mrp_suggestion:list', 2, 1, 1, 0);
SET @menu_erp_mrp_suggestion = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_suggestion, '新增', NULL, NULL, 'erp_cloud_erp_mrp_suggestion:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_suggestion, '修改', NULL, NULL, 'erp_cloud_erp_mrp_suggestion:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_suggestion, '删除', NULL, NULL, 'erp_cloud_erp_mrp_suggestion:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_suggestion, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划异常（erp_mrp_exception）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划异常', '/erp_cloud/other/erp_mrp_exception/list', 'erp_mrp_exception/index', 'erp_cloud_erp_mrp_exception:list', 2, 1, 1, 0);
SET @menu_erp_mrp_exception = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_exception, '新增', NULL, NULL, 'erp_cloud_erp_mrp_exception:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_exception, '修改', NULL, NULL, 'erp_cloud_erp_mrp_exception:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_exception, '删除', NULL, NULL, 'erp_cloud_erp_mrp_exception:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_exception, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 计划参数（erp_mrp_parameter）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '计划参数', '/erp_cloud/base/erp_mrp_parameter/list', 'erp_mrp_parameter/index', 'erp_cloud_erp_mrp_parameter:list', 2, 1, 1, 0);
SET @menu_erp_mrp_parameter = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_parameter, '新增', NULL, NULL, 'erp_cloud_erp_mrp_parameter:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_parameter, '修改', NULL, NULL, 'erp_cloud_erp_mrp_parameter:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_parameter, '删除', NULL, NULL, 'erp_cloud_erp_mrp_parameter:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_parameter, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划日历（erp_mrp_calendar）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划日历', '/erp_cloud/other/erp_mrp_calendar/list', 'erp_mrp_calendar/index', 'erp_cloud_erp_mrp_calendar:list', 2, 1, 1, 0);
SET @menu_erp_mrp_calendar = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_calendar, '新增', NULL, NULL, 'erp_cloud_erp_mrp_calendar:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_calendar, '修改', NULL, NULL, 'erp_cloud_erp_mrp_calendar:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_calendar, '删除', NULL, NULL, 'erp_cloud_erp_mrp_calendar:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_calendar, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 提前期库（erp_mrp_leadtime）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '提前期库', '/erp_cloud/other/erp_mrp_leadtime/list', 'erp_mrp_leadtime/index', 'erp_cloud_erp_mrp_leadtime:list', 2, 1, 1, 0);
SET @menu_erp_mrp_leadtime = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_leadtime, '新增', NULL, NULL, 'erp_cloud_erp_mrp_leadtime:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_leadtime, '修改', NULL, NULL, 'erp_cloud_erp_mrp_leadtime:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_leadtime, '删除', NULL, NULL, 'erp_cloud_erp_mrp_leadtime:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_leadtime, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 计划安全库存（erp_mrp_safety_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '计划安全库存', '/erp_cloud/stock/erp_mrp_safety_stock/list', 'erp_mrp_safety_stock/index', 'erp_cloud_erp_mrp_safety_stock:list', 2, 1, 1, 0);
SET @menu_erp_mrp_safety_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_safety_stock, '新增', NULL, NULL, 'erp_cloud_erp_mrp_safety_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_safety_stock, '修改', NULL, NULL, 'erp_cloud_erp_mrp_safety_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_safety_stock, '删除', NULL, NULL, 'erp_cloud_erp_mrp_safety_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_safety_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 批量规则（erp_mrp_lot_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '批量规则', '/erp_cloud/other/erp_mrp_lot_rule/list', 'erp_mrp_lot_rule/index', 'erp_cloud_erp_mrp_lot_rule:list', 2, 1, 1, 0);
SET @menu_erp_mrp_lot_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_lot_rule, '新增', NULL, NULL, 'erp_cloud_erp_mrp_lot_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_lot_rule, '修改', NULL, NULL, 'erp_cloud_erp_mrp_lot_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_lot_rule, '删除', NULL, NULL, 'erp_cloud_erp_mrp_lot_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_lot_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM展开（erp_mrp_bom_explode）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM展开', '/erp_cloud/other/erp_mrp_bom_explode/list', 'erp_mrp_bom_explode/index', 'erp_cloud_erp_mrp_bom_explode:list', 2, 1, 1, 0);
SET @menu_erp_mrp_bom_explode = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode, '新增', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode, '修改', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode, '删除', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_bom_explode, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 展开明细（erp_mrp_bom_explode_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '展开明细', '/erp_cloud/other/erp_mrp_bom_explode_item/list', 'erp_mrp_bom_explode_item/index', 'erp_cloud_erp_mrp_bom_explode_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_bom_explode_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_bom_explode_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_bom_explode_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_bom_explode_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 产能计划（erp_mrp_capacity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '产能计划', '/erp_cloud/other/erp_mrp_capacity/list', 'erp_mrp_capacity/index', 'erp_cloud_erp_mrp_capacity:list', 2, 1, 1, 0);
SET @menu_erp_mrp_capacity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity, '新增', NULL, NULL, 'erp_cloud_erp_mrp_capacity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity, '修改', NULL, NULL, 'erp_cloud_erp_mrp_capacity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity, '删除', NULL, NULL, 'erp_cloud_erp_mrp_capacity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_capacity, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 产能明细（erp_mrp_capacity_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '产能明细', '/erp_cloud/other/erp_mrp_capacity_item/list', 'erp_mrp_capacity_item/index', 'erp_cloud_erp_mrp_capacity_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_capacity_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_capacity_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_capacity_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_capacity_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_capacity_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_capacity_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 负荷分析（erp_mrp_load）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '负荷分析', '/erp_cloud/other/erp_mrp_load/list', 'erp_mrp_load/index', 'erp_cloud_erp_mrp_load:list', 2, 1, 1, 0);
SET @menu_erp_mrp_load = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_load, '新增', NULL, NULL, 'erp_cloud_erp_mrp_load:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_load, '修改', NULL, NULL, 'erp_cloud_erp_mrp_load:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_load, '删除', NULL, NULL, 'erp_cloud_erp_mrp_load:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_load, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 能力需求计划（erp_mrp_crp）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '能力需求计划', '/erp_cloud/other/erp_mrp_crp/list', 'erp_mrp_crp/index', 'erp_cloud_erp_mrp_crp:list', 2, 1, 1, 0);
SET @menu_erp_mrp_crp = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp, '新增', NULL, NULL, 'erp_cloud_erp_mrp_crp:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp, '修改', NULL, NULL, 'erp_cloud_erp_mrp_crp:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp, '删除', NULL, NULL, 'erp_cloud_erp_mrp_crp:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_crp, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 能力明细（erp_mrp_crp_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '能力明细', '/erp_cloud/other/erp_mrp_crp_item/list', 'erp_mrp_crp_item/index', 'erp_cloud_erp_mrp_crp_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_crp_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_crp_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_crp_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_crp_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_crp_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_crp_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 排程单（erp_mrp_schedule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '排程单', '/erp_cloud/other/erp_mrp_schedule/list', 'erp_mrp_schedule/index', 'erp_cloud_erp_mrp_schedule:list', 2, 1, 1, 0);
SET @menu_erp_mrp_schedule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule, '新增', NULL, NULL, 'erp_cloud_erp_mrp_schedule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule, '修改', NULL, NULL, 'erp_cloud_erp_mrp_schedule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule, '删除', NULL, NULL, 'erp_cloud_erp_mrp_schedule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_schedule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 排程明细（erp_mrp_schedule_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '排程明细', '/erp_cloud/other/erp_mrp_schedule_item/list', 'erp_mrp_schedule_item/index', 'erp_cloud_erp_mrp_schedule_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_schedule_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_schedule_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_schedule_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_schedule_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_schedule_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_schedule_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 甘特图配置（erp_mrp_gantt）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '甘特图配置', '/erp_cloud/other/erp_mrp_gantt/list', 'erp_mrp_gantt/index', 'erp_cloud_erp_mrp_gantt:list', 2, 1, 1, 0);
SET @menu_erp_mrp_gantt = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_gantt, '新增', NULL, NULL, 'erp_cloud_erp_mrp_gantt:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_gantt, '修改', NULL, NULL, 'erp_cloud_erp_mrp_gantt:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_gantt, '删除', NULL, NULL, 'erp_cloud_erp_mrp_gantt:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_gantt, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划下达（erp_mrp_release）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划下达', '/erp_cloud/other/erp_mrp_release/list', 'erp_mrp_release/index', 'erp_cloud_erp_mrp_release:list', 2, 1, 1, 0);
SET @menu_erp_mrp_release = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release, '新增', NULL, NULL, 'erp_cloud_erp_mrp_release:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release, '修改', NULL, NULL, 'erp_cloud_erp_mrp_release:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release, '删除', NULL, NULL, 'erp_cloud_erp_mrp_release:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_release, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 下达明细（erp_mrp_release_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '下达明细', '/erp_cloud/other/erp_mrp_release_item/list', 'erp_mrp_release_item/index', 'erp_cloud_erp_mrp_release_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_release_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_release_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_release_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_release_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_release_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_release_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划冻结（erp_mrp_freeze）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划冻结', '/erp_cloud/other/erp_mrp_freeze/list', 'erp_mrp_freeze/index', 'erp_cloud_erp_mrp_freeze:list', 2, 1, 1, 0);
SET @menu_erp_mrp_freeze = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_freeze, '新增', NULL, NULL, 'erp_cloud_erp_mrp_freeze:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_freeze, '修改', NULL, NULL, 'erp_cloud_erp_mrp_freeze:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_freeze, '删除', NULL, NULL, 'erp_cloud_erp_mrp_freeze:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_freeze, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划变更（erp_mrp_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划变更', '/erp_cloud/other/erp_mrp_change/list', 'erp_mrp_change/index', 'erp_cloud_erp_mrp_change:list', 2, 1, 1, 0);
SET @menu_erp_mrp_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_change, '新增', NULL, NULL, 'erp_cloud_erp_mrp_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_change, '修改', NULL, NULL, 'erp_cloud_erp_mrp_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_change, '删除', NULL, NULL, 'erp_cloud_erp_mrp_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划版本（erp_mrp_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划版本', '/erp_cloud/other/erp_mrp_version/list', 'erp_mrp_version/index', 'erp_cloud_erp_mrp_version:list', 2, 1, 1, 0);
SET @menu_erp_mrp_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_version, '新增', NULL, NULL, 'erp_cloud_erp_mrp_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_version, '修改', NULL, NULL, 'erp_cloud_erp_mrp_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_version, '删除', NULL, NULL, 'erp_cloud_erp_mrp_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_version, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 需求预测（erp_mrp_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '需求预测', '/erp_cloud/other/erp_mrp_forecast/list', 'erp_mrp_forecast/index', 'erp_cloud_erp_mrp_forecast:list', 2, 1, 1, 0);
SET @menu_erp_mrp_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast, '新增', NULL, NULL, 'erp_cloud_erp_mrp_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast, '修改', NULL, NULL, 'erp_cloud_erp_mrp_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast, '删除', NULL, NULL, 'erp_cloud_erp_mrp_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预测明细（erp_mrp_forecast_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预测明细', '/erp_cloud/other/erp_mrp_forecast_item/list', 'erp_mrp_forecast_item/index', 'erp_cloud_erp_mrp_forecast_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_forecast_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_forecast_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_forecast_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_forecast_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_forecast_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_forecast_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 计划订单（erp_mrp_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '计划订单', '/erp_cloud/order/erp_mrp_order/list', 'erp_mrp_order/index', 'erp_cloud_erp_mrp_order:list', 2, 1, 1, 0);
SET @menu_erp_mrp_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order, '新增', NULL, NULL, 'erp_cloud_erp_mrp_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order, '修改', NULL, NULL, 'erp_cloud_erp_mrp_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order, '删除', NULL, NULL, 'erp_cloud_erp_mrp_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_order, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 计划订单明细（erp_mrp_order_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '计划订单明细', '/erp_cloud/order/erp_mrp_order_item/list', 'erp_mrp_order_item/index', 'erp_cloud_erp_mrp_order_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_order_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_order_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_order_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_order_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_order_item, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 订单转换（erp_mrp_convert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '订单转换', '/erp_cloud/order/erp_mrp_convert/list', 'erp_mrp_convert/index', 'erp_cloud_erp_mrp_convert:list', 2, 1, 1, 0);
SET @menu_erp_mrp_convert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_convert, '新增', NULL, NULL, 'erp_cloud_erp_mrp_convert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_convert, '修改', NULL, NULL, 'erp_cloud_erp_mrp_convert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_convert, '删除', NULL, NULL, 'erp_cloud_erp_mrp_convert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_convert, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 独立需求（erp_mrp_demand）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '独立需求', '/erp_cloud/other/erp_mrp_demand/list', 'erp_mrp_demand/index', 'erp_cloud_erp_mrp_demand:list', 2, 1, 1, 0);
SET @menu_erp_mrp_demand = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand, '新增', NULL, NULL, 'erp_cloud_erp_mrp_demand:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand, '修改', NULL, NULL, 'erp_cloud_erp_mrp_demand:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand, '删除', NULL, NULL, 'erp_cloud_erp_mrp_demand:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_demand, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 需求明细（erp_mrp_demand_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '需求明细', '/erp_cloud/other/erp_mrp_demand_item/list', 'erp_mrp_demand_item/index', 'erp_cloud_erp_mrp_demand_item:list', 2, 1, 1, 0);
SET @menu_erp_mrp_demand_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_item, '新增', NULL, NULL, 'erp_cloud_erp_mrp_demand_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_item, '修改', NULL, NULL, 'erp_cloud_erp_mrp_demand_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_item, '删除', NULL, NULL, 'erp_cloud_erp_mrp_demand_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_demand_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 供应清单（erp_mrp_supply）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '供应清单', '/erp_cloud/other/erp_mrp_supply/list', 'erp_mrp_supply/index', 'erp_cloud_erp_mrp_supply:list', 2, 1, 1, 0);
SET @menu_erp_mrp_supply = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_supply, '新增', NULL, NULL, 'erp_cloud_erp_mrp_supply:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_supply, '修改', NULL, NULL, 'erp_cloud_erp_mrp_supply:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_supply, '删除', NULL, NULL, 'erp_cloud_erp_mrp_supply:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_supply, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 供需匹配（erp_mrp_allocation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '供需匹配', '/erp_cloud/base/erp_mrp_allocation/list', 'erp_mrp_allocation/index', 'erp_cloud_erp_mrp_allocation:list', 2, 1, 1, 0);
SET @menu_erp_mrp_allocation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_allocation, '新增', NULL, NULL, 'erp_cloud_erp_mrp_allocation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_allocation, '修改', NULL, NULL, 'erp_cloud_erp_mrp_allocation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_allocation, '删除', NULL, NULL, 'erp_cloud_erp_mrp_allocation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_allocation, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 供需追溯（erp_mrp_pegging）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '供需追溯', '/erp_cloud/other/erp_mrp_pegging/list', 'erp_mrp_pegging/index', 'erp_cloud_erp_mrp_pegging:list', 2, 1, 1, 0);
SET @menu_erp_mrp_pegging = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_pegging, '新增', NULL, NULL, 'erp_cloud_erp_mrp_pegging:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_pegging, '修改', NULL, NULL, 'erp_cloud_erp_mrp_pegging:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_pegging, '删除', NULL, NULL, 'erp_cloud_erp_mrp_pegging:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_pegging, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划预警（erp_mrp_alert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划预警', '/erp_cloud/other/erp_mrp_alert/list', 'erp_mrp_alert/index', 'erp_cloud_erp_mrp_alert:list', 2, 1, 1, 0);
SET @menu_erp_mrp_alert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_alert, '新增', NULL, NULL, 'erp_cloud_erp_mrp_alert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_alert, '修改', NULL, NULL, 'erp_cloud_erp_mrp_alert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_alert, '删除', NULL, NULL, 'erp_cloud_erp_mrp_alert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_alert, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 计划审批（erp_mrp_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '计划审批', '/erp_cloud/flow/erp_mrp_approval/list', 'erp_mrp_approval/index', 'erp_cloud_erp_mrp_approval:list', 2, 1, 1, 0);
SET @menu_erp_mrp_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_approval, '新增', NULL, NULL, 'erp_cloud_erp_mrp_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_approval, '修改', NULL, NULL, 'erp_cloud_erp_mrp_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_approval, '删除', NULL, NULL, 'erp_cloud_erp_mrp_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划统计（erp_mrp_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划统计', '/erp_cloud/other/erp_mrp_stat/list', 'erp_mrp_stat/index', 'erp_cloud_erp_mrp_stat:list', 2, 1, 1, 0);
SET @menu_erp_mrp_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_stat, '新增', NULL, NULL, 'erp_cloud_erp_mrp_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_stat, '修改', NULL, NULL, 'erp_cloud_erp_mrp_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_stat, '删除', NULL, NULL, 'erp_cloud_erp_mrp_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划归档（erp_mrp_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划归档', '/erp_cloud/other/erp_mrp_archive/list', 'erp_mrp_archive/index', 'erp_cloud_erp_mrp_archive:list', 2, 1, 1, 0);
SET @menu_erp_mrp_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_archive, '新增', NULL, NULL, 'erp_cloud_erp_mrp_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_archive, '修改', NULL, NULL, 'erp_cloud_erp_mrp_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_archive, '删除', NULL, NULL, 'erp_cloud_erp_mrp_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 计划导出（erp_mrp_export）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '计划导出', '/erp_cloud/other/erp_mrp_export/list', 'erp_mrp_export/index', 'erp_cloud_erp_mrp_export:list', 2, 1, 1, 0);
SET @menu_erp_mrp_export = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_export, '新增', NULL, NULL, 'erp_cloud_erp_mrp_export:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_export, '修改', NULL, NULL, 'erp_cloud_erp_mrp_export:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_export, '删除', NULL, NULL, 'erp_cloud_erp_mrp_export:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_export, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 计划订单跟踪（erp_mrp_order_track）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '计划订单跟踪', '/erp_cloud/order/erp_mrp_order_track/list', 'erp_mrp_order_track/index', 'erp_cloud_erp_mrp_order_track:list', 2, 1, 1, 0);
SET @menu_erp_mrp_order_track = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_track, '新增', NULL, NULL, 'erp_cloud_erp_mrp_order_track:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_track, '修改', NULL, NULL, 'erp_cloud_erp_mrp_order_track:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_order_track, '删除', NULL, NULL, 'erp_cloud_erp_mrp_order_track:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_order_track, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 需求预测明细（erp_mrp_demand_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '需求预测明细', '/erp_cloud/other/erp_mrp_demand_forecast/list', 'erp_mrp_demand_forecast/index', 'erp_cloud_erp_mrp_demand_forecast:list', 2, 1, 1, 0);
SET @menu_erp_mrp_demand_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_forecast, '新增', NULL, NULL, 'erp_cloud_erp_mrp_demand_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_forecast, '修改', NULL, NULL, 'erp_cloud_erp_mrp_demand_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_mrp_demand_forecast, '删除', NULL, NULL, 'erp_cloud_erp_mrp_demand_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_mrp_demand_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM主档（erp_bom_header）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM主档', '/erp_cloud/other/erp_bom_header/list', 'erp_bom_header/index', 'erp_cloud_erp_bom_header:list', 2, 1, 1, 0);
SET @menu_erp_bom_header = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_header, '新增', NULL, NULL, 'erp_cloud_erp_bom_header:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_header, '修改', NULL, NULL, 'erp_cloud_erp_bom_header:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_header, '删除', NULL, NULL, 'erp_cloud_erp_bom_header:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_header, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM明细（erp_bom_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM明细', '/erp_cloud/other/erp_bom_item/list', 'erp_bom_item/index', 'erp_cloud_erp_bom_item:list', 2, 1, 1, 0);
SET @menu_erp_bom_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_item, '新增', NULL, NULL, 'erp_cloud_erp_bom_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_item, '修改', NULL, NULL, 'erp_cloud_erp_bom_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_item, '删除', NULL, NULL, 'erp_cloud_erp_bom_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM版本（erp_bom_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM版本', '/erp_cloud/other/erp_bom_version/list', 'erp_bom_version/index', 'erp_cloud_erp_bom_version:list', 2, 1, 1, 0);
SET @menu_erp_bom_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_version, '新增', NULL, NULL, 'erp_cloud_erp_bom_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_version, '修改', NULL, NULL, 'erp_cloud_erp_bom_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_version, '删除', NULL, NULL, 'erp_cloud_erp_bom_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_version, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM变更（erp_bom_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM变更', '/erp_cloud/other/erp_bom_change/list', 'erp_bom_change/index', 'erp_cloud_erp_bom_change:list', 2, 1, 1, 0);
SET @menu_erp_bom_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change, '新增', NULL, NULL, 'erp_cloud_erp_bom_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change, '修改', NULL, NULL, 'erp_cloud_erp_bom_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change, '删除', NULL, NULL, 'erp_cloud_erp_bom_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 变更明细（erp_bom_change_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '变更明细', '/erp_cloud/other/erp_bom_change_item/list', 'erp_bom_change_item/index', 'erp_cloud_erp_bom_change_item:list', 2, 1, 1, 0);
SET @menu_erp_bom_change_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change_item, '新增', NULL, NULL, 'erp_cloud_erp_bom_change_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change_item, '修改', NULL, NULL, 'erp_cloud_erp_bom_change_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_change_item, '删除', NULL, NULL, 'erp_cloud_erp_bom_change_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_change_item, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / BOM审批（erp_bom_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, 'BOM审批', '/erp_cloud/flow/erp_bom_approval/list', 'erp_bom_approval/index', 'erp_cloud_erp_bom_approval:list', 2, 1, 1, 0);
SET @menu_erp_bom_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_approval, '新增', NULL, NULL, 'erp_cloud_erp_bom_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_approval, '修改', NULL, NULL, 'erp_cloud_erp_bom_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_approval, '删除', NULL, NULL, 'erp_cloud_erp_bom_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 反查用量（erp_bom_where_used）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '反查用量', '/erp_cloud/other/erp_bom_where_used/list', 'erp_bom_where_used/index', 'erp_cloud_erp_bom_where_used:list', 2, 1, 1, 0);
SET @menu_erp_bom_where_used = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_where_used, '新增', NULL, NULL, 'erp_cloud_erp_bom_where_used:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_where_used, '修改', NULL, NULL, 'erp_cloud_erp_bom_where_used:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_where_used, '删除', NULL, NULL, 'erp_cloud_erp_bom_where_used:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_where_used, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM展开（erp_bom_explosion）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM展开', '/erp_cloud/other/erp_bom_explosion/list', 'erp_bom_explosion/index', 'erp_cloud_erp_bom_explosion:list', 2, 1, 1, 0);
SET @menu_erp_bom_explosion = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion, '新增', NULL, NULL, 'erp_cloud_erp_bom_explosion:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion, '修改', NULL, NULL, 'erp_cloud_erp_bom_explosion:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion, '删除', NULL, NULL, 'erp_cloud_erp_bom_explosion:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_explosion, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 展开明细（erp_bom_explosion_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '展开明细', '/erp_cloud/other/erp_bom_explosion_item/list', 'erp_bom_explosion_item/index', 'erp_cloud_erp_bom_explosion_item:list', 2, 1, 1, 0);
SET @menu_erp_bom_explosion_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion_item, '新增', NULL, NULL, 'erp_cloud_erp_bom_explosion_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion_item, '修改', NULL, NULL, 'erp_cloud_erp_bom_explosion_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_explosion_item, '删除', NULL, NULL, 'erp_cloud_erp_bom_explosion_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_explosion_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / BOM成本（erp_bom_cost）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, 'BOM成本', '/erp_cloud/charge/erp_bom_cost/list', 'erp_bom_cost/index', 'erp_cloud_erp_bom_cost:list', 2, 1, 1, 0);
SET @menu_erp_bom_cost = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost, '新增', NULL, NULL, 'erp_cloud_erp_bom_cost:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost, '修改', NULL, NULL, 'erp_cloud_erp_bom_cost:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost, '删除', NULL, NULL, 'erp_cloud_erp_bom_cost:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_cost, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / BOM成本明细（erp_bom_cost_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, 'BOM成本明细', '/erp_cloud/charge/erp_bom_cost_item/list', 'erp_bom_cost_item/index', 'erp_cloud_erp_bom_cost_item:list', 2, 1, 1, 0);
SET @menu_erp_bom_cost_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost_item, '新增', NULL, NULL, 'erp_cloud_erp_bom_cost_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost_item, '修改', NULL, NULL, 'erp_cloud_erp_bom_cost_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_cost_item, '删除', NULL, NULL, 'erp_cloud_erp_bom_cost_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_cost_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM替代料（erp_bom_substitute）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM替代料', '/erp_cloud/other/erp_bom_substitute/list', 'erp_bom_substitute/index', 'erp_cloud_erp_bom_substitute:list', 2, 1, 1, 0);
SET @menu_erp_bom_substitute = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_substitute, '新增', NULL, NULL, 'erp_cloud_erp_bom_substitute:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_substitute, '修改', NULL, NULL, 'erp_cloud_erp_bom_substitute:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_substitute, '删除', NULL, NULL, 'erp_cloud_erp_bom_substitute:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_substitute, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 虚拟件（erp_bom_phantom）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '虚拟件', '/erp_cloud/other/erp_bom_phantom/list', 'erp_bom_phantom/index', 'erp_cloud_erp_bom_phantom:list', 2, 1, 1, 0);
SET @menu_erp_bom_phantom = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_phantom, '新增', NULL, NULL, 'erp_cloud_erp_bom_phantom:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_phantom, '修改', NULL, NULL, 'erp_cloud_erp_bom_phantom:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_phantom, '删除', NULL, NULL, 'erp_cloud_erp_bom_phantom:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_phantom, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 配置BOM（erp_bom_config）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '配置BOM', '/erp_cloud/other/erp_bom_config/list', 'erp_bom_config/index', 'erp_cloud_erp_bom_config:list', 2, 1, 1, 0);
SET @menu_erp_bom_config = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config, '新增', NULL, NULL, 'erp_cloud_erp_bom_config:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config, '修改', NULL, NULL, 'erp_cloud_erp_bom_config:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config, '删除', NULL, NULL, 'erp_cloud_erp_bom_config:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_config, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 配置规则（erp_bom_config_rule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '配置规则', '/erp_cloud/other/erp_bom_config_rule/list', 'erp_bom_config_rule/index', 'erp_cloud_erp_bom_config_rule:list', 2, 1, 1, 0);
SET @menu_erp_bom_config_rule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config_rule, '新增', NULL, NULL, 'erp_cloud_erp_bom_config_rule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config_rule, '修改', NULL, NULL, 'erp_cloud_erp_bom_config_rule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_config_rule, '删除', NULL, NULL, 'erp_cloud_erp_bom_config_rule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_config_rule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / BOM模板（erp_bom_template）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'BOM模板', '/erp_cloud/other/erp_bom_template/list', 'erp_bom_template/index', 'erp_cloud_erp_bom_template:list', 2, 1, 1, 0);
SET @menu_erp_bom_template = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template, '新增', NULL, NULL, 'erp_cloud_erp_bom_template:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template, '修改', NULL, NULL, 'erp_cloud_erp_bom_template:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template, '删除', NULL, NULL, 'erp_cloud_erp_bom_template:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_template, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 模板明细（erp_bom_template_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '模板明细', '/erp_cloud/other/erp_bom_template_item/list', 'erp_bom_template_item/index', 'erp_cloud_erp_bom_template_item:list', 2, 1, 1, 0);
SET @menu_erp_bom_template_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template_item, '新增', NULL, NULL, 'erp_cloud_erp_bom_template_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template_item, '修改', NULL, NULL, 'erp_cloud_erp_bom_template_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bom_template_item, '删除', NULL, NULL, 'erp_cloud_erp_bom_template_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bom_template_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺路线（erp_routing_header）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺路线', '/erp_cloud/other/erp_routing_header/list', 'erp_routing_header/index', 'erp_cloud_erp_routing_header:list', 2, 1, 1, 0);
SET @menu_erp_routing_header = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_header, '新增', NULL, NULL, 'erp_cloud_erp_routing_header:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_header, '修改', NULL, NULL, 'erp_cloud_erp_routing_header:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_header, '删除', NULL, NULL, 'erp_cloud_erp_routing_header:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_routing_header, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工序明细（erp_routing_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工序明细', '/erp_cloud/other/erp_routing_item/list', 'erp_routing_item/index', 'erp_cloud_erp_routing_item:list', 2, 1, 1, 0);
SET @menu_erp_routing_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_item, '新增', NULL, NULL, 'erp_cloud_erp_routing_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_item, '修改', NULL, NULL, 'erp_cloud_erp_routing_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_item, '删除', NULL, NULL, 'erp_cloud_erp_routing_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_routing_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺版本（erp_routing_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺版本', '/erp_cloud/other/erp_routing_version/list', 'erp_routing_version/index', 'erp_cloud_erp_routing_version:list', 2, 1, 1, 0);
SET @menu_erp_routing_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_version, '新增', NULL, NULL, 'erp_cloud_erp_routing_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_version, '修改', NULL, NULL, 'erp_cloud_erp_routing_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_version, '删除', NULL, NULL, 'erp_cloud_erp_routing_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_routing_version, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺变更（erp_routing_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺变更', '/erp_cloud/other/erp_routing_change/list', 'erp_routing_change/index', 'erp_cloud_erp_routing_change:list', 2, 1, 1, 0);
SET @menu_erp_routing_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_change, '新增', NULL, NULL, 'erp_cloud_erp_routing_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_change, '修改', NULL, NULL, 'erp_cloud_erp_routing_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_change, '删除', NULL, NULL, 'erp_cloud_erp_routing_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_routing_change, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 工艺审批（erp_routing_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '工艺审批', '/erp_cloud/flow/erp_routing_approval/list', 'erp_routing_approval/index', 'erp_cloud_erp_routing_approval:list', 2, 1, 1, 0);
SET @menu_erp_routing_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_approval, '新增', NULL, NULL, 'erp_cloud_erp_routing_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_approval, '修改', NULL, NULL, 'erp_cloud_erp_routing_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_routing_approval, '删除', NULL, NULL, 'erp_cloud_erp_routing_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_routing_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工序档案（erp_operation）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工序档案', '/erp_cloud/other/erp_operation/list', 'erp_operation/index', 'erp_cloud_erp_operation:list', 2, 1, 1, 0);
SET @menu_erp_operation = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation, '新增', NULL, NULL, 'erp_cloud_erp_operation:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation, '修改', NULL, NULL, 'erp_cloud_erp_operation:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation, '删除', NULL, NULL, 'erp_cloud_erp_operation:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_operation, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工序资源（erp_operation_resource）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工序资源', '/erp_cloud/other/erp_operation_resource/list', 'erp_operation_resource/index', 'erp_cloud_erp_operation_resource:list', 2, 1, 1, 0);
SET @menu_erp_operation_resource = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation_resource, '新增', NULL, NULL, 'erp_cloud_erp_operation_resource:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation_resource, '修改', NULL, NULL, 'erp_cloud_erp_operation_resource:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_operation_resource, '删除', NULL, NULL, 'erp_cloud_erp_operation_resource:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_operation_resource, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工作中心（erp_workcenter）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工作中心', '/erp_cloud/other/erp_workcenter/list', 'erp_workcenter/index', 'erp_cloud_erp_workcenter:list', 2, 1, 1, 0);
SET @menu_erp_workcenter = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter, '新增', NULL, NULL, 'erp_cloud_erp_workcenter:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter, '修改', NULL, NULL, 'erp_cloud_erp_workcenter:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter, '删除', NULL, NULL, 'erp_cloud_erp_workcenter:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_workcenter, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工作中心产能（erp_workcenter_capacity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工作中心产能', '/erp_cloud/other/erp_workcenter_capacity/list', 'erp_workcenter_capacity/index', 'erp_cloud_erp_workcenter_capacity:list', 2, 1, 1, 0);
SET @menu_erp_workcenter_capacity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter_capacity, '新增', NULL, NULL, 'erp_cloud_erp_workcenter_capacity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter_capacity, '修改', NULL, NULL, 'erp_cloud_erp_workcenter_capacity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_workcenter_capacity, '删除', NULL, NULL, 'erp_cloud_erp_workcenter_capacity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_workcenter_capacity, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资源档案（erp_resource）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资源档案', '/erp_cloud/other/erp_resource/list', 'erp_resource/index', 'erp_cloud_erp_resource:list', 2, 1, 1, 0);
SET @menu_erp_resource = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource, '新增', NULL, NULL, 'erp_cloud_erp_resource:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource, '修改', NULL, NULL, 'erp_cloud_erp_resource:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource, '删除', NULL, NULL, 'erp_cloud_erp_resource:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_resource, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资源日历（erp_resource_calendar）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资源日历', '/erp_cloud/other/erp_resource_calendar/list', 'erp_resource_calendar/index', 'erp_cloud_erp_resource_calendar:list', 2, 1, 1, 0);
SET @menu_erp_resource_calendar = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource_calendar, '新增', NULL, NULL, 'erp_cloud_erp_resource_calendar:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource_calendar, '修改', NULL, NULL, 'erp_cloud_erp_resource_calendar:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_resource_calendar, '删除', NULL, NULL, 'erp_cloud_erp_resource_calendar:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_resource_calendar, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工装夹具（erp_tooling）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工装夹具', '/erp_cloud/other/erp_tooling/list', 'erp_tooling/index', 'erp_cloud_erp_tooling:list', 2, 1, 1, 0);
SET @menu_erp_tooling = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling, '新增', NULL, NULL, 'erp_cloud_erp_tooling:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling, '修改', NULL, NULL, 'erp_cloud_erp_tooling:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling, '删除', NULL, NULL, 'erp_cloud_erp_tooling:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tooling, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工装领用（erp_tooling_usage）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工装领用', '/erp_cloud/other/erp_tooling_usage/list', 'erp_tooling_usage/index', 'erp_cloud_erp_tooling_usage:list', 2, 1, 1, 0);
SET @menu_erp_tooling_usage = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling_usage, '新增', NULL, NULL, 'erp_cloud_erp_tooling_usage:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling_usage, '修改', NULL, NULL, 'erp_cloud_erp_tooling_usage:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_tooling_usage, '删除', NULL, NULL, 'erp_cloud_erp_tooling_usage:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_tooling_usage, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 工艺参数（erp_process_param）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '工艺参数', '/erp_cloud/base/erp_process_param/list', 'erp_process_param/index', 'erp_cloud_erp_process_param:list', 2, 1, 1, 0);
SET @menu_erp_process_param = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_param, '新增', NULL, NULL, 'erp_cloud_erp_process_param:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_param, '修改', NULL, NULL, 'erp_cloud_erp_process_param:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_param, '删除', NULL, NULL, 'erp_cloud_erp_process_param:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_process_param, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺卡（erp_process_card）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺卡', '/erp_cloud/other/erp_process_card/list', 'erp_process_card/index', 'erp_cloud_erp_process_card:list', 2, 1, 1, 0);
SET @menu_erp_process_card = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_card, '新增', NULL, NULL, 'erp_cloud_erp_process_card:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_card, '修改', NULL, NULL, 'erp_cloud_erp_process_card:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_card, '删除', NULL, NULL, 'erp_cloud_erp_process_card:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_process_card, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 作业指导书（erp_sop）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '作业指导书', '/erp_cloud/other/erp_sop/list', 'erp_sop/index', 'erp_cloud_erp_sop:list', 2, 1, 1, 0);
SET @menu_erp_sop = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sop, '新增', NULL, NULL, 'erp_cloud_erp_sop:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sop, '修改', NULL, NULL, 'erp_cloud_erp_sop:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sop, '删除', NULL, NULL, 'erp_cloud_erp_sop:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sop, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺审计（erp_process_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺审计', '/erp_cloud/other/erp_process_audit/list', 'erp_process_audit/index', 'erp_cloud_erp_process_audit:list', 2, 1, 1, 0);
SET @menu_erp_process_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_audit, '新增', NULL, NULL, 'erp_cloud_erp_process_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_audit, '修改', NULL, NULL, 'erp_cloud_erp_process_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_audit, '删除', NULL, NULL, 'erp_cloud_erp_process_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_process_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工艺归档（erp_process_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工艺归档', '/erp_cloud/other/erp_process_archive/list', 'erp_process_archive/index', 'erp_cloud_erp_process_archive:list', 2, 1, 1, 0);
SET @menu_erp_process_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_archive, '新增', NULL, NULL, 'erp_cloud_erp_process_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_archive, '修改', NULL, NULL, 'erp_cloud_erp_process_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_process_archive, '删除', NULL, NULL, 'erp_cloud_erp_process_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_process_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 生产工单（erp_wo_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '生产工单', '/erp_cloud/order/erp_wo_order/list', 'erp_wo_order/index', 'erp_cloud_erp_wo_order:list', 2, 1, 1, 0);
SET @menu_erp_wo_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order, '新增', NULL, NULL, 'erp_cloud_erp_wo_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order, '修改', NULL, NULL, 'erp_cloud_erp_wo_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order, '删除', NULL, NULL, 'erp_cloud_erp_wo_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_order, 0);

-- 智企云 ERP 企业资源计划系统 / 订单管理 / 工单明细（erp_wo_order_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_order, '工单明细', '/erp_cloud/order/erp_wo_order_item/list', 'erp_wo_order_item/index', 'erp_cloud_erp_wo_order_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_order_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_order_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_order_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_order_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_order_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_order_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单下达（erp_wo_release）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单下达', '/erp_cloud/other/erp_wo_release/list', 'erp_wo_release/index', 'erp_cloud_erp_wo_release:list', 2, 1, 1, 0);
SET @menu_erp_wo_release = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_release, '新增', NULL, NULL, 'erp_cloud_erp_wo_release:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_release, '修改', NULL, NULL, 'erp_cloud_erp_wo_release:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_release, '删除', NULL, NULL, 'erp_cloud_erp_wo_release:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_release, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 工单领料（erp_wo_pick）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '工单领料', '/erp_cloud/outbound/erp_wo_pick/list', 'erp_wo_pick/index', 'erp_cloud_erp_wo_pick:list', 2, 1, 1, 0);
SET @menu_erp_wo_pick = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick, '新增', NULL, NULL, 'erp_cloud_erp_wo_pick:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick, '修改', NULL, NULL, 'erp_cloud_erp_wo_pick:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick, '删除', NULL, NULL, 'erp_cloud_erp_wo_pick:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_pick, 0);

-- 智企云 ERP 企业资源计划系统 / 出库管理 / 领料明细（erp_wo_pick_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_outbound, '领料明细', '/erp_cloud/outbound/erp_wo_pick_item/list', 'erp_wo_pick_item/index', 'erp_cloud_erp_wo_pick_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_pick_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_pick_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_pick_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_pick_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_pick_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_pick_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单退料（erp_wo_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单退料', '/erp_cloud/other/erp_wo_return/list', 'erp_wo_return/index', 'erp_cloud_erp_wo_return:list', 2, 1, 1, 0);
SET @menu_erp_wo_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return, '新增', NULL, NULL, 'erp_cloud_erp_wo_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return, '修改', NULL, NULL, 'erp_cloud_erp_wo_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return, '删除', NULL, NULL, 'erp_cloud_erp_wo_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退料明细（erp_wo_return_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退料明细', '/erp_cloud/other/erp_wo_return_item/list', 'erp_wo_return_item/index', 'erp_cloud_erp_wo_return_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_return_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_return_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_return_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_return_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_return_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_return_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 完工报工（erp_wo_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '完工报工', '/erp_cloud/other/erp_wo_report/list', 'erp_wo_report/index', 'erp_cloud_erp_wo_report:list', 2, 1, 1, 0);
SET @menu_erp_wo_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report, '新增', NULL, NULL, 'erp_cloud_erp_wo_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report, '修改', NULL, NULL, 'erp_cloud_erp_wo_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report, '删除', NULL, NULL, 'erp_cloud_erp_wo_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报工明细（erp_wo_report_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报工明细', '/erp_cloud/other/erp_wo_report_item/list', 'erp_wo_report_item/index', 'erp_cloud_erp_wo_report_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_report_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_report_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_report_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_report_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_report_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_report_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单检验（erp_wo_inspect）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单检验', '/erp_cloud/other/erp_wo_inspect/list', 'erp_wo_inspect/index', 'erp_cloud_erp_wo_inspect:list', 2, 1, 1, 0);
SET @menu_erp_wo_inspect = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect, '新增', NULL, NULL, 'erp_cloud_erp_wo_inspect:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect, '修改', NULL, NULL, 'erp_cloud_erp_wo_inspect:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect, '删除', NULL, NULL, 'erp_cloud_erp_wo_inspect:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_inspect, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 检验明细（erp_wo_inspect_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '检验明细', '/erp_cloud/other/erp_wo_inspect_item/list', 'erp_wo_inspect_item/index', 'erp_cloud_erp_wo_inspect_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_inspect_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_inspect_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_inspect_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_inspect_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_inspect_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_inspect_item, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 成品入库（erp_wo_stockin）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '成品入库', '/erp_cloud/inbound/erp_wo_stockin/list', 'erp_wo_stockin/index', 'erp_cloud_erp_wo_stockin:list', 2, 1, 1, 0);
SET @menu_erp_wo_stockin = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin, '新增', NULL, NULL, 'erp_cloud_erp_wo_stockin:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin, '修改', NULL, NULL, 'erp_cloud_erp_wo_stockin:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin, '删除', NULL, NULL, 'erp_cloud_erp_wo_stockin:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_stockin, 0);

-- 智企云 ERP 企业资源计划系统 / 入库管理 / 入库明细（erp_wo_stockin_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_inbound, '入库明细', '/erp_cloud/inbound/erp_wo_stockin_item/list', 'erp_wo_stockin_item/index', 'erp_cloud_erp_wo_stockin_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_stockin_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_stockin_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_stockin_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stockin_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_stockin_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_stockin_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单结案（erp_wo_close）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单结案', '/erp_cloud/other/erp_wo_close/list', 'erp_wo_close/index', 'erp_cloud_erp_wo_close:list', 2, 1, 1, 0);
SET @menu_erp_wo_close = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_close, '新增', NULL, NULL, 'erp_cloud_erp_wo_close:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_close, '修改', NULL, NULL, 'erp_cloud_erp_wo_close:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_close, '删除', NULL, NULL, 'erp_cloud_erp_wo_close:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_close, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单取消（erp_wo_cancel）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单取消', '/erp_cloud/other/erp_wo_cancel/list', 'erp_wo_cancel/index', 'erp_cloud_erp_wo_cancel:list', 2, 1, 1, 0);
SET @menu_erp_wo_cancel = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cancel, '新增', NULL, NULL, 'erp_cloud_erp_wo_cancel:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cancel, '修改', NULL, NULL, 'erp_cloud_erp_wo_cancel:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cancel, '删除', NULL, NULL, 'erp_cloud_erp_wo_cancel:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_cancel, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单变更（erp_wo_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单变更', '/erp_cloud/other/erp_wo_change/list', 'erp_wo_change/index', 'erp_cloud_erp_wo_change:list', 2, 1, 1, 0);
SET @menu_erp_wo_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_change, '新增', NULL, NULL, 'erp_cloud_erp_wo_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_change, '修改', NULL, NULL, 'erp_cloud_erp_wo_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_change, '删除', NULL, NULL, 'erp_cloud_erp_wo_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_change, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 工单审批（erp_wo_approve）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '工单审批', '/erp_cloud/flow/erp_wo_approve/list', 'erp_wo_approve/index', 'erp_cloud_erp_wo_approve:list', 2, 1, 1, 0);
SET @menu_erp_wo_approve = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_approve, '新增', NULL, NULL, 'erp_cloud_erp_wo_approve:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_approve, '修改', NULL, NULL, 'erp_cloud_erp_wo_approve:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_approve, '删除', NULL, NULL, 'erp_cloud_erp_wo_approve:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_approve, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单排程（erp_wo_schedule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单排程', '/erp_cloud/other/erp_wo_schedule/list', 'erp_wo_schedule/index', 'erp_cloud_erp_wo_schedule:list', 2, 1, 1, 0);
SET @menu_erp_wo_schedule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_schedule, '新增', NULL, NULL, 'erp_cloud_erp_wo_schedule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_schedule, '修改', NULL, NULL, 'erp_cloud_erp_wo_schedule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_schedule, '删除', NULL, NULL, 'erp_cloud_erp_wo_schedule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_schedule, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 派工单（erp_wo_dispatch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '派工单', '/erp_cloud/dispatch/erp_wo_dispatch/list', 'erp_wo_dispatch/index', 'erp_cloud_erp_wo_dispatch:list', 2, 1, 1, 0);
SET @menu_erp_wo_dispatch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch, '新增', NULL, NULL, 'erp_cloud_erp_wo_dispatch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch, '修改', NULL, NULL, 'erp_cloud_erp_wo_dispatch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch, '删除', NULL, NULL, 'erp_cloud_erp_wo_dispatch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_dispatch, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 派工明细（erp_wo_dispatch_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '派工明细', '/erp_cloud/dispatch/erp_wo_dispatch_item/list', 'erp_wo_dispatch_item/index', 'erp_cloud_erp_wo_dispatch_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_dispatch_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_dispatch_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_dispatch_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_dispatch_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_dispatch_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_dispatch_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 班次记录（erp_wo_shift）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '班次记录', '/erp_cloud/other/erp_wo_shift/list', 'erp_wo_shift/index', 'erp_cloud_erp_wo_shift:list', 2, 1, 1, 0);
SET @menu_erp_wo_shift = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_shift, '新增', NULL, NULL, 'erp_cloud_erp_wo_shift:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_shift, '修改', NULL, NULL, 'erp_cloud_erp_wo_shift:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_shift, '删除', NULL, NULL, 'erp_cloud_erp_wo_shift:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_shift, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工时记录（erp_wo_labor）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工时记录', '/erp_cloud/other/erp_wo_labor/list', 'erp_wo_labor/index', 'erp_cloud_erp_wo_labor:list', 2, 1, 1, 0);
SET @menu_erp_wo_labor = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor, '新增', NULL, NULL, 'erp_cloud_erp_wo_labor:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor, '修改', NULL, NULL, 'erp_cloud_erp_wo_labor:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor, '删除', NULL, NULL, 'erp_cloud_erp_wo_labor:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_labor, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工时明细（erp_wo_labor_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工时明细', '/erp_cloud/other/erp_wo_labor_item/list', 'erp_wo_labor_item/index', 'erp_cloud_erp_wo_labor_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_labor_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_labor_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_labor_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_labor_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_labor_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_labor_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备工时（erp_wo_machine）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备工时', '/erp_cloud/other/erp_wo_machine/list', 'erp_wo_machine/index', 'erp_cloud_erp_wo_machine:list', 2, 1, 1, 0);
SET @menu_erp_wo_machine = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_machine, '新增', NULL, NULL, 'erp_cloud_erp_wo_machine:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_machine, '修改', NULL, NULL, 'erp_cloud_erp_wo_machine:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_machine, '删除', NULL, NULL, 'erp_cloud_erp_wo_machine:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_machine, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 停机记录（erp_wo_downtime）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '停机记录', '/erp_cloud/other/erp_wo_downtime/list', 'erp_wo_downtime/index', 'erp_cloud_erp_wo_downtime:list', 2, 1, 1, 0);
SET @menu_erp_wo_downtime = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_downtime, '新增', NULL, NULL, 'erp_cloud_erp_wo_downtime:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_downtime, '修改', NULL, NULL, 'erp_cloud_erp_wo_downtime:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_downtime, '删除', NULL, NULL, 'erp_cloud_erp_wo_downtime:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_downtime, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不良报废（erp_wo_scrap）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不良报废', '/erp_cloud/other/erp_wo_scrap/list', 'erp_wo_scrap/index', 'erp_cloud_erp_wo_scrap:list', 2, 1, 1, 0);
SET @menu_erp_wo_scrap = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_scrap, '新增', NULL, NULL, 'erp_cloud_erp_wo_scrap:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_scrap, '修改', NULL, NULL, 'erp_cloud_erp_wo_scrap:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_scrap, '删除', NULL, NULL, 'erp_cloud_erp_wo_scrap:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_scrap, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 返工单（erp_wo_rework）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '返工单', '/erp_cloud/other/erp_wo_rework/list', 'erp_wo_rework/index', 'erp_cloud_erp_wo_rework:list', 2, 1, 1, 0);
SET @menu_erp_wo_rework = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework, '新增', NULL, NULL, 'erp_cloud_erp_wo_rework:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework, '修改', NULL, NULL, 'erp_cloud_erp_wo_rework:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework, '删除', NULL, NULL, 'erp_cloud_erp_wo_rework:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_rework, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 返工明细（erp_wo_rework_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '返工明细', '/erp_cloud/other/erp_wo_rework_item/list', 'erp_wo_rework_item/index', 'erp_cloud_erp_wo_rework_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_rework_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_rework_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_rework_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_rework_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_rework_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_rework_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 委外工单（erp_wo_subcontract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '委外工单', '/erp_cloud/other/erp_wo_subcontract/list', 'erp_wo_subcontract/index', 'erp_cloud_erp_wo_subcontract:list', 2, 1, 1, 0);
SET @menu_erp_wo_subcontract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract, '新增', NULL, NULL, 'erp_cloud_erp_wo_subcontract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract, '修改', NULL, NULL, 'erp_cloud_erp_wo_subcontract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract, '删除', NULL, NULL, 'erp_cloud_erp_wo_subcontract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_subcontract, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 委外明细（erp_wo_subcontract_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '委外明细', '/erp_cloud/other/erp_wo_subcontract_item/list', 'erp_wo_subcontract_item/index', 'erp_cloud_erp_wo_subcontract_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_subcontract_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_subcontract_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_subcontract_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_subcontract_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_subcontract_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_subcontract_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单异常（erp_wo_issue）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单异常', '/erp_cloud/other/erp_wo_issue/list', 'erp_wo_issue/index', 'erp_cloud_erp_wo_issue:list', 2, 1, 1, 0);
SET @menu_erp_wo_issue = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue, '新增', NULL, NULL, 'erp_cloud_erp_wo_issue:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue, '修改', NULL, NULL, 'erp_cloud_erp_wo_issue:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue, '删除', NULL, NULL, 'erp_cloud_erp_wo_issue:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_issue, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 异常处理（erp_wo_issue_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '异常处理', '/erp_cloud/other/erp_wo_issue_handle/list', 'erp_wo_issue_handle/index', 'erp_cloud_erp_wo_issue_handle:list', 2, 1, 1, 0);
SET @menu_erp_wo_issue_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue_handle, '新增', NULL, NULL, 'erp_cloud_erp_wo_issue_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue_handle, '修改', NULL, NULL, 'erp_cloud_erp_wo_issue_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_issue_handle, '删除', NULL, NULL, 'erp_cloud_erp_wo_issue_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_issue_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单用料（erp_wo_material）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单用料', '/erp_cloud/other/erp_wo_material/list', 'erp_wo_material/index', 'erp_cloud_erp_wo_material:list', 2, 1, 1, 0);
SET @menu_erp_wo_material = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material, '新增', NULL, NULL, 'erp_cloud_erp_wo_material:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material, '修改', NULL, NULL, 'erp_cloud_erp_wo_material:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material, '删除', NULL, NULL, 'erp_cloud_erp_wo_material:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_material, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 用料差异（erp_wo_material_diff）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '用料差异', '/erp_cloud/other/erp_wo_material_diff/list', 'erp_wo_material_diff/index', 'erp_cloud_erp_wo_material_diff:list', 2, 1, 1, 0);
SET @menu_erp_wo_material_diff = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_diff, '新增', NULL, NULL, 'erp_cloud_erp_wo_material_diff:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_diff, '修改', NULL, NULL, 'erp_cloud_erp_wo_material_diff:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_diff, '删除', NULL, NULL, 'erp_cloud_erp_wo_material_diff:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_material_diff, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 进度跟踪（erp_wo_progress）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '进度跟踪', '/erp_cloud/other/erp_wo_progress/list', 'erp_wo_progress/index', 'erp_cloud_erp_wo_progress:list', 2, 1, 1, 0);
SET @menu_erp_wo_progress = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_progress, '新增', NULL, NULL, 'erp_cloud_erp_wo_progress:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_progress, '修改', NULL, NULL, 'erp_cloud_erp_wo_progress:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_progress, '删除', NULL, NULL, 'erp_cloud_erp_wo_progress:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_progress, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 工单条码（erp_wo_barcode）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '工单条码', '/erp_cloud/base/erp_wo_barcode/list', 'erp_wo_barcode/index', 'erp_cloud_erp_wo_barcode:list', 2, 1, 1, 0);
SET @menu_erp_wo_barcode = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_barcode, '新增', NULL, NULL, 'erp_cloud_erp_wo_barcode:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_barcode, '修改', NULL, NULL, 'erp_cloud_erp_wo_barcode:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_barcode, '删除', NULL, NULL, 'erp_cloud_erp_wo_barcode:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_barcode, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 标签打印（erp_wo_label）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '标签打印', '/erp_cloud/other/erp_wo_label/list', 'erp_wo_label/index', 'erp_cloud_erp_wo_label:list', 2, 1, 1, 0);
SET @menu_erp_wo_label = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_label, '新增', NULL, NULL, 'erp_cloud_erp_wo_label:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_label, '修改', NULL, NULL, 'erp_cloud_erp_wo_label:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_label, '删除', NULL, NULL, 'erp_cloud_erp_wo_label:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_label, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单打印（erp_wo_print）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单打印', '/erp_cloud/other/erp_wo_print/list', 'erp_wo_print/index', 'erp_cloud_erp_wo_print:list', 2, 1, 1, 0);
SET @menu_erp_wo_print = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_print, '新增', NULL, NULL, 'erp_cloud_erp_wo_print:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_print, '修改', NULL, NULL, 'erp_cloud_erp_wo_print:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_print, '删除', NULL, NULL, 'erp_cloud_erp_wo_print:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_print, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 工单成本（erp_wo_cost）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '工单成本', '/erp_cloud/charge/erp_wo_cost/list', 'erp_wo_cost/index', 'erp_cloud_erp_wo_cost:list', 2, 1, 1, 0);
SET @menu_erp_wo_cost = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost, '新增', NULL, NULL, 'erp_cloud_erp_wo_cost:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost, '修改', NULL, NULL, 'erp_cloud_erp_wo_cost:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost, '删除', NULL, NULL, 'erp_cloud_erp_wo_cost:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_cost, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本明细（erp_wo_cost_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本明细', '/erp_cloud/charge/erp_wo_cost_item/list', 'erp_wo_cost_item/index', 'erp_cloud_erp_wo_cost_item:list', 2, 1, 1, 0);
SET @menu_erp_wo_cost_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost_item, '新增', NULL, NULL, 'erp_cloud_erp_wo_cost_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost_item, '修改', NULL, NULL, 'erp_cloud_erp_wo_cost_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_cost_item, '删除', NULL, NULL, 'erp_cloud_erp_wo_cost_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_cost_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单统计（erp_wo_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单统计', '/erp_cloud/other/erp_wo_stat/list', 'erp_wo_stat/index', 'erp_cloud_erp_wo_stat:list', 2, 1, 1, 0);
SET @menu_erp_wo_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stat, '新增', NULL, NULL, 'erp_cloud_erp_wo_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stat, '修改', NULL, NULL, 'erp_cloud_erp_wo_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_stat, '删除', NULL, NULL, 'erp_cloud_erp_wo_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 效率分析（erp_wo_efficiency）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '效率分析', '/erp_cloud/other/erp_wo_efficiency/list', 'erp_wo_efficiency/index', 'erp_cloud_erp_wo_efficiency:list', 2, 1, 1, 0);
SET @menu_erp_wo_efficiency = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_efficiency, '新增', NULL, NULL, 'erp_cloud_erp_wo_efficiency:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_efficiency, '修改', NULL, NULL, 'erp_cloud_erp_wo_efficiency:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_efficiency, '删除', NULL, NULL, 'erp_cloud_erp_wo_efficiency:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_efficiency, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单归档（erp_wo_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单归档', '/erp_cloud/other/erp_wo_archive/list', 'erp_wo_archive/index', 'erp_cloud_erp_wo_archive:list', 2, 1, 1, 0);
SET @menu_erp_wo_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_archive, '新增', NULL, NULL, 'erp_cloud_erp_wo_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_archive, '修改', NULL, NULL, 'erp_cloud_erp_wo_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_archive, '删除', NULL, NULL, 'erp_cloud_erp_wo_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单审计（erp_wo_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单审计', '/erp_cloud/other/erp_wo_audit/list', 'erp_wo_audit/index', 'erp_cloud_erp_wo_audit:list', 2, 1, 1, 0);
SET @menu_erp_wo_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_audit, '新增', NULL, NULL, 'erp_cloud_erp_wo_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_audit, '修改', NULL, NULL, 'erp_cloud_erp_wo_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_audit, '删除', NULL, NULL, 'erp_cloud_erp_wo_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 看板配置（erp_wo_kanban）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '看板配置', '/erp_cloud/other/erp_wo_kanban/list', 'erp_wo_kanban/index', 'erp_cloud_erp_wo_kanban:list', 2, 1, 1, 0);
SET @menu_erp_wo_kanban = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_kanban, '新增', NULL, NULL, 'erp_cloud_erp_wo_kanban:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_kanban, '修改', NULL, NULL, 'erp_cloud_erp_wo_kanban:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_kanban, '删除', NULL, NULL, 'erp_cloud_erp_wo_kanban:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_kanban, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 安灯呼叫（erp_wo_andon）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '安灯呼叫', '/erp_cloud/other/erp_wo_andon/list', 'erp_wo_andon/index', 'erp_cloud_erp_wo_andon:list', 2, 1, 1, 0);
SET @menu_erp_wo_andon = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon, '新增', NULL, NULL, 'erp_cloud_erp_wo_andon:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon, '修改', NULL, NULL, 'erp_cloud_erp_wo_andon:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon, '删除', NULL, NULL, 'erp_cloud_erp_wo_andon:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_andon, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 安灯处理（erp_wo_andon_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '安灯处理', '/erp_cloud/other/erp_wo_andon_handle/list', 'erp_wo_andon_handle/index', 'erp_cloud_erp_wo_andon_handle:list', 2, 1, 1, 0);
SET @menu_erp_wo_andon_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon_handle, '新增', NULL, NULL, 'erp_cloud_erp_wo_andon_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon_handle, '修改', NULL, NULL, 'erp_cloud_erp_wo_andon_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_andon_handle, '删除', NULL, NULL, 'erp_cloud_erp_wo_andon_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_andon_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 交接班记录（erp_wo_handover）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '交接班记录', '/erp_cloud/other/erp_wo_handover/list', 'erp_wo_handover/index', 'erp_cloud_erp_wo_handover:list', 2, 1, 1, 0);
SET @menu_erp_wo_handover = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_handover, '新增', NULL, NULL, 'erp_cloud_erp_wo_handover:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_handover, '修改', NULL, NULL, 'erp_cloud_erp_wo_handover:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_handover, '删除', NULL, NULL, 'erp_cloud_erp_wo_handover:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_handover, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 工单物料计划（erp_wo_material_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '工单物料计划', '/erp_cloud/product/erp_wo_material_plan/list', 'erp_wo_material_plan/index', 'erp_cloud_erp_wo_material_plan:list', 2, 1, 1, 0);
SET @menu_erp_wo_material_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_plan, '新增', NULL, NULL, 'erp_cloud_erp_wo_material_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_plan, '修改', NULL, NULL, 'erp_cloud_erp_wo_material_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_material_plan, '删除', NULL, NULL, 'erp_cloud_erp_wo_material_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_material_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工单质量记录（erp_wo_quality_record）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工单质量记录', '/erp_cloud/other/erp_wo_quality_record/list', 'erp_wo_quality_record/index', 'erp_cloud_erp_wo_quality_record:list', 2, 1, 1, 0);
SET @menu_erp_wo_quality_record = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_quality_record, '新增', NULL, NULL, 'erp_cloud_erp_wo_quality_record:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_quality_record, '修改', NULL, NULL, 'erp_cloud_erp_wo_quality_record:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_wo_quality_record, '删除', NULL, NULL, 'erp_cloud_erp_wo_quality_record:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_wo_quality_record, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量标准（erp_qm_standard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量标准', '/erp_cloud/other/erp_qm_standard/list', 'erp_qm_standard/index', 'erp_cloud_erp_qm_standard:list', 2, 1, 1, 0);
SET @menu_erp_qm_standard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard, '新增', NULL, NULL, 'erp_cloud_erp_qm_standard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard, '修改', NULL, NULL, 'erp_cloud_erp_qm_standard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard, '删除', NULL, NULL, 'erp_cloud_erp_qm_standard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_standard, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 标准明细（erp_qm_standard_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '标准明细', '/erp_cloud/other/erp_qm_standard_item/list', 'erp_qm_standard_item/index', 'erp_cloud_erp_qm_standard_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_standard_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_standard_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_standard_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_standard_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_standard_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_standard_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 检验单（erp_qm_inspection）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '检验单', '/erp_cloud/other/erp_qm_inspection/list', 'erp_qm_inspection/index', 'erp_cloud_erp_qm_inspection:list', 2, 1, 1, 0);
SET @menu_erp_qm_inspection = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection, '新增', NULL, NULL, 'erp_cloud_erp_qm_inspection:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection, '修改', NULL, NULL, 'erp_cloud_erp_qm_inspection:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection, '删除', NULL, NULL, 'erp_cloud_erp_qm_inspection:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_inspection, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 检验明细（erp_qm_inspection_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '检验明细', '/erp_cloud/other/erp_qm_inspection_item/list', 'erp_qm_inspection_item/index', 'erp_cloud_erp_qm_inspection_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_inspection_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_inspection_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_inspection_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_inspection_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_inspection_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 来料检验（erp_qm_incoming）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '来料检验', '/erp_cloud/other/erp_qm_incoming/list', 'erp_qm_incoming/index', 'erp_cloud_erp_qm_incoming:list', 2, 1, 1, 0);
SET @menu_erp_qm_incoming = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming, '新增', NULL, NULL, 'erp_cloud_erp_qm_incoming:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming, '修改', NULL, NULL, 'erp_cloud_erp_qm_incoming:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming, '删除', NULL, NULL, 'erp_cloud_erp_qm_incoming:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_incoming, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 来料明细（erp_qm_incoming_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '来料明细', '/erp_cloud/other/erp_qm_incoming_item/list', 'erp_qm_incoming_item/index', 'erp_cloud_erp_qm_incoming_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_incoming_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_incoming_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_incoming_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_incoming_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_incoming_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_incoming_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 制程检验（erp_qm_process）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '制程检验', '/erp_cloud/other/erp_qm_process/list', 'erp_qm_process/index', 'erp_cloud_erp_qm_process:list', 2, 1, 1, 0);
SET @menu_erp_qm_process = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process, '新增', NULL, NULL, 'erp_cloud_erp_qm_process:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process, '修改', NULL, NULL, 'erp_cloud_erp_qm_process:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process, '删除', NULL, NULL, 'erp_cloud_erp_qm_process:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_process, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 制程明细（erp_qm_process_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '制程明细', '/erp_cloud/other/erp_qm_process_item/list', 'erp_qm_process_item/index', 'erp_cloud_erp_qm_process_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_process_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_process_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_process_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_process_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_process_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_process_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 成品检验（erp_qm_final）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '成品检验', '/erp_cloud/other/erp_qm_final/list', 'erp_qm_final/index', 'erp_cloud_erp_qm_final:list', 2, 1, 1, 0);
SET @menu_erp_qm_final = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final, '新增', NULL, NULL, 'erp_cloud_erp_qm_final:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final, '修改', NULL, NULL, 'erp_cloud_erp_qm_final:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final, '删除', NULL, NULL, 'erp_cloud_erp_qm_final:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_final, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 成品明细（erp_qm_final_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '成品明细', '/erp_cloud/other/erp_qm_final_item/list', 'erp_qm_final_item/index', 'erp_cloud_erp_qm_final_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_final_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_final_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_final_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_final_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_final_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_final_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 出货检验（erp_qm_shipping）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '出货检验', '/erp_cloud/other/erp_qm_shipping/list', 'erp_qm_shipping/index', 'erp_cloud_erp_qm_shipping:list', 2, 1, 1, 0);
SET @menu_erp_qm_shipping = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping, '新增', NULL, NULL, 'erp_cloud_erp_qm_shipping:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping, '修改', NULL, NULL, 'erp_cloud_erp_qm_shipping:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping, '删除', NULL, NULL, 'erp_cloud_erp_qm_shipping:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_shipping, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 出货明细（erp_qm_shipping_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '出货明细', '/erp_cloud/other/erp_qm_shipping_item/list', 'erp_qm_shipping_item/index', 'erp_cloud_erp_qm_shipping_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_shipping_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_shipping_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_shipping_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_shipping_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_shipping_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_shipping_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 抽样方案（erp_qm_sample）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '抽样方案', '/erp_cloud/other/erp_qm_sample/list', 'erp_qm_sample/index', 'erp_cloud_erp_qm_sample:list', 2, 1, 1, 0);
SET @menu_erp_qm_sample = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample, '新增', NULL, NULL, 'erp_cloud_erp_qm_sample:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample, '修改', NULL, NULL, 'erp_cloud_erp_qm_sample:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample, '删除', NULL, NULL, 'erp_cloud_erp_qm_sample:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_sample, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 抽样计划（erp_qm_sample_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '抽样计划', '/erp_cloud/other/erp_qm_sample_plan/list', 'erp_qm_sample_plan/index', 'erp_cloud_erp_qm_sample_plan:list', 2, 1, 1, 0);
SET @menu_erp_qm_sample_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample_plan, '新增', NULL, NULL, 'erp_cloud_erp_qm_sample_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample_plan, '修改', NULL, NULL, 'erp_cloud_erp_qm_sample_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_sample_plan, '删除', NULL, NULL, 'erp_cloud_erp_qm_sample_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_sample_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不良代码（erp_qm_defect）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不良代码', '/erp_cloud/other/erp_qm_defect/list', 'erp_qm_defect/index', 'erp_cloud_erp_qm_defect:list', 2, 1, 1, 0);
SET @menu_erp_qm_defect = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect, '新增', NULL, NULL, 'erp_cloud_erp_qm_defect:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect, '修改', NULL, NULL, 'erp_cloud_erp_qm_defect:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect, '删除', NULL, NULL, 'erp_cloud_erp_qm_defect:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_defect, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不良记录（erp_qm_defect_record）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不良记录', '/erp_cloud/other/erp_qm_defect_record/list', 'erp_qm_defect_record/index', 'erp_cloud_erp_qm_defect_record:list', 2, 1, 1, 0);
SET @menu_erp_qm_defect_record = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_record, '新增', NULL, NULL, 'erp_cloud_erp_qm_defect_record:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_record, '修改', NULL, NULL, 'erp_cloud_erp_qm_defect_record:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_record, '删除', NULL, NULL, 'erp_cloud_erp_qm_defect_record:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_defect_record, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不良统计（erp_qm_defect_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不良统计', '/erp_cloud/other/erp_qm_defect_stat/list', 'erp_qm_defect_stat/index', 'erp_cloud_erp_qm_defect_stat:list', 2, 1, 1, 0);
SET @menu_erp_qm_defect_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_stat, '新增', NULL, NULL, 'erp_cloud_erp_qm_defect_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_stat, '修改', NULL, NULL, 'erp_cloud_erp_qm_defect_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_defect_stat, '删除', NULL, NULL, 'erp_cloud_erp_qm_defect_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_defect_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不合格品（erp_qm_nonconform）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不合格品', '/erp_cloud/other/erp_qm_nonconform/list', 'erp_qm_nonconform/index', 'erp_cloud_erp_qm_nonconform:list', 2, 1, 1, 0);
SET @menu_erp_qm_nonconform = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform, '新增', NULL, NULL, 'erp_cloud_erp_qm_nonconform:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform, '修改', NULL, NULL, 'erp_cloud_erp_qm_nonconform:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform, '删除', NULL, NULL, 'erp_cloud_erp_qm_nonconform:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_nonconform, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 不合格处置（erp_qm_nonconform_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '不合格处置', '/erp_cloud/other/erp_qm_nonconform_handle/list', 'erp_qm_nonconform_handle/index', 'erp_cloud_erp_qm_nonconform_handle:list', 2, 1, 1, 0);
SET @menu_erp_qm_nonconform_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform_handle, '新增', NULL, NULL, 'erp_cloud_erp_qm_nonconform_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform_handle, '修改', NULL, NULL, 'erp_cloud_erp_qm_nonconform_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_nonconform_handle, '删除', NULL, NULL, 'erp_cloud_erp_qm_nonconform_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_nonconform_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 返工返修（erp_qm_rework）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '返工返修', '/erp_cloud/other/erp_qm_rework/list', 'erp_qm_rework/index', 'erp_cloud_erp_qm_rework:list', 2, 1, 1, 0);
SET @menu_erp_qm_rework = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_rework, '新增', NULL, NULL, 'erp_cloud_erp_qm_rework:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_rework, '修改', NULL, NULL, 'erp_cloud_erp_qm_rework:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_rework, '删除', NULL, NULL, 'erp_cloud_erp_qm_rework:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_rework, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报废单（erp_qm_scrap）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报废单', '/erp_cloud/other/erp_qm_scrap/list', 'erp_qm_scrap/index', 'erp_cloud_erp_qm_scrap:list', 2, 1, 1, 0);
SET @menu_erp_qm_scrap = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_scrap, '新增', NULL, NULL, 'erp_cloud_erp_qm_scrap:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_scrap, '修改', NULL, NULL, 'erp_cloud_erp_qm_scrap:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_scrap, '删除', NULL, NULL, 'erp_cloud_erp_qm_scrap:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_scrap, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 让步接收（erp_qm_concession）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '让步接收', '/erp_cloud/other/erp_qm_concession/list', 'erp_qm_concession/index', 'erp_cloud_erp_qm_concession:list', 2, 1, 1, 0);
SET @menu_erp_qm_concession = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_concession, '新增', NULL, NULL, 'erp_cloud_erp_qm_concession:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_concession, '修改', NULL, NULL, 'erp_cloud_erp_qm_concession:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_concession, '删除', NULL, NULL, 'erp_cloud_erp_qm_concession:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_concession, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量异常（erp_qm_quality_issue）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量异常', '/erp_cloud/other/erp_qm_quality_issue/list', 'erp_qm_quality_issue/index', 'erp_cloud_erp_qm_quality_issue:list', 2, 1, 1, 0);
SET @menu_erp_qm_quality_issue = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue, '新增', NULL, NULL, 'erp_cloud_erp_qm_quality_issue:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue, '修改', NULL, NULL, 'erp_cloud_erp_qm_quality_issue:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue, '删除', NULL, NULL, 'erp_cloud_erp_qm_quality_issue:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_quality_issue, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 异常处理（erp_qm_quality_issue_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '异常处理', '/erp_cloud/other/erp_qm_quality_issue_handle/list', 'erp_qm_quality_issue_handle/index', 'erp_cloud_erp_qm_quality_issue_handle:list', 2, 1, 1, 0);
SET @menu_erp_qm_quality_issue_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue_handle, '新增', NULL, NULL, 'erp_cloud_erp_qm_quality_issue_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue_handle, '修改', NULL, NULL, 'erp_cloud_erp_qm_quality_issue_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_issue_handle, '删除', NULL, NULL, 'erp_cloud_erp_qm_quality_issue_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_quality_issue_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 8D报告（erp_qm_8d）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '8D报告', '/erp_cloud/other/erp_qm_8d/list', 'erp_qm_8d/index', 'erp_cloud_erp_qm_8d:list', 2, 1, 1, 0);
SET @menu_erp_qm_8d = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d, '新增', NULL, NULL, 'erp_cloud_erp_qm_8d:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d, '修改', NULL, NULL, 'erp_cloud_erp_qm_8d:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d, '删除', NULL, NULL, 'erp_cloud_erp_qm_8d:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_8d, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 8D措施（erp_qm_8d_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '8D措施', '/erp_cloud/other/erp_qm_8d_item/list', 'erp_qm_8d_item/index', 'erp_cloud_erp_qm_8d_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_8d_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_8d_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_8d_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_8d_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_8d_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_8d_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 纠正预防措施（erp_qm_cap）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '纠正预防措施', '/erp_cloud/other/erp_qm_cap/list', 'erp_qm_cap/index', 'erp_cloud_erp_qm_cap:list', 2, 1, 1, 0);
SET @menu_erp_qm_cap = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap, '新增', NULL, NULL, 'erp_cloud_erp_qm_cap:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap, '修改', NULL, NULL, 'erp_cloud_erp_qm_cap:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap, '删除', NULL, NULL, 'erp_cloud_erp_qm_cap:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_cap, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 效果验证（erp_qm_cap_verify）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '效果验证', '/erp_cloud/other/erp_qm_cap_verify/list', 'erp_qm_cap_verify/index', 'erp_cloud_erp_qm_cap_verify:list', 2, 1, 1, 0);
SET @menu_erp_qm_cap_verify = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap_verify, '新增', NULL, NULL, 'erp_cloud_erp_qm_cap_verify:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap_verify, '修改', NULL, NULL, 'erp_cloud_erp_qm_cap_verify:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cap_verify, '删除', NULL, NULL, 'erp_cloud_erp_qm_cap_verify:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_cap_verify, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量审核（erp_qm_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量审核', '/erp_cloud/other/erp_qm_audit/list', 'erp_qm_audit/index', 'erp_cloud_erp_qm_audit:list', 2, 1, 1, 0);
SET @menu_erp_qm_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit, '新增', NULL, NULL, 'erp_cloud_erp_qm_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit, '修改', NULL, NULL, 'erp_cloud_erp_qm_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit, '删除', NULL, NULL, 'erp_cloud_erp_qm_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 审核明细（erp_qm_audit_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '审核明细', '/erp_cloud/other/erp_qm_audit_item/list', 'erp_qm_audit_item/index', 'erp_cloud_erp_qm_audit_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_audit_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_audit_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_audit_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_audit_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_audit_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 审核计划（erp_qm_audit_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '审核计划', '/erp_cloud/other/erp_qm_audit_plan/list', 'erp_qm_audit_plan/index', 'erp_cloud_erp_qm_audit_plan:list', 2, 1, 1, 0);
SET @menu_erp_qm_audit_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_plan, '新增', NULL, NULL, 'erp_cloud_erp_qm_audit_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_plan, '修改', NULL, NULL, 'erp_cloud_erp_qm_audit_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_audit_plan, '删除', NULL, NULL, 'erp_cloud_erp_qm_audit_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_audit_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 体系证书（erp_qm_cert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '体系证书', '/erp_cloud/other/erp_qm_cert/list', 'erp_qm_cert/index', 'erp_cloud_erp_qm_cert:list', 2, 1, 1, 0);
SET @menu_erp_qm_cert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cert, '新增', NULL, NULL, 'erp_cloud_erp_qm_cert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cert, '修改', NULL, NULL, 'erp_cloud_erp_qm_cert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cert, '删除', NULL, NULL, 'erp_cloud_erp_qm_cert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_cert, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 量具校准（erp_qm_calibration）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '量具校准', '/erp_cloud/other/erp_qm_calibration/list', 'erp_qm_calibration/index', 'erp_cloud_erp_qm_calibration:list', 2, 1, 1, 0);
SET @menu_erp_qm_calibration = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_calibration, '新增', NULL, NULL, 'erp_cloud_erp_qm_calibration:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_calibration, '修改', NULL, NULL, 'erp_cloud_erp_qm_calibration:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_calibration, '删除', NULL, NULL, 'erp_cloud_erp_qm_calibration:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_calibration, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 量具档案（erp_qm_gauge）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '量具档案', '/erp_cloud/other/erp_qm_gauge/list', 'erp_qm_gauge/index', 'erp_cloud_erp_qm_gauge:list', 2, 1, 1, 0);
SET @menu_erp_qm_gauge = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_gauge, '新增', NULL, NULL, 'erp_cloud_erp_qm_gauge:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_gauge, '修改', NULL, NULL, 'erp_cloud_erp_qm_gauge:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_gauge, '删除', NULL, NULL, 'erp_cloud_erp_qm_gauge:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_gauge, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量追溯（erp_qm_trace）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量追溯', '/erp_cloud/other/erp_qm_trace/list', 'erp_qm_trace/index', 'erp_cloud_erp_qm_trace:list', 2, 1, 1, 0);
SET @menu_erp_qm_trace = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace, '新增', NULL, NULL, 'erp_cloud_erp_qm_trace:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace, '修改', NULL, NULL, 'erp_cloud_erp_qm_trace:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace, '删除', NULL, NULL, 'erp_cloud_erp_qm_trace:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_trace, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 追溯明细（erp_qm_trace_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '追溯明细', '/erp_cloud/other/erp_qm_trace_item/list', 'erp_qm_trace_item/index', 'erp_cloud_erp_qm_trace_item:list', 2, 1, 1, 0);
SET @menu_erp_qm_trace_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace_item, '新增', NULL, NULL, 'erp_cloud_erp_qm_trace_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace_item, '修改', NULL, NULL, 'erp_cloud_erp_qm_trace_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_trace_item, '删除', NULL, NULL, 'erp_cloud_erp_qm_trace_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_trace_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量索赔（erp_qm_claim）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量索赔', '/erp_cloud/other/erp_qm_claim/list', 'erp_qm_claim/index', 'erp_cloud_erp_qm_claim:list', 2, 1, 1, 0);
SET @menu_erp_qm_claim = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_claim, '新增', NULL, NULL, 'erp_cloud_erp_qm_claim:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_claim, '修改', NULL, NULL, 'erp_cloud_erp_qm_claim:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_claim, '删除', NULL, NULL, 'erp_cloud_erp_qm_claim:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_claim, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户质量投诉（erp_qm_complaint）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户质量投诉', '/erp_cloud/customer/erp_qm_complaint/list', 'erp_qm_complaint/index', 'erp_cloud_erp_qm_complaint:list', 2, 1, 1, 0);
SET @menu_erp_qm_complaint = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_complaint, '新增', NULL, NULL, 'erp_cloud_erp_qm_complaint:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_complaint, '修改', NULL, NULL, 'erp_cloud_erp_qm_complaint:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_complaint, '删除', NULL, NULL, 'erp_cloud_erp_qm_complaint:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_complaint, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商质量评分（erp_qm_supplier_score）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商质量评分', '/erp_cloud/customer/erp_qm_supplier_score/list', 'erp_qm_supplier_score/index', 'erp_cloud_erp_qm_supplier_score:list', 2, 1, 1, 0);
SET @menu_erp_qm_supplier_score = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_supplier_score, '新增', NULL, NULL, 'erp_cloud_erp_qm_supplier_score:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_supplier_score, '修改', NULL, NULL, 'erp_cloud_erp_qm_supplier_score:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_supplier_score, '删除', NULL, NULL, 'erp_cloud_erp_qm_supplier_score:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_supplier_score, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 质量成本（erp_qm_cost）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '质量成本', '/erp_cloud/charge/erp_qm_cost/list', 'erp_qm_cost/index', 'erp_cloud_erp_qm_cost:list', 2, 1, 1, 0);
SET @menu_erp_qm_cost = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cost, '新增', NULL, NULL, 'erp_cloud_erp_qm_cost:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cost, '修改', NULL, NULL, 'erp_cloud_erp_qm_cost:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_cost, '删除', NULL, NULL, 'erp_cloud_erp_qm_cost:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_cost, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量报表（erp_qm_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量报表', '/erp_cloud/other/erp_qm_report/list', 'erp_qm_report/index', 'erp_cloud_erp_qm_report:list', 2, 1, 1, 0);
SET @menu_erp_qm_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_report, '新增', NULL, NULL, 'erp_cloud_erp_qm_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_report, '修改', NULL, NULL, 'erp_cloud_erp_qm_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_report, '删除', NULL, NULL, 'erp_cloud_erp_qm_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_report, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 质量审批（erp_qm_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '质量审批', '/erp_cloud/flow/erp_qm_approval/list', 'erp_qm_approval/index', 'erp_cloud_erp_qm_approval:list', 2, 1, 1, 0);
SET @menu_erp_qm_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_approval, '新增', NULL, NULL, 'erp_cloud_erp_qm_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_approval, '修改', NULL, NULL, 'erp_cloud_erp_qm_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_approval, '删除', NULL, NULL, 'erp_cloud_erp_qm_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量归档（erp_qm_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量归档', '/erp_cloud/other/erp_qm_archive/list', 'erp_qm_archive/index', 'erp_cloud_erp_qm_archive:list', 2, 1, 1, 0);
SET @menu_erp_qm_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_archive, '新增', NULL, NULL, 'erp_cloud_erp_qm_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_archive, '修改', NULL, NULL, 'erp_cloud_erp_qm_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_archive, '删除', NULL, NULL, 'erp_cloud_erp_qm_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 检验计划（erp_qm_inspection_plan）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '检验计划', '/erp_cloud/other/erp_qm_inspection_plan/list', 'erp_qm_inspection_plan/index', 'erp_cloud_erp_qm_inspection_plan:list', 2, 1, 1, 0);
SET @menu_erp_qm_inspection_plan = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_plan, '新增', NULL, NULL, 'erp_cloud_erp_qm_inspection_plan:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_plan, '修改', NULL, NULL, 'erp_cloud_erp_qm_inspection_plan:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_inspection_plan, '删除', NULL, NULL, 'erp_cloud_erp_qm_inspection_plan:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_inspection_plan, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量目标（erp_qm_quality_target）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量目标', '/erp_cloud/other/erp_qm_quality_target/list', 'erp_qm_quality_target/index', 'erp_cloud_erp_qm_quality_target:list', 2, 1, 1, 0);
SET @menu_erp_qm_quality_target = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_target, '新增', NULL, NULL, 'erp_cloud_erp_qm_quality_target:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_target, '修改', NULL, NULL, 'erp_cloud_erp_qm_quality_target:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_qm_quality_target, '删除', NULL, NULL, 'erp_cloud_erp_qm_quality_target:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_qm_quality_target, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备档案（erp_em_equipment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备档案', '/erp_cloud/other/erp_em_equipment/list', 'erp_em_equipment/index', 'erp_cloud_erp_em_equipment:list', 2, 1, 1, 0);
SET @menu_erp_em_equipment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_equipment, '新增', NULL, NULL, 'erp_cloud_erp_em_equipment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_equipment, '修改', NULL, NULL, 'erp_cloud_erp_em_equipment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_equipment, '删除', NULL, NULL, 'erp_cloud_erp_em_equipment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_equipment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备分类（erp_em_category）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备分类', '/erp_cloud/other/erp_em_category/list', 'erp_em_category/index', 'erp_cloud_erp_em_category:list', 2, 1, 1, 0);
SET @menu_erp_em_category = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_category, '新增', NULL, NULL, 'erp_cloud_erp_em_category:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_category, '修改', NULL, NULL, 'erp_cloud_erp_em_category:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_category, '删除', NULL, NULL, 'erp_cloud_erp_em_category:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_category, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备型号（erp_em_model）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备型号', '/erp_cloud/other/erp_em_model/list', 'erp_em_model/index', 'erp_cloud_erp_em_model:list', 2, 1, 1, 0);
SET @menu_erp_em_model = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_model, '新增', NULL, NULL, 'erp_cloud_erp_em_model:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_model, '修改', NULL, NULL, 'erp_cloud_erp_em_model:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_model, '删除', NULL, NULL, 'erp_cloud_erp_em_model:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_model, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 设备位置（erp_em_location）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '设备位置', '/erp_cloud/base/erp_em_location/list', 'erp_em_location/index', 'erp_cloud_erp_em_location:list', 2, 1, 1, 0);
SET @menu_erp_em_location = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_location, '新增', NULL, NULL, 'erp_cloud_erp_em_location:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_location, '修改', NULL, NULL, 'erp_cloud_erp_em_location:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_location, '删除', NULL, NULL, 'erp_cloud_erp_em_location:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_location, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备购置（erp_em_purchase）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备购置', '/erp_cloud/other/erp_em_purchase/list', 'erp_em_purchase/index', 'erp_cloud_erp_em_purchase:list', 2, 1, 1, 0);
SET @menu_erp_em_purchase = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_purchase, '新增', NULL, NULL, 'erp_cloud_erp_em_purchase:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_purchase, '修改', NULL, NULL, 'erp_cloud_erp_em_purchase:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_purchase, '删除', NULL, NULL, 'erp_cloud_erp_em_purchase:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_purchase, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 安装验收（erp_em_install）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '安装验收', '/erp_cloud/other/erp_em_install/list', 'erp_em_install/index', 'erp_cloud_erp_em_install:list', 2, 1, 1, 0);
SET @menu_erp_em_install = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_install, '新增', NULL, NULL, 'erp_cloud_erp_em_install:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_install, '修改', NULL, NULL, 'erp_cloud_erp_em_install:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_install, '删除', NULL, NULL, 'erp_cloud_erp_em_install:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_install, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备台账（erp_em_ledger）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备台账', '/erp_cloud/other/erp_em_ledger/list', 'erp_em_ledger/index', 'erp_cloud_erp_em_ledger:list', 2, 1, 1, 0);
SET @menu_erp_em_ledger = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_ledger, '新增', NULL, NULL, 'erp_cloud_erp_em_ledger:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_ledger, '修改', NULL, NULL, 'erp_cloud_erp_em_ledger:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_ledger, '删除', NULL, NULL, 'erp_cloud_erp_em_ledger:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_ledger, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保养计划（erp_em_maintenance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保养计划', '/erp_cloud/other/erp_em_maintenance/list', 'erp_em_maintenance/index', 'erp_cloud_erp_em_maintenance:list', 2, 1, 1, 0);
SET @menu_erp_em_maintenance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance, '新增', NULL, NULL, 'erp_cloud_erp_em_maintenance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance, '修改', NULL, NULL, 'erp_cloud_erp_em_maintenance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance, '删除', NULL, NULL, 'erp_cloud_erp_em_maintenance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_maintenance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保养明细（erp_em_maintenance_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保养明细', '/erp_cloud/other/erp_em_maintenance_item/list', 'erp_em_maintenance_item/index', 'erp_cloud_erp_em_maintenance_item:list', 2, 1, 1, 0);
SET @menu_erp_em_maintenance_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_item, '新增', NULL, NULL, 'erp_cloud_erp_em_maintenance_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_item, '修改', NULL, NULL, 'erp_cloud_erp_em_maintenance_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_item, '删除', NULL, NULL, 'erp_cloud_erp_em_maintenance_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_maintenance_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 保养记录（erp_em_maintenance_record）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '保养记录', '/erp_cloud/other/erp_em_maintenance_record/list', 'erp_em_maintenance_record/index', 'erp_cloud_erp_em_maintenance_record:list', 2, 1, 1, 0);
SET @menu_erp_em_maintenance_record = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_record, '新增', NULL, NULL, 'erp_cloud_erp_em_maintenance_record:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_record, '修改', NULL, NULL, 'erp_cloud_erp_em_maintenance_record:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_maintenance_record, '删除', NULL, NULL, 'erp_cloud_erp_em_maintenance_record:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_maintenance_record, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维修工单（erp_em_repair）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维修工单', '/erp_cloud/other/erp_em_repair/list', 'erp_em_repair/index', 'erp_cloud_erp_em_repair:list', 2, 1, 1, 0);
SET @menu_erp_em_repair = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair, '新增', NULL, NULL, 'erp_cloud_erp_em_repair:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair, '修改', NULL, NULL, 'erp_cloud_erp_em_repair:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair, '删除', NULL, NULL, 'erp_cloud_erp_em_repair:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_repair, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维修明细（erp_em_repair_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维修明细', '/erp_cloud/other/erp_em_repair_item/list', 'erp_em_repair_item/index', 'erp_cloud_erp_em_repair_item:list', 2, 1, 1, 0);
SET @menu_erp_em_repair_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_item, '新增', NULL, NULL, 'erp_cloud_erp_em_repair_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_item, '修改', NULL, NULL, 'erp_cloud_erp_em_repair_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_item, '删除', NULL, NULL, 'erp_cloud_erp_em_repair_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_repair_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维修备件（erp_em_repair_part）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维修备件', '/erp_cloud/other/erp_em_repair_part/list', 'erp_em_repair_part/index', 'erp_cloud_erp_em_repair_part:list', 2, 1, 1, 0);
SET @menu_erp_em_repair_part = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_part, '新增', NULL, NULL, 'erp_cloud_erp_em_repair_part:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_part, '修改', NULL, NULL, 'erp_cloud_erp_em_repair_part:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_repair_part, '删除', NULL, NULL, 'erp_cloud_erp_em_repair_part:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_repair_part, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 故障记录（erp_em_fault）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '故障记录', '/erp_cloud/other/erp_em_fault/list', 'erp_em_fault/index', 'erp_cloud_erp_em_fault:list', 2, 1, 1, 0);
SET @menu_erp_em_fault = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault, '新增', NULL, NULL, 'erp_cloud_erp_em_fault:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault, '修改', NULL, NULL, 'erp_cloud_erp_em_fault:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault, '删除', NULL, NULL, 'erp_cloud_erp_em_fault:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_fault, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 故障统计（erp_em_fault_stat）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '故障统计', '/erp_cloud/other/erp_em_fault_stat/list', 'erp_em_fault_stat/index', 'erp_cloud_erp_em_fault_stat:list', 2, 1, 1, 0);
SET @menu_erp_em_fault_stat = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault_stat, '新增', NULL, NULL, 'erp_cloud_erp_em_fault_stat:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault_stat, '修改', NULL, NULL, 'erp_cloud_erp_em_fault_stat:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_fault_stat, '删除', NULL, NULL, 'erp_cloud_erp_em_fault_stat:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_fault_stat, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 备件档案（erp_em_spare）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '备件档案', '/erp_cloud/other/erp_em_spare/list', 'erp_em_spare/index', 'erp_cloud_erp_em_spare:list', 2, 1, 1, 0);
SET @menu_erp_em_spare = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare, '新增', NULL, NULL, 'erp_cloud_erp_em_spare:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare, '修改', NULL, NULL, 'erp_cloud_erp_em_spare:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare, '删除', NULL, NULL, 'erp_cloud_erp_em_spare:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_spare, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 备件库存（erp_em_spare_stock）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '备件库存', '/erp_cloud/stock/erp_em_spare_stock/list', 'erp_em_spare_stock/index', 'erp_cloud_erp_em_spare_stock:list', 2, 1, 1, 0);
SET @menu_erp_em_spare_stock = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_stock, '新增', NULL, NULL, 'erp_cloud_erp_em_spare_stock:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_stock, '修改', NULL, NULL, 'erp_cloud_erp_em_spare_stock:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_stock, '删除', NULL, NULL, 'erp_cloud_erp_em_spare_stock:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_spare_stock, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 备件领用（erp_em_spare_issue）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '备件领用', '/erp_cloud/other/erp_em_spare_issue/list', 'erp_em_spare_issue/index', 'erp_cloud_erp_em_spare_issue:list', 2, 1, 1, 0);
SET @menu_erp_em_spare_issue = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_issue, '新增', NULL, NULL, 'erp_cloud_erp_em_spare_issue:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_issue, '修改', NULL, NULL, 'erp_cloud_erp_em_spare_issue:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_spare_issue, '删除', NULL, NULL, 'erp_cloud_erp_em_spare_issue:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_spare_issue, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备点检（erp_em_inspection）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备点检', '/erp_cloud/other/erp_em_inspection/list', 'erp_em_inspection/index', 'erp_cloud_erp_em_inspection:list', 2, 1, 1, 0);
SET @menu_erp_em_inspection = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection, '新增', NULL, NULL, 'erp_cloud_erp_em_inspection:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection, '修改', NULL, NULL, 'erp_cloud_erp_em_inspection:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection, '删除', NULL, NULL, 'erp_cloud_erp_em_inspection:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_inspection, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 点检明细（erp_em_inspection_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '点检明细', '/erp_cloud/other/erp_em_inspection_item/list', 'erp_em_inspection_item/index', 'erp_cloud_erp_em_inspection_item:list', 2, 1, 1, 0);
SET @menu_erp_em_inspection_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection_item, '新增', NULL, NULL, 'erp_cloud_erp_em_inspection_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection_item, '修改', NULL, NULL, 'erp_cloud_erp_em_inspection_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_inspection_item, '删除', NULL, NULL, 'erp_cloud_erp_em_inspection_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_inspection_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备校验（erp_em_calibration）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备校验', '/erp_cloud/other/erp_em_calibration/list', 'erp_em_calibration/index', 'erp_cloud_erp_em_calibration:list', 2, 1, 1, 0);
SET @menu_erp_em_calibration = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_calibration, '新增', NULL, NULL, 'erp_cloud_erp_em_calibration:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_calibration, '修改', NULL, NULL, 'erp_cloud_erp_em_calibration:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_calibration, '删除', NULL, NULL, 'erp_cloud_erp_em_calibration:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_calibration, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备仪表（erp_em_meter）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备仪表', '/erp_cloud/other/erp_em_meter/list', 'erp_em_meter/index', 'erp_cloud_erp_em_meter:list', 2, 1, 1, 0);
SET @menu_erp_em_meter = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter, '新增', NULL, NULL, 'erp_cloud_erp_em_meter:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter, '修改', NULL, NULL, 'erp_cloud_erp_em_meter:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter, '删除', NULL, NULL, 'erp_cloud_erp_em_meter:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_meter, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仪表读数（erp_em_meter_reading）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仪表读数', '/erp_cloud/other/erp_em_meter_reading/list', 'erp_em_meter_reading/index', 'erp_cloud_erp_em_meter_reading:list', 2, 1, 1, 0);
SET @menu_erp_em_meter_reading = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter_reading, '新增', NULL, NULL, 'erp_cloud_erp_em_meter_reading:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter_reading, '修改', NULL, NULL, 'erp_cloud_erp_em_meter_reading:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_meter_reading, '删除', NULL, NULL, 'erp_cloud_erp_em_meter_reading:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_meter_reading, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 能耗记录（erp_em_energy）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '能耗记录', '/erp_cloud/other/erp_em_energy/list', 'erp_em_energy/index', 'erp_cloud_erp_em_energy:list', 2, 1, 1, 0);
SET @menu_erp_em_energy = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_energy, '新增', NULL, NULL, 'erp_cloud_erp_em_energy:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_energy, '修改', NULL, NULL, 'erp_cloud_erp_em_energy:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_energy, '删除', NULL, NULL, 'erp_cloud_erp_em_energy:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_energy, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / OEE分析（erp_em_oee）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'OEE分析', '/erp_cloud/other/erp_em_oee/list', 'erp_em_oee/index', 'erp_cloud_erp_em_oee:list', 2, 1, 1, 0);
SET @menu_erp_em_oee = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee, '新增', NULL, NULL, 'erp_cloud_erp_em_oee:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee, '修改', NULL, NULL, 'erp_cloud_erp_em_oee:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee, '删除', NULL, NULL, 'erp_cloud_erp_em_oee:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_oee, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 停机分析（erp_em_downtime）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '停机分析', '/erp_cloud/other/erp_em_downtime/list', 'erp_em_downtime/index', 'erp_cloud_erp_em_downtime:list', 2, 1, 1, 0);
SET @menu_erp_em_downtime = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_downtime, '新增', NULL, NULL, 'erp_cloud_erp_em_downtime:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_downtime, '修改', NULL, NULL, 'erp_cloud_erp_em_downtime:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_downtime, '删除', NULL, NULL, 'erp_cloud_erp_em_downtime:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_downtime, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 设备调拨（erp_em_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '设备调拨', '/erp_cloud/stock/erp_em_transfer/list', 'erp_em_transfer/index', 'erp_cloud_erp_em_transfer:list', 2, 1, 1, 0);
SET @menu_erp_em_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_transfer, '新增', NULL, NULL, 'erp_cloud_erp_em_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_transfer, '修改', NULL, NULL, 'erp_cloud_erp_em_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_transfer, '删除', NULL, NULL, 'erp_cloud_erp_em_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备处置（erp_em_disposal）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备处置', '/erp_cloud/other/erp_em_disposal/list', 'erp_em_disposal/index', 'erp_cloud_erp_em_disposal:list', 2, 1, 1, 0);
SET @menu_erp_em_disposal = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_disposal, '新增', NULL, NULL, 'erp_cloud_erp_em_disposal:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_disposal, '修改', NULL, NULL, 'erp_cloud_erp_em_disposal:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_disposal, '删除', NULL, NULL, 'erp_cloud_erp_em_disposal:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_disposal, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 设备审批（erp_em_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '设备审批', '/erp_cloud/flow/erp_em_approval/list', 'erp_em_approval/index', 'erp_cloud_erp_em_approval:list', 2, 1, 1, 0);
SET @menu_erp_em_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_approval, '新增', NULL, NULL, 'erp_cloud_erp_em_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_approval, '修改', NULL, NULL, 'erp_cloud_erp_em_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_approval, '删除', NULL, NULL, 'erp_cloud_erp_em_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维修服务商（erp_em_vendor）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维修服务商', '/erp_cloud/other/erp_em_vendor/list', 'erp_em_vendor/index', 'erp_cloud_erp_em_vendor:list', 2, 1, 1, 0);
SET @menu_erp_em_vendor = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_vendor, '新增', NULL, NULL, 'erp_cloud_erp_em_vendor:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_vendor, '修改', NULL, NULL, 'erp_cloud_erp_em_vendor:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_vendor, '删除', NULL, NULL, 'erp_cloud_erp_em_vendor:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_vendor, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 维保合同（erp_em_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '维保合同', '/erp_cloud/other/erp_em_contract/list', 'erp_em_contract/index', 'erp_cloud_erp_em_contract:list', 2, 1, 1, 0);
SET @menu_erp_em_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_contract, '新增', NULL, NULL, 'erp_cloud_erp_em_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_contract, '修改', NULL, NULL, 'erp_cloud_erp_em_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_contract, '删除', NULL, NULL, 'erp_cloud_erp_em_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备文档（erp_em_document）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备文档', '/erp_cloud/other/erp_em_document/list', 'erp_em_document/index', 'erp_cloud_erp_em_document:list', 2, 1, 1, 0);
SET @menu_erp_em_document = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_document, '新增', NULL, NULL, 'erp_cloud_erp_em_document:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_document, '修改', NULL, NULL, 'erp_cloud_erp_em_document:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_document, '删除', NULL, NULL, 'erp_cloud_erp_em_document:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_document, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备告警（erp_em_alarm）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备告警', '/erp_cloud/other/erp_em_alarm/list', 'erp_em_alarm/index', 'erp_cloud_erp_em_alarm:list', 2, 1, 1, 0);
SET @menu_erp_em_alarm = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_alarm, '新增', NULL, NULL, 'erp_cloud_erp_em_alarm:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_alarm, '修改', NULL, NULL, 'erp_cloud_erp_em_alarm:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_alarm, '删除', NULL, NULL, 'erp_cloud_erp_em_alarm:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_alarm, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 设备报表（erp_em_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '设备报表', '/erp_cloud/other/erp_em_report/list', 'erp_em_report/index', 'erp_cloud_erp_em_report:list', 2, 1, 1, 0);
SET @menu_erp_em_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_report, '新增', NULL, NULL, 'erp_cloud_erp_em_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_report, '修改', NULL, NULL, 'erp_cloud_erp_em_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_report, '删除', NULL, NULL, 'erp_cloud_erp_em_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / OEE明细（erp_em_oee_detail）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'OEE明细', '/erp_cloud/other/erp_em_oee_detail/list', 'erp_em_oee_detail/index', 'erp_cloud_erp_em_oee_detail:list', 2, 1, 1, 0);
SET @menu_erp_em_oee_detail = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee_detail, '新增', NULL, NULL, 'erp_cloud_erp_em_oee_detail:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee_detail, '修改', NULL, NULL, 'erp_cloud_erp_em_oee_detail:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_em_oee_detail, '删除', NULL, NULL, 'erp_cloud_erp_em_oee_detail:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_em_oee_detail, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工档案（erp_hr_employee）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工档案', '/erp_cloud/other/erp_hr_employee/list', 'erp_hr_employee/index', 'erp_cloud_erp_hr_employee:list', 2, 1, 1, 0);
SET @menu_erp_hr_employee = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee, '新增', NULL, NULL, 'erp_cloud_erp_hr_employee:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee, '修改', NULL, NULL, 'erp_cloud_erp_hr_employee:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee, '删除', NULL, NULL, 'erp_cloud_erp_hr_employee:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_employee, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工明细（erp_hr_employee_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工明细', '/erp_cloud/other/erp_hr_employee_item/list', 'erp_hr_employee_item/index', 'erp_cloud_erp_hr_employee_item:list', 2, 1, 1, 0);
SET @menu_erp_hr_employee_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_item, '新增', NULL, NULL, 'erp_cloud_erp_hr_employee_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_item, '修改', NULL, NULL, 'erp_cloud_erp_hr_employee_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_item, '删除', NULL, NULL, 'erp_cloud_erp_hr_employee_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_employee_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 部门档案（erp_hr_department）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '部门档案', '/erp_cloud/other/erp_hr_department/list', 'erp_hr_department/index', 'erp_cloud_erp_hr_department:list', 2, 1, 1, 0);
SET @menu_erp_hr_department = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_department, '新增', NULL, NULL, 'erp_cloud_erp_hr_department:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_department, '修改', NULL, NULL, 'erp_cloud_erp_hr_department:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_department, '删除', NULL, NULL, 'erp_cloud_erp_hr_department:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_department, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 职位档案（erp_hr_position）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '职位档案', '/erp_cloud/other/erp_hr_position/list', 'erp_hr_position/index', 'erp_cloud_erp_hr_position:list', 2, 1, 1, 0);
SET @menu_erp_hr_position = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_position, '新增', NULL, NULL, 'erp_cloud_erp_hr_position:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_position, '修改', NULL, NULL, 'erp_cloud_erp_hr_position:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_position, '删除', NULL, NULL, 'erp_cloud_erp_hr_position:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_position, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 岗位档案（erp_hr_job）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '岗位档案', '/erp_cloud/other/erp_hr_job/list', 'erp_hr_job/index', 'erp_cloud_erp_hr_job:list', 2, 1, 1, 0);
SET @menu_erp_hr_job = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_job, '新增', NULL, NULL, 'erp_cloud_erp_hr_job:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_job, '修改', NULL, NULL, 'erp_cloud_erp_hr_job:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_job, '删除', NULL, NULL, 'erp_cloud_erp_hr_job:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_job, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 职级档案（erp_hr_grade）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '职级档案', '/erp_cloud/other/erp_hr_grade/list', 'erp_hr_grade/index', 'erp_cloud_erp_hr_grade:list', 2, 1, 1, 0);
SET @menu_erp_hr_grade = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_grade, '新增', NULL, NULL, 'erp_cloud_erp_hr_grade:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_grade, '修改', NULL, NULL, 'erp_cloud_erp_hr_grade:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_grade, '删除', NULL, NULL, 'erp_cloud_erp_hr_grade:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_grade, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 劳动合同（erp_hr_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '劳动合同', '/erp_cloud/other/erp_hr_contract/list', 'erp_hr_contract/index', 'erp_cloud_erp_hr_contract:list', 2, 1, 1, 0);
SET @menu_erp_hr_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract, '新增', NULL, NULL, 'erp_cloud_erp_hr_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract, '修改', NULL, NULL, 'erp_cloud_erp_hr_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract, '删除', NULL, NULL, 'erp_cloud_erp_hr_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合同续签（erp_hr_contract_renew）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合同续签', '/erp_cloud/other/erp_hr_contract_renew/list', 'erp_hr_contract_renew/index', 'erp_cloud_erp_hr_contract_renew:list', 2, 1, 1, 0);
SET @menu_erp_hr_contract_renew = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract_renew, '新增', NULL, NULL, 'erp_cloud_erp_hr_contract_renew:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract_renew, '修改', NULL, NULL, 'erp_cloud_erp_hr_contract_renew:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_contract_renew, '删除', NULL, NULL, 'erp_cloud_erp_hr_contract_renew:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_contract_renew, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 入职登记（erp_hr_onboard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '入职登记', '/erp_cloud/other/erp_hr_onboard/list', 'erp_hr_onboard/index', 'erp_cloud_erp_hr_onboard:list', 2, 1, 1, 0);
SET @menu_erp_hr_onboard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_onboard, '新增', NULL, NULL, 'erp_cloud_erp_hr_onboard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_onboard, '修改', NULL, NULL, 'erp_cloud_erp_hr_onboard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_onboard, '删除', NULL, NULL, 'erp_cloud_erp_hr_onboard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_onboard, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 离职登记（erp_hr_offboard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '离职登记', '/erp_cloud/other/erp_hr_offboard/list', 'erp_hr_offboard/index', 'erp_cloud_erp_hr_offboard:list', 2, 1, 1, 0);
SET @menu_erp_hr_offboard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offboard, '新增', NULL, NULL, 'erp_cloud_erp_hr_offboard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offboard, '修改', NULL, NULL, 'erp_cloud_erp_hr_offboard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offboard, '删除', NULL, NULL, 'erp_cloud_erp_hr_offboard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_offboard, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 异动调岗（erp_hr_transfer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '异动调岗', '/erp_cloud/other/erp_hr_transfer/list', 'erp_hr_transfer/index', 'erp_cloud_erp_hr_transfer:list', 2, 1, 1, 0);
SET @menu_erp_hr_transfer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_transfer, '新增', NULL, NULL, 'erp_cloud_erp_hr_transfer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_transfer, '修改', NULL, NULL, 'erp_cloud_erp_hr_transfer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_transfer, '删除', NULL, NULL, 'erp_cloud_erp_hr_transfer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_transfer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 考勤记录（erp_hr_attendance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '考勤记录', '/erp_cloud/other/erp_hr_attendance/list', 'erp_hr_attendance/index', 'erp_cloud_erp_hr_attendance:list', 2, 1, 1, 0);
SET @menu_erp_hr_attendance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance, '新增', NULL, NULL, 'erp_cloud_erp_hr_attendance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance, '修改', NULL, NULL, 'erp_cloud_erp_hr_attendance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance, '删除', NULL, NULL, 'erp_cloud_erp_hr_attendance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_attendance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 考勤汇总（erp_hr_attendance_summary）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '考勤汇总', '/erp_cloud/other/erp_hr_attendance_summary/list', 'erp_hr_attendance_summary/index', 'erp_cloud_erp_hr_attendance_summary:list', 2, 1, 1, 0);
SET @menu_erp_hr_attendance_summary = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_summary, '新增', NULL, NULL, 'erp_cloud_erp_hr_attendance_summary:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_summary, '修改', NULL, NULL, 'erp_cloud_erp_hr_attendance_summary:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_summary, '删除', NULL, NULL, 'erp_cloud_erp_hr_attendance_summary:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_attendance_summary, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 请假单（erp_hr_leave）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '请假单', '/erp_cloud/other/erp_hr_leave/list', 'erp_hr_leave/index', 'erp_cloud_erp_hr_leave:list', 2, 1, 1, 0);
SET @menu_erp_hr_leave = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave, '新增', NULL, NULL, 'erp_cloud_erp_hr_leave:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave, '修改', NULL, NULL, 'erp_cloud_erp_hr_leave:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave, '删除', NULL, NULL, 'erp_cloud_erp_hr_leave:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_leave, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 假期类型（erp_hr_leave_type）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '假期类型', '/erp_cloud/base/erp_hr_leave_type/list', 'erp_hr_leave_type/index', 'erp_cloud_erp_hr_leave_type:list', 2, 1, 1, 0);
SET @menu_erp_hr_leave_type = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave_type, '新增', NULL, NULL, 'erp_cloud_erp_hr_leave_type:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave_type, '修改', NULL, NULL, 'erp_cloud_erp_hr_leave_type:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_leave_type, '删除', NULL, NULL, 'erp_cloud_erp_hr_leave_type:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_leave_type, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 加班单（erp_hr_overtime）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '加班单', '/erp_cloud/other/erp_hr_overtime/list', 'erp_hr_overtime/index', 'erp_cloud_erp_hr_overtime:list', 2, 1, 1, 0);
SET @menu_erp_hr_overtime = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_overtime, '新增', NULL, NULL, 'erp_cloud_erp_hr_overtime:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_overtime, '修改', NULL, NULL, 'erp_cloud_erp_hr_overtime:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_overtime, '删除', NULL, NULL, 'erp_cloud_erp_hr_overtime:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_overtime, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 出差单（erp_hr_trip）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '出差单', '/erp_cloud/other/erp_hr_trip/list', 'erp_hr_trip/index', 'erp_cloud_erp_hr_trip:list', 2, 1, 1, 0);
SET @menu_erp_hr_trip = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_trip, '新增', NULL, NULL, 'erp_cloud_erp_hr_trip:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_trip, '修改', NULL, NULL, 'erp_cloud_erp_hr_trip:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_trip, '删除', NULL, NULL, 'erp_cloud_erp_hr_trip:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_trip, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 排班表（erp_hr_schedule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '排班表', '/erp_cloud/other/erp_hr_schedule/list', 'erp_hr_schedule/index', 'erp_cloud_erp_hr_schedule:list', 2, 1, 1, 0);
SET @menu_erp_hr_schedule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_schedule, '新增', NULL, NULL, 'erp_cloud_erp_hr_schedule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_schedule, '修改', NULL, NULL, 'erp_cloud_erp_hr_schedule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_schedule, '删除', NULL, NULL, 'erp_cloud_erp_hr_schedule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_schedule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 班次档案（erp_hr_shift）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '班次档案', '/erp_cloud/other/erp_hr_shift/list', 'erp_hr_shift/index', 'erp_cloud_erp_hr_shift:list', 2, 1, 1, 0);
SET @menu_erp_hr_shift = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_shift, '新增', NULL, NULL, 'erp_cloud_erp_hr_shift:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_shift, '修改', NULL, NULL, 'erp_cloud_erp_hr_shift:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_shift, '删除', NULL, NULL, 'erp_cloud_erp_hr_shift:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_shift, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工资单（erp_hr_payroll）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工资单', '/erp_cloud/other/erp_hr_payroll/list', 'erp_hr_payroll/index', 'erp_cloud_erp_hr_payroll:list', 2, 1, 1, 0);
SET @menu_erp_hr_payroll = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll, '新增', NULL, NULL, 'erp_cloud_erp_hr_payroll:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll, '修改', NULL, NULL, 'erp_cloud_erp_hr_payroll:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll, '删除', NULL, NULL, 'erp_cloud_erp_hr_payroll:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_payroll, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工资明细（erp_hr_payroll_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工资明细', '/erp_cloud/other/erp_hr_payroll_item/list', 'erp_hr_payroll_item/index', 'erp_cloud_erp_hr_payroll_item:list', 2, 1, 1, 0);
SET @menu_erp_hr_payroll_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_item, '新增', NULL, NULL, 'erp_cloud_erp_hr_payroll_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_item, '修改', NULL, NULL, 'erp_cloud_erp_hr_payroll_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_item, '删除', NULL, NULL, 'erp_cloud_erp_hr_payroll_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_payroll_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 薪资标准（erp_hr_salary）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '薪资标准', '/erp_cloud/other/erp_hr_salary/list', 'erp_hr_salary/index', 'erp_cloud_erp_hr_salary:list', 2, 1, 1, 0);
SET @menu_erp_hr_salary = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary, '新增', NULL, NULL, 'erp_cloud_erp_hr_salary:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary, '修改', NULL, NULL, 'erp_cloud_erp_hr_salary:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary, '删除', NULL, NULL, 'erp_cloud_erp_hr_salary:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_salary, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 调薪记录（erp_hr_salary_change）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '调薪记录', '/erp_cloud/other/erp_hr_salary_change/list', 'erp_hr_salary_change/index', 'erp_cloud_erp_hr_salary_change:list', 2, 1, 1, 0);
SET @menu_erp_hr_salary_change = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary_change, '新增', NULL, NULL, 'erp_cloud_erp_hr_salary_change:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary_change, '修改', NULL, NULL, 'erp_cloud_erp_hr_salary_change:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_salary_change, '删除', NULL, NULL, 'erp_cloud_erp_hr_salary_change:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_salary_change, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 奖金发放（erp_hr_bonus）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '奖金发放', '/erp_cloud/other/erp_hr_bonus/list', 'erp_hr_bonus/index', 'erp_cloud_erp_hr_bonus:list', 2, 1, 1, 0);
SET @menu_erp_hr_bonus = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_bonus, '新增', NULL, NULL, 'erp_cloud_erp_hr_bonus:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_bonus, '修改', NULL, NULL, 'erp_cloud_erp_hr_bonus:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_bonus, '删除', NULL, NULL, 'erp_cloud_erp_hr_bonus:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_bonus, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 社保公积金（erp_hr_social）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '社保公积金', '/erp_cloud/other/erp_hr_social/list', 'erp_hr_social/index', 'erp_cloud_erp_hr_social:list', 2, 1, 1, 0);
SET @menu_erp_hr_social = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_social, '新增', NULL, NULL, 'erp_cloud_erp_hr_social:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_social, '修改', NULL, NULL, 'erp_cloud_erp_hr_social:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_social, '删除', NULL, NULL, 'erp_cloud_erp_hr_social:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_social, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 个税申报（erp_hr_tax）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '个税申报', '/erp_cloud/other/erp_hr_tax/list', 'erp_hr_tax/index', 'erp_cloud_erp_hr_tax:list', 2, 1, 1, 0);
SET @menu_erp_hr_tax = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_tax, '新增', NULL, NULL, 'erp_cloud_erp_hr_tax:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_tax, '修改', NULL, NULL, 'erp_cloud_erp_hr_tax:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_tax, '删除', NULL, NULL, 'erp_cloud_erp_hr_tax:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_tax, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 费用报销（erp_hr_expense）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '费用报销', '/erp_cloud/charge/erp_hr_expense/list', 'erp_hr_expense/index', 'erp_cloud_erp_hr_expense:list', 2, 1, 1, 0);
SET @menu_erp_hr_expense = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense, '新增', NULL, NULL, 'erp_cloud_erp_hr_expense:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense, '修改', NULL, NULL, 'erp_cloud_erp_hr_expense:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense, '删除', NULL, NULL, 'erp_cloud_erp_hr_expense:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_expense, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报销明细（erp_hr_expense_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报销明细', '/erp_cloud/other/erp_hr_expense_item/list', 'erp_hr_expense_item/index', 'erp_cloud_erp_hr_expense_item:list', 2, 1, 1, 0);
SET @menu_erp_hr_expense_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense_item, '新增', NULL, NULL, 'erp_cloud_erp_hr_expense_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense_item, '修改', NULL, NULL, 'erp_cloud_erp_hr_expense_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_expense_item, '删除', NULL, NULL, 'erp_cloud_erp_hr_expense_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_expense_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工借款（erp_hr_advance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工借款', '/erp_cloud/other/erp_hr_advance/list', 'erp_hr_advance/index', 'erp_cloud_erp_hr_advance:list', 2, 1, 1, 0);
SET @menu_erp_hr_advance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_advance, '新增', NULL, NULL, 'erp_cloud_erp_hr_advance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_advance, '修改', NULL, NULL, 'erp_cloud_erp_hr_advance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_advance, '删除', NULL, NULL, 'erp_cloud_erp_hr_advance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_advance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 招聘需求（erp_hr_recruit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '招聘需求', '/erp_cloud/other/erp_hr_recruit/list', 'erp_hr_recruit/index', 'erp_cloud_erp_hr_recruit:list', 2, 1, 1, 0);
SET @menu_erp_hr_recruit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_recruit, '新增', NULL, NULL, 'erp_cloud_erp_hr_recruit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_recruit, '修改', NULL, NULL, 'erp_cloud_erp_hr_recruit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_recruit, '删除', NULL, NULL, 'erp_cloud_erp_hr_recruit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_recruit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 候选人（erp_hr_candidate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '候选人', '/erp_cloud/other/erp_hr_candidate/list', 'erp_hr_candidate/index', 'erp_cloud_erp_hr_candidate:list', 2, 1, 1, 0);
SET @menu_erp_hr_candidate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_candidate, '新增', NULL, NULL, 'erp_cloud_erp_hr_candidate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_candidate, '修改', NULL, NULL, 'erp_cloud_erp_hr_candidate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_candidate, '删除', NULL, NULL, 'erp_cloud_erp_hr_candidate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_candidate, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 面试记录（erp_hr_interview）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '面试记录', '/erp_cloud/other/erp_hr_interview/list', 'erp_hr_interview/index', 'erp_cloud_erp_hr_interview:list', 2, 1, 1, 0);
SET @menu_erp_hr_interview = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_interview, '新增', NULL, NULL, 'erp_cloud_erp_hr_interview:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_interview, '修改', NULL, NULL, 'erp_cloud_erp_hr_interview:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_interview, '删除', NULL, NULL, 'erp_cloud_erp_hr_interview:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_interview, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 录用通知（erp_hr_offer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '录用通知', '/erp_cloud/other/erp_hr_offer/list', 'erp_hr_offer/index', 'erp_cloud_erp_hr_offer:list', 2, 1, 1, 0);
SET @menu_erp_hr_offer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offer, '新增', NULL, NULL, 'erp_cloud_erp_hr_offer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offer, '修改', NULL, NULL, 'erp_cloud_erp_hr_offer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_offer, '删除', NULL, NULL, 'erp_cloud_erp_hr_offer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_offer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 培训计划（erp_hr_training）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '培训计划', '/erp_cloud/other/erp_hr_training/list', 'erp_hr_training/index', 'erp_cloud_erp_hr_training:list', 2, 1, 1, 0);
SET @menu_erp_hr_training = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training, '新增', NULL, NULL, 'erp_cloud_erp_hr_training:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training, '修改', NULL, NULL, 'erp_cloud_erp_hr_training:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training, '删除', NULL, NULL, 'erp_cloud_erp_hr_training:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_training, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 培训记录（erp_hr_training_record）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '培训记录', '/erp_cloud/other/erp_hr_training_record/list', 'erp_hr_training_record/index', 'erp_cloud_erp_hr_training_record:list', 2, 1, 1, 0);
SET @menu_erp_hr_training_record = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training_record, '新增', NULL, NULL, 'erp_cloud_erp_hr_training_record:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training_record, '修改', NULL, NULL, 'erp_cloud_erp_hr_training_record:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_training_record, '删除', NULL, NULL, 'erp_cloud_erp_hr_training_record:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_training_record, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 绩效考核（erp_hr_performance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '绩效考核', '/erp_cloud/other/erp_hr_performance/list', 'erp_hr_performance/index', 'erp_cloud_erp_hr_performance:list', 2, 1, 1, 0);
SET @menu_erp_hr_performance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance, '新增', NULL, NULL, 'erp_cloud_erp_hr_performance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance, '修改', NULL, NULL, 'erp_cloud_erp_hr_performance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance, '删除', NULL, NULL, 'erp_cloud_erp_hr_performance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_performance, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 考核明细（erp_hr_performance_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '考核明细', '/erp_cloud/other/erp_hr_performance_item/list', 'erp_hr_performance_item/index', 'erp_cloud_erp_hr_performance_item:list', 2, 1, 1, 0);
SET @menu_erp_hr_performance_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance_item, '新增', NULL, NULL, 'erp_cloud_erp_hr_performance_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance_item, '修改', NULL, NULL, 'erp_cloud_erp_hr_performance_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_performance_item, '删除', NULL, NULL, 'erp_cloud_erp_hr_performance_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_performance_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工评估（erp_hr_eval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工评估', '/erp_cloud/other/erp_hr_eval/list', 'erp_hr_eval/index', 'erp_cloud_erp_hr_eval:list', 2, 1, 1, 0);
SET @menu_erp_hr_eval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_eval, '新增', NULL, NULL, 'erp_cloud_erp_hr_eval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_eval, '修改', NULL, NULL, 'erp_cloud_erp_hr_eval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_eval, '删除', NULL, NULL, 'erp_cloud_erp_hr_eval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_eval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 奖惩记录（erp_hr_reward）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '奖惩记录', '/erp_cloud/other/erp_hr_reward/list', 'erp_hr_reward/index', 'erp_cloud_erp_hr_reward:list', 2, 1, 1, 0);
SET @menu_erp_hr_reward = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_reward, '新增', NULL, NULL, 'erp_cloud_erp_hr_reward:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_reward, '修改', NULL, NULL, 'erp_cloud_erp_hr_reward:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_reward, '删除', NULL, NULL, 'erp_cloud_erp_hr_reward:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_reward, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工证书（erp_hr_certificate）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工证书', '/erp_cloud/other/erp_hr_certificate/list', 'erp_hr_certificate/index', 'erp_cloud_erp_hr_certificate:list', 2, 1, 1, 0);
SET @menu_erp_hr_certificate = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_certificate, '新增', NULL, NULL, 'erp_cloud_erp_hr_certificate:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_certificate, '修改', NULL, NULL, 'erp_cloud_erp_hr_certificate:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_certificate, '删除', NULL, NULL, 'erp_cloud_erp_hr_certificate:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_certificate, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 人事档案（erp_hr_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '人事档案', '/erp_cloud/other/erp_hr_archive/list', 'erp_hr_archive/index', 'erp_cloud_erp_hr_archive:list', 2, 1, 1, 0);
SET @menu_erp_hr_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_archive, '新增', NULL, NULL, 'erp_cloud_erp_hr_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_archive, '修改', NULL, NULL, 'erp_cloud_erp_hr_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_archive, '删除', NULL, NULL, 'erp_cloud_erp_hr_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 人事审批（erp_hr_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '人事审批', '/erp_cloud/flow/erp_hr_approval/list', 'erp_hr_approval/index', 'erp_cloud_erp_hr_approval:list', 2, 1, 1, 0);
SET @menu_erp_hr_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_approval, '新增', NULL, NULL, 'erp_cloud_erp_hr_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_approval, '修改', NULL, NULL, 'erp_cloud_erp_hr_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_approval, '删除', NULL, NULL, 'erp_cloud_erp_hr_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 人事报表（erp_hr_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '人事报表', '/erp_cloud/other/erp_hr_report/list', 'erp_hr_report/index', 'erp_cloud_erp_hr_report:list', 2, 1, 1, 0);
SET @menu_erp_hr_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_report, '新增', NULL, NULL, 'erp_cloud_erp_hr_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_report, '修改', NULL, NULL, 'erp_cloud_erp_hr_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_report, '删除', NULL, NULL, 'erp_cloud_erp_hr_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 编制管理（erp_hr_headcount）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '编制管理', '/erp_cloud/other/erp_hr_headcount/list', 'erp_hr_headcount/index', 'erp_cloud_erp_hr_headcount:list', 2, 1, 1, 0);
SET @menu_erp_hr_headcount = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_headcount, '新增', NULL, NULL, 'erp_cloud_erp_hr_headcount:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_headcount, '修改', NULL, NULL, 'erp_cloud_erp_hr_headcount:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_headcount, '删除', NULL, NULL, 'erp_cloud_erp_hr_headcount:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_headcount, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 人力成本（erp_hr_cost）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '人力成本', '/erp_cloud/charge/erp_hr_cost/list', 'erp_hr_cost/index', 'erp_cloud_erp_hr_cost:list', 2, 1, 1, 0);
SET @menu_erp_hr_cost = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_cost, '新增', NULL, NULL, 'erp_cloud_erp_hr_cost:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_cost, '修改', NULL, NULL, 'erp_cloud_erp_hr_cost:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_cost, '删除', NULL, NULL, 'erp_cloud_erp_hr_cost:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_cost, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 组织架构图（erp_hr_org_chart）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '组织架构图', '/erp_cloud/other/erp_hr_org_chart/list', 'erp_hr_org_chart/index', 'erp_cloud_erp_hr_org_chart:list', 2, 1, 1, 0);
SET @menu_erp_hr_org_chart = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_org_chart, '新增', NULL, NULL, 'erp_cloud_erp_hr_org_chart:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_org_chart, '修改', NULL, NULL, 'erp_cloud_erp_hr_org_chart:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_org_chart, '删除', NULL, NULL, 'erp_cloud_erp_hr_org_chart:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_org_chart, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 人事公告（erp_hr_announcement）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '人事公告', '/erp_cloud/other/erp_hr_announcement/list', 'erp_hr_announcement/index', 'erp_cloud_erp_hr_announcement:list', 2, 1, 1, 0);
SET @menu_erp_hr_announcement = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_announcement, '新增', NULL, NULL, 'erp_cloud_erp_hr_announcement:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_announcement, '修改', NULL, NULL, 'erp_cloud_erp_hr_announcement:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_announcement, '删除', NULL, NULL, 'erp_cloud_erp_hr_announcement:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_announcement, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 员工银行账户（erp_hr_employee_bank）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '员工银行账户', '/erp_cloud/other/erp_hr_employee_bank/list', 'erp_hr_employee_bank/index', 'erp_cloud_erp_hr_employee_bank:list', 2, 1, 1, 0);
SET @menu_erp_hr_employee_bank = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_bank, '新增', NULL, NULL, 'erp_cloud_erp_hr_employee_bank:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_bank, '修改', NULL, NULL, 'erp_cloud_erp_hr_employee_bank:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_employee_bank, '删除', NULL, NULL, 'erp_cloud_erp_hr_employee_bank:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_employee_bank, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 考勤设备（erp_hr_attendance_device）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '考勤设备', '/erp_cloud/other/erp_hr_attendance_device/list', 'erp_hr_attendance_device/index', 'erp_cloud_erp_hr_attendance_device:list', 2, 1, 1, 0);
SET @menu_erp_hr_attendance_device = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_device, '新增', NULL, NULL, 'erp_cloud_erp_hr_attendance_device:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_device, '修改', NULL, NULL, 'erp_cloud_erp_hr_attendance_device:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_attendance_device, '删除', NULL, NULL, 'erp_cloud_erp_hr_attendance_device:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_attendance_device, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 工资批次（erp_hr_payroll_batch）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '工资批次', '/erp_cloud/product/erp_hr_payroll_batch/list', 'erp_hr_payroll_batch/index', 'erp_cloud_erp_hr_payroll_batch:list', 2, 1, 1, 0);
SET @menu_erp_hr_payroll_batch = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_batch, '新增', NULL, NULL, 'erp_cloud_erp_hr_payroll_batch:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_batch, '修改', NULL, NULL, 'erp_cloud_erp_hr_payroll_batch:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_hr_payroll_batch, '删除', NULL, NULL, 'erp_cloud_erp_hr_payroll_batch:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_hr_payroll_batch, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售线索（erp_crm_lead）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售线索', '/erp_cloud/other/erp_crm_lead/list', 'erp_crm_lead/index', 'erp_cloud_erp_crm_lead:list', 2, 1, 1, 0);
SET @menu_erp_crm_lead = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead, '新增', NULL, NULL, 'erp_cloud_erp_crm_lead:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead, '修改', NULL, NULL, 'erp_cloud_erp_crm_lead:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead, '删除', NULL, NULL, 'erp_cloud_erp_crm_lead:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_lead, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 线索分配（erp_crm_lead_assign）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '线索分配', '/erp_cloud/other/erp_crm_lead_assign/list', 'erp_crm_lead_assign/index', 'erp_cloud_erp_crm_lead_assign:list', 2, 1, 1, 0);
SET @menu_erp_crm_lead_assign = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_assign, '新增', NULL, NULL, 'erp_cloud_erp_crm_lead_assign:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_assign, '修改', NULL, NULL, 'erp_cloud_erp_crm_lead_assign:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_assign, '删除', NULL, NULL, 'erp_cloud_erp_crm_lead_assign:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_lead_assign, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 商机（erp_crm_opportunity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '商机', '/erp_cloud/base/erp_crm_opportunity/list', 'erp_crm_opportunity/index', 'erp_cloud_erp_crm_opportunity:list', 2, 1, 1, 0);
SET @menu_erp_crm_opportunity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity, '新增', NULL, NULL, 'erp_cloud_erp_crm_opportunity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity, '修改', NULL, NULL, 'erp_cloud_erp_crm_opportunity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity, '删除', NULL, NULL, 'erp_cloud_erp_crm_opportunity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_opportunity, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 商机明细（erp_crm_opportunity_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '商机明细', '/erp_cloud/base/erp_crm_opportunity_item/list', 'erp_crm_opportunity_item/index', 'erp_cloud_erp_crm_opportunity_item:list', 2, 1, 1, 0);
SET @menu_erp_crm_opportunity_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity_item, '新增', NULL, NULL, 'erp_cloud_erp_crm_opportunity_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity_item, '修改', NULL, NULL, 'erp_cloud_erp_crm_opportunity_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_opportunity_item, '删除', NULL, NULL, 'erp_cloud_erp_crm_opportunity_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_opportunity_item, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 销售阶段（erp_crm_stage）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '销售阶段', '/erp_cloud/base/erp_crm_stage/list', 'erp_crm_stage/index', 'erp_cloud_erp_crm_stage:list', 2, 1, 1, 0);
SET @menu_erp_crm_stage = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_stage, '新增', NULL, NULL, 'erp_cloud_erp_crm_stage:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_stage, '修改', NULL, NULL, 'erp_cloud_erp_crm_stage:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_stage, '删除', NULL, NULL, 'erp_cloud_erp_crm_stage:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_stage, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 跟进活动（erp_crm_activity）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '跟进活动', '/erp_cloud/other/erp_crm_activity/list', 'erp_crm_activity/index', 'erp_cloud_erp_crm_activity:list', 2, 1, 1, 0);
SET @menu_erp_crm_activity = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_activity, '新增', NULL, NULL, 'erp_cloud_erp_crm_activity:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_activity, '修改', NULL, NULL, 'erp_cloud_erp_crm_activity:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_activity, '删除', NULL, NULL, 'erp_cloud_erp_crm_activity:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_activity, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 电话记录（erp_crm_call）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '电话记录', '/erp_cloud/other/erp_crm_call/list', 'erp_crm_call/index', 'erp_cloud_erp_crm_call:list', 2, 1, 1, 0);
SET @menu_erp_crm_call = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_call, '新增', NULL, NULL, 'erp_cloud_erp_crm_call:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_call, '修改', NULL, NULL, 'erp_cloud_erp_crm_call:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_call, '删除', NULL, NULL, 'erp_cloud_erp_crm_call:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_call, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 拜访记录（erp_crm_visit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '拜访记录', '/erp_cloud/other/erp_crm_visit/list', 'erp_crm_visit/index', 'erp_cloud_erp_crm_visit:list', 2, 1, 1, 0);
SET @menu_erp_crm_visit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_visit, '新增', NULL, NULL, 'erp_cloud_erp_crm_visit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_visit, '修改', NULL, NULL, 'erp_cloud_erp_crm_visit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_visit, '删除', NULL, NULL, 'erp_cloud_erp_crm_visit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_visit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 邮件记录（erp_crm_email）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '邮件记录', '/erp_cloud/other/erp_crm_email/list', 'erp_crm_email/index', 'erp_cloud_erp_crm_email:list', 2, 1, 1, 0);
SET @menu_erp_crm_email = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_email, '新增', NULL, NULL, 'erp_cloud_erp_crm_email:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_email, '修改', NULL, NULL, 'erp_cloud_erp_crm_email:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_email, '删除', NULL, NULL, 'erp_cloud_erp_crm_email:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_email, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户任务（erp_crm_task）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户任务', '/erp_cloud/customer/erp_crm_task/list', 'erp_crm_task/index', 'erp_cloud_erp_crm_task:list', 2, 1, 1, 0);
SET @menu_erp_crm_task = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_task, '新增', NULL, NULL, 'erp_cloud_erp_crm_task:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_task, '修改', NULL, NULL, 'erp_cloud_erp_crm_task:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_task, '删除', NULL, NULL, 'erp_cloud_erp_crm_task:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_task, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户联系人（erp_crm_contact）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户联系人', '/erp_cloud/customer/erp_crm_contact/list', 'erp_crm_contact/index', 'erp_cloud_erp_crm_contact:list', 2, 1, 1, 0);
SET @menu_erp_crm_contact = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact, '新增', NULL, NULL, 'erp_cloud_erp_crm_contact:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact, '修改', NULL, NULL, 'erp_cloud_erp_crm_contact:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact, '删除', NULL, NULL, 'erp_cloud_erp_crm_contact:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_contact, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户账户（erp_crm_account）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户账户', '/erp_cloud/customer/erp_crm_account/list', 'erp_crm_account/index', 'erp_cloud_erp_crm_account:list', 2, 1, 1, 0);
SET @menu_erp_crm_account = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_account, '新增', NULL, NULL, 'erp_cloud_erp_crm_account:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_account, '修改', NULL, NULL, 'erp_cloud_erp_crm_account:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_account, '删除', NULL, NULL, 'erp_cloud_erp_crm_account:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_account, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户合同（erp_crm_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户合同', '/erp_cloud/customer/erp_crm_contract/list', 'erp_crm_contract/index', 'erp_cloud_erp_crm_contract:list', 2, 1, 1, 0);
SET @menu_erp_crm_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contract, '新增', NULL, NULL, 'erp_cloud_erp_crm_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contract, '修改', NULL, NULL, 'erp_cloud_erp_crm_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contract, '删除', NULL, NULL, 'erp_cloud_erp_crm_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户报价（erp_crm_quote）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户报价', '/erp_cloud/customer/erp_crm_quote/list', 'erp_crm_quote/index', 'erp_cloud_erp_crm_quote:list', 2, 1, 1, 0);
SET @menu_erp_crm_quote = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_quote, '新增', NULL, NULL, 'erp_cloud_erp_crm_quote:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_quote, '修改', NULL, NULL, 'erp_cloud_erp_crm_quote:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_quote, '删除', NULL, NULL, 'erp_cloud_erp_crm_quote:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_quote, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户订单（erp_crm_order）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户订单', '/erp_cloud/customer/erp_crm_order/list', 'erp_crm_order/index', 'erp_cloud_erp_crm_order:list', 2, 1, 1, 0);
SET @menu_erp_crm_order = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_order, '新增', NULL, NULL, 'erp_cloud_erp_crm_order:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_order, '修改', NULL, NULL, 'erp_cloud_erp_crm_order:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_order, '删除', NULL, NULL, 'erp_cloud_erp_crm_order:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_order, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 营销活动（erp_crm_campaign）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '营销活动', '/erp_cloud/other/erp_crm_campaign/list', 'erp_crm_campaign/index', 'erp_cloud_erp_crm_campaign:list', 2, 1, 1, 0);
SET @menu_erp_crm_campaign = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign, '新增', NULL, NULL, 'erp_cloud_erp_crm_campaign:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign, '修改', NULL, NULL, 'erp_cloud_erp_crm_campaign:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign, '删除', NULL, NULL, 'erp_cloud_erp_crm_campaign:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_campaign, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 活动明细（erp_crm_campaign_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '活动明细', '/erp_cloud/other/erp_crm_campaign_item/list', 'erp_crm_campaign_item/index', 'erp_cloud_erp_crm_campaign_item:list', 2, 1, 1, 0);
SET @menu_erp_crm_campaign_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign_item, '新增', NULL, NULL, 'erp_cloud_erp_crm_campaign_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign_item, '修改', NULL, NULL, 'erp_cloud_erp_crm_campaign_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_campaign_item, '删除', NULL, NULL, 'erp_cloud_erp_crm_campaign_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_campaign_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 营销目标（erp_crm_target）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '营销目标', '/erp_cloud/other/erp_crm_target/list', 'erp_crm_target/index', 'erp_cloud_erp_crm_target:list', 2, 1, 1, 0);
SET @menu_erp_crm_target = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_target, '新增', NULL, NULL, 'erp_cloud_erp_crm_target:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_target, '修改', NULL, NULL, 'erp_cloud_erp_crm_target:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_target, '删除', NULL, NULL, 'erp_cloud_erp_crm_target:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_target, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 获客渠道（erp_crm_channel）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '获客渠道', '/erp_cloud/other/erp_crm_channel/list', 'erp_crm_channel/index', 'erp_cloud_erp_crm_channel:list', 2, 1, 1, 0);
SET @menu_erp_crm_channel = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_channel, '新增', NULL, NULL, 'erp_cloud_erp_crm_channel:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_channel, '修改', NULL, NULL, 'erp_cloud_erp_crm_channel:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_channel, '删除', NULL, NULL, 'erp_cloud_erp_crm_channel:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_channel, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 线索来源（erp_crm_source）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '线索来源', '/erp_cloud/other/erp_crm_source/list', 'erp_crm_source/index', 'erp_cloud_erp_crm_source:list', 2, 1, 1, 0);
SET @menu_erp_crm_source = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_source, '新增', NULL, NULL, 'erp_cloud_erp_crm_source:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_source, '修改', NULL, NULL, 'erp_cloud_erp_crm_source:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_source, '删除', NULL, NULL, 'erp_cloud_erp_crm_source:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_source, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户评分（erp_crm_score）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户评分', '/erp_cloud/customer/erp_crm_score/list', 'erp_crm_score/index', 'erp_cloud_erp_crm_score:list', 2, 1, 1, 0);
SET @menu_erp_crm_score = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_score, '新增', NULL, NULL, 'erp_cloud_erp_crm_score:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_score, '修改', NULL, NULL, 'erp_cloud_erp_crm_score:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_score, '删除', NULL, NULL, 'erp_cloud_erp_crm_score:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_score, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户标签（erp_crm_tag）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户标签', '/erp_cloud/customer/erp_crm_tag/list', 'erp_crm_tag/index', 'erp_cloud_erp_crm_tag:list', 2, 1, 1, 0);
SET @menu_erp_crm_tag = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag, '新增', NULL, NULL, 'erp_cloud_erp_crm_tag:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag, '修改', NULL, NULL, 'erp_cloud_erp_crm_tag:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag, '删除', NULL, NULL, 'erp_cloud_erp_crm_tag:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_tag, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 标签关联（erp_crm_tag_ref）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '标签关联', '/erp_cloud/other/erp_crm_tag_ref/list', 'erp_crm_tag_ref/index', 'erp_cloud_erp_crm_tag_ref:list', 2, 1, 1, 0);
SET @menu_erp_crm_tag_ref = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag_ref, '新增', NULL, NULL, 'erp_cloud_erp_crm_tag_ref:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag_ref, '修改', NULL, NULL, 'erp_cloud_erp_crm_tag_ref:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_tag_ref, '删除', NULL, NULL, 'erp_cloud_erp_crm_tag_ref:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_tag_ref, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户投诉（erp_crm_complaint）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户投诉', '/erp_cloud/customer/erp_crm_complaint/list', 'erp_crm_complaint/index', 'erp_cloud_erp_crm_complaint:list', 2, 1, 1, 0);
SET @menu_erp_crm_complaint = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint, '新增', NULL, NULL, 'erp_cloud_erp_crm_complaint:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint, '修改', NULL, NULL, 'erp_cloud_erp_crm_complaint:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint, '删除', NULL, NULL, 'erp_cloud_erp_crm_complaint:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_complaint, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 投诉处理（erp_crm_complaint_handle）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '投诉处理', '/erp_cloud/other/erp_crm_complaint_handle/list', 'erp_crm_complaint_handle/index', 'erp_cloud_erp_crm_complaint_handle:list', 2, 1, 1, 0);
SET @menu_erp_crm_complaint_handle = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint_handle, '新增', NULL, NULL, 'erp_cloud_erp_crm_complaint_handle:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint_handle, '修改', NULL, NULL, 'erp_cloud_erp_crm_complaint_handle:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_complaint_handle, '删除', NULL, NULL, 'erp_cloud_erp_crm_complaint_handle:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_complaint_handle, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 服务工单（erp_crm_service）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '服务工单', '/erp_cloud/other/erp_crm_service/list', 'erp_crm_service/index', 'erp_cloud_erp_crm_service:list', 2, 1, 1, 0);
SET @menu_erp_crm_service = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service, '新增', NULL, NULL, 'erp_cloud_erp_crm_service:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service, '修改', NULL, NULL, 'erp_cloud_erp_crm_service:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service, '删除', NULL, NULL, 'erp_cloud_erp_crm_service:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_service, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 服务明细（erp_crm_service_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '服务明细', '/erp_cloud/other/erp_crm_service_item/list', 'erp_crm_service_item/index', 'erp_cloud_erp_crm_service_item:list', 2, 1, 1, 0);
SET @menu_erp_crm_service_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_item, '新增', NULL, NULL, 'erp_cloud_erp_crm_service_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_item, '修改', NULL, NULL, 'erp_cloud_erp_crm_service_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_item, '删除', NULL, NULL, 'erp_cloud_erp_crm_service_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_service_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / SLA规则（erp_crm_sla）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'SLA规则', '/erp_cloud/other/erp_crm_sla/list', 'erp_crm_sla/index', 'erp_cloud_erp_crm_sla:list', 2, 1, 1, 0);
SET @menu_erp_crm_sla = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_sla, '新增', NULL, NULL, 'erp_cloud_erp_crm_sla:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_sla, '修改', NULL, NULL, 'erp_cloud_erp_crm_sla:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_sla, '删除', NULL, NULL, 'erp_cloud_erp_crm_sla:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_sla, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 退货申请（erp_crm_return）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '退货申请', '/erp_cloud/other/erp_crm_return/list', 'erp_crm_return/index', 'erp_cloud_erp_crm_return:list', 2, 1, 1, 0);
SET @menu_erp_crm_return = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_return, '新增', NULL, NULL, 'erp_cloud_erp_crm_return:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_return, '修改', NULL, NULL, 'erp_cloud_erp_crm_return:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_return, '删除', NULL, NULL, 'erp_cloud_erp_crm_return:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_return, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 满意度调查（erp_crm_survey）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '满意度调查', '/erp_cloud/other/erp_crm_survey/list', 'erp_crm_survey/index', 'erp_cloud_erp_crm_survey:list', 2, 1, 1, 0);
SET @menu_erp_crm_survey = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey, '新增', NULL, NULL, 'erp_cloud_erp_crm_survey:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey, '修改', NULL, NULL, 'erp_cloud_erp_crm_survey:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey, '删除', NULL, NULL, 'erp_cloud_erp_crm_survey:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_survey, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 调查答案（erp_crm_survey_answer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '调查答案', '/erp_cloud/other/erp_crm_survey_answer/list', 'erp_crm_survey_answer/index', 'erp_cloud_erp_crm_survey_answer:list', 2, 1, 1, 0);
SET @menu_erp_crm_survey_answer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey_answer, '新增', NULL, NULL, 'erp_cloud_erp_crm_survey_answer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey_answer, '修改', NULL, NULL, 'erp_cloud_erp_crm_survey_answer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_survey_answer, '删除', NULL, NULL, 'erp_cloud_erp_crm_survey_answer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_survey_answer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 续约管理（erp_crm_renewal）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '续约管理', '/erp_cloud/other/erp_crm_renewal/list', 'erp_crm_renewal/index', 'erp_cloud_erp_crm_renewal:list', 2, 1, 1, 0);
SET @menu_erp_crm_renewal = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_renewal, '新增', NULL, NULL, 'erp_cloud_erp_crm_renewal:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_renewal, '修改', NULL, NULL, 'erp_cloud_erp_crm_renewal:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_renewal, '删除', NULL, NULL, 'erp_cloud_erp_crm_renewal:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_renewal, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 流失预警（erp_crm_churn）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '流失预警', '/erp_cloud/other/erp_crm_churn/list', 'erp_crm_churn/index', 'erp_cloud_erp_crm_churn:list', 2, 1, 1, 0);
SET @menu_erp_crm_churn = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_churn, '新增', NULL, NULL, 'erp_cloud_erp_crm_churn:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_churn, '修改', NULL, NULL, 'erp_cloud_erp_crm_churn:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_churn, '删除', NULL, NULL, 'erp_cloud_erp_crm_churn:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_churn, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 增购机会（erp_crm_upsell）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '增购机会', '/erp_cloud/other/erp_crm_upsell/list', 'erp_crm_upsell/index', 'erp_cloud_erp_crm_upsell:list', 2, 1, 1, 0);
SET @menu_erp_crm_upsell = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_upsell, '新增', NULL, NULL, 'erp_cloud_erp_crm_upsell:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_upsell, '修改', NULL, NULL, 'erp_cloud_erp_crm_upsell:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_upsell, '删除', NULL, NULL, 'erp_cloud_erp_crm_upsell:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_upsell, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 佣金（erp_crm_commission）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '佣金', '/erp_cloud/other/erp_crm_commission/list', 'erp_crm_commission/index', 'erp_cloud_erp_crm_commission:list', 2, 1, 1, 0);
SET @menu_erp_crm_commission = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_commission, '新增', NULL, NULL, 'erp_cloud_erp_crm_commission:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_commission, '修改', NULL, NULL, 'erp_cloud_erp_crm_commission:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_commission, '删除', NULL, NULL, 'erp_cloud_erp_crm_commission:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_commission, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售漏斗（erp_crm_forecast）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售漏斗', '/erp_cloud/other/erp_crm_forecast/list', 'erp_crm_forecast/index', 'erp_cloud_erp_crm_forecast:list', 2, 1, 1, 0);
SET @menu_erp_crm_forecast = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_forecast, '新增', NULL, NULL, 'erp_cloud_erp_crm_forecast:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_forecast, '修改', NULL, NULL, 'erp_cloud_erp_crm_forecast:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_forecast, '删除', NULL, NULL, 'erp_cloud_erp_crm_forecast:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_forecast, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户报表（erp_crm_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户报表', '/erp_cloud/customer/erp_crm_report/list', 'erp_crm_report/index', 'erp_cloud_erp_crm_report:list', 2, 1, 1, 0);
SET @menu_erp_crm_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_report, '新增', NULL, NULL, 'erp_cloud_erp_crm_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_report, '修改', NULL, NULL, 'erp_cloud_erp_crm_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_report, '删除', NULL, NULL, 'erp_cloud_erp_crm_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_report, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户审批（erp_crm_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户审批', '/erp_cloud/customer/erp_crm_approval/list', 'erp_crm_approval/index', 'erp_cloud_erp_crm_approval:list', 2, 1, 1, 0);
SET @menu_erp_crm_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_approval, '新增', NULL, NULL, 'erp_cloud_erp_crm_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_approval, '修改', NULL, NULL, 'erp_cloud_erp_crm_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_approval, '删除', NULL, NULL, 'erp_cloud_erp_crm_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户归档（erp_crm_archive）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户归档', '/erp_cloud/customer/erp_crm_archive/list', 'erp_crm_archive/index', 'erp_cloud_erp_crm_archive:list', 2, 1, 1, 0);
SET @menu_erp_crm_archive = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_archive, '新增', NULL, NULL, 'erp_cloud_erp_crm_archive:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_archive, '修改', NULL, NULL, 'erp_cloud_erp_crm_archive:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_archive, '删除', NULL, NULL, 'erp_cloud_erp_crm_archive:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_archive, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户导入（erp_crm_import）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户导入', '/erp_cloud/customer/erp_crm_import/list', 'erp_crm_import/index', 'erp_cloud_erp_crm_import:list', 2, 1, 1, 0);
SET @menu_erp_crm_import = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_import, '新增', NULL, NULL, 'erp_cloud_erp_crm_import:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_import, '修改', NULL, NULL, 'erp_cloud_erp_crm_import:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_import, '删除', NULL, NULL, 'erp_cloud_erp_crm_import:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_import, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户导出（erp_crm_export）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户导出', '/erp_cloud/customer/erp_crm_export/list', 'erp_crm_export/index', 'erp_cloud_erp_crm_export:list', 2, 1, 1, 0);
SET @menu_erp_crm_export = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_export, '新增', NULL, NULL, 'erp_cloud_erp_crm_export:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_export, '修改', NULL, NULL, 'erp_cloud_erp_crm_export:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_export, '删除', NULL, NULL, 'erp_cloud_erp_crm_export:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_export, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 黑名单（erp_crm_blacklist）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '黑名单', '/erp_cloud/other/erp_crm_blacklist/list', 'erp_crm_blacklist/index', 'erp_cloud_erp_crm_blacklist:list', 2, 1, 1, 0);
SET @menu_erp_crm_blacklist = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_blacklist, '新增', NULL, NULL, 'erp_cloud_erp_crm_blacklist:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_blacklist, '修改', NULL, NULL, 'erp_cloud_erp_crm_blacklist:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_blacklist, '删除', NULL, NULL, 'erp_cloud_erp_crm_blacklist:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_blacklist, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 联系人角色（erp_crm_contact_role）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '联系人角色', '/erp_cloud/system/erp_crm_contact_role/list', 'erp_crm_contact_role/index', 'erp_cloud_erp_crm_contact_role:list', 2, 1, 1, 0);
SET @menu_erp_crm_contact_role = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact_role, '新增', NULL, NULL, 'erp_cloud_erp_crm_contact_role:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact_role, '修改', NULL, NULL, 'erp_cloud_erp_crm_contact_role:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_contact_role, '删除', NULL, NULL, 'erp_cloud_erp_crm_contact_role:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_contact_role, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 线索来源统计（erp_crm_lead_source）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '线索来源统计', '/erp_cloud/other/erp_crm_lead_source/list', 'erp_crm_lead_source/index', 'erp_cloud_erp_crm_lead_source:list', 2, 1, 1, 0);
SET @menu_erp_crm_lead_source = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_source, '新增', NULL, NULL, 'erp_cloud_erp_crm_lead_source:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_source, '修改', NULL, NULL, 'erp_cloud_erp_crm_lead_source:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_lead_source, '删除', NULL, NULL, 'erp_cloud_erp_crm_lead_source:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_lead_source, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 服务SLA记录（erp_crm_service_sla）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '服务SLA记录', '/erp_cloud/other/erp_crm_service_sla/list', 'erp_crm_service_sla/index', 'erp_cloud_erp_crm_service_sla:list', 2, 1, 1, 0);
SET @menu_erp_crm_service_sla = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_sla, '新增', NULL, NULL, 'erp_cloud_erp_crm_service_sla:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_sla, '修改', NULL, NULL, 'erp_cloud_erp_crm_service_sla:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_crm_service_sla, '删除', NULL, NULL, 'erp_cloud_erp_crm_service_sla:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_crm_service_sla, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 通知公告（erp_oa_notice）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '通知公告', '/erp_cloud/other/erp_oa_notice/list', 'erp_oa_notice/index', 'erp_cloud_erp_oa_notice:list', 2, 1, 1, 0);
SET @menu_erp_oa_notice = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_notice, '新增', NULL, NULL, 'erp_cloud_erp_oa_notice:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_notice, '修改', NULL, NULL, 'erp_cloud_erp_oa_notice:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_notice, '删除', NULL, NULL, 'erp_cloud_erp_oa_notice:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_notice, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 消息中心（erp_oa_message）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '消息中心', '/erp_cloud/other/erp_oa_message/list', 'erp_oa_message/index', 'erp_cloud_erp_oa_message:list', 2, 1, 1, 0);
SET @menu_erp_oa_message = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_message, '新增', NULL, NULL, 'erp_cloud_erp_oa_message:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_message, '修改', NULL, NULL, 'erp_cloud_erp_oa_message:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_message, '删除', NULL, NULL, 'erp_cloud_erp_oa_message:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_message, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 待办任务（erp_oa_task）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '待办任务', '/erp_cloud/dispatch/erp_oa_task/list', 'erp_oa_task/index', 'erp_cloud_erp_oa_task:list', 2, 1, 1, 0);
SET @menu_erp_oa_task = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task, '新增', NULL, NULL, 'erp_cloud_erp_oa_task:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task, '修改', NULL, NULL, 'erp_cloud_erp_oa_task:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task, '删除', NULL, NULL, 'erp_cloud_erp_oa_task:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_task, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 任务明细（erp_oa_task_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '任务明细', '/erp_cloud/dispatch/erp_oa_task_item/list', 'erp_oa_task_item/index', 'erp_cloud_erp_oa_task_item:list', 2, 1, 1, 0);
SET @menu_erp_oa_task_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task_item, '新增', NULL, NULL, 'erp_cloud_erp_oa_task_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task_item, '修改', NULL, NULL, 'erp_cloud_erp_oa_task_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_task_item, '删除', NULL, NULL, 'erp_cloud_erp_oa_task_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_task_item, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 审批单（erp_oa_approval）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '审批单', '/erp_cloud/flow/erp_oa_approval/list', 'erp_oa_approval/index', 'erp_cloud_erp_oa_approval:list', 2, 1, 1, 0);
SET @menu_erp_oa_approval = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval, '新增', NULL, NULL, 'erp_cloud_erp_oa_approval:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval, '修改', NULL, NULL, 'erp_cloud_erp_oa_approval:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval, '删除', NULL, NULL, 'erp_cloud_erp_oa_approval:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_approval, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 审批节点（erp_oa_approval_node）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '审批节点', '/erp_cloud/flow/erp_oa_approval_node/list', 'erp_oa_approval_node/index', 'erp_cloud_erp_oa_approval_node:list', 2, 1, 1, 0);
SET @menu_erp_oa_approval_node = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_node, '新增', NULL, NULL, 'erp_cloud_erp_oa_approval_node:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_node, '修改', NULL, NULL, 'erp_cloud_erp_oa_approval_node:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_node, '删除', NULL, NULL, 'erp_cloud_erp_oa_approval_node:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_approval_node, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 审批记录（erp_oa_approval_record）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '审批记录', '/erp_cloud/flow/erp_oa_approval_record/list', 'erp_oa_approval_record/index', 'erp_cloud_erp_oa_approval_record:list', 2, 1, 1, 0);
SET @menu_erp_oa_approval_record = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_record, '新增', NULL, NULL, 'erp_cloud_erp_oa_approval_record:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_record, '修改', NULL, NULL, 'erp_cloud_erp_oa_approval_record:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_approval_record, '删除', NULL, NULL, 'erp_cloud_erp_oa_approval_record:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_approval_record, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 流程定义（erp_oa_flow）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '流程定义', '/erp_cloud/flow/erp_oa_flow/list', 'erp_oa_flow/index', 'erp_cloud_erp_oa_flow:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 流程节点（erp_oa_flow_node）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '流程节点', '/erp_cloud/flow/erp_oa_flow_node/list', 'erp_oa_flow_node/index', 'erp_cloud_erp_oa_flow_node:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow_node = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_node, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow_node:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_node, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow_node:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_node, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow_node:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow_node, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 流程实例（erp_oa_flow_instance）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '流程实例', '/erp_cloud/flow/erp_oa_flow_instance/list', 'erp_oa_flow_instance/index', 'erp_cloud_erp_oa_flow_instance:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow_instance = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_instance, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow_instance:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_instance, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow_instance:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_instance, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow_instance:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow_instance, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 流程任务（erp_oa_flow_task）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '流程任务', '/erp_cloud/dispatch/erp_oa_flow_task/list', 'erp_oa_flow_task/index', 'erp_cloud_erp_oa_flow_task:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow_task = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_task, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow_task:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_task, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow_task:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_task, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow_task:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow_task, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 流程历史（erp_oa_flow_history）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '流程历史', '/erp_cloud/flow/erp_oa_flow_history/list', 'erp_oa_flow_history/index', 'erp_cloud_erp_oa_flow_history:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow_history = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_history, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow_history:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_history, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow_history:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_history, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow_history:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow_history, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 表单定义（erp_oa_form）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '表单定义', '/erp_cloud/other/erp_oa_form/list', 'erp_oa_form/index', 'erp_cloud_erp_oa_form:list', 2, 1, 1, 0);
SET @menu_erp_oa_form = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form, '新增', NULL, NULL, 'erp_cloud_erp_oa_form:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form, '修改', NULL, NULL, 'erp_cloud_erp_oa_form:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form, '删除', NULL, NULL, 'erp_cloud_erp_oa_form:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_form, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 表单字段（erp_oa_form_field）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '表单字段', '/erp_cloud/other/erp_oa_form_field/list', 'erp_oa_form_field/index', 'erp_cloud_erp_oa_form_field:list', 2, 1, 1, 0);
SET @menu_erp_oa_form_field = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form_field, '新增', NULL, NULL, 'erp_cloud_erp_oa_form_field:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form_field, '修改', NULL, NULL, 'erp_cloud_erp_oa_form_field:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_form_field, '删除', NULL, NULL, 'erp_cloud_erp_oa_form_field:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_form_field, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 文档管理（erp_oa_document）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '文档管理', '/erp_cloud/other/erp_oa_document/list', 'erp_oa_document/index', 'erp_cloud_erp_oa_document:list', 2, 1, 1, 0);
SET @menu_erp_oa_document = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document, '新增', NULL, NULL, 'erp_cloud_erp_oa_document:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document, '修改', NULL, NULL, 'erp_cloud_erp_oa_document:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document, '删除', NULL, NULL, 'erp_cloud_erp_oa_document:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_document, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 文档版本（erp_oa_document_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '文档版本', '/erp_cloud/other/erp_oa_document_version/list', 'erp_oa_document_version/index', 'erp_cloud_erp_oa_document_version:list', 2, 1, 1, 0);
SET @menu_erp_oa_document_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_version, '新增', NULL, NULL, 'erp_cloud_erp_oa_document_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_version, '修改', NULL, NULL, 'erp_cloud_erp_oa_document_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_version, '删除', NULL, NULL, 'erp_cloud_erp_oa_document_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_document_version, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 文档共享（erp_oa_document_share）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '文档共享', '/erp_cloud/other/erp_oa_document_share/list', 'erp_oa_document_share/index', 'erp_cloud_erp_oa_document_share:list', 2, 1, 1, 0);
SET @menu_erp_oa_document_share = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_share, '新增', NULL, NULL, 'erp_cloud_erp_oa_document_share:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_share, '修改', NULL, NULL, 'erp_cloud_erp_oa_document_share:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_document_share, '删除', NULL, NULL, 'erp_cloud_erp_oa_document_share:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_document_share, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会议安排（erp_oa_meeting）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会议安排', '/erp_cloud/other/erp_oa_meeting/list', 'erp_oa_meeting/index', 'erp_cloud_erp_oa_meeting:list', 2, 1, 1, 0);
SET @menu_erp_oa_meeting = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting, '新增', NULL, NULL, 'erp_cloud_erp_oa_meeting:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting, '修改', NULL, NULL, 'erp_cloud_erp_oa_meeting:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting, '删除', NULL, NULL, 'erp_cloud_erp_oa_meeting:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_meeting, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会议纪要（erp_oa_meeting_minutes）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会议纪要', '/erp_cloud/other/erp_oa_meeting_minutes/list', 'erp_oa_meeting_minutes/index', 'erp_cloud_erp_oa_meeting_minutes:list', 2, 1, 1, 0);
SET @menu_erp_oa_meeting_minutes = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting_minutes, '新增', NULL, NULL, 'erp_cloud_erp_oa_meeting_minutes:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting_minutes, '修改', NULL, NULL, 'erp_cloud_erp_oa_meeting_minutes:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_meeting_minutes, '删除', NULL, NULL, 'erp_cloud_erp_oa_meeting_minutes:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_meeting_minutes, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 日程安排（erp_oa_schedule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '日程安排', '/erp_cloud/other/erp_oa_schedule/list', 'erp_oa_schedule/index', 'erp_cloud_erp_oa_schedule:list', 2, 1, 1, 0);
SET @menu_erp_oa_schedule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_schedule, '新增', NULL, NULL, 'erp_cloud_erp_oa_schedule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_schedule, '修改', NULL, NULL, 'erp_cloud_erp_oa_schedule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_schedule, '删除', NULL, NULL, 'erp_cloud_erp_oa_schedule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_schedule, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 工作汇报（erp_oa_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '工作汇报', '/erp_cloud/other/erp_oa_report/list', 'erp_oa_report/index', 'erp_cloud_erp_oa_report:list', 2, 1, 1, 0);
SET @menu_erp_oa_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report, '新增', NULL, NULL, 'erp_cloud_erp_oa_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report, '修改', NULL, NULL, 'erp_cloud_erp_oa_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report, '删除', NULL, NULL, 'erp_cloud_erp_oa_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_report, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 汇报明细（erp_oa_report_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '汇报明细', '/erp_cloud/other/erp_oa_report_item/list', 'erp_oa_report_item/index', 'erp_cloud_erp_oa_report_item:list', 2, 1, 1, 0);
SET @menu_erp_oa_report_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report_item, '新增', NULL, NULL, 'erp_cloud_erp_oa_report_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report_item, '修改', NULL, NULL, 'erp_cloud_erp_oa_report_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_report_item, '删除', NULL, NULL, 'erp_cloud_erp_oa_report_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_report_item, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 费用申请（erp_oa_expense）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '费用申请', '/erp_cloud/charge/erp_oa_expense/list', 'erp_oa_expense/index', 'erp_cloud_erp_oa_expense:list', 2, 1, 1, 0);
SET @menu_erp_oa_expense = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense, '新增', NULL, NULL, 'erp_cloud_erp_oa_expense:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense, '修改', NULL, NULL, 'erp_cloud_erp_oa_expense:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense, '删除', NULL, NULL, 'erp_cloud_erp_oa_expense:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_expense, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 费用明细（erp_oa_expense_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '费用明细', '/erp_cloud/charge/erp_oa_expense_item/list', 'erp_oa_expense_item/index', 'erp_cloud_erp_oa_expense_item:list', 2, 1, 1, 0);
SET @menu_erp_oa_expense_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense_item, '新增', NULL, NULL, 'erp_cloud_erp_oa_expense_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense_item, '修改', NULL, NULL, 'erp_cloud_erp_oa_expense_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_expense_item, '删除', NULL, NULL, 'erp_cloud_erp_oa_expense_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_expense_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 请假申请（erp_oa_leave）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '请假申请', '/erp_cloud/other/erp_oa_leave/list', 'erp_oa_leave/index', 'erp_cloud_erp_oa_leave:list', 2, 1, 1, 0);
SET @menu_erp_oa_leave = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_leave, '新增', NULL, NULL, 'erp_cloud_erp_oa_leave:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_leave, '修改', NULL, NULL, 'erp_cloud_erp_oa_leave:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_leave, '删除', NULL, NULL, 'erp_cloud_erp_oa_leave:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_leave, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 出差申请（erp_oa_trip）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '出差申请', '/erp_cloud/other/erp_oa_trip/list', 'erp_oa_trip/index', 'erp_cloud_erp_oa_trip:list', 2, 1, 1, 0);
SET @menu_erp_oa_trip = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_trip, '新增', NULL, NULL, 'erp_cloud_erp_oa_trip:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_trip, '修改', NULL, NULL, 'erp_cloud_erp_oa_trip:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_trip, '删除', NULL, NULL, 'erp_cloud_erp_oa_trip:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_trip, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 用印申请（erp_oa_seal）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '用印申请', '/erp_cloud/other/erp_oa_seal/list', 'erp_oa_seal/index', 'erp_cloud_erp_oa_seal:list', 2, 1, 1, 0);
SET @menu_erp_oa_seal = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_seal, '新增', NULL, NULL, 'erp_cloud_erp_oa_seal:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_seal, '修改', NULL, NULL, 'erp_cloud_erp_oa_seal:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_seal, '删除', NULL, NULL, 'erp_cloud_erp_oa_seal:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_seal, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 资产领用（erp_oa_asset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '资产领用', '/erp_cloud/other/erp_oa_asset/list', 'erp_oa_asset/index', 'erp_cloud_erp_oa_asset:list', 2, 1, 1, 0);
SET @menu_erp_oa_asset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_asset, '新增', NULL, NULL, 'erp_cloud_erp_oa_asset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_asset, '修改', NULL, NULL, 'erp_cloud_erp_oa_asset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_asset, '删除', NULL, NULL, 'erp_cloud_erp_oa_asset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_asset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 合同会签（erp_oa_contract）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '合同会签', '/erp_cloud/other/erp_oa_contract/list', 'erp_oa_contract/index', 'erp_cloud_erp_oa_contract:list', 2, 1, 1, 0);
SET @menu_erp_oa_contract = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_contract, '新增', NULL, NULL, 'erp_cloud_erp_oa_contract:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_contract, '修改', NULL, NULL, 'erp_cloud_erp_oa_contract:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_contract, '删除', NULL, NULL, 'erp_cloud_erp_oa_contract:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_contract, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 意见反馈（erp_oa_feedback）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '意见反馈', '/erp_cloud/charge/erp_oa_feedback/list', 'erp_oa_feedback/index', 'erp_cloud_erp_oa_feedback:list', 2, 1, 1, 0);
SET @menu_erp_oa_feedback = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_feedback, '新增', NULL, NULL, 'erp_cloud_erp_oa_feedback:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_feedback, '修改', NULL, NULL, 'erp_cloud_erp_oa_feedback:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_feedback, '删除', NULL, NULL, 'erp_cloud_erp_oa_feedback:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_feedback, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 问卷调查（erp_oa_survey）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '问卷调查', '/erp_cloud/other/erp_oa_survey/list', 'erp_oa_survey/index', 'erp_cloud_erp_oa_survey:list', 2, 1, 1, 0);
SET @menu_erp_oa_survey = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey, '新增', NULL, NULL, 'erp_cloud_erp_oa_survey:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey, '修改', NULL, NULL, 'erp_cloud_erp_oa_survey:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey, '删除', NULL, NULL, 'erp_cloud_erp_oa_survey:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_survey, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 问卷题目（erp_oa_survey_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '问卷题目', '/erp_cloud/other/erp_oa_survey_item/list', 'erp_oa_survey_item/index', 'erp_cloud_erp_oa_survey_item:list', 2, 1, 1, 0);
SET @menu_erp_oa_survey_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_item, '新增', NULL, NULL, 'erp_cloud_erp_oa_survey_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_item, '修改', NULL, NULL, 'erp_cloud_erp_oa_survey_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_item, '删除', NULL, NULL, 'erp_cloud_erp_oa_survey_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_survey_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 问卷答案（erp_oa_survey_answer）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '问卷答案', '/erp_cloud/other/erp_oa_survey_answer/list', 'erp_oa_survey_answer/index', 'erp_cloud_erp_oa_survey_answer:list', 2, 1, 1, 0);
SET @menu_erp_oa_survey_answer = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_answer, '新增', NULL, NULL, 'erp_cloud_erp_oa_survey_answer:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_answer, '修改', NULL, NULL, 'erp_cloud_erp_oa_survey_answer:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_survey_answer, '删除', NULL, NULL, 'erp_cloud_erp_oa_survey_answer:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_survey_answer, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 附件（erp_oa_attachment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '附件', '/erp_cloud/other/erp_oa_attachment/list', 'erp_oa_attachment/index', 'erp_cloud_erp_oa_attachment:list', 2, 1, 1, 0);
SET @menu_erp_oa_attachment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_attachment, '新增', NULL, NULL, 'erp_cloud_erp_oa_attachment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_attachment, '修改', NULL, NULL, 'erp_cloud_erp_oa_attachment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_attachment, '删除', NULL, NULL, 'erp_cloud_erp_oa_attachment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_attachment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 标签（erp_oa_tag）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '标签', '/erp_cloud/other/erp_oa_tag/list', 'erp_oa_tag/index', 'erp_cloud_erp_oa_tag:list', 2, 1, 1, 0);
SET @menu_erp_oa_tag = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag, '新增', NULL, NULL, 'erp_cloud_erp_oa_tag:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag, '修改', NULL, NULL, 'erp_cloud_erp_oa_tag:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag, '删除', NULL, NULL, 'erp_cloud_erp_oa_tag:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_tag, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 标签关联（erp_oa_tag_ref）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '标签关联', '/erp_cloud/other/erp_oa_tag_ref/list', 'erp_oa_tag_ref/index', 'erp_cloud_erp_oa_tag_ref:list', 2, 1, 1, 0);
SET @menu_erp_oa_tag_ref = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag_ref, '新增', NULL, NULL, 'erp_cloud_erp_oa_tag_ref:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag_ref, '修改', NULL, NULL, 'erp_cloud_erp_oa_tag_ref:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_tag_ref, '删除', NULL, NULL, 'erp_cloud_erp_oa_tag_ref:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_tag_ref, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 操作审计（erp_oa_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '操作审计', '/erp_cloud/other/erp_oa_audit/list', 'erp_oa_audit/index', 'erp_cloud_erp_oa_audit:list', 2, 1, 1, 0);
SET @menu_erp_oa_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_audit, '新增', NULL, NULL, 'erp_cloud_erp_oa_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_audit, '修改', NULL, NULL, 'erp_cloud_erp_oa_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_audit, '删除', NULL, NULL, 'erp_cloud_erp_oa_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 办公配置（erp_oa_config）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '办公配置', '/erp_cloud/other/erp_oa_config/list', 'erp_oa_config/index', 'erp_cloud_erp_oa_config:list', 2, 1, 1, 0);
SET @menu_erp_oa_config = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_config, '新增', NULL, NULL, 'erp_cloud_erp_oa_config:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_config, '修改', NULL, NULL, 'erp_cloud_erp_oa_config:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_config, '删除', NULL, NULL, 'erp_cloud_erp_oa_config:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_config, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 提醒设置（erp_oa_remind）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '提醒设置', '/erp_cloud/other/erp_oa_remind/list', 'erp_oa_remind/index', 'erp_cloud_erp_oa_remind:list', 2, 1, 1, 0);
SET @menu_erp_oa_remind = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_remind, '新增', NULL, NULL, 'erp_cloud_erp_oa_remind:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_remind, '修改', NULL, NULL, 'erp_cloud_erp_oa_remind:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_remind, '删除', NULL, NULL, 'erp_cloud_erp_oa_remind:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_remind, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 流程变量（erp_oa_flow_variable）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '流程变量', '/erp_cloud/flow/erp_oa_flow_variable/list', 'erp_oa_flow_variable/index', 'erp_cloud_erp_oa_flow_variable:list', 2, 1, 1, 0);
SET @menu_erp_oa_flow_variable = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_variable, '新增', NULL, NULL, 'erp_cloud_erp_oa_flow_variable:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_variable, '修改', NULL, NULL, 'erp_cloud_erp_oa_flow_variable:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_oa_flow_variable, '删除', NULL, NULL, 'erp_cloud_erp_oa_flow_variable:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_oa_flow_variable, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表目录（erp_bi_report）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表目录', '/erp_cloud/other/erp_bi_report/list', 'erp_bi_report/index', 'erp_cloud_erp_bi_report:list', 2, 1, 1, 0);
SET @menu_erp_bi_report = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report, '新增', NULL, NULL, 'erp_cloud_erp_bi_report:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report, '修改', NULL, NULL, 'erp_cloud_erp_bi_report:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report, '删除', NULL, NULL, 'erp_cloud_erp_bi_report:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_report, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 报表参数（erp_bi_report_param）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '报表参数', '/erp_cloud/base/erp_bi_report_param/list', 'erp_bi_report_param/index', 'erp_cloud_erp_bi_report_param:list', 2, 1, 1, 0);
SET @menu_erp_bi_report_param = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_param, '新增', NULL, NULL, 'erp_cloud_erp_bi_report_param:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_param, '修改', NULL, NULL, 'erp_cloud_erp_bi_report_param:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_param, '删除', NULL, NULL, 'erp_cloud_erp_bi_report_param:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_report_param, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表字段（erp_bi_report_field）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表字段', '/erp_cloud/other/erp_bi_report_field/list', 'erp_bi_report_field/index', 'erp_cloud_erp_bi_report_field:list', 2, 1, 1, 0);
SET @menu_erp_bi_report_field = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_field, '新增', NULL, NULL, 'erp_cloud_erp_bi_report_field:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_field, '修改', NULL, NULL, 'erp_cloud_erp_bi_report_field:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_report_field, '删除', NULL, NULL, 'erp_cloud_erp_bi_report_field:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_report_field, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仪表盘（erp_bi_dashboard）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仪表盘', '/erp_cloud/other/erp_bi_dashboard/list', 'erp_bi_dashboard/index', 'erp_cloud_erp_bi_dashboard:list', 2, 1, 1, 0);
SET @menu_erp_bi_dashboard = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard, '新增', NULL, NULL, 'erp_cloud_erp_bi_dashboard:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard, '修改', NULL, NULL, 'erp_cloud_erp_bi_dashboard:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard, '删除', NULL, NULL, 'erp_cloud_erp_bi_dashboard:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_dashboard, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 仪表盘组件（erp_bi_dashboard_item）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '仪表盘组件', '/erp_cloud/other/erp_bi_dashboard_item/list', 'erp_bi_dashboard_item/index', 'erp_cloud_erp_bi_dashboard_item:list', 2, 1, 1, 0);
SET @menu_erp_bi_dashboard_item = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard_item, '新增', NULL, NULL, 'erp_cloud_erp_bi_dashboard_item:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard_item, '修改', NULL, NULL, 'erp_cloud_erp_bi_dashboard_item:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dashboard_item, '删除', NULL, NULL, 'erp_cloud_erp_bi_dashboard_item:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_dashboard_item, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 图表配置（erp_bi_chart）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '图表配置', '/erp_cloud/other/erp_bi_chart/list', 'erp_bi_chart/index', 'erp_cloud_erp_bi_chart:list', 2, 1, 1, 0);
SET @menu_erp_bi_chart = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_chart, '新增', NULL, NULL, 'erp_cloud_erp_bi_chart:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_chart, '修改', NULL, NULL, 'erp_cloud_erp_bi_chart:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_chart, '删除', NULL, NULL, 'erp_cloud_erp_bi_chart:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_chart, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 数据集（erp_bi_dataset）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '数据集', '/erp_cloud/other/erp_bi_dataset/list', 'erp_bi_dataset/index', 'erp_cloud_erp_bi_dataset:list', 2, 1, 1, 0);
SET @menu_erp_bi_dataset = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset, '新增', NULL, NULL, 'erp_cloud_erp_bi_dataset:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset, '修改', NULL, NULL, 'erp_cloud_erp_bi_dataset:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset, '删除', NULL, NULL, 'erp_cloud_erp_bi_dataset:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_dataset, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 数据集字段（erp_bi_dataset_field）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '数据集字段', '/erp_cloud/other/erp_bi_dataset_field/list', 'erp_bi_dataset_field/index', 'erp_cloud_erp_bi_dataset_field:list', 2, 1, 1, 0);
SET @menu_erp_bi_dataset_field = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset_field, '新增', NULL, NULL, 'erp_cloud_erp_bi_dataset_field:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset_field, '修改', NULL, NULL, 'erp_cloud_erp_bi_dataset_field:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dataset_field, '删除', NULL, NULL, 'erp_cloud_erp_bi_dataset_field:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_dataset_field, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 数据源（erp_bi_datasource）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '数据源', '/erp_cloud/other/erp_bi_datasource/list', 'erp_bi_datasource/index', 'erp_cloud_erp_bi_datasource:list', 2, 1, 1, 0);
SET @menu_erp_bi_datasource = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_datasource, '新增', NULL, NULL, 'erp_cloud_erp_bi_datasource:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_datasource, '修改', NULL, NULL, 'erp_cloud_erp_bi_datasource:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_datasource, '删除', NULL, NULL, 'erp_cloud_erp_bi_datasource:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_datasource, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 查询定义（erp_bi_query）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '查询定义', '/erp_cloud/other/erp_bi_query/list', 'erp_bi_query/index', 'erp_cloud_erp_bi_query:list', 2, 1, 1, 0);
SET @menu_erp_bi_query = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_query, '新增', NULL, NULL, 'erp_cloud_erp_bi_query:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_query, '修改', NULL, NULL, 'erp_cloud_erp_bi_query:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_query, '删除', NULL, NULL, 'erp_cloud_erp_bi_query:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_query, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 指标定义（erp_bi_metric）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '指标定义', '/erp_cloud/other/erp_bi_metric/list', 'erp_bi_metric/index', 'erp_cloud_erp_bi_metric:list', 2, 1, 1, 0);
SET @menu_erp_bi_metric = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric, '新增', NULL, NULL, 'erp_cloud_erp_bi_metric:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric, '修改', NULL, NULL, 'erp_cloud_erp_bi_metric:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric, '删除', NULL, NULL, 'erp_cloud_erp_bi_metric:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_metric, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 指标值（erp_bi_metric_value）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '指标值', '/erp_cloud/other/erp_bi_metric_value/list', 'erp_bi_metric_value/index', 'erp_cloud_erp_bi_metric_value:list', 2, 1, 1, 0);
SET @menu_erp_bi_metric_value = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric_value, '新增', NULL, NULL, 'erp_cloud_erp_bi_metric_value:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric_value, '修改', NULL, NULL, 'erp_cloud_erp_bi_metric_value:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_metric_value, '删除', NULL, NULL, 'erp_cloud_erp_bi_metric_value:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_metric_value, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / KPI定义（erp_bi_kpi）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'KPI定义', '/erp_cloud/other/erp_bi_kpi/list', 'erp_bi_kpi/index', 'erp_cloud_erp_bi_kpi:list', 2, 1, 1, 0);
SET @menu_erp_bi_kpi = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi, '新增', NULL, NULL, 'erp_cloud_erp_bi_kpi:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi, '修改', NULL, NULL, 'erp_cloud_erp_bi_kpi:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi, '删除', NULL, NULL, 'erp_cloud_erp_bi_kpi:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_kpi, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / KPI快照（erp_bi_kpi_snapshot）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'KPI快照', '/erp_cloud/other/erp_bi_kpi_snapshot/list', 'erp_bi_kpi_snapshot/index', 'erp_cloud_erp_bi_kpi_snapshot:list', 2, 1, 1, 0);
SET @menu_erp_bi_kpi_snapshot = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi_snapshot, '新增', NULL, NULL, 'erp_cloud_erp_bi_kpi_snapshot:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi_snapshot, '修改', NULL, NULL, 'erp_cloud_erp_bi_kpi_snapshot:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_kpi_snapshot, '删除', NULL, NULL, 'erp_cloud_erp_bi_kpi_snapshot:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_kpi_snapshot, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 分析维度（erp_bi_dimension）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '分析维度', '/erp_cloud/other/erp_bi_dimension/list', 'erp_bi_dimension/index', 'erp_cloud_erp_bi_dimension:list', 2, 1, 1, 0);
SET @menu_erp_bi_dimension = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dimension, '新增', NULL, NULL, 'erp_cloud_erp_bi_dimension:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dimension, '修改', NULL, NULL, 'erp_cloud_erp_bi_dimension:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_dimension, '删除', NULL, NULL, 'erp_cloud_erp_bi_dimension:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_dimension, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 筛选条件（erp_bi_filter）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '筛选条件', '/erp_cloud/other/erp_bi_filter/list', 'erp_bi_filter/index', 'erp_cloud_erp_bi_filter:list', 2, 1, 1, 0);
SET @menu_erp_bi_filter = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_filter, '新增', NULL, NULL, 'erp_cloud_erp_bi_filter:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_filter, '修改', NULL, NULL, 'erp_cloud_erp_bi_filter:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_filter, '删除', NULL, NULL, 'erp_cloud_erp_bi_filter:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_filter, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 定时调度（erp_bi_schedule）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '定时调度', '/erp_cloud/dispatch/erp_bi_schedule/list', 'erp_bi_schedule/index', 'erp_cloud_erp_bi_schedule:list', 2, 1, 1, 0);
SET @menu_erp_bi_schedule = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule, '新增', NULL, NULL, 'erp_cloud_erp_bi_schedule:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule, '修改', NULL, NULL, 'erp_cloud_erp_bi_schedule:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule, '删除', NULL, NULL, 'erp_cloud_erp_bi_schedule:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_schedule, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 调度日志（erp_bi_schedule_log）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '调度日志', '/erp_cloud/dispatch/erp_bi_schedule_log/list', 'erp_bi_schedule_log/index', 'erp_cloud_erp_bi_schedule_log:list', 2, 1, 1, 0);
SET @menu_erp_bi_schedule_log = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule_log, '新增', NULL, NULL, 'erp_cloud_erp_bi_schedule_log:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule_log, '修改', NULL, NULL, 'erp_cloud_erp_bi_schedule_log:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_schedule_log, '删除', NULL, NULL, 'erp_cloud_erp_bi_schedule_log:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_schedule_log, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 导出记录（erp_bi_export）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '导出记录', '/erp_cloud/other/erp_bi_export/list', 'erp_bi_export/index', 'erp_cloud_erp_bi_export:list', 2, 1, 1, 0);
SET @menu_erp_bi_export = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_export, '新增', NULL, NULL, 'erp_cloud_erp_bi_export:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_export, '修改', NULL, NULL, 'erp_cloud_erp_bi_export:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_export, '删除', NULL, NULL, 'erp_cloud_erp_bi_export:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_export, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表订阅（erp_bi_subscription）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表订阅', '/erp_cloud/other/erp_bi_subscription/list', 'erp_bi_subscription/index', 'erp_cloud_erp_bi_subscription:list', 2, 1, 1, 0);
SET @menu_erp_bi_subscription = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_subscription, '新增', NULL, NULL, 'erp_cloud_erp_bi_subscription:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_subscription, '修改', NULL, NULL, 'erp_cloud_erp_bi_subscription:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_subscription, '删除', NULL, NULL, 'erp_cloud_erp_bi_subscription:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_subscription, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表分享（erp_bi_share）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表分享', '/erp_cloud/other/erp_bi_share/list', 'erp_bi_share/index', 'erp_cloud_erp_bi_share:list', 2, 1, 1, 0);
SET @menu_erp_bi_share = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_share, '新增', NULL, NULL, 'erp_cloud_erp_bi_share:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_share, '修改', NULL, NULL, 'erp_cloud_erp_bi_share:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_share, '删除', NULL, NULL, 'erp_cloud_erp_bi_share:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_share, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 我的收藏（erp_bi_favorite）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '我的收藏', '/erp_cloud/other/erp_bi_favorite/list', 'erp_bi_favorite/index', 'erp_cloud_erp_bi_favorite:list', 2, 1, 1, 0);
SET @menu_erp_bi_favorite = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_favorite, '新增', NULL, NULL, 'erp_cloud_erp_bi_favorite:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_favorite, '修改', NULL, NULL, 'erp_cloud_erp_bi_favorite:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_favorite, '删除', NULL, NULL, 'erp_cloud_erp_bi_favorite:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_favorite, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表评论（erp_bi_comment）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表评论', '/erp_cloud/other/erp_bi_comment/list', 'erp_bi_comment/index', 'erp_cloud_erp_bi_comment:list', 2, 1, 1, 0);
SET @menu_erp_bi_comment = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_comment, '新增', NULL, NULL, 'erp_cloud_erp_bi_comment:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_comment, '修改', NULL, NULL, 'erp_cloud_erp_bi_comment:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_comment, '删除', NULL, NULL, 'erp_cloud_erp_bi_comment:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_comment, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 报表审计（erp_bi_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '报表审计', '/erp_cloud/other/erp_bi_audit/list', 'erp_bi_audit/index', 'erp_cloud_erp_bi_audit:list', 2, 1, 1, 0);
SET @menu_erp_bi_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_audit, '新增', NULL, NULL, 'erp_cloud_erp_bi_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_audit, '修改', NULL, NULL, 'erp_cloud_erp_bi_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_audit, '删除', NULL, NULL, 'erp_cloud_erp_bi_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 销售分析（erp_bi_sales_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '销售分析', '/erp_cloud/other/erp_bi_sales_analysis/list', 'erp_bi_sales_analysis/index', 'erp_cloud_erp_bi_sales_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_sales_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_sales_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_sales_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_sales_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_sales_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_sales_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_sales_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_sales_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 采购分析（erp_bi_purchase_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '采购分析', '/erp_cloud/other/erp_bi_purchase_analysis/list', 'erp_bi_purchase_analysis/index', 'erp_cloud_erp_bi_purchase_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_purchase_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_purchase_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_purchase_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_purchase_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_purchase_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_purchase_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_purchase_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_purchase_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 库存管理 / 库存分析（erp_bi_inventory_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_stock, '库存分析', '/erp_cloud/stock/erp_bi_inventory_analysis/list', 'erp_bi_inventory_analysis/index', 'erp_cloud_erp_bi_inventory_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_inventory_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_inventory_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_inventory_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_inventory_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_inventory_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_inventory_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_inventory_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_inventory_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 财务分析（erp_bi_finance_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '财务分析', '/erp_cloud/other/erp_bi_finance_analysis/list', 'erp_bi_finance_analysis/index', 'erp_cloud_erp_bi_finance_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_finance_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_finance_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_finance_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_finance_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_finance_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_finance_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_finance_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_finance_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 产品管理 / 生产分析（erp_bi_production_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_product, '生产分析', '/erp_cloud/product/erp_bi_production_analysis/list', 'erp_bi_production_analysis/index', 'erp_cloud_erp_bi_production_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_production_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_production_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_production_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_production_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_production_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_production_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_production_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_production_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 质量分析（erp_bi_quality_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '质量分析', '/erp_cloud/other/erp_bi_quality_analysis/list', 'erp_bi_quality_analysis/index', 'erp_cloud_erp_bi_quality_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_quality_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_quality_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_quality_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_quality_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_quality_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_quality_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_quality_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_quality_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 计费管理 / 成本分析（erp_bi_cost_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_charge, '成本分析', '/erp_cloud/charge/erp_bi_cost_analysis/list', 'erp_bi_cost_analysis/index', 'erp_cloud_erp_bi_cost_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_cost_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cost_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_cost_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cost_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_cost_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cost_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_cost_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_cost_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 客户分析（erp_bi_customer_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '客户分析', '/erp_cloud/customer/erp_bi_customer_analysis/list', 'erp_bi_customer_analysis/index', 'erp_cloud_erp_bi_customer_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_customer_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_customer_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_customer_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_customer_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_customer_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_customer_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_customer_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_customer_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 客户管理 / 供应商分析（erp_bi_supplier_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_customer, '供应商分析', '/erp_cloud/customer/erp_bi_supplier_analysis/list', 'erp_bi_supplier_analysis/index', 'erp_cloud_erp_bi_supplier_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_supplier_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_supplier_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_supplier_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_supplier_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_supplier_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_supplier_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_supplier_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_supplier_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 流程管理 / 现金流分析（erp_bi_cashflow_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_flow, '现金流分析', '/erp_cloud/flow/erp_bi_cashflow_analysis/list', 'erp_bi_cashflow_analysis/index', 'erp_cloud_erp_bi_cashflow_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_cashflow_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cashflow_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_cashflow_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cashflow_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_cashflow_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_cashflow_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_cashflow_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_cashflow_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 利润分析（erp_bi_profit_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '利润分析', '/erp_cloud/other/erp_bi_profit_analysis/list', 'erp_bi_profit_analysis/index', 'erp_cloud_erp_bi_profit_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_profit_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_profit_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_profit_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_profit_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_profit_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_profit_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_profit_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_profit_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 效率分析（erp_bi_efficiency_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '效率分析', '/erp_cloud/other/erp_bi_efficiency_analysis/list', 'erp_bi_efficiency_analysis/index', 'erp_cloud_erp_bi_efficiency_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_efficiency_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_efficiency_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_efficiency_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_efficiency_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_efficiency_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_efficiency_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_efficiency_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_efficiency_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 预测分析（erp_bi_forecast_analysis）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '预测分析', '/erp_cloud/other/erp_bi_forecast_analysis/list', 'erp_bi_forecast_analysis/index', 'erp_cloud_erp_bi_forecast_analysis:list', 2, 1, 1, 0);
SET @menu_erp_bi_forecast_analysis = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_forecast_analysis, '新增', NULL, NULL, 'erp_cloud_erp_bi_forecast_analysis:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_forecast_analysis, '修改', NULL, NULL, 'erp_cloud_erp_bi_forecast_analysis:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_forecast_analysis, '删除', NULL, NULL, 'erp_cloud_erp_bi_forecast_analysis:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_forecast_analysis, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 趋势分析（erp_bi_trend）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '趋势分析', '/erp_cloud/other/erp_bi_trend/list', 'erp_bi_trend/index', 'erp_cloud_erp_bi_trend:list', 2, 1, 1, 0);
SET @menu_erp_bi_trend = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_trend, '新增', NULL, NULL, 'erp_cloud_erp_bi_trend:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_trend, '修改', NULL, NULL, 'erp_cloud_erp_bi_trend:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_trend, '删除', NULL, NULL, 'erp_cloud_erp_bi_trend:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_trend, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 排名分析（erp_bi_ranking）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '排名分析', '/erp_cloud/other/erp_bi_ranking/list', 'erp_bi_ranking/index', 'erp_cloud_erp_bi_ranking:list', 2, 1, 1, 0);
SET @menu_erp_bi_ranking = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_ranking, '新增', NULL, NULL, 'erp_cloud_erp_bi_ranking:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_ranking, '修改', NULL, NULL, 'erp_cloud_erp_bi_ranking:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_ranking, '删除', NULL, NULL, 'erp_cloud_erp_bi_ranking:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_ranking, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 数据快照（erp_bi_snapshot）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '数据快照', '/erp_cloud/other/erp_bi_snapshot/list', 'erp_bi_snapshot/index', 'erp_cloud_erp_bi_snapshot:list', 2, 1, 1, 0);
SET @menu_erp_bi_snapshot = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_snapshot, '新增', NULL, NULL, 'erp_cloud_erp_bi_snapshot:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_snapshot, '修改', NULL, NULL, 'erp_cloud_erp_bi_snapshot:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_bi_snapshot, '删除', NULL, NULL, 'erp_cloud_erp_bi_snapshot:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_bi_snapshot, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 用户档案（erp_sys_user）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '用户档案', '/erp_cloud/system/erp_sys_user/list', 'erp_sys_user/index', 'erp_cloud_erp_sys_user:list', 2, 1, 1, 0);
SET @menu_erp_sys_user = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user, '新增', NULL, NULL, 'erp_cloud_erp_sys_user:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user, '修改', NULL, NULL, 'erp_cloud_erp_sys_user:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user, '删除', NULL, NULL, 'erp_cloud_erp_sys_user:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_user, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 角色档案（erp_sys_role）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '角色档案', '/erp_cloud/system/erp_sys_role/list', 'erp_sys_role/index', 'erp_cloud_erp_sys_role:list', 2, 1, 1, 0);
SET @menu_erp_sys_role = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role, '新增', NULL, NULL, 'erp_cloud_erp_sys_role:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role, '修改', NULL, NULL, 'erp_cloud_erp_sys_role:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role, '删除', NULL, NULL, 'erp_cloud_erp_sys_role:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_role, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 用户角色（erp_sys_user_role）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '用户角色', '/erp_cloud/system/erp_sys_user_role/list', 'erp_sys_user_role/index', 'erp_cloud_erp_sys_user_role:list', 2, 1, 1, 0);
SET @menu_erp_sys_user_role = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user_role, '新增', NULL, NULL, 'erp_cloud_erp_sys_user_role:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user_role, '修改', NULL, NULL, 'erp_cloud_erp_sys_user_role:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_user_role, '删除', NULL, NULL, 'erp_cloud_erp_sys_user_role:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_user_role, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 菜单资源（erp_sys_menu）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '菜单资源', '/erp_cloud/system/erp_sys_menu/list', 'erp_sys_menu/index', 'erp_cloud_erp_sys_menu:list', 2, 1, 1, 0);
SET @menu_erp_sys_menu = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_menu, '新增', NULL, NULL, 'erp_cloud_erp_sys_menu:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_menu, '修改', NULL, NULL, 'erp_cloud_erp_sys_menu:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_menu, '删除', NULL, NULL, 'erp_cloud_erp_sys_menu:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_menu, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 角色菜单（erp_sys_role_menu）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '角色菜单', '/erp_cloud/system/erp_sys_role_menu/list', 'erp_sys_role_menu/index', 'erp_cloud_erp_sys_role_menu:list', 2, 1, 1, 0);
SET @menu_erp_sys_role_menu = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_menu, '新增', NULL, NULL, 'erp_cloud_erp_sys_role_menu:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_menu, '修改', NULL, NULL, 'erp_cloud_erp_sys_role_menu:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_menu, '删除', NULL, NULL, 'erp_cloud_erp_sys_role_menu:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_role_menu, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 权限项（erp_sys_permission）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '权限项', '/erp_cloud/other/erp_sys_permission/list', 'erp_sys_permission/index', 'erp_cloud_erp_sys_permission:list', 2, 1, 1, 0);
SET @menu_erp_sys_permission = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_permission, '新增', NULL, NULL, 'erp_cloud_erp_sys_permission:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_permission, '修改', NULL, NULL, 'erp_cloud_erp_sys_permission:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_permission, '删除', NULL, NULL, 'erp_cloud_erp_sys_permission:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_permission, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 角色权限（erp_sys_role_permission）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '角色权限', '/erp_cloud/system/erp_sys_role_permission/list', 'erp_sys_role_permission/index', 'erp_cloud_erp_sys_role_permission:list', 2, 1, 1, 0);
SET @menu_erp_sys_role_permission = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_permission, '新增', NULL, NULL, 'erp_cloud_erp_sys_role_permission:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_permission, '修改', NULL, NULL, 'erp_cloud_erp_sys_role_permission:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_role_permission, '删除', NULL, NULL, 'erp_cloud_erp_sys_role_permission:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_role_permission, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 组织用户（erp_sys_org_user）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '组织用户', '/erp_cloud/system/erp_sys_org_user/list', 'erp_sys_org_user/index', 'erp_cloud_erp_sys_org_user:list', 2, 1, 1, 0);
SET @menu_erp_sys_org_user = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_org_user, '新增', NULL, NULL, 'erp_cloud_erp_sys_org_user:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_org_user, '修改', NULL, NULL, 'erp_cloud_erp_sys_org_user:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_org_user, '删除', NULL, NULL, 'erp_cloud_erp_sys_org_user:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_org_user, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 部门用户（erp_sys_dept_user）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '部门用户', '/erp_cloud/system/erp_sys_dept_user/list', 'erp_sys_dept_user/index', 'erp_cloud_erp_sys_dept_user:list', 2, 1, 1, 0);
SET @menu_erp_sys_dept_user = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_dept_user, '新增', NULL, NULL, 'erp_cloud_erp_sys_dept_user:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_dept_user, '修改', NULL, NULL, 'erp_cloud_erp_sys_dept_user:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_dept_user, '删除', NULL, NULL, 'erp_cloud_erp_sys_dept_user:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_dept_user, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 登录日志（erp_sys_login_log）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '登录日志', '/erp_cloud/system/erp_sys_login_log/list', 'erp_sys_login_log/index', 'erp_cloud_erp_sys_login_log:list', 2, 1, 1, 0);
SET @menu_erp_sys_login_log = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_login_log, '新增', NULL, NULL, 'erp_cloud_erp_sys_login_log:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_login_log, '修改', NULL, NULL, 'erp_cloud_erp_sys_login_log:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_login_log, '删除', NULL, NULL, 'erp_cloud_erp_sys_login_log:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_login_log, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 在线用户（erp_sys_online）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '在线用户', '/erp_cloud/system/erp_sys_online/list', 'erp_sys_online/index', 'erp_cloud_erp_sys_online:list', 2, 1, 1, 0);
SET @menu_erp_sys_online = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_online, '新增', NULL, NULL, 'erp_cloud_erp_sys_online:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_online, '修改', NULL, NULL, 'erp_cloud_erp_sys_online:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_online, '删除', NULL, NULL, 'erp_cloud_erp_sys_online:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_online, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 安全策略（erp_sys_security）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '安全策略', '/erp_cloud/other/erp_sys_security/list', 'erp_sys_security/index', 'erp_cloud_erp_sys_security:list', 2, 1, 1, 0);
SET @menu_erp_sys_security = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_security, '新增', NULL, NULL, 'erp_cloud_erp_sys_security:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_security, '修改', NULL, NULL, 'erp_cloud_erp_sys_security:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_security, '删除', NULL, NULL, 'erp_cloud_erp_sys_security:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_security, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / IP白名单（erp_sys_ip_white）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, 'IP白名单', '/erp_cloud/other/erp_sys_ip_white/list', 'erp_sys_ip_white/index', 'erp_cloud_erp_sys_ip_white:list', 2, 1, 1, 0);
SET @menu_erp_sys_ip_white = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_ip_white, '新增', NULL, NULL, 'erp_cloud_erp_sys_ip_white:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_ip_white, '修改', NULL, NULL, 'erp_cloud_erp_sys_ip_white:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_ip_white, '删除', NULL, NULL, 'erp_cloud_erp_sys_ip_white:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_ip_white, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 系统审计（erp_sys_audit）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '系统审计', '/erp_cloud/other/erp_sys_audit/list', 'erp_sys_audit/index', 'erp_cloud_erp_sys_audit:list', 2, 1, 1, 0);
SET @menu_erp_sys_audit = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_audit, '新增', NULL, NULL, 'erp_cloud_erp_sys_audit:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_audit, '修改', NULL, NULL, 'erp_cloud_erp_sys_audit:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_audit, '删除', NULL, NULL, 'erp_cloud_erp_sys_audit:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_audit, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 备份记录（erp_sys_backup）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '备份记录', '/erp_cloud/other/erp_sys_backup/list', 'erp_sys_backup/index', 'erp_cloud_erp_sys_backup:list', 2, 1, 1, 0);
SET @menu_erp_sys_backup = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_backup, '新增', NULL, NULL, 'erp_cloud_erp_sys_backup:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_backup, '修改', NULL, NULL, 'erp_cloud_erp_sys_backup:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_backup, '删除', NULL, NULL, 'erp_cloud_erp_sys_backup:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_backup, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 恢复记录（erp_sys_restore）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '恢复记录', '/erp_cloud/other/erp_sys_restore/list', 'erp_sys_restore/index', 'erp_cloud_erp_sys_restore:list', 2, 1, 1, 0);
SET @menu_erp_sys_restore = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_restore, '新增', NULL, NULL, 'erp_cloud_erp_sys_restore:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_restore, '修改', NULL, NULL, 'erp_cloud_erp_sys_restore:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_restore, '删除', NULL, NULL, 'erp_cloud_erp_sys_restore:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_restore, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 定时任务（erp_sys_job）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '定时任务', '/erp_cloud/dispatch/erp_sys_job/list', 'erp_sys_job/index', 'erp_cloud_erp_sys_job:list', 2, 1, 1, 0);
SET @menu_erp_sys_job = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job, '新增', NULL, NULL, 'erp_cloud_erp_sys_job:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job, '修改', NULL, NULL, 'erp_cloud_erp_sys_job:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job, '删除', NULL, NULL, 'erp_cloud_erp_sys_job:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_job, 0);

-- 智企云 ERP 企业资源计划系统 / 调度作业 / 任务日志（erp_sys_job_log）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_dispatch, '任务日志', '/erp_cloud/dispatch/erp_sys_job_log/list', 'erp_sys_job_log/index', 'erp_cloud_erp_sys_job_log:list', 2, 1, 1, 0);
SET @menu_erp_sys_job_log = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job_log, '新增', NULL, NULL, 'erp_cloud_erp_sys_job_log:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job_log, '修改', NULL, NULL, 'erp_cloud_erp_sys_job_log:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_job_log, '删除', NULL, NULL, 'erp_cloud_erp_sys_job_log:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_job_log, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 邮件配置（erp_sys_mail）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '邮件配置', '/erp_cloud/other/erp_sys_mail/list', 'erp_sys_mail/index', 'erp_cloud_erp_sys_mail:list', 2, 1, 1, 0);
SET @menu_erp_sys_mail = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_mail, '新增', NULL, NULL, 'erp_cloud_erp_sys_mail:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_mail, '修改', NULL, NULL, 'erp_cloud_erp_sys_mail:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_mail, '删除', NULL, NULL, 'erp_cloud_erp_sys_mail:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_mail, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 短信配置（erp_sys_sms）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '短信配置', '/erp_cloud/other/erp_sys_sms/list', 'erp_sys_sms/index', 'erp_cloud_erp_sys_sms:list', 2, 1, 1, 0);
SET @menu_erp_sys_sms = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_sms, '新增', NULL, NULL, 'erp_cloud_erp_sys_sms:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_sms, '修改', NULL, NULL, 'erp_cloud_erp_sys_sms:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_sms, '删除', NULL, NULL, 'erp_cloud_erp_sys_sms:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_sms, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 通知模板（erp_sys_notify）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '通知模板', '/erp_cloud/other/erp_sys_notify/list', 'erp_sys_notify/index', 'erp_cloud_erp_sys_notify:list', 2, 1, 1, 0);
SET @menu_erp_sys_notify = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_notify, '新增', NULL, NULL, 'erp_cloud_erp_sys_notify:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_notify, '修改', NULL, NULL, 'erp_cloud_erp_sys_notify:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_notify, '删除', NULL, NULL, 'erp_cloud_erp_sys_notify:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_notify, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 接口配置（erp_sys_interface）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '接口配置', '/erp_cloud/other/erp_sys_interface/list', 'erp_sys_interface/index', 'erp_cloud_erp_sys_interface:list', 2, 1, 1, 0);
SET @menu_erp_sys_interface = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface, '新增', NULL, NULL, 'erp_cloud_erp_sys_interface:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface, '修改', NULL, NULL, 'erp_cloud_erp_sys_interface:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface, '删除', NULL, NULL, 'erp_cloud_erp_sys_interface:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_interface, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 接口日志（erp_sys_interface_log）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '接口日志', '/erp_cloud/system/erp_sys_interface_log/list', 'erp_sys_interface_log/index', 'erp_cloud_erp_sys_interface_log:list', 2, 1, 1, 0);
SET @menu_erp_sys_interface_log = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface_log, '新增', NULL, NULL, 'erp_cloud_erp_sys_interface_log:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface_log, '修改', NULL, NULL, 'erp_cloud_erp_sys_interface_log:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_interface_log, '删除', NULL, NULL, 'erp_cloud_erp_sys_interface_log:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_interface_log, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 系统集成（erp_sys_integration）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '系统集成', '/erp_cloud/other/erp_sys_integration/list', 'erp_sys_integration/index', 'erp_cloud_erp_sys_integration:list', 2, 1, 1, 0);
SET @menu_erp_sys_integration = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration, '新增', NULL, NULL, 'erp_cloud_erp_sys_integration:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration, '修改', NULL, NULL, 'erp_cloud_erp_sys_integration:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration, '删除', NULL, NULL, 'erp_cloud_erp_sys_integration:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_integration, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 版本记录（erp_sys_version）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '版本记录', '/erp_cloud/other/erp_sys_version/list', 'erp_sys_version/index', 'erp_cloud_erp_sys_version:list', 2, 1, 1, 0);
SET @menu_erp_sys_version = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_version, '新增', NULL, NULL, 'erp_cloud_erp_sys_version:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_version, '修改', NULL, NULL, 'erp_cloud_erp_sys_version:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_version, '删除', NULL, NULL, 'erp_cloud_erp_sys_version:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_version, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 升级记录（erp_sys_upgrade）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '升级记录', '/erp_cloud/other/erp_sys_upgrade/list', 'erp_sys_upgrade/index', 'erp_cloud_erp_sys_upgrade:list', 2, 1, 1, 0);
SET @menu_erp_sys_upgrade = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_upgrade, '新增', NULL, NULL, 'erp_cloud_erp_sys_upgrade:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_upgrade, '修改', NULL, NULL, 'erp_cloud_erp_sys_upgrade:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_upgrade, '删除', NULL, NULL, 'erp_cloud_erp_sys_upgrade:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_upgrade, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 健康检查（erp_sys_health）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '健康检查', '/erp_cloud/other/erp_sys_health/list', 'erp_sys_health/index', 'erp_cloud_erp_sys_health:list', 2, 1, 1, 0);
SET @menu_erp_sys_health = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_health, '新增', NULL, NULL, 'erp_cloud_erp_sys_health:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_health, '修改', NULL, NULL, 'erp_cloud_erp_sys_health:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_health, '删除', NULL, NULL, 'erp_cloud_erp_sys_health:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_health, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 系统监控（erp_sys_monitor）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '系统监控', '/erp_cloud/other/erp_sys_monitor/list', 'erp_sys_monitor/index', 'erp_cloud_erp_sys_monitor:list', 2, 1, 1, 0);
SET @menu_erp_sys_monitor = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_monitor, '新增', NULL, NULL, 'erp_cloud_erp_sys_monitor:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_monitor, '修改', NULL, NULL, 'erp_cloud_erp_sys_monitor:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_monitor, '删除', NULL, NULL, 'erp_cloud_erp_sys_monitor:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_monitor, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 系统告警（erp_sys_alert）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '系统告警', '/erp_cloud/other/erp_sys_alert/list', 'erp_sys_alert/index', 'erp_cloud_erp_sys_alert:list', 2, 1, 1, 0);
SET @menu_erp_sys_alert = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_alert, '新增', NULL, NULL, 'erp_cloud_erp_sys_alert:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_alert, '修改', NULL, NULL, 'erp_cloud_erp_sys_alert:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_alert, '删除', NULL, NULL, 'erp_cloud_erp_sys_alert:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_alert, 0);

-- 智企云 ERP 企业资源计划系统 / 系统管理 / 错误日志（erp_sys_error）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_system, '错误日志', '/erp_cloud/system/erp_sys_error/list', 'erp_sys_error/index', 'erp_cloud_erp_sys_error:list', 2, 1, 1, 0);
SET @menu_erp_sys_error = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_error, '新增', NULL, NULL, 'erp_cloud_erp_sys_error:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_error, '修改', NULL, NULL, 'erp_cloud_erp_sys_error:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_error, '删除', NULL, NULL, 'erp_cloud_erp_sys_error:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_error, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 缓存管理（erp_sys_cache）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '缓存管理', '/erp_cloud/other/erp_sys_cache/list', 'erp_sys_cache/index', 'erp_cloud_erp_sys_cache:list', 2, 1, 1, 0);
SET @menu_erp_sys_cache = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_cache, '新增', NULL, NULL, 'erp_cloud_erp_sys_cache:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_cache, '修改', NULL, NULL, 'erp_cloud_erp_sys_cache:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_cache, '删除', NULL, NULL, 'erp_cloud_erp_sys_cache:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_cache, 0);

-- 智企云 ERP 企业资源计划系统 / 基础资料 / 系统参数（erp_sys_param）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_base, '系统参数', '/erp_cloud/base/erp_sys_param/list', 'erp_sys_param/index', 'erp_cloud_erp_sys_param:list', 2, 1, 1, 0);
SET @menu_erp_sys_param = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_param, '新增', NULL, NULL, 'erp_cloud_erp_sys_param:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_param, '修改', NULL, NULL, 'erp_cloud_erp_sys_param:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_param, '删除', NULL, NULL, 'erp_cloud_erp_sys_param:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_param, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 凭证号段（erp_gl_voucher_seq）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '凭证号段', '/erp_cloud/other/erp_gl_voucher_seq/list', 'erp_gl_voucher_seq/index', 'erp_cloud_erp_gl_voucher_seq:list', 2, 1, 1, 0);
SET @menu_erp_gl_voucher_seq = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_seq, '新增', NULL, NULL, 'erp_cloud_erp_gl_voucher_seq:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_seq, '修改', NULL, NULL, 'erp_cloud_erp_gl_voucher_seq:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_gl_voucher_seq, '删除', NULL, NULL, 'erp_cloud_erp_gl_voucher_seq:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_gl_voucher_seq, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 会话令牌（erp_sys_session）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '会话令牌', '/erp_cloud/other/erp_sys_session/list', 'erp_sys_session/index', 'erp_cloud_erp_sys_session:list', 2, 1, 1, 0);
SET @menu_erp_sys_session = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_session, '新增', NULL, NULL, 'erp_cloud_erp_sys_session:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_session, '修改', NULL, NULL, 'erp_cloud_erp_sys_session:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_session, '删除', NULL, NULL, 'erp_cloud_erp_sys_session:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_session, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 口令历史（erp_sys_credential）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '口令历史', '/erp_cloud/other/erp_sys_credential/list', 'erp_sys_credential/index', 'erp_cloud_erp_sys_credential:list', 2, 1, 1, 0);
SET @menu_erp_sys_credential = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_credential, '新增', NULL, NULL, 'erp_cloud_erp_sys_credential:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_credential, '修改', NULL, NULL, 'erp_cloud_erp_sys_credential:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_credential, '删除', NULL, NULL, 'erp_cloud_erp_sys_credential:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_credential, 0);

-- 智企云 ERP 企业资源计划系统 / 其他 / 接口授权记录（erp_sys_integration_auth）
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@dir_grp_other, '接口授权记录', '/erp_cloud/other/erp_sys_integration_auth/list', 'erp_sys_integration_auth/index', 'erp_cloud_erp_sys_integration_auth:list', 2, 1, 1, 0);
SET @menu_erp_sys_integration_auth = LAST_INSERT_ID();
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration_auth, '新增', NULL, NULL, 'erp_cloud_erp_sys_integration_auth:add', 3, 1, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration_auth, '修改', NULL, NULL, 'erp_cloud_erp_sys_integration_auth:edit', 3, 2, 1, 0);
INSERT INTO sys_menu (parent_id, name, path, component, perms, type, sort, status, deleted)
VALUES (@menu_erp_sys_integration_auth, '删除', NULL, NULL, 'erp_cloud_erp_sys_integration_auth:remove', 3, 3, 1, 0);
INSERT INTO sys_role_menu (role_id, menu_id, deleted) VALUES (1, @menu_erp_sys_integration_auth, 0);

COMMIT;

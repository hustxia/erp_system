-- ============================================================
-- 智企云 ERP 核心业务闭环模型（依据《ERP表结构业务合规性审查报告》第10章）
-- 版本：V1_0  日期：2026-12-23
-- 说明：与原有 erp_* 演示表并存，不删除、不改动原有 1010 张表
-- 规范：雪花ID(应用生成) / 统一审计字段 /  DECIMAL 精度 / 唯一约束 / CHECK / 外键
-- ============================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ---------- 10.2.1 company 公司 ----------
DROP TABLE IF EXISTS `company`;
CREATE TABLE `company` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `company_code` varchar(32) NOT NULL COMMENT '公司编码，唯一',
  `company_name` varchar(128) NOT NULL COMMENT '公司名称',
  `legal_name` varchar(128) NOT NULL COMMENT '法定名称',
  `credit_code` varchar(32) NOT NULL COMMENT '统一社会信用代码',
  `tax_no` varchar(32) NULL COMMENT '税务登记号',
  `base_currency_code` char(3) NOT NULL COMMENT '记账本位币',
  `country_code` char(2) NOT NULL COMMENT '国家/地区代码',
  `address` varchar(255) NULL COMMENT '注册地址',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_company_code` (`company_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='公司';

-- ---------- 10.2.2 org 组织部门 ----------
DROP TABLE IF EXISTS `org`;
CREATE TABLE `org` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `org_code` varchar(32) NOT NULL COMMENT '组织编码',
  `org_name` varchar(128) NOT NULL COMMENT '组织名称',
  `parent_org_id` bigint NULL COMMENT '上级组织',
  `org_type` tinyint NOT NULL COMMENT '公司/部门/车间/班组',
  `cost_center_id` bigint NULL COMMENT '默认成本中心',
  `manager_user_id` bigint NULL COMMENT '负责人',
  `effective_date` date NOT NULL COMMENT '生效日期',
  `expire_date` date NULL COMMENT '失效日期',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_org_code` (`company_id`, `org_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='组织部门';

-- ---------- 10.2.3 gl_book 账套 ----------
DROP TABLE IF EXISTS `gl_book`;
CREATE TABLE `gl_book` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `book_code` varchar(32) NOT NULL COMMENT '账套编码',
  `book_name` varchar(128) NOT NULL COMMENT '账套名称',
  `base_currency_code` char(3) NOT NULL COMMENT '本位币',
  `calendar_type` varchar(16) NOT NULL COMMENT '自然月/自定义会计日历',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_book_code` (`company_id`, `book_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='账套';

-- ---------- 10.2.4 uom 计量单位 ----------
DROP TABLE IF EXISTS `uom`;
CREATE TABLE `uom` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `uom_code` varchar(16) NOT NULL COMMENT '单位编码',
  `uom_name` varchar(32) NOT NULL COMMENT '单位名称',
  `uom_category` tinyint NOT NULL COMMENT '数量/重量/体积/长度/包装',
  `decimal_places` tinyint NOT NULL COMMENT '数量保留小数位，0～6',
  `is_base_uom` tinyint NOT NULL COMMENT '是否基本单位',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_uom_code` (`company_id`, `uom_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='计量单位';

-- ---------- 10.2.5 uom_conversion 单位换算 ----------
DROP TABLE IF EXISTS `uom_conversion`;
CREATE TABLE `uom_conversion` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `material_id` bigint NULL COMMENT '物料；空表示全局换算',
  `from_uom_id` bigint NOT NULL COMMENT '来源单位',
  `to_uom_id` bigint NOT NULL COMMENT '目标基本单位',
  `conversion_rate` decimal(18,8) NOT NULL COMMENT '1 来源单位等于的目标数量，必须大于 0',
  `effective_date` date NOT NULL COMMENT '生效日期',
  `expire_date` date NULL COMMENT '失效日期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_uom_conversion` (`company_id`, `material_id`, `from_uom_id`, `to_uom_id`, `effective_date`),
  CONSTRAINT `ck_uom_conversion_1` CHECK (conversion_rate > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='单位换算';

-- ---------- 10.2.6 currency 币种 ----------
DROP TABLE IF EXISTS `currency`;
CREATE TABLE `currency` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `currency_code` char(3) NOT NULL COMMENT 'ISO 4217 币种代码',
  `currency_name` varchar(32) NOT NULL COMMENT '币种名称',
  `decimal_places` tinyint NOT NULL COMMENT '金额小数位，通常为 2',
  `is_base_currency` tinyint NOT NULL COMMENT '是否本位币',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_currency_code` (`company_id`, `currency_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='币种';

-- ---------- 10.2.7 exchange_rate 汇率 ----------
DROP TABLE IF EXISTS `exchange_rate`;
CREATE TABLE `exchange_rate` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `base_currency_code` char(3) NOT NULL COMMENT '目标本位币',
  `rate_type` varchar(16) NOT NULL COMMENT '记账/预算/结算汇率',
  `rate_date` date NOT NULL COMMENT '汇率日期',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '汇率，必须大于 0',
  `source` varchar(32) NULL COMMENT '手工/银行/接口',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_exchange_rate` (`company_id`, `currency_code`, `base_currency_code`, `rate_type`, `rate_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='汇率';

-- ---------- 10.2.8 material 物料 ----------
DROP TABLE IF EXISTS `material`;
CREATE TABLE `material` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `material_code` varchar(64) NOT NULL COMMENT '物料编码',
  `material_name` varchar(128) NOT NULL COMMENT '物料名称',
  `specification` varchar(255) NULL COMMENT '规格型号',
  `category_id` bigint NOT NULL COMMENT '物料分类',
  `base_uom_id` bigint NOT NULL COMMENT '基本计量单位',
  `purchase_uom_id` bigint NULL COMMENT '采购单位',
  `stock_uom_id` bigint NOT NULL COMMENT '库存单位',
  `sale_uom_id` bigint NULL COMMENT '销售单位',
  `item_type` tinyint NOT NULL COMMENT '原材料/半成品/产成品/服务/虚拟件',
  `tracking_type` tinyint NOT NULL COMMENT '无/批次/序列号',
  `shelf_life_days` int NULL COMMENT '保质天数',
  `standard_cost` decimal(18,6) NULL COMMENT '标准成本',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_code` (`company_id`, `material_code`),
  KEY `idx_material_category` (`company_id`, `category_id`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='物料';

-- ---------- 10.2.9 material_category 物料分类 ----------
DROP TABLE IF EXISTS `material_category`;
CREATE TABLE `material_category` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `category_code` varchar(32) NOT NULL COMMENT '分类编码',
  `category_name` varchar(64) NOT NULL COMMENT '分类名称',
  `parent_category_id` bigint NULL COMMENT '上级分类',
  `category_level` tinyint NOT NULL COMMENT '层级',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_category` (`company_id`, `category_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='物料分类';

-- ---------- 10.2.10 material_uom 物料单位关系 ----------
DROP TABLE IF EXISTS `material_uom`;
CREATE TABLE `material_uom` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `material_id` bigint NOT NULL COMMENT '物料',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `uom_role` tinyint NOT NULL COMMENT '采购/库存/销售/生产',
  `conversion_rate` decimal(18,8) NOT NULL COMMENT '相对基本单位的换算率',
  `barcode` varchar(64) NULL COMMENT '单位条码',
  `is_default` tinyint NOT NULL COMMENT '是否该角色默认单位',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_uom` (`company_id`, `material_id`, `uom_id`, `uom_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='物料单位关系';

-- ---------- 10.2.11 partner 客商 ----------
DROP TABLE IF EXISTS `partner`;
CREATE TABLE `partner` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `partner_code` varchar(64) NOT NULL COMMENT '客商编码',
  `partner_name` varchar(128) NOT NULL COMMENT '客商名称',
  `partner_type` tinyint NOT NULL COMMENT '客户/供应商/两者',
  `credit_code` varchar(32) NOT NULL COMMENT '统一社会信用代码',
  `tax_no` varchar(32) NULL COMMENT '税号',
  `credit_limit` decimal(18,4) NULL COMMENT '信用额度',
  `payment_term_days` int NULL COMMENT '默认账期',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_partner_code` (`company_id`, `partner_code`),
  KEY `idx_partner_type_status` (`company_id`, `partner_type`, `status`),
  CONSTRAINT `ck_partner_1` CHECK (credit_limit >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客商';

-- ---------- 10.2.11 partner_address 客商地址 ----------
DROP TABLE IF EXISTS `partner_address`;
CREATE TABLE `partner_address` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `partner_id` bigint NOT NULL COMMENT '客商',
  `address_type` tinyint NOT NULL COMMENT '注册/收货/开票/付款',
  `receiver_name` varchar(64) NULL COMMENT '收货人',
  `phone` varchar(32) NULL COMMENT '电话',
  `country_code` char(2) NOT NULL COMMENT '国家/地区',
  `province_code` varchar(16) NULL COMMENT '省编码',
  `city_code` varchar(16) NULL COMMENT '市编码',
  `district_code` varchar(16) NULL COMMENT '区县编码',
  `address_detail` varchar(255) NOT NULL COMMENT '详细地址',
  `is_default` tinyint NOT NULL COMMENT '是否默认',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_partner_address` (`company_id`, `partner_id`, `address_type`, `is_default`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客商地址';

-- ---------- 10.2.12 warehouse 仓库 ----------
DROP TABLE IF EXISTS `warehouse`;
CREATE TABLE `warehouse` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `warehouse_code` varchar(32) NOT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(128) NOT NULL COMMENT '仓库名称',
  `site_id` bigint NOT NULL COMMENT '所属地点/工厂',
  `warehouse_type` tinyint NOT NULL COMMENT '原料/成品/半成品/待检/不良品/委外',
  `manager_user_id` bigint NULL COMMENT '仓库负责人',
  `allow_negative_stock` tinyint NOT NULL COMMENT '是否允许负库存，默认 0',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_warehouse_code` (`company_id`, `warehouse_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='仓库';

-- ---------- 10.2.13 location 库位 ----------
DROP TABLE IF EXISTS `location`;
CREATE TABLE `location` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `warehouse_id` bigint NOT NULL COMMENT '仓库',
  `location_code` varchar(32) NOT NULL COMMENT '库位编码',
  `location_name` varchar(64) NOT NULL COMMENT '库位名称',
  `location_type` tinyint NOT NULL COMMENT '存储/收货/发货/暂存/不合格',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_location` (`company_id`, `warehouse_id`, `location_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='库位';

-- ---------- 10.2.14 gl_account 会计科目 ----------
DROP TABLE IF EXISTS `gl_account`;
CREATE TABLE `gl_account` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `book_id` bigint NOT NULL COMMENT '账套',
  `account_code` varchar(32) NOT NULL COMMENT '科目编码',
  `account_name` varchar(128) NOT NULL COMMENT '科目名称',
  `parent_account_id` bigint NULL COMMENT '上级科目',
  `account_type` tinyint NOT NULL COMMENT '资产/负债/权益/收入/费用',
  `balance_direction` tinyint NOT NULL COMMENT '借方/贷方',
  `is_postable` tinyint NOT NULL COMMENT '是否允许记账',
  `currency_code` char(3) NULL COMMENT '外币核算币种',
  `aux_rule_mask` bigint NOT NULL COMMENT '辅助核算位掩码：客户/供应商/部门/成本中心等',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_gl_account` (`company_id`, `book_id`, `account_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会计科目';

-- ---------- 10.2.15 gl_period 会计期间 ----------
DROP TABLE IF EXISTS `gl_period`;
CREATE TABLE `gl_period` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `book_id` bigint NOT NULL COMMENT '账套',
  `fiscal_year` int NOT NULL COMMENT '会计年度',
  `period_no` tinyint NOT NULL COMMENT '期间号 1～12/13',
  `start_date` date NOT NULL COMMENT '开始日期',
  `end_date` date NOT NULL COMMENT '结束日期',
  `period_status` tinyint NOT NULL COMMENT '开放/关闭/已结账',
  `closed_at` datetime(3) NULL COMMENT '结账时间',
  `closed_by` bigint NULL COMMENT '结账人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_gl_period` (`company_id`, `book_id`, `fiscal_year`, `period_no`),
  CONSTRAINT `ck_gl_period_1` CHECK (start_date <= end_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会计期间';

-- ---------- 10.3.1 purchase_request 采购申请头 ----------
DROP TABLE IF EXISTS `purchase_request`;
CREATE TABLE `purchase_request` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `request_no` varchar(64) NOT NULL COMMENT '申请单号',
  `request_date` date NOT NULL COMMENT '申请日期',
  `org_id` bigint NOT NULL COMMENT '申请组织',
  `requester_id` bigint NOT NULL COMMENT '申请人',
  `required_date` date NULL COMMENT '最晚需求日期',
  `request_type` tinyint NOT NULL COMMENT '常规/紧急/补货/项目',
  `total_amount` decimal(18,4) NOT NULL COMMENT '申请金额合计',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `approval_status` tinyint NOT NULL COMMENT '审批状态',
  `approved_by` bigint NULL COMMENT '审批人',
  `approved_at` datetime(3) NULL COMMENT '审批时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_purchase_request` (`company_id`, `request_no`),
  CONSTRAINT `ck_purchase_request_1` CHECK (`total_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购申请头';

-- ---------- 10.3.2 purchase_request_item 采购申请明细 ----------
DROP TABLE IF EXISTS `purchase_request_item`;
CREATE TABLE `purchase_request_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `request_id` bigint NOT NULL COMMENT '申请单',
  `line_no` int NOT NULL COMMENT '行号',
  `material_id` bigint NOT NULL COMMENT '物料',
  `qty` decimal(18,6) NOT NULL COMMENT '申请数量，大于 0',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `required_date` date NULL COMMENT '行需求日期',
  `estimated_unit_price` decimal(18,6) NULL COMMENT '预估单价',
  `estimated_amount` decimal(18,4) NULL COMMENT '预估金额',
  `ordered_qty` decimal(18,6) NOT NULL COMMENT '已下单数量',
  `demand_source_type` varchar(32) NULL COMMENT 'MRP/手工/项目',
  `demand_source_id` bigint NULL COMMENT '需求来源',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_request_item` (`request_id`, `line_no`),
  CONSTRAINT `fk_purchase_request_item_request_id` FOREIGN KEY (`request_id`) REFERENCES `purchase_request` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_purchase_request_item_1` CHECK (qty > 0),
  CONSTRAINT `ck_purchase_request_item_2` CHECK (`estimated_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购申请明细';

-- ---------- 10.3.3 purchase_order 采购订单头 ----------
DROP TABLE IF EXISTS `purchase_order`;
CREATE TABLE `purchase_order` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号',
  `order_date` date NOT NULL COMMENT '订单日期',
  `supplier_id` bigint NOT NULL COMMENT '供应商',
  `org_id` bigint NOT NULL COMMENT '采购组织',
  `buyer_id` bigint NOT NULL COMMENT '采购员',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '记账汇率',
  `total_qty` decimal(18,6) NOT NULL COMMENT '数量合计',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  `local_net_amount` decimal(18,4) NOT NULL COMMENT '本位币未税金额',
  `local_tax_amount` decimal(18,4) NOT NULL COMMENT '本位币税额',
  `local_gross_amount` decimal(18,4) NOT NULL COMMENT '本位币含税金额',
  `delivery_date` date NULL COMMENT '约定交付日期',
  `payment_term_days` int NULL COMMENT '账期',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `approval_status` tinyint NOT NULL COMMENT '审批状态',
  `approved_by` bigint NULL COMMENT '审批人',
  `approved_at` datetime(3) NULL COMMENT '审批时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_purchase_order` (`company_id`, `order_no`),
  KEY `idx_po_supplier_date` (`company_id`, `supplier_id`, `order_date`),
  CONSTRAINT `ck_purchase_order_1` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_purchase_order_2` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_purchase_order_3` CHECK (`gross_amount` >= 0),
  CONSTRAINT `ck_purchase_order_4` CHECK (`local_net_amount` >= 0),
  CONSTRAINT `ck_purchase_order_5` CHECK (`local_tax_amount` >= 0),
  CONSTRAINT `ck_purchase_order_6` CHECK (`local_gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购订单头';

-- ---------- 10.3.4 purchase_order_item 采购订单明细 ----------
DROP TABLE IF EXISTS `purchase_order_item`;
CREATE TABLE `purchase_order_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `order_id` bigint NOT NULL COMMENT '采购订单',
  `line_no` int NOT NULL COMMENT '行号',
  `request_item_id` bigint NULL COMMENT '来源申请行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `qty` decimal(18,6) NOT NULL COMMENT '订单数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `unit_price` decimal(18,6) NOT NULL COMMENT '未税单价',
  `tax_rate` decimal(5,2) NOT NULL COMMENT '税率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  `delivery_date` date NULL COMMENT '行交付日期',
  `warehouse_id` bigint NOT NULL COMMENT '默认收货仓库',
  `received_qty` decimal(18,6) NOT NULL COMMENT '累计收货数量',
  `returned_qty` decimal(18,6) NOT NULL COMMENT '累计退货数量',
  `invoiced_qty` decimal(18,6) NOT NULL COMMENT '累计开票数量',
  `settled_qty` decimal(18,6) NOT NULL COMMENT '累计结算数量',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_po_item` (`order_id`, `line_no`),
  KEY `idx_po_item_order` (`order_id`),
  KEY `idx_po_item_material` (`company_id`, `material_id`),
  CONSTRAINT `fk_purchase_order_item_order_id` FOREIGN KEY (`order_id`) REFERENCES `purchase_order` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_purchase_order_item_1` CHECK (qty > 0),
  CONSTRAINT `ck_purchase_order_item_2` CHECK (received_qty >= 0 AND returned_qty >= 0),
  CONSTRAINT `ck_purchase_order_item_3` CHECK (`tax_rate` BETWEEN 0 AND 100),
  CONSTRAINT `ck_purchase_order_item_4` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_purchase_order_item_5` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_purchase_order_item_6` CHECK (`gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购订单明细';

-- ---------- 10.3.5 purchase_receipt 收货单头 ----------
DROP TABLE IF EXISTS `purchase_receipt`;
CREATE TABLE `purchase_receipt` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `receipt_no` varchar(64) NOT NULL COMMENT '收货单号',
  `receipt_date` date NOT NULL COMMENT '收货日期',
  `supplier_id` bigint NOT NULL COMMENT '供应商',
  `warehouse_id` bigint NOT NULL COMMENT '收货仓库',
  `source_type` varchar(32) NOT NULL COMMENT '采购订单/委外/退货',
  `source_id` bigint NOT NULL COMMENT '来源单据',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `post_status` tinyint NOT NULL COMMENT '库存过账状态',
  `posted_at` datetime(3) NULL COMMENT '过账时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_purchase_receipt` (`company_id`, `receipt_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收货单头';

-- ---------- 10.3.6 purchase_receipt_item 收货明细 ----------
DROP TABLE IF EXISTS `purchase_receipt_item`;
CREATE TABLE `purchase_receipt_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `receipt_id` bigint NOT NULL COMMENT '收货单',
  `line_no` int NOT NULL COMMENT '行号',
  `order_item_id` bigint NOT NULL COMMENT '采购订单行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `location_id` bigint NOT NULL COMMENT '收货库位',
  `qty` decimal(18,6) NOT NULL COMMENT '实收数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `production_date` date NULL COMMENT '生产日期',
  `expiry_date` date NULL COMMENT '有效期',
  `stock_status` tinyint NOT NULL COMMENT '库存状态',
  `quality_result` tinyint NULL COMMENT '质检结论',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_receipt_item` (`receipt_id`, `line_no`),
  KEY `idx_receipt_order_item` (`order_item_id`),
  CONSTRAINT `fk_purchase_receipt_item_receipt_id` FOREIGN KEY (`receipt_id`) REFERENCES `purchase_receipt` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_purchase_receipt_item_1` CHECK (qty > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收货明细';

-- ---------- 10.3.7 ap_invoice 采购发票/应付单 ----------
DROP TABLE IF EXISTS `ap_invoice`;
CREATE TABLE `ap_invoice` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `invoice_no` varchar(64) NOT NULL COMMENT '发票号',
  `invoice_type` tinyint NOT NULL COMMENT '专票/普票/红字/电子票',
  `supplier_id` bigint NOT NULL COMMENT '供应商',
  `invoice_date` date NOT NULL COMMENT '开票日期',
  `due_date` date NOT NULL COMMENT '到期日',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '汇率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '价税合计',
  `local_gross_amount` decimal(18,4) NOT NULL COMMENT '本位币价税合计',
  `settled_amount` decimal(18,4) NOT NULL COMMENT '累计核销金额',
  `unsettled_amount` decimal(18,4) NOT NULL COMMENT '未核销金额',
  `post_status` tinyint NOT NULL COMMENT '应付过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_invoice` (`company_id`, `supplier_id`, `invoice_no`, `invoice_type`),
  KEY `idx_ap_supplier_due` (`company_id`, `supplier_id`, `due_date`, `post_status`),
  CONSTRAINT `ck_ap_invoice_1` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_2` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_3` CHECK (`gross_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_4` CHECK (`local_gross_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_5` CHECK (`settled_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_6` CHECK (`unsettled_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购发票/应付单';

-- ---------- 10.3.8 ap_invoice_item 采购发票明细 ----------
DROP TABLE IF EXISTS `ap_invoice_item`;
CREATE TABLE `ap_invoice_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `invoice_id` bigint NOT NULL COMMENT '发票',
  `line_no` int NOT NULL COMMENT '行号',
  `receipt_item_id` bigint NOT NULL COMMENT '收货来源行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `qty` decimal(18,6) NOT NULL COMMENT '开票数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `unit_price` decimal(18,6) NOT NULL COMMENT '未税单价',
  `tax_rate` decimal(5,2) NOT NULL COMMENT '税率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_invoice_item` (`invoice_id`, `line_no`),
  CONSTRAINT `fk_ap_invoice_item_invoice_id` FOREIGN KEY (`invoice_id`) REFERENCES `ap_invoice` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_ap_invoice_item_1` CHECK (`tax_rate` BETWEEN 0 AND 100),
  CONSTRAINT `ck_ap_invoice_item_2` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_item_3` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_ap_invoice_item_4` CHECK (`gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='采购发票明细';

-- ---------- 10.3.9 ap_payment 付款单 ----------
DROP TABLE IF EXISTS `ap_payment`;
CREATE TABLE `ap_payment` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payment_no` varchar(64) NOT NULL COMMENT '付款单号',
  `payment_date` date NOT NULL COMMENT '付款日期',
  `supplier_id` bigint NOT NULL COMMENT '供应商',
  `bank_account_id` bigint NOT NULL COMMENT '付款银行账户',
  `currency_code` char(3) NOT NULL COMMENT '币种',
  `payment_amount` decimal(18,4) NOT NULL COMMENT '付款金额',
  `local_payment_amount` decimal(18,4) NOT NULL COMMENT '本位币金额',
  `payment_method` tinyint NOT NULL COMMENT '银行/现金/票据',
  `post_status` tinyint NOT NULL COMMENT '资金过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_payment` (`company_id`, `payment_no`),
  CONSTRAINT `ck_ap_payment_1` CHECK (`payment_amount` >= 0),
  CONSTRAINT `ck_ap_payment_2` CHECK (`local_payment_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='付款单';

-- ---------- 10.3.10 ap_payment_item 付款核销明细 ----------
DROP TABLE IF EXISTS `ap_payment_item`;
CREATE TABLE `ap_payment_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payment_id` bigint NOT NULL COMMENT '付款单',
  `line_no` int NOT NULL COMMENT '行号',
  `invoice_id` bigint NOT NULL COMMENT '应付发票',
  `allocated_amount` decimal(18,4) NOT NULL COMMENT '本次核销金额',
  `discount_amount` decimal(18,4) NOT NULL COMMENT '付款折扣',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_payment_item` (`payment_id`, `line_no`),
  CONSTRAINT `fk_ap_payment_item_payment_id` FOREIGN KEY (`payment_id`) REFERENCES `ap_payment` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_ap_payment_item_1` CHECK (allocated_amount > 0),
  CONSTRAINT `ck_ap_payment_item_2` CHECK (`discount_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='付款核销明细';

-- ---------- 10.3.11 ap_offset 应付红冲/预付款抵账 ----------
DROP TABLE IF EXISTS `ap_offset`;
CREATE TABLE `ap_offset` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `offset_no` varchar(64) NOT NULL COMMENT '核销/抵账单号',
  `offset_date` date NOT NULL COMMENT '业务日期',
  `supplier_id` bigint NOT NULL COMMENT '供应商',
  `offset_type` tinyint NOT NULL COMMENT '红冲/预付抵账/应付转应付',
  `total_amount` decimal(18,4) NOT NULL COMMENT '总金额',
  `post_status` tinyint NOT NULL COMMENT '过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_offset` (`company_id`, `offset_no`),
  CONSTRAINT `ck_ap_offset_1` CHECK (`total_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='应付红冲/预付款抵账';

-- ---------- 10.3.12 ap_offset_item 应付核销明细 ----------
DROP TABLE IF EXISTS `ap_offset_item`;
CREATE TABLE `ap_offset_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `offset_id` bigint NOT NULL COMMENT '核销单',
  `line_no` int NOT NULL COMMENT '行号',
  `source_doc_type` varchar(32) NOT NULL COMMENT '发票/预付款/贷项通知',
  `source_doc_id` bigint NOT NULL COMMENT '来源单据',
  `target_doc_type` varchar(32) NOT NULL COMMENT '发票/付款单',
  `target_doc_id` bigint NOT NULL COMMENT '目标单据',
  `offset_amount` decimal(18,4) NOT NULL COMMENT '核销金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ap_offset_item` (`offset_id`, `line_no`),
  CONSTRAINT `ck_ap_offset_item_1` CHECK (`offset_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='应付核销明细';

-- ---------- 10.4.1 sales_order 销售订单头 ----------
DROP TABLE IF EXISTS `sales_order`;
CREATE TABLE `sales_order` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号',
  `order_date` date NOT NULL COMMENT '订单日期',
  `customer_id` bigint NOT NULL COMMENT '客户',
  `sales_org_id` bigint NOT NULL COMMENT '销售组织',
  `salesperson_id` bigint NOT NULL COMMENT '销售员',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '汇率',
  `total_qty` decimal(18,6) NOT NULL COMMENT '数量合计',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  `local_net_amount` decimal(18,4) NOT NULL COMMENT '本位币未税金额',
  `local_tax_amount` decimal(18,4) NOT NULL COMMENT '本位币税额',
  `local_gross_amount` decimal(18,4) NOT NULL COMMENT '本位币含税金额',
  `requested_delivery_date` date NULL COMMENT '要求交货日期',
  `ship_to_address_id` bigint NOT NULL COMMENT '收货地址',
  `credit_check_status` tinyint NOT NULL COMMENT '信用检查状态',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `approval_status` tinyint NOT NULL COMMENT '审批状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sales_order` (`company_id`, `order_no`),
  KEY `idx_so_customer_date` (`company_id`, `customer_id`, `order_date`),
  CONSTRAINT `ck_sales_order_1` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_sales_order_2` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_sales_order_3` CHECK (`gross_amount` >= 0),
  CONSTRAINT `ck_sales_order_4` CHECK (`local_net_amount` >= 0),
  CONSTRAINT `ck_sales_order_5` CHECK (`local_tax_amount` >= 0),
  CONSTRAINT `ck_sales_order_6` CHECK (`local_gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='销售订单头';

-- ---------- 10.4.2 sales_order_item 销售订单明细 ----------
DROP TABLE IF EXISTS `sales_order_item`;
CREATE TABLE `sales_order_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `order_id` bigint NOT NULL COMMENT '销售订单',
  `line_no` int NOT NULL COMMENT '行号',
  `material_id` bigint NOT NULL COMMENT '物料',
  `qty` decimal(18,6) NOT NULL COMMENT '订单数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `unit_price` decimal(18,6) NOT NULL COMMENT '未税单价',
  `tax_rate` decimal(5,2) NOT NULL COMMENT '税率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  `delivery_date` date NULL COMMENT '行交货日期',
  `warehouse_id` bigint NOT NULL COMMENT '发货仓库',
  `delivered_qty` decimal(18,6) NOT NULL COMMENT '累计发货数量',
  `returned_qty` decimal(18,6) NOT NULL COMMENT '累计退货数量',
  `invoiced_qty` decimal(18,6) NOT NULL COMMENT '累计开票数量',
  `settled_qty` decimal(18,6) NOT NULL COMMENT '累计结算数量',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_so_item` (`order_id`, `line_no`),
  KEY `idx_so_item_order` (`order_id`),
  CONSTRAINT `fk_sales_order_item_order_id` FOREIGN KEY (`order_id`) REFERENCES `sales_order` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_sales_order_item_1` CHECK (qty > 0),
  CONSTRAINT `ck_sales_order_item_2` CHECK (`tax_rate` BETWEEN 0 AND 100),
  CONSTRAINT `ck_sales_order_item_3` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_sales_order_item_4` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_sales_order_item_5` CHECK (`gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='销售订单明细';

-- ---------- 10.4.3 sales_delivery 发货单头 ----------
DROP TABLE IF EXISTS `sales_delivery`;
CREATE TABLE `sales_delivery` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `delivery_no` varchar(64) NOT NULL COMMENT '发货单号',
  `delivery_date` date NOT NULL COMMENT '发货日期',
  `customer_id` bigint NOT NULL COMMENT '客户',
  `warehouse_id` bigint NOT NULL COMMENT '发货仓库',
  `ship_to_address_id` bigint NOT NULL COMMENT '收货地址',
  `carrier_id` bigint NULL COMMENT '承运商',
  `tracking_no` varchar(64) NULL COMMENT '物流单号',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `post_status` tinyint NOT NULL COMMENT '库存过账状态',
  `posted_at` datetime(3) NULL COMMENT '过账时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sales_delivery` (`company_id`, `delivery_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='发货单头';

-- ---------- 10.4.4 sales_delivery_item 发货明细 ----------
DROP TABLE IF EXISTS `sales_delivery_item`;
CREATE TABLE `sales_delivery_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `delivery_id` bigint NOT NULL COMMENT '发货单',
  `line_no` int NOT NULL COMMENT '行号',
  `order_item_id` bigint NOT NULL COMMENT '销售订单行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `location_id` bigint NOT NULL COMMENT '发货库位',
  `qty` decimal(18,6) NOT NULL COMMENT '实发数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `serial_no` varchar(64) NULL COMMENT '序列号，序列号管理物料逐行记录',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_delivery_item` (`delivery_id`, `line_no`),
  CONSTRAINT `fk_sales_delivery_item_delivery_id` FOREIGN KEY (`delivery_id`) REFERENCES `sales_delivery` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_sales_delivery_item_1` CHECK (qty > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='发货明细';

-- ---------- 10.4.5 ar_invoice 销售发票/应收单 ----------
DROP TABLE IF EXISTS `ar_invoice`;
CREATE TABLE `ar_invoice` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `invoice_no` varchar(64) NOT NULL COMMENT '发票号',
  `invoice_type` tinyint NOT NULL COMMENT '专票/普票/红字/电子票',
  `customer_id` bigint NOT NULL COMMENT '客户',
  `invoice_date` date NOT NULL COMMENT '开票日期',
  `due_date` date NOT NULL COMMENT '到期日',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '汇率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '价税合计',
  `local_gross_amount` decimal(18,4) NOT NULL COMMENT '本位币价税合计',
  `settled_amount` decimal(18,4) NOT NULL COMMENT '累计核销金额',
  `unsettled_amount` decimal(18,4) NOT NULL COMMENT '未核销金额',
  `post_status` tinyint NOT NULL COMMENT '应收过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_invoice` (`company_id`, `customer_id`, `invoice_no`, `invoice_type`),
  KEY `idx_ar_customer_due` (`company_id`, `customer_id`, `due_date`, `post_status`),
  CONSTRAINT `ck_ar_invoice_1` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_2` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_3` CHECK (`gross_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_4` CHECK (`local_gross_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_5` CHECK (`settled_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_6` CHECK (`unsettled_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='销售发票/应收单';

-- ---------- 10.4.6 ar_invoice_item 销售发票明细 ----------
DROP TABLE IF EXISTS `ar_invoice_item`;
CREATE TABLE `ar_invoice_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `invoice_id` bigint NOT NULL COMMENT '发票',
  `line_no` int NOT NULL COMMENT '行号',
  `delivery_item_id` bigint NOT NULL COMMENT '发货来源行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `qty` decimal(18,6) NOT NULL COMMENT '开票数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `unit_price` decimal(18,6) NOT NULL COMMENT '未税单价',
  `tax_rate` decimal(5,2) NOT NULL COMMENT '税率',
  `net_amount` decimal(18,4) NOT NULL COMMENT '未税金额',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '税额',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '含税金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_invoice_item` (`invoice_id`, `line_no`),
  CONSTRAINT `fk_ar_invoice_item_invoice_id` FOREIGN KEY (`invoice_id`) REFERENCES `ar_invoice` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_ar_invoice_item_1` CHECK (`tax_rate` BETWEEN 0 AND 100),
  CONSTRAINT `ck_ar_invoice_item_2` CHECK (`net_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_item_3` CHECK (`tax_amount` >= 0),
  CONSTRAINT `ck_ar_invoice_item_4` CHECK (`gross_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='销售发票明细';

-- ---------- 10.4.7 ar_receipt 收款单 ----------
DROP TABLE IF EXISTS `ar_receipt`;
CREATE TABLE `ar_receipt` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `receipt_no` varchar(64) NOT NULL COMMENT '收款单号',
  `receipt_date` date NOT NULL COMMENT '收款日期',
  `customer_id` bigint NOT NULL COMMENT '客户',
  `bank_account_id` bigint NOT NULL COMMENT '收款银行账户',
  `currency_code` char(3) NOT NULL COMMENT '币种',
  `receipt_amount` decimal(18,4) NOT NULL COMMENT '收款金额',
  `local_receipt_amount` decimal(18,4) NOT NULL COMMENT '本位币金额',
  `payment_method` tinyint NOT NULL COMMENT '银行/现金/票据',
  `post_status` tinyint NOT NULL COMMENT '资金过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_receipt` (`company_id`, `receipt_no`),
  CONSTRAINT `ck_ar_receipt_1` CHECK (`receipt_amount` >= 0),
  CONSTRAINT `ck_ar_receipt_2` CHECK (`local_receipt_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收款单';

-- ---------- 10.4.8 ar_receipt_item 收款核销明细 ----------
DROP TABLE IF EXISTS `ar_receipt_item`;
CREATE TABLE `ar_receipt_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `receipt_id` bigint NOT NULL COMMENT '收款单',
  `line_no` int NOT NULL COMMENT '行号',
  `invoice_id` bigint NOT NULL COMMENT '应收发票',
  `allocated_amount` decimal(18,4) NOT NULL COMMENT '本次核销金额',
  `discount_amount` decimal(18,4) NOT NULL COMMENT '收款折扣',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_receipt_item` (`receipt_id`, `line_no`),
  CONSTRAINT `fk_ar_receipt_item_receipt_id` FOREIGN KEY (`receipt_id`) REFERENCES `ar_receipt` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_ar_receipt_item_1` CHECK (allocated_amount > 0),
  CONSTRAINT `ck_ar_receipt_item_2` CHECK (`discount_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收款核销明细';

-- ---------- 10.4.9 ar_offset 应收红冲/预收款抵账 ----------
DROP TABLE IF EXISTS `ar_offset`;
CREATE TABLE `ar_offset` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `offset_no` varchar(64) NOT NULL COMMENT '核销/抵账单号',
  `offset_date` date NOT NULL COMMENT '业务日期',
  `customer_id` bigint NOT NULL COMMENT '客户',
  `offset_type` tinyint NOT NULL COMMENT '红冲/预收抵账/应收转应收',
  `total_amount` decimal(18,4) NOT NULL COMMENT '总金额',
  `post_status` tinyint NOT NULL COMMENT '过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_offset` (`company_id`, `offset_no`),
  CONSTRAINT `ck_ar_offset_1` CHECK (`total_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='应收红冲/预收款抵账';

-- ---------- 10.4.10 ar_offset_item 应收核销明细 ----------
DROP TABLE IF EXISTS `ar_offset_item`;
CREATE TABLE `ar_offset_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `offset_id` bigint NOT NULL COMMENT '核销单',
  `line_no` int NOT NULL COMMENT '行号',
  `source_doc_type` varchar(32) NOT NULL COMMENT '发票/预收款/贷项通知',
  `source_doc_id` bigint NOT NULL COMMENT '来源单据',
  `target_doc_type` varchar(32) NOT NULL COMMENT '发票/收款单',
  `target_doc_id` bigint NOT NULL COMMENT '目标单据',
  `offset_amount` decimal(18,4) NOT NULL COMMENT '核销金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ar_offset_item` (`offset_id`, `line_no`),
  CONSTRAINT `ck_ar_offset_item_1` CHECK (`offset_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='应收核销明细';

-- ---------- 10.5.1 inv_transaction 库存事务（不可变流水） ----------
DROP TABLE IF EXISTS `inv_transaction`;
CREATE TABLE `inv_transaction` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `transaction_no` varchar(64) NOT NULL COMMENT '库存事务号',
  `transaction_type` tinyint NOT NULL COMMENT '采购入库/销售出库/生产领料/完工入库/调拨/盘点/冻结/调整',
  `transaction_time` datetime(3) NOT NULL COMMENT '过账时间',
  `material_id` bigint NOT NULL COMMENT '物料',
  `warehouse_id` bigint NOT NULL COMMENT '仓库',
  `location_id` bigint NOT NULL COMMENT '库位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `serial_no` varchar(64) NULL COMMENT '序列号',
  `stock_status` tinyint NOT NULL COMMENT '库存状态',
  `qty` decimal(18,6) NOT NULL COMMENT '有符号变动数量，入正出负',
  `uom_id` bigint NOT NULL COMMENT '基本库存单位',
  `unit_cost` decimal(18,6) NOT NULL COMMENT '单位成本',
  `amount` decimal(18,4) NOT NULL COMMENT '变动金额',
  `currency_code` char(3) NOT NULL COMMENT '成本币种',
  `source_type` varchar(32) NOT NULL COMMENT '来源业务类型',
  `source_id` bigint NOT NULL COMMENT '来源单据',
  `source_line_id` bigint NOT NULL COMMENT '来源单据行',
  `source_line_no` int NOT NULL COMMENT '来源行号快照',
  `idempotency_key` varchar(128) NOT NULL COMMENT '幂等键，防止重复过账',
  `balance_qty_after` decimal(18,6) NOT NULL COMMENT '事务后数量快照',
  `reversal_of_id` bigint NULL COMMENT '被红冲事务',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inv_transaction_no` (`company_id`, `transaction_no`),
  UNIQUE KEY `uk_inv_idempotency` (`company_id`, `idempotency_key`),
  KEY `idx_inv_stock_query` (`company_id`, `material_id`, `warehouse_id`, `transaction_time`),
  KEY `idx_inv_source` (`company_id`, `source_type`, `source_id`),
  CONSTRAINT `ck_inv_transaction_1` CHECK (`amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='库存事务（不可变流水）';

-- ---------- 10.5.2 inv_stock 库存余额 ----------
DROP TABLE IF EXISTS `inv_stock`;
CREATE TABLE `inv_stock` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `material_id` bigint NOT NULL COMMENT '物料',
  `warehouse_id` bigint NOT NULL COMMENT '仓库',
  `location_id` bigint NOT NULL COMMENT '库位',
  `batch_no` varchar(64) NULL COMMENT '批次；无批次使用空字符串',
  `stock_owner_id` bigint NULL COMMENT '货主，用于 VMI/寄售',
  `stock_status` tinyint NOT NULL COMMENT '库存状态',
  `on_hand_qty` decimal(18,6) NOT NULL COMMENT '现存数量',
  `reserved_qty` decimal(18,6) NOT NULL COMMENT '预占数量',
  `frozen_qty` decimal(18,6) NOT NULL COMMENT '冻结数量',
  `available_qty` decimal(18,6) NOT NULL COMMENT '可用量，由现存-预占-冻结计算',
  `unit_cost` decimal(18,6) NOT NULL COMMENT '移动平均单位成本',
  `total_amount` decimal(18,4) NOT NULL COMMENT '库存金额',
  `last_transaction_id` bigint NOT NULL COMMENT '最后库存事务',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inv_stock` (`company_id`, `material_id`, `warehouse_id`, `location_id`, `batch_no`, `stock_owner_id`, `stock_status`),
  CONSTRAINT `ck_inv_stock_1` CHECK (on_hand_qty >= 0),
  CONSTRAINT `ck_inv_stock_2` CHECK (`total_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='库存余额';

-- ---------- 10.5.3 inv_reservation 库存预占 ----------
DROP TABLE IF EXISTS `inv_reservation`;
CREATE TABLE `inv_reservation` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `reservation_no` varchar(64) NOT NULL COMMENT '预占单号',
  `source_type` varchar(32) NOT NULL COMMENT '销售订单/工单/调拨',
  `source_id` bigint NOT NULL COMMENT '来源单据',
  `source_line_id` bigint NOT NULL COMMENT '来源行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `warehouse_id` bigint NOT NULL COMMENT '仓库',
  `location_id` bigint NOT NULL COMMENT '库位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `reserved_qty` decimal(18,6) NOT NULL COMMENT '预占数量',
  `released_qty` decimal(18,6) NOT NULL COMMENT '已释放数量',
  `consumed_qty` decimal(18,6) NOT NULL COMMENT '已消耗数量',
  `expire_time` datetime(3) NULL COMMENT '失效时间',
  `status` tinyint NOT NULL COMMENT '有效/部分消耗/已释放/已失效',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inv_reservation` (`company_id`, `reservation_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='库存预占';

-- ---------- 10.5.4 inv_count 盘点单头 ----------
DROP TABLE IF EXISTS `inv_count`;
CREATE TABLE `inv_count` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `count_no` varchar(64) NOT NULL COMMENT '盘点单号',
  `warehouse_id` bigint NOT NULL COMMENT '仓库',
  `count_date` date NOT NULL COMMENT '盘点日期',
  `count_type` tinyint NOT NULL COMMENT '全盘/循环/动态',
  `freeze_flag` tinyint NOT NULL COMMENT '是否冻结库存',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `post_status` tinyint NOT NULL COMMENT '过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inv_count` (`company_id`, `count_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='盘点单头';

-- ---------- 10.5.5 inv_count_item 盘点明细 ----------
DROP TABLE IF EXISTS `inv_count_item`;
CREATE TABLE `inv_count_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `count_id` bigint NOT NULL COMMENT '盘点单',
  `line_no` int NOT NULL COMMENT '行号',
  `material_id` bigint NOT NULL COMMENT '物料',
  `location_id` bigint NOT NULL COMMENT '库位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `book_qty` decimal(18,6) NOT NULL COMMENT '账面数量',
  `counted_qty` decimal(18,6) NOT NULL COMMENT '实盘数量',
  `difference_qty` decimal(18,6) NOT NULL COMMENT '盈亏数量',
  `unit_cost` decimal(18,6) NOT NULL COMMENT '单位成本',
  `difference_amount` decimal(18,4) NOT NULL COMMENT '盈亏金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inv_count_item` (`count_id`, `line_no`),
  CONSTRAINT `fk_inv_count_item_count_id` FOREIGN KEY (`count_id`) REFERENCES `inv_count` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_inv_count_item_1` CHECK (`difference_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='盘点明细';

-- ---------- 10.6.1 bom BOM 头 ----------
DROP TABLE IF EXISTS `bom`;
CREATE TABLE `bom` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `bom_no` varchar(64) NOT NULL COMMENT 'BOM 编号',
  `material_id` bigint NOT NULL COMMENT '父项物料',
  `bom_version` varchar(32) NOT NULL COMMENT 'BOM 版本',
  `base_qty` decimal(18,6) NOT NULL COMMENT '基准用量，必须大于 0',
  `base_uom_id` bigint NOT NULL COMMENT '基准单位',
  `effective_date` date NOT NULL COMMENT '生效日期',
  `expire_date` date NULL COMMENT '失效日期',
  `status` tinyint NOT NULL COMMENT '草稿/已审核/已停用',
  `approved_by` bigint NULL COMMENT '审核人',
  `approved_at` datetime(3) NULL COMMENT '审核时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_bom` (`company_id`, `material_id`, `bom_version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='BOM 头';

-- ---------- 10.6.2 bom_item BOM 明细 ----------
DROP TABLE IF EXISTS `bom_item`;
CREATE TABLE `bom_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `bom_id` bigint NOT NULL COMMENT 'BOM',
  `line_no` int NOT NULL COMMENT '行号',
  `component_material_id` bigint NOT NULL COMMENT '子件物料',
  `qty_per_base` decimal(18,6) NOT NULL COMMENT '每基准用量的子件数量',
  `uom_id` bigint NOT NULL COMMENT '子件单位',
  `scrap_rate` decimal(5,2) NOT NULL COMMENT '损耗率，0～100',
  `operation_id` bigint NULL COMMENT '投入工序',
  `substitute_group_id` bigint NULL COMMENT '替代料组',
  `is_critical` tinyint NOT NULL COMMENT '是否关键件',
  `effective_date` date NULL COMMENT '行生效日期',
  `expire_date` date NULL COMMENT '行失效日期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_bom_item` (`bom_id`, `line_no`),
  CONSTRAINT `fk_bom_item_bom_id` FOREIGN KEY (`bom_id`) REFERENCES `bom` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_bom_item_1` CHECK (qty_per_base > 0),
  CONSTRAINT `ck_bom_item_2` CHECK (scrap_rate BETWEEN 0 AND 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='BOM 明细';

-- ---------- 10.6.3 work_order 生产工单 ----------
DROP TABLE IF EXISTS `work_order`;
CREATE TABLE `work_order` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `work_order_no` varchar(64) NOT NULL COMMENT '工单号',
  `material_id` bigint NOT NULL COMMENT '产品物料',
  `bom_id` bigint NOT NULL COMMENT '使用 BOM',
  `planned_qty` decimal(18,6) NOT NULL COMMENT '计划数量',
  `completed_qty` decimal(18,6) NOT NULL COMMENT '累计合格完工数量',
  `scrapped_qty` decimal(18,6) NOT NULL COMMENT '累计报废数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `workshop_id` bigint NOT NULL COMMENT '车间',
  `planned_start_at` datetime(3) NOT NULL COMMENT '计划开始时间',
  `planned_end_at` datetime(3) NOT NULL COMMENT '计划结束时间',
  `actual_start_at` datetime(3) NULL COMMENT '实际开始时间',
  `actual_end_at` datetime(3) NULL COMMENT '实际结束时间',
  `source_type` varchar(32) NOT NULL COMMENT 'MPS/MRP/手工',
  `source_id` bigint NOT NULL COMMENT '来源单据',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_work_order` (`company_id`, `work_order_no`),
  KEY `idx_wo_status_time` (`company_id`, `doc_status`, `planned_start_at`),
  CONSTRAINT `ck_work_order_1` CHECK (planned_qty > 0),
  CONSTRAINT `ck_work_order_2` CHECK (actual_end_at IS NULL OR actual_start_at IS NULL OR actual_end_at >= actual_start_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='生产工单';

-- ---------- 10.6.4 work_order_item 生产工单行 ----------
DROP TABLE IF EXISTS `work_order_item`;
CREATE TABLE `work_order_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `work_order_id` bigint NOT NULL COMMENT '工单',
  `line_no` int NOT NULL COMMENT '行号',
  `material_id` bigint NOT NULL COMMENT '产品物料',
  `planned_qty` decimal(18,6) NOT NULL COMMENT '计划数量',
  `completed_qty` decimal(18,6) NOT NULL COMMENT '完工数量',
  `scrapped_qty` decimal(18,6) NOT NULL COMMENT '报废数量',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `warehouse_id` bigint NOT NULL COMMENT '完工入库仓库',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_work_order_item` (`work_order_id`, `line_no`),
  CONSTRAINT `fk_work_order_item_work_order_id` FOREIGN KEY (`work_order_id`) REFERENCES `work_order` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='生产工单行';

-- ---------- 10.6.5 work_report 工单报工 ----------
DROP TABLE IF EXISTS `work_report`;
CREATE TABLE `work_report` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `report_no` varchar(64) NOT NULL COMMENT '报工单号',
  `work_order_id` bigint NOT NULL COMMENT '工单',
  `work_order_item_id` bigint NOT NULL COMMENT '工单行',
  `operation_id` bigint NOT NULL COMMENT '工序',
  `report_time` datetime(3) NOT NULL COMMENT '报工时间',
  `qualified_qty` decimal(18,6) NOT NULL COMMENT '合格数量',
  `scrapped_qty` decimal(18,6) NOT NULL COMMENT '报废数量',
  `labor_hours` decimal(18,4) NOT NULL COMMENT '工时',
  `machine_hours` decimal(18,4) NOT NULL COMMENT '机时',
  `equipment_id` bigint NULL COMMENT '设备',
  `operator_id` bigint NOT NULL COMMENT '操作工',
  `post_status` tinyint NOT NULL COMMENT '过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_work_report` (`company_id`, `report_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工单报工';

-- ---------- 10.6.6 material_issue 生产领料单 ----------
DROP TABLE IF EXISTS `material_issue`;
CREATE TABLE `material_issue` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `issue_no` varchar(64) NOT NULL COMMENT '领料单号',
  `work_order_id` bigint NOT NULL COMMENT '工单',
  `warehouse_id` bigint NOT NULL COMMENT '发料仓库',
  `issue_date` date NOT NULL COMMENT '领料日期',
  `issue_type` tinyint NOT NULL COMMENT '领料/退料',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `post_status` tinyint NOT NULL COMMENT '库存过账状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_issue` (`company_id`, `issue_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='生产领料单';

-- ---------- 10.6.7 material_issue_item 生产领退料明细 ----------
DROP TABLE IF EXISTS `material_issue_item`;
CREATE TABLE `material_issue_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `issue_id` bigint NOT NULL COMMENT '领料单',
  `line_no` int NOT NULL COMMENT '行号',
  `bom_item_id` bigint NULL COMMENT 'BOM 行',
  `material_id` bigint NOT NULL COMMENT '物料',
  `location_id` bigint NOT NULL COMMENT '发料库位',
  `batch_no` varchar(64) NULL COMMENT '批次',
  `qty` decimal(18,6) NOT NULL COMMENT '数量，退料通过方向字段表达',
  `uom_id` bigint NOT NULL COMMENT '单位',
  `direction` tinyint NOT NULL COMMENT '1 领料、2 退料',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_issue_item` (`issue_id`, `line_no`),
  CONSTRAINT `fk_material_issue_item_issue_id` FOREIGN KEY (`issue_id`) REFERENCES `material_issue` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='生产领退料明细';

-- ---------- 10.7.1 gl_voucher 会计凭证头 ----------
DROP TABLE IF EXISTS `gl_voucher`;
CREATE TABLE `gl_voucher` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `book_id` bigint NOT NULL COMMENT '账套',
  `voucher_type_id` bigint NOT NULL COMMENT '凭证类型',
  `voucher_no` varchar(64) NOT NULL COMMENT '凭证号',
  `accounting_date` date NOT NULL COMMENT '会计日期',
  `period_id` bigint NOT NULL COMMENT '会计期间',
  `source_type` varchar(32) NOT NULL COMMENT '手工/采购/销售/库存/薪资/固定资产',
  `source_id` bigint NULL COMMENT '来源单据',
  `currency_code` char(3) NOT NULL COMMENT '凭证币种',
  `total_debit` decimal(18,4) NOT NULL COMMENT '借方合计',
  `total_credit` decimal(18,4) NOT NULL COMMENT '贷方合计',
  `local_total_debit` decimal(18,4) NOT NULL COMMENT '本位币借方合计',
  `local_total_credit` decimal(18,4) NOT NULL COMMENT '本位币贷方合计',
  `doc_status` tinyint NOT NULL COMMENT '单据状态',
  `approval_status` tinyint NOT NULL COMMENT '审批状态',
  `post_status` tinyint NOT NULL COMMENT '过账状态',
  `prepared_by` bigint NOT NULL COMMENT '制单人',
  `approved_by` bigint NULL COMMENT '审核人',
  `approved_at` datetime(3) NULL COMMENT '审核时间',
  `posted_by` bigint NULL COMMENT '记账人',
  `posted_at` datetime(3) NULL COMMENT '记账时间',
  `reversed_voucher_id` bigint NULL COMMENT '被红冲凭证',
  `reversal_voucher_id` bigint NULL COMMENT '红冲凭证',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_gl_voucher` (`company_id`, `book_id`, `voucher_no`),
  KEY `idx_voucher_period` (`company_id`, `book_id`, `period_id`, `post_status`),
  CONSTRAINT `ck_gl_voucher_1` CHECK (total_debit = total_credit),
  CONSTRAINT `ck_gl_voucher_2` CHECK (local_total_debit = local_total_credit)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会计凭证头';

-- ---------- 10.7.2 gl_voucher_item 会计凭证分录 ----------
DROP TABLE IF EXISTS `gl_voucher_item`;
CREATE TABLE `gl_voucher_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `voucher_id` bigint NOT NULL COMMENT '凭证',
  `line_no` int NOT NULL COMMENT '行号',
  `account_id` bigint NOT NULL COMMENT '会计科目',
  `summary` varchar(255) NOT NULL COMMENT '摘要',
  `currency_code` char(3) NOT NULL COMMENT '原币',
  `debit_amount` decimal(18,4) NOT NULL COMMENT '原币借方金额',
  `credit_amount` decimal(18,4) NOT NULL COMMENT '原币贷方金额',
  `exchange_rate` decimal(18,8) NOT NULL COMMENT '汇率',
  `local_debit_amount` decimal(18,4) NOT NULL COMMENT '本位币借方金额',
  `local_credit_amount` decimal(18,4) NOT NULL COMMENT '本位币贷方金额',
  `quantity` decimal(18,6) NULL COMMENT '数量核算',
  `settlement_no` varchar(64) NULL COMMENT '结算号',
  `due_date` date NULL COMMENT '到期日',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_gl_voucher_item` (`voucher_id`, `line_no`),
  KEY `idx_voucher_item_account` (`company_id`, `account_id`),
  CONSTRAINT `fk_gl_voucher_item_voucher_id` FOREIGN KEY (`voucher_id`) REFERENCES `gl_voucher` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_gl_voucher_item_1` CHECK ((debit_amount > 0 AND credit_amount = 0) OR (credit_amount > 0 AND debit_amount = 0)),
  CONSTRAINT `ck_gl_voucher_item_2` CHECK (`local_debit_amount` >= 0),
  CONSTRAINT `ck_gl_voucher_item_3` CHECK (`local_credit_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会计凭证分录';

-- ---------- 10.7.3 gl_voucher_item_aux 凭证分录辅助核算 ----------
DROP TABLE IF EXISTS `gl_voucher_item_aux`;
CREATE TABLE `gl_voucher_item_aux` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `voucher_item_id` bigint NOT NULL COMMENT '凭证分录',
  `dimension_type` tinyint NOT NULL COMMENT '客户/供应商/部门/成本中心/项目/员工',
  `dimension_value_id` bigint NOT NULL COMMENT '维度值 ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_voucher_aux` (`voucher_item_id`, `dimension_type`),
  CONSTRAINT `fk_gl_voucher_item_aux_voucher_item_id` FOREIGN KEY (`voucher_item_id`) REFERENCES `gl_voucher_item` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='凭证分录辅助核算';

-- ---------- 10.7.4 gl_account_balance 科目余额 ----------
DROP TABLE IF EXISTS `gl_account_balance`;
CREATE TABLE `gl_account_balance` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `book_id` bigint NOT NULL COMMENT '账套',
  `period_id` bigint NOT NULL COMMENT '期间',
  `account_id` bigint NOT NULL COMMENT '科目',
  `currency_code` char(3) NOT NULL COMMENT '币种',
  `begin_debit` decimal(18,4) NOT NULL COMMENT '期初借方',
  `begin_credit` decimal(18,4) NOT NULL COMMENT '期初贷方',
  `period_debit` decimal(18,4) NOT NULL COMMENT '本期借方',
  `period_credit` decimal(18,4) NOT NULL COMMENT '本期贷方',
  `end_debit` decimal(18,4) NOT NULL COMMENT '期末借方',
  `end_credit` decimal(18,4) NOT NULL COMMENT '期末贷方',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_gl_balance` (`company_id`, `book_id`, `period_id`, `account_id`, `currency_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='科目余额';

-- ---------- 10.8.1 employee 员工 ----------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_no` varchar(32) NOT NULL COMMENT '工号',
  `employee_name` varchar(64) NOT NULL COMMENT '姓名',
  `dept_id` bigint NOT NULL COMMENT '部门',
  `position_id` bigint NOT NULL COMMENT '岗位',
  `hire_date` date NOT NULL COMMENT '入职日期',
  `employment_status` tinyint NOT NULL COMMENT '试用/在职/停薪留职/离职',
  `base_salary` decimal(18,4) NOT NULL COMMENT '基本工资',
  `bank_account_id` bigint NULL COMMENT '工资卡银行账户',
  `id_number_hash` varchar(128) NOT NULL COMMENT '证件号摘要，敏感信息加密存储',
  `status` tinyint NOT NULL COMMENT '主数据状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_employee` (`company_id`, `employee_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工';

-- ---------- 10.8.2 payroll_batch 薪资批次 ----------
DROP TABLE IF EXISTS `payroll_batch`;
CREATE TABLE `payroll_batch` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_no` varchar(64) NOT NULL COMMENT '薪资批次号',
  `period_year` int NOT NULL COMMENT '薪资年度',
  `period_month` tinyint NOT NULL COMMENT '薪资月份 1～12',
  `total_gross` decimal(18,4) NOT NULL COMMENT '应发合计',
  `total_deduction` decimal(18,4) NOT NULL COMMENT '扣款合计',
  `total_net` decimal(18,4) NOT NULL COMMENT '实发合计',
  `employee_count` int NOT NULL COMMENT '计薪人数',
  `calculate_status` tinyint NOT NULL COMMENT '未计算/计算中/已计算/计算失败',
  `payment_status` tinyint NOT NULL COMMENT '未发放/部分发放/已发放',
  `voucher_id` bigint NULL COMMENT '工资凭证',
  `paid_at` datetime(3) NULL COMMENT '发放时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_payroll_batch` (`company_id`, `payroll_no`),
  UNIQUE KEY `uk_payroll_period` (`company_id`, `period_year`, `period_month`),
  CONSTRAINT `ck_payroll_batch_1` CHECK (period_month BETWEEN 1 AND 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资批次';

-- ---------- 10.8.3 payroll_item 薪资明细 ----------
DROP TABLE IF EXISTS `payroll_item`;
CREATE TABLE `payroll_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_id` bigint NOT NULL COMMENT '薪资批次',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `base_salary` decimal(18,4) NOT NULL COMMENT '基本工资',
  `performance_salary` decimal(18,4) NOT NULL COMMENT '绩效工资',
  `overtime_pay` decimal(18,4) NOT NULL COMMENT '加班费',
  `bonus` decimal(18,4) NOT NULL COMMENT '奖金',
  `allowance` decimal(18,4) NOT NULL COMMENT '津贴',
  `gross_pay` decimal(18,4) NOT NULL COMMENT '应发合计',
  `social_insurance` decimal(18,4) NOT NULL COMMENT '个人社保',
  `housing_fund` decimal(18,4) NOT NULL COMMENT '个人公积金',
  `income_tax` decimal(18,4) NOT NULL COMMENT '个人所得税',
  `other_deduction` decimal(18,4) NOT NULL COMMENT '其他扣款',
  `total_deduction` decimal(18,4) NOT NULL COMMENT '扣款合计',
  `net_pay` decimal(18,4) NOT NULL COMMENT '实发工资',
  `payment_status` tinyint NOT NULL COMMENT '未发放/已发放/发放失败',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_payroll_item` (`payroll_id`, `employee_id`),
  CONSTRAINT `fk_payroll_item_payroll_id` FOREIGN KEY (`payroll_id`) REFERENCES `payroll_batch` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_payroll_item_1` CHECK (net_pay = gross_pay - total_deduction)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资明细';

SET FOREIGN_KEY_CHECKS = 1;

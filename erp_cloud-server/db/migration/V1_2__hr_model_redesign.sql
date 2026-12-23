-- ============================================================
-- 智企云 ERP 人力资源模型重新设计（低字段重复率规范化模型）
-- 版本：V1_2  日期：2026-12-23
-- 替代：V1_0 第 10.8 节 employee / payroll_batch / payroll_item
-- 复用：org / gl_account / gl_period / gl_voucher / currency 核心主数据
-- 目标：消除原 50 张 erp_hr_* 表 4 套 18 列模板造成的高字段重复率
-- ============================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 旧版 HR 核心三表由本版本规范化模型取代（原 1010 张 erp_* 演示表不动）
DROP TABLE IF EXISTS `payroll_item`;
DROP TABLE IF EXISTS `payroll_batch`;
DROP TABLE IF EXISTS `employee`;

-- ---------- A-身份与组织 hr_person 自然人 ----------
-- 自然人身份唯一，与雇佣关系解耦；姓名与证件只维护一处，杜绝 employee 表冗余
DROP TABLE IF EXISTS `hr_person`;
CREATE TABLE `hr_person` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `person_no` varchar(32) NOT NULL COMMENT '自然人编码',
  `person_name` varchar(64) NOT NULL COMMENT '姓名',
  `id_type` tinyint NOT NULL COMMENT '证件类型字典 1身份证/2护照/3港澳台通行证',
  `id_no_hash` varchar(128) NOT NULL COMMENT '证件号摘要，敏感信息加密存储',
  `gender` tinyint NULL COMMENT '性别 1男/2女/9未知',
  `birth_date` date NULL COMMENT '出生日期',
  `phone_hash` varchar(128) NULL COMMENT '手机号摘要',
  `email` varchar(128) NULL COMMENT '电子邮箱',
  `emergency_contact` varchar(64) NULL COMMENT '紧急联系人',
  `emergency_phone_hash` varchar(128) NULL COMMENT '紧急联系人电话摘要',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_person_no` (`company_id`, `person_no`),
  UNIQUE KEY `uk_hr_person_id` (`company_id`, `id_type`, `id_no_hash`),
  CONSTRAINT `ck_hr_person_1` CHECK (`id_type` IN (1,2,3)),
  CONSTRAINT `ck_hr_person_2` CHECK (`gender` IN (1,2,9))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='自然人';

-- ---------- A-身份与组织 hr_job_grade 职级 ----------
-- 职级带宽单独维护，岗位仅引用职级 ID
DROP TABLE IF EXISTS `hr_job_grade`;
CREATE TABLE `hr_job_grade` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `grade_code` varchar(32) NOT NULL COMMENT '职级编码',
  `grade_name` varchar(64) NOT NULL COMMENT '职级名称',
  `grade_order` int NOT NULL COMMENT '职级序号，越大越高',
  `salary_min` decimal(18,4) NOT NULL COMMENT '带宽下限',
  `salary_max` decimal(18,4) NOT NULL COMMENT '带宽上限',
  `currency_id` bigint NOT NULL COMMENT '币种（复用 currency）',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_grade_code` (`company_id`, `grade_code`),
  CONSTRAINT `fk_hr_job_grade_currency_id` FOREIGN KEY (`currency_id`) REFERENCES `currency` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_job_grade_1` CHECK (`salary_min` >= 0),
  CONSTRAINT `ck_hr_job_grade_2` CHECK (`salary_max` >= `salary_min`),
  CONSTRAINT `ck_hr_job_grade_3` CHECK (`grade_order` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='职级';

-- ---------- A-身份与组织 hr_position 岗位 ----------
-- 直接引用核心 org 与 hr_job_grade，不再复制部门名称与职级字段
DROP TABLE IF EXISTS `hr_position`;
CREATE TABLE `hr_position` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `org_id` bigint NOT NULL COMMENT '所属组织部门（复用 org）',
  `grade_id` bigint NOT NULL COMMENT '对应职级',
  `position_code` varchar(32) NOT NULL COMMENT '岗位编码',
  `position_name` varchar(64) NOT NULL COMMENT '岗位名称',
  `headcount_quota` int NOT NULL COMMENT '编制人数',
  `status` tinyint NOT NULL COMMENT '岗位状态 1启用/0停用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_position_code` (`company_id`, `position_code`),
  KEY `idx_hr_position_org` (`org_id`),
  CONSTRAINT `fk_hr_position_org_id` FOREIGN KEY (`org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_position_grade_id` FOREIGN KEY (`grade_id`) REFERENCES `hr_job_grade` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_position_1` CHECK (`headcount_quota` >= 0),
  CONSTRAINT `ck_hr_position_2` CHECK (`status` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='岗位';

-- ---------- A-身份与组织 hr_employee 员工雇佣关系 ----------
-- 不存姓名/部门名/岗位名/基本工资/银行卡：分别由 person、org、position、salary_standard、bank_account 单一真源提供
DROP TABLE IF EXISTS `hr_employee`;
CREATE TABLE `hr_employee` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `person_id` bigint NOT NULL COMMENT '自然人',
  `org_id` bigint NOT NULL COMMENT '当前组织部门（复用 org）',
  `position_id` bigint NOT NULL COMMENT '当前岗位',
  `employee_no` varchar(32) NOT NULL COMMENT '工号',
  `hire_date` date NOT NULL COMMENT '入职日期',
  `employment_status` tinyint NOT NULL COMMENT '雇佣状态 1试用/2在职/3停薪留职/4离职',
  `probation_end_date` date NULL COMMENT '试用期结束日期',
  `status` tinyint NOT NULL COMMENT '主数据状态 1有效/0停用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_employee_no` (`company_id`, `employee_no`),
  UNIQUE KEY `uk_hr_employee_person` (`company_id`, `person_id`),
  KEY `idx_hr_employee_org` (`org_id`),
  CONSTRAINT `fk_hr_employee_person_id` FOREIGN KEY (`person_id`) REFERENCES `hr_person` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employee_org_id` FOREIGN KEY (`org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employee_position_id` FOREIGN KEY (`position_id`) REFERENCES `hr_position` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_employee_1` CHECK (`employment_status` IN (1,2,3,4)),
  CONSTRAINT `ck_hr_employee_2` CHECK (`status` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工雇佣关系';

-- ---------- B-字典与配置 hr_dict 人力字典值 ----------
-- 一套字典替代假期类型/班次异常/离职原因/招聘渠道/考核等级等 10+ 张同构模板表
DROP TABLE IF EXISTS `hr_dict`;
CREATE TABLE `hr_dict` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `dict_type` varchar(32) NOT NULL COMMENT '字典类型：ID_TYPE/EVENT_TYPE/LEAVE_TYPE/REQUEST_TYPE/CONTRACT_TYPE/REASON/CHANNEL/STAGE/GRADE/RESULT/PAY_FREQ/EXCEPTION',
  `dict_code` varchar(32) NOT NULL COMMENT '字典编码',
  `dict_name` varchar(64) NOT NULL COMMENT '字典名称',
  `sort_no` int NOT NULL COMMENT '显示顺序',
  `is_active` tinyint NOT NULL COMMENT '是否启用 1是/0否',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_dict` (`company_id`, `dict_type`, `dict_code`),
  KEY `idx_hr_dict_type` (`dict_type`, `is_active`),
  CONSTRAINT `ck_hr_dict_1` CHECK (`is_active` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='人力字典值';

-- ---------- B-字典与配置 hr_salary_item 薪资项目定义 ----------
-- 薪资项配置化：新增奖金/津贴/社保/个税只需新增配置行，零 DDL；彻底取代 payroll_item 硬编码 11 个金额列
DROP TABLE IF EXISTS `hr_salary_item`;
CREATE TABLE `hr_salary_item` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `item_code` varchar(32) NOT NULL COMMENT '薪资项目编码',
  `item_name` varchar(64) NOT NULL COMMENT '薪资项目名称',
  `item_category` tinyint NOT NULL COMMENT '类别 1应发/2代扣代缴/3其他扣款/4企业承担',
  `tax_mode` tinyint NOT NULL COMMENT '计税口径 1税前/2税后/3免税',
  `is_statutory` tinyint NOT NULL COMMENT '是否法定项目 1是/0否',
  `gl_account_id` bigint NULL COMMENT '对应成本/负债科目（复用 gl_account）',
  `calc_rule` varchar(128) NULL COMMENT '计算规则标识',
  `status` tinyint NOT NULL COMMENT '状态 1启用/0停用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_salary_item_code` (`company_id`, `item_code`),
  CONSTRAINT `fk_hr_salary_item_gl_account_id` FOREIGN KEY (`gl_account_id`) REFERENCES `gl_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_salary_item_1` CHECK (`item_category` IN (1,2,3,4)),
  CONSTRAINT `ck_hr_salary_item_2` CHECK (`tax_mode` IN (1,2,3)),
  CONSTRAINT `ck_hr_salary_item_3` CHECK (`is_statutory` IN (0,1)),
  CONSTRAINT `ck_hr_salary_item_4` CHECK (`status` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资项目定义';

-- ---------- C-雇佣生命周期 hr_employment_event 人事异动流水 ----------
-- 统一入职/转正/调岗/晋升/调薪/奖惩/离职 7 类业务，替代 5 张 18 列模板表
DROP TABLE IF EXISTS `hr_employment_event`;
CREATE TABLE `hr_employment_event` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `event_type` varchar(32) NOT NULL COMMENT '异动类型字典：ONBOARD/REGULAR/TRANSFER/PROMOTE/SALARY_CHANGE/REWARD/DISCIPLINE/OFFBOARD',
  `effective_date` date NOT NULL COMMENT '生效日期',
  `from_org_id` bigint NULL COMMENT '原组织部门',
  `to_org_id` bigint NULL COMMENT '新组织部门',
  `from_position_id` bigint NULL COMMENT '原岗位',
  `to_position_id` bigint NULL COMMENT '新岗位',
  `from_grade_id` bigint NULL COMMENT '原职级',
  `to_grade_id` bigint NULL COMMENT '新职级',
  `reason_code` varchar(32) NULL COMMENT '原因字典',
  `approve_status` tinyint NOT NULL COMMENT '审批状态 0草稿/1待审/2通过/3驳回',
  `approved_by` bigint NULL COMMENT '审批人',
  `idempotency_key` varchar(128) NULL COMMENT '幂等防重键',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_event_idem` (`company_id`, `idempotency_key`),
  KEY `idx_hr_event_emp` (`employee_id`, `effective_date`),
  CONSTRAINT `fk_hr_employment_event_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_from_org_id` FOREIGN KEY (`from_org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_to_org_id` FOREIGN KEY (`to_org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_from_position_id` FOREIGN KEY (`from_position_id`) REFERENCES `hr_position` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_to_position_id` FOREIGN KEY (`to_position_id`) REFERENCES `hr_position` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_from_grade_id` FOREIGN KEY (`from_grade_id`) REFERENCES `hr_job_grade` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_employment_event_to_grade_id` FOREIGN KEY (`to_grade_id`) REFERENCES `hr_job_grade` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_employment_event_1` CHECK (`approve_status` IN (0,1,2,3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='人事异动流水';

-- ---------- C-雇佣生命周期 hr_labor_contract 劳动合同 ----------
-- 合同有独立法定生命周期，保留单表；续签通过新合同行 + 旧合同状态变更表达
DROP TABLE IF EXISTS `hr_labor_contract`;
CREATE TABLE `hr_labor_contract` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `contract_no` varchar(64) NOT NULL COMMENT '合同编号',
  `contract_type` varchar(32) NOT NULL COMMENT '合同类型字典：FIXED/OPEN/INTERNSHIP/OUTSOURCE',
  `start_date` date NOT NULL COMMENT '生效日期',
  `end_date` date NULL COMMENT '到期日期，无固定期限可空',
  `sign_date` date NOT NULL COMMENT '签订日期',
  `contract_status` tinyint NOT NULL COMMENT '状态 1履行中/2已续签/3已解除/4已到期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_contract_no` (`company_id`, `contract_no`),
  KEY `idx_hr_contract_emp` (`employee_id`, `start_date`),
  CONSTRAINT `fk_hr_labor_contract_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_labor_contract_1` CHECK (`end_date` IS NULL OR `end_date` >= `start_date`),
  CONSTRAINT `ck_hr_labor_contract_2` CHECK (`contract_status` IN (1,2,3,4))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='劳动合同';

-- ---------- C-雇佣生命周期 hr_salary_standard 薪资标准版本 ----------
-- 按生效日期版本化，员工当前薪资取最新生效版本，历史调薪可追溯
DROP TABLE IF EXISTS `hr_salary_standard`;
CREATE TABLE `hr_salary_standard` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `effective_date` date NOT NULL COMMENT '生效日期',
  `base_amount` decimal(18,4) NOT NULL COMMENT '基本工资',
  `currency_id` bigint NOT NULL COMMENT '币种（复用 currency）',
  `pay_frequency` varchar(32) NOT NULL COMMENT '计薪周期字典：MONTHLY/HOURLY',
  `approve_status` tinyint NOT NULL COMMENT '审批状态 0草稿/1待审/2生效/3驳回',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_salary_eff` (`employee_id`, `effective_date`),
  CONSTRAINT `fk_hr_salary_standard_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_salary_standard_currency_id` FOREIGN KEY (`currency_id`) REFERENCES `currency` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_salary_standard_1` CHECK (`base_amount` >= 0),
  CONSTRAINT `ck_hr_salary_standard_2` CHECK (`approve_status` IN (0,1,2,3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资标准版本';

-- ---------- D-考勤与银行 hr_bank_account 员工工资账户 ----------
-- 从原 employee 表拆出，1:N 支持多账户且卡号脱敏
DROP TABLE IF EXISTS `hr_bank_account`;
CREATE TABLE `hr_bank_account` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `bank_code` varchar(32) NOT NULL COMMENT '开户行编码',
  `account_no_hash` varchar(128) NOT NULL COMMENT '账号摘要，敏感信息加密存储',
  `account_holder` varchar(64) NOT NULL COMMENT '户名',
  `primary_flag` tinyint NOT NULL COMMENT '是否主账户 1是/0否',
  `status` tinyint NOT NULL COMMENT '状态 1有效/0停用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_bank_acct` (`employee_id`, `bank_code`, `account_no_hash`),
  KEY `idx_hr_bank_primary` (`employee_id`, `primary_flag`),
  CONSTRAINT `fk_hr_bank_account_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_bank_account_1` CHECK (`primary_flag` IN (0,1)),
  CONSTRAINT `ck_hr_bank_account_2` CHECK (`status` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工工资账户';

-- ---------- D-考勤与银行 hr_shift 班次 ----------
-- 班次配置独立，考勤日结果仅引用 shift_id
DROP TABLE IF EXISTS `hr_shift`;
CREATE TABLE `hr_shift` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `shift_code` varchar(32) NOT NULL COMMENT '班次编码',
  `shift_name` varchar(64) NOT NULL COMMENT '班次名称',
  `start_time` time NOT NULL COMMENT '上班时间',
  `end_time` time NOT NULL COMMENT '下班时间',
  `work_minutes` int NOT NULL COMMENT '标准工作分钟数',
  `flex_minutes` int NOT NULL COMMENT '弹性分钟数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_shift_code` (`company_id`, `shift_code`),
  CONSTRAINT `ck_hr_shift_1` CHECK (`work_minutes` > 0),
  CONSTRAINT `ck_hr_shift_2` CHECK (`flex_minutes` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='班次';

-- ---------- D-考勤与银行 hr_attendance_record 考勤日结果 ----------
-- 一人一日唯一，避免考勤汇总表与明细表双份冗余
DROP TABLE IF EXISTS `hr_attendance_record`;
CREATE TABLE `hr_attendance_record` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `work_date` date NOT NULL COMMENT '考勤日期',
  `shift_id` bigint NOT NULL COMMENT '班次',
  `check_in` datetime(3) NULL COMMENT '首次签到时间',
  `check_out` datetime(3) NULL COMMENT '末次签退时间',
  `worked_minutes` int NOT NULL COMMENT '实际工作分钟数',
  `exception_code` varchar(32) NULL COMMENT '异常字典：LATE/EARLY/ABSENT/LEAVE/OVERTIME',
  `source_device_id` varchar(64) NULL COMMENT '来源设备编号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_attendance_day` (`employee_id`, `work_date`),
  KEY `idx_hr_attendance_date` (`work_date`),
  CONSTRAINT `fk_hr_attendance_record_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_attendance_record_shift_id` FOREIGN KEY (`shift_id`) REFERENCES `hr_shift` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_attendance_record_1` CHECK (`worked_minutes` >= 0),
  CONSTRAINT `ck_hr_attendance_record_2` CHECK (`check_out` IS NULL OR `check_in` IS NULL OR `check_out` >= `check_in`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='考勤日结果';

-- ---------- D-考勤与银行 hr_time_request 请假加班出差申请 ----------
-- 请假/加班/出差统一申请模型，通过 request_type + salary_item_id 保持计薪语义差异，替代 3 张同构表
DROP TABLE IF EXISTS `hr_time_request`;
CREATE TABLE `hr_time_request` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `request_type` varchar(32) NOT NULL COMMENT '申请类型字典：LEAVE/OVERTIME/TRIP',
  `start_at` datetime(3) NOT NULL COMMENT '开始时间',
  `end_at` datetime(3) NOT NULL COMMENT '结束时间',
  `duration_hours` decimal(10,2) NOT NULL COMMENT '时长(小时)',
  `reason_code` varchar(32) NULL COMMENT '事由字典',
  `salary_item_id` bigint NULL COMMENT '映射计薪项目（加班费/事假扣款等）',
  `approve_status` tinyint NOT NULL COMMENT '审批状态 0草稿/1待审/2通过/3驳回',
  `approver_id` bigint NULL COMMENT '审批人',
  `approved_at` datetime(3) NULL COMMENT '审批时间',
  PRIMARY KEY (`id`),
  KEY `idx_hr_request_emp` (`employee_id`, `start_at`),
  KEY `idx_hr_request_status` (`approve_status`),
  CONSTRAINT `fk_hr_time_request_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_time_request_salary_item_id` FOREIGN KEY (`salary_item_id`) REFERENCES `hr_salary_item` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_time_request_1` CHECK (`duration_hours` > 0),
  CONSTRAINT `ck_hr_time_request_2` CHECK (`end_at` >= `start_at`),
  CONSTRAINT `ck_hr_time_request_3` CHECK (`approve_status` IN (0,1,2,3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='请假加班出差申请';

-- ---------- E-薪资核算 hr_payroll_batch 薪资批次 ----------
-- 期间、凭证复用总账主数据；批次合计与项目明细、员工汇总三方勾稽
DROP TABLE IF EXISTS `hr_payroll_batch`;
CREATE TABLE `hr_payroll_batch` (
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
  `period_id` bigint NULL COMMENT '关联会计期间（复用 gl_period）',
  `calc_status` tinyint NOT NULL COMMENT '计算状态 0未计算/1计算中/2已计算/3失败',
  `pay_status` tinyint NOT NULL COMMENT '发放状态 0未发放/1部分发放/2已发放',
  `employee_count` int NOT NULL COMMENT '计薪人数',
  `total_gross` decimal(18,4) NOT NULL COMMENT '应发合计',
  `total_deduction` decimal(18,4) NOT NULL COMMENT '扣款合计',
  `total_net` decimal(18,4) NOT NULL COMMENT '实发合计',
  `voucher_id` bigint NULL COMMENT '工资凭证（复用 gl_voucher）',
  `paid_at` datetime(3) NULL COMMENT '发放时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_payroll_no` (`company_id`, `payroll_no`),
  UNIQUE KEY `uk_hr_payroll_period` (`company_id`, `period_year`, `period_month`),
  CONSTRAINT `fk_hr_payroll_batch_period_id` FOREIGN KEY (`period_id`) REFERENCES `gl_period` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_payroll_batch_voucher_id` FOREIGN KEY (`voucher_id`) REFERENCES `gl_voucher` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_payroll_batch_1` CHECK (`period_month` BETWEEN 1 AND 12),
  CONSTRAINT `ck_hr_payroll_batch_2` CHECK (`total_net` = `total_gross` - `total_deduction`),
  CONSTRAINT `ck_hr_payroll_batch_3` CHECK (`employee_count` >= 0),
  CONSTRAINT `ck_hr_payroll_batch_4` CHECK (`total_gross` >= 0),
  CONSTRAINT `ck_hr_payroll_batch_5` CHECK (`total_deduction` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资批次';

-- ---------- E-薪资核算 hr_payroll_entry 薪资项目明细行 ----------
-- 项目化明细表：支持任意薪资项目与来源追溯；唯一约束天然防重复计薪
DROP TABLE IF EXISTS `hr_payroll_entry`;
CREATE TABLE `hr_payroll_entry` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_id` bigint NOT NULL COMMENT '薪资批次',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `salary_item_id` bigint NOT NULL COMMENT '薪资项目（定义于 hr_salary_item）',
  `amount` decimal(18,4) NOT NULL COMMENT '金额',
  `quantity` decimal(10,2) NULL COMMENT '计薪数量(小时/天/次)',
  `unit_rate` decimal(18,6) NULL COMMENT '计薪单价',
  `source_ref_type` varchar(32) NULL COMMENT '来源单据类型：STANDARD/ATTENDANCE/TIME_REQUEST/BONUS/TAX',
  `source_ref_id` bigint NULL COMMENT '来源单据 ID',
  `idempotency_key` varchar(128) NULL COMMENT '幂等防重键',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_entry_item` (`payroll_id`, `employee_id`, `salary_item_id`),
  UNIQUE KEY `uk_hr_entry_idem` (`company_id`, `idempotency_key`),
  KEY `idx_hr_entry_emp` (`employee_id`),
  CONSTRAINT `fk_hr_payroll_entry_payroll_id` FOREIGN KEY (`payroll_id`) REFERENCES `hr_payroll_batch` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_payroll_entry_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_payroll_entry_salary_item_id` FOREIGN KEY (`salary_item_id`) REFERENCES `hr_salary_item` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_payroll_entry_1` CHECK (`quantity` IS NULL OR `quantity` >= 0),
  CONSTRAINT `ck_hr_payroll_entry_2` CHECK (`unit_rate` IS NULL OR `unit_rate` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='薪资项目明细行';

-- ---------- E-薪资核算 hr_payroll_summary 员工薪资汇总 ----------
-- 由 payroll_entry 按项目类别汇总生成，可逐人逐项反查，对外发放/成本归集基于此表
DROP TABLE IF EXISTS `hr_payroll_summary`;
CREATE TABLE `hr_payroll_summary` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_id` bigint NOT NULL COMMENT '薪资批次',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `gross_amount` decimal(18,4) NOT NULL COMMENT '应发合计',
  `deduction_amount` decimal(18,4) NOT NULL COMMENT '扣款合计',
  `net_amount` decimal(18,4) NOT NULL COMMENT '实发工资',
  `tax_amount` decimal(18,4) NOT NULL COMMENT '个人所得税',
  `payment_status` tinyint NOT NULL COMMENT '发放状态 0未发放/1已发放/2发放失败',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_summary_emp` (`payroll_id`, `employee_id`),
  CONSTRAINT `fk_hr_payroll_summary_payroll_id` FOREIGN KEY (`payroll_id`) REFERENCES `hr_payroll_batch` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_payroll_summary_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_payroll_summary_1` CHECK (`net_amount` = `gross_amount` - `deduction_amount`),
  CONSTRAINT `ck_hr_payroll_summary_2` CHECK (`gross_amount` >= 0),
  CONSTRAINT `ck_hr_payroll_summary_3` CHECK (`deduction_amount` >= 0),
  CONSTRAINT `ck_hr_payroll_summary_4` CHECK (`payment_status` IN (0,1,2))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工薪资汇总';

-- ---------- E-薪资核算 hr_tax_withholding 个税累计预扣 ----------
-- 累计预扣法口径独立建模，本期税额同步写入 hr_payroll_entry 的 TAX 项目，避免重复存两处数
DROP TABLE IF EXISTS `hr_tax_withholding`;
CREATE TABLE `hr_tax_withholding` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_id` bigint NOT NULL COMMENT '薪资批次',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `cumulative_income` decimal(18,4) NOT NULL COMMENT '累计收入额',
  `cumulative_deduction` decimal(18,4) NOT NULL COMMENT '累计扣除额',
  `cumulative_tax_paid` decimal(18,4) NOT NULL COMMENT '累计已预扣税额',
  `current_tax` decimal(18,4) NOT NULL COMMENT '本期应预扣税额',
  `tax_period` varchar(16) NOT NULL COMMENT '申报属期 YYYY-MM',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_tax_emp` (`payroll_id`, `employee_id`),
  CONSTRAINT `fk_hr_tax_withholding_payroll_id` FOREIGN KEY (`payroll_id`) REFERENCES `hr_payroll_batch` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_tax_withholding_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_tax_withholding_1` CHECK (`current_tax` >= 0),
  CONSTRAINT `ck_hr_tax_withholding_2` CHECK (`cumulative_income` >= 0),
  CONSTRAINT `ck_hr_tax_withholding_3` CHECK (`cumulative_deduction` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='个税累计预扣';

-- ---------- E-薪资核算 hr_cost_allocation 人力成本分摊 ----------
-- H2R→R2R 桥梁：按部门/科目归集人工成本，合计须等于批次应发 + 企业承担项目
DROP TABLE IF EXISTS `hr_cost_allocation`;
CREATE TABLE `hr_cost_allocation` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `payroll_id` bigint NOT NULL COMMENT '薪资批次',
  `org_id` bigint NOT NULL COMMENT '承担部门（复用 org）',
  `gl_account_id` bigint NOT NULL COMMENT '成本费用科目（复用 gl_account）',
  `amount` decimal(18,4) NOT NULL COMMENT '分摊金额',
  `allocation_basis` varchar(32) NOT NULL COMMENT '分摊依据：DIRECT/HEADCOUNT/RATIO',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_cost_alloc` (`payroll_id`, `org_id`, `gl_account_id`),
  CONSTRAINT `fk_hr_cost_allocation_payroll_id` FOREIGN KEY (`payroll_id`) REFERENCES `hr_payroll_batch` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_cost_allocation_org_id` FOREIGN KEY (`org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_cost_allocation_gl_account_id` FOREIGN KEY (`gl_account_id`) REFERENCES `gl_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_cost_allocation_1` CHECK (`amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='人力成本分摊';

-- ---------- F-人才发展 hr_recruit_requisition 招聘需求 ----------
-- 编制与岗位引用主数据，不复制岗位名称
DROP TABLE IF EXISTS `hr_recruit_requisition`;
CREATE TABLE `hr_recruit_requisition` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `org_id` bigint NOT NULL COMMENT '用人部门（复用 org）',
  `position_id` bigint NOT NULL COMMENT '招聘岗位',
  `headcount` int NOT NULL COMMENT '需求人数',
  `open_date` date NOT NULL COMMENT '开放日期',
  `close_date` date NULL COMMENT '关闭日期',
  `requisition_status` tinyint NOT NULL COMMENT '状态 1开放/2暂停/3关闭',
  PRIMARY KEY (`id`),
  KEY `idx_hr_req_org` (`org_id`),
  CONSTRAINT `fk_hr_recruit_requisition_org_id` FOREIGN KEY (`org_id`) REFERENCES `org` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_recruit_requisition_position_id` FOREIGN KEY (`position_id`) REFERENCES `hr_position` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_recruit_requisition_1` CHECK (`headcount` > 0),
  CONSTRAINT `ck_hr_recruit_requisition_2` CHECK (`requisition_status` IN (1,2,3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='招聘需求';

-- ---------- F-人才发展 hr_candidate 候选人 ----------
-- 面试/录用阶段流转通过 stage_code 字典表达，不再拆成 interview/offer 等模板表
DROP TABLE IF EXISTS `hr_candidate`;
CREATE TABLE `hr_candidate` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `requisition_id` bigint NOT NULL COMMENT '招聘需求',
  `person_id` bigint NOT NULL COMMENT '自然人（复用 hr_person）',
  `channel_code` varchar(32) NOT NULL COMMENT '来源渠道字典',
  `stage_code` varchar(32) NOT NULL COMMENT '当前阶段字典：APPLIED/SCREEN/INTERVIEW/OFFER/HIRED/REJECTED',
  `applied_at` datetime(3) NOT NULL COMMENT '投递时间',
  `hired_employee_id` bigint NULL COMMENT '录用后员工 ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_candidate_req` (`requisition_id`, `person_id`),
  CONSTRAINT `fk_hr_candidate_requisition_id` FOREIGN KEY (`requisition_id`) REFERENCES `hr_recruit_requisition` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_candidate_person_id` FOREIGN KEY (`person_id`) REFERENCES `hr_person` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_hr_candidate_hired_employee_id` FOREIGN KEY (`hired_employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='候选人';

-- ---------- F-人才发展 hr_performance_review 绩效考核 ----------
-- 考核结果与薪资项目通过 hr_salary_item.calc_rule 关联，无需复制薪资明细列
DROP TABLE IF EXISTS `hr_performance_review`;
CREATE TABLE `hr_performance_review` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `cycle_code` varchar(32) NOT NULL COMMENT '考核周期编码，如 2026Q4',
  `period_year` int NOT NULL COMMENT '考核年度',
  `period_no` tinyint NOT NULL COMMENT '考核期次 1～4 季度或 1～12 月',
  `score` decimal(5,2) NOT NULL COMMENT '综合得分',
  `grade_code` varchar(32) NOT NULL COMMENT '等级字典：S/A/B/C/D',
  `reviewer_id` bigint NULL COMMENT '考核人',
  `confirmed_at` datetime(3) NULL COMMENT '确认时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_perf_cycle` (`employee_id`, `cycle_code`),
  CONSTRAINT `fk_hr_performance_review_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_performance_review_1` CHECK (`score` >= 0 AND `score` <= 100),
  CONSTRAINT `ck_hr_performance_review_2` CHECK (`period_no` BETWEEN 1 AND 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='绩效考核';

-- ---------- F-人才发展 hr_training_record 培训参训记录 ----------
-- 培训计划与参训事实合并，避免 plan / record 两张同构表
DROP TABLE IF EXISTS `hr_training_record`;
CREATE TABLE `hr_training_record` (
  `id` bigint NOT NULL COMMENT '统一雪花 ID，应用生成',
  `company_id` bigint NOT NULL COMMENT '所属公司',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '更新时间',
  `created_by` bigint NOT NULL DEFAULT 0 COMMENT '创建人用户 ID',
  `updated_by` bigint NULL COMMENT '最后更新人',
  `row_version` bigint NOT NULL DEFAULT 0 COMMENT '乐观锁版本',
  `employee_id` bigint NOT NULL COMMENT '员工',
  `course_code` varchar(32) NOT NULL COMMENT '课程编码',
  `course_name` varchar(128) NOT NULL COMMENT '课程名称',
  `train_date` date NOT NULL COMMENT '培训日期',
  `training_hours` decimal(6,2) NOT NULL COMMENT '培训学时',
  `score` decimal(5,2) NULL COMMENT '考核成绩',
  `result_code` varchar(32) NOT NULL COMMENT '结果字典：PASS/FAIL/EXEMPT',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_hr_training` (`employee_id`, `course_code`, `train_date`),
  CONSTRAINT `fk_hr_training_record_employee_id` FOREIGN KEY (`employee_id`) REFERENCES `hr_employee` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ck_hr_training_record_1` CHECK (`training_hours` > 0),
  CONSTRAINT `ck_hr_training_record_2` CHECK (`score` IS NULL OR (`score` >= 0 AND `score` <= 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='培训参训记录';

SET FOREIGN_KEY_CHECKS = 1;

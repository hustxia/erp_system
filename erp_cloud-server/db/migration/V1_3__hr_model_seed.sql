-- ============================================================
-- V1_3 人力资源重新设计模型幂等可对账种子数据
-- 覆盖：主数据/异动/合同/薪资标准/考勤/薪资项目明细/汇总/个税/成本分摊/总账凭证/招聘绩效培训
-- 对账口径：项目明细 → 员工汇总 → 薪资批次 → 部门成本分摊 → 总账凭证
-- ============================================================
SET NAMES utf8mb4;

-- gl_account (3 rows)
INSERT IGNORE INTO `gl_account` (`company_id`, `id`, `book_id`, `account_code`, `account_name`, `account_type`, `balance_direction`, `is_postable`, `aux_rule_mask`, `status`) VALUES (2026122300000001, 2026122300010001, 2026122300000006, '2211', '应付职工薪酬', 3, 2, 1, 0, 1);
INSERT IGNORE INTO `gl_account` (`company_id`, `id`, `book_id`, `account_code`, `account_name`, `account_type`, `balance_direction`, `is_postable`, `aux_rule_mask`, `status`) VALUES (2026122300000001, 2026122300010002, 2026122300000006, '6602', '管理费用-工资', 5, 1, 1, 0, 1);
INSERT IGNORE INTO `gl_account` (`company_id`, `id`, `book_id`, `account_code`, `account_name`, `account_type`, `balance_direction`, `is_postable`, `aux_rule_mask`, `status`) VALUES (2026122300000001, 2026122300010003, 2026122300000006, '5101', '制造费用-工资', 5, 1, 1, 0, 1);

-- gl_voucher (1 rows)
INSERT IGNORE INTO `gl_voucher` (`company_id`, `id`, `book_id`, `voucher_type_id`, `voucher_no`, `accounting_date`, `period_id`, `source_type`, `source_id`, `currency_code`, `total_debit`, `total_credit`, `local_total_debit`, `local_total_credit`, `doc_status`, `approval_status`, `post_status`, `prepared_by`, `approved_by`, `approved_at`, `posted_by`, `posted_at`) VALUES (2026122300000001, 2026122300010075, 2026122300000006, 1, '记-202612-0003', '2026-12-22', 2026122300000040, 'PAYROLL', 2026122300010074, 'CNY', 42060, 42060, 42060, 42060, 4, 2, 1, 1, 1, '2026-12-22 10:30:00', 1, '2026-12-22 10:35:00');

-- gl_voucher_item (3 rows)
INSERT IGNORE INTO `gl_voucher_item` (`company_id`, `id`, `voucher_id`, `line_no`, `account_id`, `summary`, `debit_amount`, `credit_amount`, `local_debit_amount`, `local_credit_amount`) VALUES (2026122300000001, 2026122300010105, 2026122300010075, 1, 2026122300010002, '计提2026年12月工资及企业社保', 30360, 0, 30360, 0);
INSERT IGNORE INTO `gl_voucher_item` (`company_id`, `id`, `voucher_id`, `line_no`, `account_id`, `summary`, `debit_amount`, `credit_amount`, `local_debit_amount`, `local_credit_amount`) VALUES (2026122300000001, 2026122300010106, 2026122300010075, 2, 2026122300010003, '计提2026年12月工资及企业社保', 11700, 0, 11700, 0);
INSERT IGNORE INTO `gl_voucher_item` (`company_id`, `id`, `voucher_id`, `line_no`, `account_id`, `summary`, `debit_amount`, `credit_amount`, `local_debit_amount`, `local_credit_amount`) VALUES (2026122300000001, 2026122300010107, 2026122300010075, 3, 2026122300010001, '计提2026年12月工资及企业社保', 0, 42060, 0, 42060);

-- hr_dict (32 rows)
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010004, 'ID_TYPE', 'IDCARD', '居民身份证', 1, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010005, 'ID_TYPE', 'PASSPORT', '护照', 2, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010006, 'EVENT_TYPE', 'ONBOARD', '入职', 3, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010007, 'EVENT_TYPE', 'REGULAR', '转正', 4, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010008, 'EVENT_TYPE', 'TRANSFER', '调岗', 5, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010009, 'EVENT_TYPE', 'PROMOTE', '晋升', 6, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010010, 'EVENT_TYPE', 'SALARY_CHANGE', '调薪', 7, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010011, 'EVENT_TYPE', 'OFFBOARD', '离职', 8, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010012, 'LEAVE_TYPE', 'ANNUAL', '年休假', 9, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010013, 'LEAVE_TYPE', 'SICK', '病假', 10, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010014, 'LEAVE_TYPE', 'PERSONAL', '事假', 11, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010015, 'REQUEST_TYPE', 'LEAVE', '请假', 12, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010016, 'REQUEST_TYPE', 'OVERTIME', '加班', 13, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010017, 'REQUEST_TYPE', 'TRIP', '出差', 14, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010018, 'CONTRACT_TYPE', 'FIXED', '固定期限', 15, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010019, 'CONTRACT_TYPE', 'OPEN', '无固定期限', 16, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010020, 'REASON', 'HIRE', '社会招聘', 17, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010021, 'REASON', 'RESIGN', '个人离职', 18, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010022, 'CHANNEL', 'BOSS', '招聘平台', 19, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010023, 'CHANNEL', 'REFERRAL', '内部推荐', 20, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010024, 'STAGE', 'APPLIED', '已投递', 21, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010025, 'STAGE', 'INTERVIEW', '面试中', 22, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010026, 'STAGE', 'HIRED', '已录用', 23, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010027, 'GRADE', 'S', '卓越', 24, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010028, 'GRADE', 'A', '优秀', 25, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010029, 'GRADE', 'B', '合格', 26, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010030, 'RESULT', 'PASS', '通过', 27, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010031, 'RESULT', 'FAIL', '未通过', 28, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010032, 'PAY_FREQ', 'MONTHLY', '月薪', 29, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010033, 'PAY_FREQ', 'HOURLY', '时薪', 30, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010034, 'EXCEPTION', 'LATE', '迟到', 31, 1);
INSERT IGNORE INTO `hr_dict` (`company_id`, `id`, `dict_type`, `dict_code`, `dict_name`, `sort_no`, `is_active`) VALUES (2026122300000001, 2026122300010035, 'EXCEPTION', 'ABSENT', '缺勤', 32, 1);

-- hr_person (4 rows)
INSERT IGNORE INTO `hr_person` (`company_id`, `id`, `person_no`, `person_name`, `id_type`, `id_no_hash`, `gender`, `phone_hash`) VALUES (2026122300000001, 2026122300010036, 'P0001', '张伟', 1, 'HASH-ID-1001', 1, 'HASH-PHONE-1001');
INSERT IGNORE INTO `hr_person` (`company_id`, `id`, `person_no`, `person_name`, `id_type`, `id_no_hash`, `gender`, `phone_hash`) VALUES (2026122300000001, 2026122300010037, 'P0002', '李娜', 1, 'HASH-ID-1002', 2, 'HASH-PHONE-1002');
INSERT IGNORE INTO `hr_person` (`company_id`, `id`, `person_no`, `person_name`, `id_type`, `id_no_hash`, `gender`, `phone_hash`) VALUES (2026122300000001, 2026122300010038, 'P0003', '王强', 1, 'HASH-ID-1003', 1, 'HASH-PHONE-1003');
INSERT IGNORE INTO `hr_person` (`company_id`, `id`, `person_no`, `person_name`, `id_type`, `id_no_hash`, `gender`, `phone_hash`) VALUES (2026122300000001, 2026122300010039, 'P0004', '赵敏', 1, 'HASH-ID-1004', 1, 'HASH-PHONE-1004');

-- hr_job_grade (3 rows)
INSERT IGNORE INTO `hr_job_grade` (`company_id`, `id`, `grade_code`, `grade_name`, `grade_order`, `salary_min`, `salary_max`, `currency_id`) VALUES (2026122300000001, 2026122300010040, 'G1', '初级', 1, 6000, 9000, 2026122300000011);
INSERT IGNORE INTO `hr_job_grade` (`company_id`, `id`, `grade_code`, `grade_name`, `grade_order`, `salary_min`, `salary_max`, `currency_id`) VALUES (2026122300000001, 2026122300010041, 'G2', '中级', 2, 8500, 12000, 2026122300000011);
INSERT IGNORE INTO `hr_job_grade` (`company_id`, `id`, `grade_code`, `grade_name`, `grade_order`, `salary_min`, `salary_max`, `currency_id`) VALUES (2026122300000001, 2026122300010042, 'G3', '高级', 3, 11000, 18000, 2026122300000011);

-- hr_position (3 rows)
INSERT IGNORE INTO `hr_position` (`company_id`, `id`, `org_id`, `grade_id`, `position_code`, `position_name`, `headcount_quota`, `status`) VALUES (2026122300000001, 2026122300010043, 2026122300000002, 2026122300010042, 'POS-HR', '行政人事经理', 2, 1);
INSERT IGNORE INTO `hr_position` (`company_id`, `id`, `org_id`, `grade_id`, `position_code`, `position_name`, `headcount_quota`, `status`) VALUES (2026122300000001, 2026122300010044, 2026122300000003, 2026122300010041, 'POS-PUR', '采购专员', 2, 1);
INSERT IGNORE INTO `hr_position` (`company_id`, `id`, `org_id`, `grade_id`, `position_code`, `position_name`, `headcount_quota`, `status`) VALUES (2026122300000001, 2026122300010045, 2026122300000004, 2026122300010040, 'POS-WORK', '装配技师', 2, 1);

-- hr_employee (3 rows)
INSERT IGNORE INTO `hr_employee` (`company_id`, `id`, `person_id`, `org_id`, `position_id`, `employee_no`, `hire_date`, `employment_status`, `status`) VALUES (2026122300000001, 2026122300010046, 2026122300010036, 2026122300000002, 2026122300010043, 'EMP001', '2024-03-01', 2, 1);
INSERT IGNORE INTO `hr_employee` (`company_id`, `id`, `person_id`, `org_id`, `position_id`, `employee_no`, `hire_date`, `employment_status`, `status`) VALUES (2026122300000001, 2026122300010050, 2026122300010037, 2026122300000003, 2026122300010044, 'EMP002', '2025-06-15', 2, 1);
INSERT IGNORE INTO `hr_employee` (`company_id`, `id`, `person_id`, `org_id`, `position_id`, `employee_no`, `hire_date`, `employment_status`, `status`) VALUES (2026122300000001, 2026122300010054, 2026122300010038, 2026122300000004, 2026122300010045, 'EMP003', '2026-01-10', 2, 1);

-- hr_employment_event (3 rows)
INSERT IGNORE INTO `hr_employment_event` (`company_id`, `id`, `employee_id`, `event_type`, `effective_date`, `to_org_id`, `to_position_id`, `to_grade_id`, `reason_code`, `approve_status`, `approved_by`, `idempotency_key`) VALUES (2026122300000001, 2026122300010047, 2026122300010046, 'ONBOARD', '2024-03-01', 2026122300000002, 2026122300010043, 2026122300010042, 'HIRE', 2, 1, 'HR-ONBOARD-EMP001');
INSERT IGNORE INTO `hr_employment_event` (`company_id`, `id`, `employee_id`, `event_type`, `effective_date`, `to_org_id`, `to_position_id`, `to_grade_id`, `reason_code`, `approve_status`, `approved_by`, `idempotency_key`) VALUES (2026122300000001, 2026122300010051, 2026122300010050, 'ONBOARD', '2025-06-15', 2026122300000003, 2026122300010044, 2026122300010041, 'HIRE', 2, 1, 'HR-ONBOARD-EMP002');
INSERT IGNORE INTO `hr_employment_event` (`company_id`, `id`, `employee_id`, `event_type`, `effective_date`, `to_org_id`, `to_position_id`, `to_grade_id`, `reason_code`, `approve_status`, `approved_by`, `idempotency_key`) VALUES (2026122300000001, 2026122300010055, 2026122300010054, 'ONBOARD', '2026-01-10', 2026122300000004, 2026122300010045, 2026122300010040, 'HIRE', 2, 1, 'HR-ONBOARD-EMP003');

-- hr_labor_contract (3 rows)
INSERT IGNORE INTO `hr_labor_contract` (`company_id`, `id`, `employee_id`, `contract_no`, `contract_type`, `start_date`, `end_date`, `sign_date`, `contract_status`) VALUES (2026122300000001, 2026122300010048, 2026122300010046, 'HT-2026-001', 'FIXED', '2024-03-01', '2028-12-31', '2024-03-01', 1);
INSERT IGNORE INTO `hr_labor_contract` (`company_id`, `id`, `employee_id`, `contract_no`, `contract_type`, `start_date`, `end_date`, `sign_date`, `contract_status`) VALUES (2026122300000001, 2026122300010052, 2026122300010050, 'HT-2026-002', 'FIXED', '2025-06-15', '2028-12-31', '2025-06-15', 1);
INSERT IGNORE INTO `hr_labor_contract` (`company_id`, `id`, `employee_id`, `contract_no`, `contract_type`, `start_date`, `end_date`, `sign_date`, `contract_status`) VALUES (2026122300000001, 2026122300010056, 2026122300010054, 'HT-2026-003', 'FIXED', '2026-01-10', '2028-12-31', '2026-01-10', 1);

-- hr_salary_standard (3 rows)
INSERT IGNORE INTO `hr_salary_standard` (`company_id`, `id`, `employee_id`, `effective_date`, `base_amount`, `currency_id`, `pay_frequency`, `approve_status`) VALUES (2026122300000001, 2026122300010058, 2026122300010046, '2026-01-01', 12000, 2026122300000011, 'MONTHLY', 2);
INSERT IGNORE INTO `hr_salary_standard` (`company_id`, `id`, `employee_id`, `effective_date`, `base_amount`, `currency_id`, `pay_frequency`, `approve_status`) VALUES (2026122300000001, 2026122300010059, 2026122300010050, '2026-01-01', 9000, 2026122300000011, 'MONTHLY', 2);
INSERT IGNORE INTO `hr_salary_standard` (`company_id`, `id`, `employee_id`, `effective_date`, `base_amount`, `currency_id`, `pay_frequency`, `approve_status`) VALUES (2026122300000001, 2026122300010060, 2026122300010054, '2026-01-01', 8000, 2026122300000011, 'MONTHLY', 2);

-- hr_bank_account (3 rows)
INSERT IGNORE INTO `hr_bank_account` (`company_id`, `id`, `employee_id`, `bank_code`, `account_no_hash`, `account_holder`, `primary_flag`, `status`) VALUES (2026122300000001, 2026122300010049, 2026122300010046, 'ICBC', 'HASH-BANK-EMP001', '张伟', 1, 1);
INSERT IGNORE INTO `hr_bank_account` (`company_id`, `id`, `employee_id`, `bank_code`, `account_no_hash`, `account_holder`, `primary_flag`, `status`) VALUES (2026122300000001, 2026122300010053, 2026122300010050, 'ICBC', 'HASH-BANK-EMP002', '李娜', 1, 1);
INSERT IGNORE INTO `hr_bank_account` (`company_id`, `id`, `employee_id`, `bank_code`, `account_no_hash`, `account_holder`, `primary_flag`, `status`) VALUES (2026122300000001, 2026122300010057, 2026122300010054, 'ICBC', 'HASH-BANK-EMP003', '王强', 1, 1);

-- hr_shift (1 rows)
INSERT IGNORE INTO `hr_shift` (`company_id`, `id`, `shift_code`, `shift_name`, `start_time`, `end_time`, `work_minutes`, `flex_minutes`) VALUES (2026122300000001, 2026122300010061, 'STD', '标准班次', '08:30:00', '17:30:00', 480, 15);

-- hr_attendance_record (3 rows)
INSERT IGNORE INTO `hr_attendance_record` (`company_id`, `id`, `employee_id`, `work_date`, `shift_id`, `check_in`, `check_out`, `worked_minutes`, `source_device_id`) VALUES (2026122300000001, 2026122300010062, 2026122300010046, '2026-12-18', 2026122300010061, '2026-12-18 08:25:00', '2026-12-18 17:35:00', 480, 'DEV-HQ-01');
INSERT IGNORE INTO `hr_attendance_record` (`company_id`, `id`, `employee_id`, `work_date`, `shift_id`, `check_in`, `check_out`, `worked_minutes`, `source_device_id`) VALUES (2026122300000001, 2026122300010063, 2026122300010050, '2026-12-18', 2026122300010061, '2026-12-18 08:25:00', '2026-12-18 17:35:00', 480, 'DEV-HQ-01');
INSERT IGNORE INTO `hr_attendance_record` (`company_id`, `id`, `employee_id`, `work_date`, `shift_id`, `check_in`, `check_out`, `worked_minutes`, `source_device_id`) VALUES (2026122300000001, 2026122300010064, 2026122300010054, '2026-12-18', 2026122300010061, '2026-12-18 08:25:00', '2026-12-18 17:35:00', 480, 'DEV-HQ-01');

-- hr_time_request (2 rows)
INSERT IGNORE INTO `hr_time_request` (`company_id`, `id`, `employee_id`, `request_type`, `start_at`, `end_at`, `duration_hours`, `reason_code`, `approve_status`, `approver_id`, `approved_at`) VALUES (2026122300000001, 2026122300010065, 2026122300010050, 'OVERTIME', '2026-12-12 18:00:00', '2026-12-12 22:00:00', 4, 'HIRE', 2, 1, '2026-12-12 22:30:00');
INSERT IGNORE INTO `hr_time_request` (`company_id`, `id`, `employee_id`, `request_type`, `start_at`, `end_at`, `duration_hours`, `reason_code`, `approve_status`, `approver_id`, `approved_at`) VALUES (2026122300000001, 2026122300010066, 2026122300010054, 'LEAVE', '2026-12-15 08:30:00', '2026-12-15 17:30:00', 8, 'RESIGN', 2, 1, '2026-12-14 16:00:00');

-- hr_salary_item (7 rows)
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010067, 'BASE', '基本工资', 1, 1, 0, 2026122300010001, 'MANUAL', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010068, 'PERF', '绩效工资', 1, 1, 0, 2026122300010001, 'FORMULA', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010069, 'OT', '加班费', 1, 1, 0, 2026122300010001, 'FORMULA', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010070, 'SI', '个人社保', 2, 3, 1, 2026122300010001, 'FORMULA', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010071, 'HF', '个人公积金', 2, 3, 1, 2026122300010001, 'FORMULA', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010072, 'IIT', '个人所得税', 2, 3, 1, 2026122300010001, 'FORMULA', 1);
INSERT IGNORE INTO `hr_salary_item` (`company_id`, `id`, `item_code`, `item_name`, `item_category`, `tax_mode`, `is_statutory`, `gl_account_id`, `calc_rule`, `status`) VALUES (2026122300000001, 2026122300010073, 'EMP_SI', '企业承担社保', 4, 3, 1, 2026122300010001, 'FORMULA', 1);

-- hr_payroll_batch (1 rows)
INSERT IGNORE INTO `hr_payroll_batch` (`company_id`, `id`, `payroll_no`, `period_year`, `period_month`, `period_id`, `calc_status`, `pay_status`, `employee_count`, `total_gross`, `total_deduction`, `total_net`, `voucher_id`, `paid_at`) VALUES (2026122300000001, 2026122300010074, 'PAY-2026-12', 2026, 12, 2026122300000040, 2, 2, 3, 36260, 5970, 30290, 2026122300010075, '2026-12-22 10:00:00');

-- hr_payroll_entry (20 rows)
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010076, 2026122300010074, 2026122300010046, 2026122300010067, 12000, 'STANDARD', 'PAYROLL-202612-EMP001-BASE');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010077, 2026122300010074, 2026122300010046, 2026122300010068, 3000, 'STANDARD', 'PAYROLL-202612-EMP001-PERF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010078, 2026122300010074, 2026122300010046, 2026122300010070, 1200, 'STANDARD', 'PAYROLL-202612-EMP001-SI');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010079, 2026122300010074, 2026122300010046, 2026122300010071, 960, 'STANDARD', 'PAYROLL-202612-EMP001-HF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010080, 2026122300010074, 2026122300010046, 2026122300010072, 420, 'STANDARD', 'PAYROLL-202612-EMP001-IIT');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010081, 2026122300010074, 2026122300010046, 2026122300010073, 2400, 'STANDARD', 'PAYROLL-202612-EMP001-EMP_SI');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010082, 2026122300010074, 2026122300010050, 2026122300010067, 9000, 'STANDARD', 'PAYROLL-202612-EMP002-BASE');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010083, 2026122300010074, 2026122300010050, 2026122300010068, 1800, 'STANDARD', 'PAYROLL-202612-EMP002-PERF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010084, 2026122300010074, 2026122300010050, 2026122300010069, 360, 'STANDARD', 'PAYROLL-202612-EMP002-OT');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010085, 2026122300010074, 2026122300010050, 2026122300010070, 900, 'STANDARD', 'PAYROLL-202612-EMP002-SI');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010086, 2026122300010074, 2026122300010050, 2026122300010071, 720, 'STANDARD', 'PAYROLL-202612-EMP002-HF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010087, 2026122300010074, 2026122300010050, 2026122300010072, 210, 'STANDARD', 'PAYROLL-202612-EMP002-IIT');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010088, 2026122300010074, 2026122300010050, 2026122300010073, 1800, 'STANDARD', 'PAYROLL-202612-EMP002-EMP_SI');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010089, 2026122300010074, 2026122300010054, 2026122300010067, 8000, 'STANDARD', 'PAYROLL-202612-EMP003-BASE');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010090, 2026122300010074, 2026122300010054, 2026122300010068, 1500, 'STANDARD', 'PAYROLL-202612-EMP003-PERF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010091, 2026122300010074, 2026122300010054, 2026122300010069, 600, 'STANDARD', 'PAYROLL-202612-EMP003-OT');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010092, 2026122300010074, 2026122300010054, 2026122300010070, 800, 'STANDARD', 'PAYROLL-202612-EMP003-SI');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010093, 2026122300010074, 2026122300010054, 2026122300010071, 640, 'STANDARD', 'PAYROLL-202612-EMP003-HF');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010094, 2026122300010074, 2026122300010054, 2026122300010072, 120, 'STANDARD', 'PAYROLL-202612-EMP003-IIT');
INSERT IGNORE INTO `hr_payroll_entry` (`company_id`, `id`, `payroll_id`, `employee_id`, `salary_item_id`, `amount`, `source_ref_type`, `idempotency_key`) VALUES (2026122300000001, 2026122300010095, 2026122300010074, 2026122300010054, 2026122300010073, 1600, 'STANDARD', 'PAYROLL-202612-EMP003-EMP_SI');

-- hr_payroll_summary (3 rows)
INSERT IGNORE INTO `hr_payroll_summary` (`company_id`, `id`, `payroll_id`, `employee_id`, `gross_amount`, `deduction_amount`, `net_amount`, `tax_amount`, `payment_status`) VALUES (2026122300000001, 2026122300010096, 2026122300010074, 2026122300010046, 15000, 2580, 12420, 420, 1);
INSERT IGNORE INTO `hr_payroll_summary` (`company_id`, `id`, `payroll_id`, `employee_id`, `gross_amount`, `deduction_amount`, `net_amount`, `tax_amount`, `payment_status`) VALUES (2026122300000001, 2026122300010098, 2026122300010074, 2026122300010050, 11160, 1830, 9330, 210, 1);
INSERT IGNORE INTO `hr_payroll_summary` (`company_id`, `id`, `payroll_id`, `employee_id`, `gross_amount`, `deduction_amount`, `net_amount`, `tax_amount`, `payment_status`) VALUES (2026122300000001, 2026122300010100, 2026122300010074, 2026122300010054, 10100, 1560, 8540, 120, 1);

-- hr_tax_withholding (3 rows)
INSERT IGNORE INTO `hr_tax_withholding` (`company_id`, `id`, `payroll_id`, `employee_id`, `cumulative_income`, `cumulative_deduction`, `cumulative_tax_paid`, `current_tax`, `tax_period`) VALUES (2026122300000001, 2026122300010097, 2026122300010074, 2026122300010046, 15000, 5000, 420, 420, '2026-12');
INSERT IGNORE INTO `hr_tax_withholding` (`company_id`, `id`, `payroll_id`, `employee_id`, `cumulative_income`, `cumulative_deduction`, `cumulative_tax_paid`, `current_tax`, `tax_period`) VALUES (2026122300000001, 2026122300010099, 2026122300010074, 2026122300010050, 11160, 5000, 210, 210, '2026-12');
INSERT IGNORE INTO `hr_tax_withholding` (`company_id`, `id`, `payroll_id`, `employee_id`, `cumulative_income`, `cumulative_deduction`, `cumulative_tax_paid`, `current_tax`, `tax_period`) VALUES (2026122300000001, 2026122300010101, 2026122300010074, 2026122300010054, 10100, 5000, 120, 120, '2026-12');

-- hr_cost_allocation (3 rows)
INSERT IGNORE INTO `hr_cost_allocation` (`company_id`, `id`, `payroll_id`, `org_id`, `gl_account_id`, `amount`, `allocation_basis`) VALUES (2026122300000001, 2026122300010102, 2026122300010074, 2026122300000002, 2026122300010002, 17400, 'DIRECT');
INSERT IGNORE INTO `hr_cost_allocation` (`company_id`, `id`, `payroll_id`, `org_id`, `gl_account_id`, `amount`, `allocation_basis`) VALUES (2026122300000001, 2026122300010103, 2026122300010074, 2026122300000003, 2026122300010002, 12960, 'DIRECT');
INSERT IGNORE INTO `hr_cost_allocation` (`company_id`, `id`, `payroll_id`, `org_id`, `gl_account_id`, `amount`, `allocation_basis`) VALUES (2026122300000001, 2026122300010104, 2026122300010074, 2026122300000004, 2026122300010003, 11700, 'DIRECT');

-- hr_recruit_requisition (1 rows)
INSERT IGNORE INTO `hr_recruit_requisition` (`company_id`, `id`, `org_id`, `position_id`, `headcount`, `open_date`, `requisition_status`) VALUES (2026122300000001, 2026122300010108, 2026122300000003, 2026122300010044, 1, '2026-12-01', 1);

-- hr_candidate (1 rows)
INSERT IGNORE INTO `hr_candidate` (`company_id`, `id`, `requisition_id`, `person_id`, `channel_code`, `stage_code`, `applied_at`) VALUES (2026122300000001, 2026122300010109, 2026122300010108, 2026122300010039, 'REFERRAL', 'INTERVIEW', '2026-12-10 09:00:00');

-- hr_performance_review (3 rows)
INSERT IGNORE INTO `hr_performance_review` (`company_id`, `id`, `employee_id`, `cycle_code`, `period_year`, `period_no`, `score`, `grade_code`, `reviewer_id`, `confirmed_at`) VALUES (2026122300000001, 2026122300010110, 2026122300010046, '2026Q4', 2026, 4, 92, 'A', 1, '2026-12-20 15:00:00');
INSERT IGNORE INTO `hr_performance_review` (`company_id`, `id`, `employee_id`, `cycle_code`, `period_year`, `period_no`, `score`, `grade_code`, `reviewer_id`, `confirmed_at`) VALUES (2026122300000001, 2026122300010111, 2026122300010050, '2026Q4', 2026, 4, 88, 'B', 1, '2026-12-20 15:00:00');
INSERT IGNORE INTO `hr_performance_review` (`company_id`, `id`, `employee_id`, `cycle_code`, `period_year`, `period_no`, `score`, `grade_code`, `reviewer_id`, `confirmed_at`) VALUES (2026122300000001, 2026122300010112, 2026122300010054, '2026Q4', 2026, 4, 85, 'B', 1, '2026-12-20 15:00:00');

-- hr_training_record (3 rows)
INSERT IGNORE INTO `hr_training_record` (`company_id`, `id`, `employee_id`, `course_code`, `course_name`, `train_date`, `training_hours`, `score`, `result_code`) VALUES (2026122300000001, 2026122300010113, 2026122300010046, 'ERP-SEC', 'ERP-SEC', '2026-12-16', 4, 95, 'PASS');
INSERT IGNORE INTO `hr_training_record` (`company_id`, `id`, `employee_id`, `course_code`, `course_name`, `train_date`, `training_hours`, `score`, `result_code`) VALUES (2026122300000001, 2026122300010114, 2026122300010050, 'ERP-PUR', 'ERP-PUR', '2026-12-16', 6, 90, 'PASS');
INSERT IGNORE INTO `hr_training_record` (`company_id`, `id`, `employee_id`, `course_code`, `course_name`, `train_date`, `training_hours`, `score`, `result_code`) VALUES (2026122300000001, 2026122300010115, 2026122300010054, 'ERP-QC', 'ERP-QC', '2026-12-16', 4, 88, 'PASS');

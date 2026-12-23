package com.erp_cloud.core.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 人力资源重新设计模型服务（V1_2__hr_model_redesign.sql，22 张规范化表）。
 * <p>复用 org / gl_account / gl_period / gl_voucher / currency 核心主数据，
 * 以字典 + 薪资项目 + 事件流水替代原 50 张 erp_hr_* 模板表。</p>
 */
@Service
public class HrModelService {

    private final JdbcTemplate jdbc;

    public HrModelService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** HR 模型概览与字段重复率动态统计 */
    public Map<String, Object> overview() {
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("hrTableCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema=DATABASE() AND table_name LIKE 'hr\\_%'",
                Long.class));
        out.put("hrColumnCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name LIKE 'hr\\_%'",
                Long.class));
        out.put("legacyHrTableCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema=DATABASE() AND table_name LIKE 'erp\\_hr\\_%'",
                Long.class));
        out.put("legacyHrColumnCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name LIKE 'erp\\_hr\\_%'",
                Long.class));
        // 原模板重复率：最大同构表组占用列数 / 原 HR 总列数
        List<Map<String, Object>> legacyGroups = jdbc.queryForList("""
                SELECT cnt, LENGTH(schema_sig) - LENGTH(REPLACE(schema_sig, ',', '')) + 1 AS col_cnt
                FROM (
                  SELECT schema_sig, COUNT(*) AS cnt FROM (
                    SELECT table_name,
                           GROUP_CONCAT(column_name ORDER BY column_name) AS schema_sig
                    FROM information_schema.columns
                    WHERE table_schema = DATABASE() AND table_name LIKE 'erp\\_hr\\_%'
                    GROUP BY table_name
                  ) x GROUP BY schema_sig
                ) y ORDER BY cnt DESC, col_cnt DESC LIMIT 1
                """);
        long legacyDup = legacyGroups.isEmpty() ? 0
                : ((Number) legacyGroups.get(0).get("cnt")).longValue()
                  * ((Number) legacyGroups.get(0).get("col_cnt")).longValue();
        out.put("legacyTemplateDuplicationRatio", pct(legacyDup, ((Number) out.get("legacyHrColumnCount")).longValue()));

        // 新模型业务字段重复率：仅统计被多表引用的 _id/_code 关联列
        List<Map<String, Object>> dup = jdbc.queryForList("""
                SELECT COALESCE(SUM(c - 1), 0) AS dup_cols FROM (
                  SELECT column_name, COUNT(*) AS c
                  FROM information_schema.columns
                  WHERE table_schema = DATABASE() AND table_name LIKE 'hr\\_%'
                    AND column_name NOT IN ('id','company_id','created_at','updated_at','created_by','updated_by','row_version')
                  GROUP BY column_name
                ) x WHERE c > 1 AND (column_name LIKE '%\\_id' OR column_name LIKE '%\\_code')
                """);
        long newBizDup = dup.isEmpty() ? 0 : ((Number) dup.get(0).get("dup_cols")).longValue();
        long audit = 7L * ((Number) out.get("hrTableCount")).longValue();
        long biz = ((Number) out.get("hrColumnCount")).longValue() - audit;
        out.put("hrAuditColumnCount", audit);
        out.put("hrBusinessColumnCount", biz);
        out.put("hrBusinessDuplicateColumnCount", newBizDup);
        out.put("hrBusinessDuplicationRatio", pct(newBizDup, biz));
        out.put("reusedCoreTables", List.of("org", "gl_account", "gl_period", "gl_voucher", "currency"));
        out.put("tables", jdbc.queryForList("""
                SELECT t.table_name AS tableName, t.table_comment AS title,
                       (SELECT COUNT(*) FROM information_schema.columns c
                         WHERE c.table_schema=t.table_schema AND c.table_name=t.table_name) AS fieldCount,
                       (SELECT COUNT(*) FROM information_schema.key_column_usage k
                         WHERE k.table_schema=t.table_schema AND k.table_name=t.table_name
                           AND k.referenced_table_name IS NOT NULL) AS foreignKeyCount,
                       (SELECT COUNT(*) FROM information_schema.table_constraints k
                         WHERE k.table_schema=t.table_schema AND k.table_name=t.table_name
                           AND k.constraint_type='CHECK') AS checkCount
                FROM information_schema.tables t
                WHERE t.table_schema=DATABASE() AND t.table_name LIKE 'hr\\_%'
                ORDER BY t.table_name
                """));
        return out;
    }

    /** HR 域分块关联查询 */
    public Map<String, Object> domain() {
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("title", "人力资源重新设计模型");
        out.put("description", "自然人/雇佣分离 · 字典与薪资项目配置化 · 事件流水 · 项目化薪资 · H2R→R2R 成本归集");
        out.put("blocks", List.of(
                block("组织岗位与员工主数据", """
                        SELECT e.employee_no, p.person_name, o.org_name, ps.position_name,
                               g.grade_name, e.hire_date, e.employment_status, s.base_amount
                        FROM hr_employee e
                        JOIN hr_person p ON p.id = e.person_id
                        JOIN org o ON o.id = e.org_id
                        JOIN hr_position ps ON ps.id = e.position_id
                        JOIN hr_job_grade g ON g.id = ps.grade_id
                        LEFT JOIN hr_salary_standard s ON s.employee_id = e.id AND s.approve_status = 2
                        ORDER BY e.employee_no
                        """),
                block("人事异动与劳动合同", """
                        SELECT e.employee_no, p.person_name, ev.event_type, ev.effective_date,
                               fo.org_name AS from_org, to_.org_name AS to_org, ev.approve_status,
                               c.contract_no, c.contract_type, c.start_date, c.end_date, c.contract_status
                        FROM hr_employment_event ev
                        JOIN hr_employee e ON e.id = ev.employee_id
                        JOIN hr_person p ON p.id = e.person_id
                        LEFT JOIN org fo ON fo.id = ev.from_org_id
                        LEFT JOIN org to_ ON to_.id = ev.to_org_id
                        LEFT JOIN hr_labor_contract c ON c.employee_id = e.id
                        ORDER BY ev.effective_date, e.employee_no
                        """),
                block("考勤与请假加班出差", """
                        SELECT e.employee_no, p.person_name, a.work_date, sh.shift_name,
                               a.worked_minutes, a.exception_code,
                               r.request_type, r.duration_hours, r.approve_status
                        FROM hr_employee e
                        JOIN hr_person p ON p.id = e.person_id
                        LEFT JOIN hr_attendance_record a ON a.employee_id = e.id
                        LEFT JOIN hr_shift sh ON sh.id = a.shift_id
                        LEFT JOIN hr_time_request r ON r.employee_id = e.id
                        ORDER BY e.employee_no, a.work_date, r.start_at
                        """),
                block("薪资项目化明细（按项目驱动，零 DDL 扩展）", """
                        SELECT b.payroll_no, b.period_year, b.period_month, e.employee_no,
                               p.person_name, si.item_code, si.item_name, si.item_category,
                               en.amount, en.source_ref_type, en.idempotency_key
                        FROM hr_payroll_entry en
                        JOIN hr_payroll_batch b ON b.id = en.payroll_id
                        JOIN hr_employee e ON e.id = en.employee_id
                        JOIN hr_person p ON p.id = e.person_id
                        JOIN hr_salary_item si ON si.id = en.salary_item_id
                        ORDER BY b.payroll_no, e.employee_no, si.item_category, si.item_code
                        """),
                block("薪资汇总、个税与总账凭证衔接", """
                        SELECT b.payroll_no, e.employee_no, p.person_name,
                               s.gross_amount, s.deduction_amount, s.net_amount, s.tax_amount,
                               t.current_tax, t.cumulative_income, v.voucher_no, b.pay_status
                        FROM hr_payroll_summary s
                        JOIN hr_payroll_batch b ON b.id = s.payroll_id
                        JOIN hr_employee e ON e.id = s.employee_id
                        JOIN hr_person p ON p.id = e.person_id
                        LEFT JOIN hr_tax_withholding t ON t.payroll_id = b.id AND t.employee_id = e.id
                        LEFT JOIN gl_voucher v ON v.id = b.voucher_id
                        ORDER BY b.payroll_no, e.employee_no
                        """),
                block("招聘、绩效、培训与人力成本分摊", """
                        SELECT e.employee_no, p.person_name, r.cycle_code, r.score, r.grade_code,
                               tr.course_name, tr.training_hours, ca.amount AS allocated_cost,
                               ga.account_name, o.org_name
                        FROM hr_employee e
                        JOIN hr_person p ON p.id = e.person_id
                        LEFT JOIN hr_performance_review r ON r.employee_id = e.id
                        LEFT JOIN hr_training_record tr ON tr.employee_id = e.id
                        LEFT JOIN hr_cost_allocation ca ON ca.org_id = e.org_id
                        LEFT JOIN gl_account ga ON ga.id = ca.gl_account_id
                        LEFT JOIN org o ON o.id = ca.org_id
                        ORDER BY e.employee_no
                        """)
        ));
        return out;
    }

    /** HR 模型专项对账 */
    public Map<String, Object> reconcile() {
        List<Map<String, Object>> checks = new ArrayList<>();
        check(checks, "项目明细 → 员工汇总：应发/扣款/实发三方一致", """
                SELECT COUNT(*) = 0 FROM (
                  SELECT s.id FROM hr_payroll_summary s
                  JOIN hr_payroll_batch b ON b.id = s.payroll_id
                  LEFT JOIN (
                    SELECT e.payroll_id, e.employee_id,
                           SUM(CASE WHEN si.item_category IN (1) THEN e.amount ELSE 0 END) AS gross,
                           SUM(CASE WHEN si.item_category IN (2,3) THEN e.amount ELSE 0 END) AS deduction
                    FROM hr_payroll_entry e JOIN hr_salary_item si ON si.id = e.salary_item_id
                    GROUP BY e.payroll_id, e.employee_id
                  ) x ON x.payroll_id = s.payroll_id AND x.employee_id = s.employee_id
                  WHERE s.gross_amount <> COALESCE(x.gross,0)
                     OR s.deduction_amount <> COALESCE(x.deduction,0)
                     OR s.net_amount <> s.gross_amount - s.deduction_amount
                ) t
                """, "员工汇总金额必须由薪资项目行按类别汇总得出，且实发 = 应发 − 扣款");
        check(checks, "员工汇总 → 薪资批次：合计与人数一致", """
                SELECT COUNT(*) = 0 FROM hr_payroll_batch b
                 WHERE b.total_gross <> COALESCE((SELECT SUM(gross_amount) FROM hr_payroll_summary s WHERE s.payroll_id=b.id),0)
                    OR b.total_deduction <> COALESCE((SELECT SUM(deduction_amount) FROM hr_payroll_summary s WHERE s.payroll_id=b.id),0)
                    OR b.total_net <> COALESCE((SELECT SUM(net_amount) FROM hr_payroll_summary s WHERE s.payroll_id=b.id),0)
                    OR b.employee_count <> (SELECT COUNT(*) FROM hr_payroll_summary s WHERE s.payroll_id=b.id)
                """, "批次头合计与员工汇总逐项相等");
        check(checks, "薪资 → 总账：工资凭证借贷平衡且成本分摊等于应发", """
                SELECT COUNT(*) = 0 FROM hr_payroll_batch b
                 JOIN gl_voucher v ON v.id = b.voucher_id
                 WHERE v.total_debit <> v.total_credit
                    OR b.total_gross + COALESCE((SELECT SUM(e.amount) FROM hr_payroll_entry e
                        JOIN hr_salary_item si ON si.id=e.salary_item_id
                        WHERE e.payroll_id=b.id AND si.item_category=4), 0)
                       <> COALESCE((SELECT SUM(ca.amount) FROM hr_cost_allocation ca WHERE ca.payroll_id=b.id), 0)
                """, "H2R→R2R：工资凭证借贷平衡，部门科目成本分摊合计等于应发+企业承担");
        check(checks, "个税口径：本期税额与 TAX 薪资项目一致", """
                SELECT COUNT(*) = 0 FROM hr_tax_withholding t
                 JOIN hr_payroll_entry e ON e.payroll_id=t.payroll_id AND e.employee_id=t.employee_id
                 JOIN hr_salary_item si ON si.id=e.salary_item_id AND si.item_code='IIT'
                 WHERE e.amount <> t.current_tax
                """, "个税累计预扣表本期税额与薪资项目行一致，避免两处口径漂移");
        check(checks, "HR 主从完整性与幂等防重", """
                SELECT (SELECT COUNT(*) FROM hr_employee e LEFT JOIN hr_person p ON p.id=e.person_id WHERE p.id IS NULL) = 0
                   AND (SELECT COUNT(*) FROM hr_payroll_entry e LEFT JOIN hr_salary_item si ON si.id=e.salary_item_id WHERE si.id IS NULL) = 0
                   AND (SELECT COUNT(*) FROM (SELECT idempotency_key FROM hr_employment_event WHERE idempotency_key IS NOT NULL GROUP BY idempotency_key HAVING COUNT(*)>1) x) = 0
                   AND (SELECT COUNT(*) FROM (SELECT idempotency_key FROM hr_payroll_entry WHERE idempotency_key IS NOT NULL GROUP BY idempotency_key HAVING COUNT(*)>1) y) = 0
                """, "无孤儿引用，人事异动与薪资明细幂等键无重复");

        long passed = checks.stream().filter(m -> Boolean.TRUE.equals(m.get("passed"))).count();
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("total", checks.size());
        out.put("passed", passed);
        out.put("allPassed", passed == checks.size());
        out.put("checks", checks);
        return out;
    }

    private double pct(long dup, long total) {
        return total == 0 ? 0.0 : Math.round(10000.0 * dup / total) / 100.0;
    }

    private void check(List<Map<String, Object>> checks, String name, String sql, String detail) {
        boolean ok = Boolean.TRUE.equals(jdbc.queryForObject(sql, Boolean.class));
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("name", name);
        m.put("detail", detail);
        m.put("passed", ok);
        checks.add(m);
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> block(String title, String sql) {
        List<Map<String, Object>> rows = jdbc.queryForList(sql);
        List<String> columns = rows.isEmpty() ? List.of() : new ArrayList<>(rows.get(0).keySet());
        Map<String, Object> b = new LinkedHashMap<>();
        b.put("title", title);
        b.put("columns", columns);
        b.put("rows", rows);
        b.put("rowCount", rows.size());
        return b;
    }
}

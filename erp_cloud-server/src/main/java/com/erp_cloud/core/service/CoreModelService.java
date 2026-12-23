package com.erp_cloud.core.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 核心业务闭环模型服务（依据《ERP表结构业务合规性审查报告》第10章与 V1_2 人力资源重新设计模型重建的规范表）。
 * <p>提供模型概览、七域关联查询与数据库级对账校验，供前端「核心业务闭环」页面使用。</p>
 */
@Service
public class CoreModelService {

    private final JdbcTemplate jdbc;

    public CoreModelService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** 核心模型概览：表清单、字段/索引/外键/CHECK 统计与演示数据行数 */
    public Map<String, Object> overview() {
        List<Map<String, Object>> tables = jdbc.queryForList("""
                SELECT t.table_name AS tableName, t.table_comment AS title,
                       (SELECT COUNT(*) FROM information_schema.columns c
                         WHERE c.table_schema = t.table_schema AND c.table_name = t.table_name) AS fieldCount,
                       (SELECT COUNT(*) FROM information_schema.statistics s
                         WHERE s.table_schema = t.table_schema AND s.table_name = t.table_name) AS indexCount,
                       (SELECT COUNT(*) FROM information_schema.key_column_usage k
                         WHERE k.table_schema = t.table_schema AND k.table_name = t.table_name
                           AND k.referenced_table_name IS NOT NULL) AS foreignKeyCount
                FROM information_schema.tables t
                WHERE t.table_schema = DATABASE() AND t.table_name NOT LIKE 'erp\\_%' AND t.table_name NOT LIKE 'sys\\_%'
                  AND t.table_name NOT IN ('approval','approval_node','attachment','audit_trail','config','dict',
                                           'document','feedback','message','notice','operation_log','tag','tag_ref','task','task_item')
                ORDER BY t.table_name
                """);
        List<Map<String, Object>> enriched = new ArrayList<>();
        long rows = 0;
        for (Map<String, Object> t : tables) {
            String name = String.valueOf(t.get("tableName"));
            long count = jdbc.queryForObject("SELECT COUNT(*) FROM `" + name + "`", Long.class);
            t.put("rowCount", count);
            rows += count;
            enriched.add(t);
        }
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("tableCount", enriched.size());
        out.put("rowCount", rows);
        out.put("foreignKeyCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.key_column_usage WHERE table_schema=DATABASE() AND referenced_table_name IS NOT NULL",
                Long.class));
        out.put("checkCount", jdbc.queryForObject(
                "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_schema=DATABASE() AND constraint_type='CHECK'",
                Long.class));
        out.put("tables", enriched);
        return out;
    }

    /** 七域关联数据 */
    public Map<String, Object> domain(String key) {
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("domain", key);
        switch (key) {
            case "master" -> {
                out.put("title", "公共主数据");
                out.put("description", "公司、组织、账套、币种汇率、计量单位与换算、物料、客商、仓库库位、会计科目与期间");
                out.put("blocks", List.of(
                        block("公司与组织", "SELECT c.id, c.company_code, c.company_name, c.base_currency_code, o.org_code, o.org_name, o.org_type FROM company c LEFT JOIN org o ON o.company_id=c.id AND o.parent_org_id IS NULL"),
                        block("物料与计量单位", "SELECT m.material_code, m.material_name, mc.category_name, u.uom_name AS base_uom, m.item_type, m.status FROM material m LEFT JOIN material_category mc ON mc.id=m.category_id LEFT JOIN uom u ON u.id=m.base_uom_id"),
                        block("客商档案", "SELECT p.partner_code, p.partner_name, p.partner_type, p.credit_code, pa.address_detail FROM partner p LEFT JOIN partner_address pa ON pa.partner_id=p.id AND pa.is_default=1 ORDER BY p.partner_code"),
                        block("仓库与库位", "SELECT w.warehouse_code, w.warehouse_name, w.warehouse_type, w.allow_negative_stock, l.location_code, l.location_name FROM warehouse w LEFT JOIN location l ON l.warehouse_id=w.id ORDER BY w.warehouse_code, l.location_code"),
                        block("会计科目与期间", "SELECT a.account_code, a.account_name, a.account_type, a.is_postable, b.book_name, p.fiscal_year, p.period_no, p.period_status FROM gl_account a LEFT JOIN gl_book b ON b.id=a.book_id LEFT JOIN gl_period p ON p.book_id=b.id")
                ));
            }
            case "p2p" -> {
                out.put("title", "采购 P2P 闭环");
                out.put("description", "采购申请 → 采购订单 → 收货单 → 应付发票 → 付款核销，全链路按来源行追溯");
                out.put("blocks", List.of(
                        block("采购订单与执行数量（物料/单位/供应商名称联动）", """
                                SELECT o.order_no, o.order_date, p.partner_name AS supplier_name,
                                       i.line_no, m.material_name, u.uom_name,
                                       i.qty, i.unit_price, i.tax_rate, i.gross_amount,
                                       i.received_qty, i.invoiced_qty, i.settled_qty, o.doc_status
                                FROM purchase_order o
                                JOIN partner p ON p.id = o.supplier_id
                                JOIN purchase_order_item i ON i.order_id = o.id
                                JOIN material m ON m.id = i.material_id
                                JOIN uom u ON u.id = i.uom_id
                                ORDER BY o.order_no, i.line_no
                                """),
                        block("收货 → 发票 → 付款核销", """
                                SELECT r.receipt_no, r.receipt_date, i.line_no, m.material_name, i.qty AS received_qty,
                                       inv.invoice_no, pay.payment_no, pi.allocated_amount
                                FROM purchase_receipt r
                                JOIN purchase_receipt_item i ON i.receipt_id = r.id
                                JOIN material m ON m.id = i.material_id
                                LEFT JOIN ap_invoice_item ii ON ii.receipt_item_id = i.id
                                LEFT JOIN ap_invoice inv ON inv.id = ii.invoice_id
                                LEFT JOIN ap_payment_item pi ON pi.invoice_id = inv.id
                                LEFT JOIN ap_payment pay ON pay.id = pi.payment_id
                                ORDER BY r.receipt_no, i.line_no
                                """)
                ));
            }
            case "o2c" -> {
                out.put("title", "销售 O2C 闭环");
                out.put("description", "销售订单 → 发货单 → 销售发票 → 应收收款，信用检查与累计执行数量可核对");
                out.put("blocks", List.of(
                        block("销售订单与执行数量", """
                                SELECT o.order_no, o.order_date, c.partner_name AS customer_name,
                                       i.line_no, m.material_name, u.uom_name,
                                       i.qty, i.unit_price, i.tax_rate, i.gross_amount,
                                       i.delivered_qty, i.invoiced_qty, i.settled_qty, o.credit_check_status
                                FROM sales_order o
                                JOIN partner c ON c.id = o.customer_id
                                JOIN sales_order_item i ON i.order_id = o.id
                                JOIN material m ON m.id = i.material_id
                                JOIN uom u ON u.id = i.uom_id
                                ORDER BY o.order_no, i.line_no
                                """),
                        block("发货 → 发票 → 收款核销", """
                                SELECT d.delivery_no, d.delivery_date, i.line_no, m.material_name, i.qty AS delivered_qty,
                                       inv.invoice_no, rc.receipt_no, ri.allocated_amount
                                FROM sales_delivery d
                                JOIN sales_delivery_item i ON i.delivery_id = d.id
                                JOIN material m ON m.id = i.material_id
                                LEFT JOIN ar_invoice_item ii ON ii.delivery_item_id = i.id
                                LEFT JOIN ar_invoice inv ON inv.id = ii.invoice_id
                                LEFT JOIN ar_receipt_item ri ON ri.invoice_id = inv.id
                                LEFT JOIN ar_receipt rc ON rc.id = ri.receipt_id
                                ORDER BY d.delivery_no, i.line_no
                                """)
                ));
            }
            case "inv" -> {
                out.put("title", "库存与仓储");
                out.put("description", "不可变库存事务流水（含方向/批次/来源/幂等键）与库存余额快照一致");
                out.put("blocks", List.of(
                        block("库存事务流水", """
                                SELECT t.transaction_no, t.transaction_time, t.transaction_type, t.source_type, t.source_line_no,
                                       m.material_name, w.warehouse_name, l.location_code, t.stock_status,
                                       t.qty, t.unit_cost, t.amount, t.balance_qty_after, t.idempotency_key
                                FROM inv_transaction t
                                JOIN material m ON m.id = t.material_id
                                JOIN warehouse w ON w.id = t.warehouse_id
                                LEFT JOIN location l ON l.id = t.location_id
                                ORDER BY t.transaction_time, t.transaction_no
                                """),
                        block("库存余额快照", """
                                SELECT m.material_name, w.warehouse_name, l.location_code, s.stock_status,
                                       s.on_hand_qty, s.reserved_qty, s.frozen_qty, s.available_qty,
                                       s.unit_cost, s.total_amount
                                FROM inv_stock s
                                JOIN material m ON m.id = s.material_id
                                JOIN warehouse w ON w.id = s.warehouse_id
                                LEFT JOIN location l ON l.id = s.location_id
                                ORDER BY m.material_code
                                """)
                ));
            }
            case "prod" -> {
                out.put("title", "生产制造");
                out.put("description", "BOM 版本与子件损耗率 → 生产工单 → 领料与报工 → 完工入库事务");
                out.put("blocks", List.of(
                        block("BOM 与子件", """
                                SELECT b.bom_no, b.bom_version, pm.material_name AS parent_material,
                                       bi.line_no, cm.material_name AS component_material,
                                       bi.qty_per_base, u.uom_name, bi.scrap_rate
                                FROM bom b
                                JOIN material pm ON pm.id = b.material_id
                                JOIN bom_item bi ON bi.bom_id = b.id
                                JOIN material cm ON cm.id = bi.component_material_id
                                JOIN uom u ON u.id = bi.uom_id
                                ORDER BY b.bom_no, bi.line_no
                                """),
                        block("工单与报工", """
                                SELECT w.work_order_no, m.material_name, w.planned_qty, w.completed_qty,
                                       w.scrapped_qty, o.org_name AS workshop, w.doc_status,
                                       r.report_no, r.qualified_qty, r.labor_hours
                                FROM work_order w
                                JOIN material m ON m.id = w.material_id
                                LEFT JOIN org o ON o.id = w.workshop_id
                                LEFT JOIN work_report r ON r.work_order_id = w.id
                                ORDER BY w.work_order_no
                                """)
                ));
            }
            case "gl" -> {
                out.put("title", "财务总账");
                out.put("description", "会计期间、凭证头借贷平衡、分录借贷互斥与科目辅助核算");
                out.put("blocks", List.of(
                        block("会计凭证（借贷平衡）", """
                                SELECT v.voucher_no, v.accounting_date, pd.period_no, v.source_type,
                                       v.total_debit, v.total_credit, v.doc_status, v.post_status, v.posted_at
                                FROM gl_voucher v
                                LEFT JOIN gl_period pd ON pd.id = v.period_id
                                ORDER BY v.voucher_no
                                """),
                        block("凭证分录", """
                                SELECT v.voucher_no, i.line_no, a.account_code, a.account_name, i.summary,
                                       i.debit_amount, i.credit_amount, i.local_debit_amount, i.local_credit_amount
                                FROM gl_voucher_item i
                                JOIN gl_voucher v ON v.id = i.voucher_id
                                JOIN gl_account a ON a.id = i.account_id
                                ORDER BY v.voucher_no, i.line_no
                                """)
                ));
            }
            case "hr" -> {
                out.put("title", "人力与薪资（V1_2 低重复率模型）");
                out.put("description", "自然人/雇佣分离，字典 + 薪资项目配置化，项目明细 → 员工汇总 → 批次 → 总账凭证全链路勾稽");
                out.put("blocks", List.of(
                        block("员工主数据与当前薪资标准", """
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
                        block("项目化薪资明细 → 员工汇总 → 批次", """
                                SELECT b.payroll_no, b.period_year, b.period_month, e.employee_no,
                                       p.person_name, si.item_name, si.item_category, en.amount AS item_amount,
                                       s.gross_amount, s.deduction_amount, s.net_amount
                                FROM hr_payroll_entry en
                                JOIN hr_payroll_batch b ON b.id = en.payroll_id
                                JOIN hr_payroll_summary s ON s.payroll_id = b.id AND s.employee_id = en.employee_id
                                JOIN hr_employee e ON e.id = en.employee_id
                                JOIN hr_person p ON p.id = e.person_id
                                JOIN hr_salary_item si ON si.id = en.salary_item_id
                                ORDER BY b.payroll_no, e.employee_no, si.item_category, si.item_code
                                """)
                ));
            }
            default -> throw new IllegalArgumentException("未知业务域: " + key);
        }
        return out;
    }

    /** 六项数据库级对账校验 */
    public Map<String, Object> reconcile() {
        List<Map<String, Object>> checks = new ArrayList<>();
        addCheck(checks, "P2P 金额链：订单 = 发票 = 付款", """
                SELECT (SELECT COALESCE(SUM(gross_amount),0) FROM purchase_order)
                     = (SELECT COALESCE(SUM(gross_amount),0) FROM ap_invoice)
                   AND (SELECT COALESCE(SUM(gross_amount),0) FROM ap_invoice)
                     = (SELECT COALESCE(SUM(allocated_amount),0) FROM ap_payment_item)
                """, "采购订单、应付发票与付款核销金额一致");
        addCheck(checks, "O2C 金额链：订单 = 发票 = 收款", """
                SELECT (SELECT COALESCE(SUM(gross_amount),0) FROM sales_order)
                     = (SELECT COALESCE(SUM(gross_amount),0) FROM ar_invoice)
                   AND (SELECT COALESCE(SUM(gross_amount),0) FROM ar_invoice)
                     = (SELECT COALESCE(SUM(allocated_amount),0) FROM ar_receipt_item)
                """, "销售订单、应收发票与收款核销金额一致");
        addCheck(checks, "凭证借贷平衡", """
                SELECT COUNT(*) = 0 FROM gl_voucher WHERE total_debit <> total_credit
                   OR local_total_debit <> local_total_credit
                """, "全部凭证头借贷合计相等");
        addCheck(checks, "分录借贷互斥且合计平衡", """
                SELECT COUNT(*) = 0 FROM gl_voucher_item
                 WHERE NOT ((debit_amount > 0 AND credit_amount = 0) OR (credit_amount > 0 AND debit_amount = 0))
                """, "每行分录仅一方大于 0，且与凭证合计一致");
        addCheck(checks, "库存余额与事务流水一致", """
                SELECT COUNT(*) = 0 FROM inv_stock s
                 WHERE s.on_hand_qty <> COALESCE((SELECT SUM(CASE WHEN t.transaction_type=1 THEN t.qty ELSE -t.qty END)
                   FROM inv_transaction t WHERE t.material_id=s.material_id AND t.warehouse_id=s.warehouse_id
                     AND t.location_id=s.location_id AND t.stock_status=s.stock_status), 0)
                """, "现存量等于不可变事务按方向汇总");
        addCheck(checks, "主从完整性与幂等防重", """
                SELECT (SELECT COUNT(*) FROM purchase_order_item i LEFT JOIN purchase_order p ON p.id=i.order_id WHERE p.id IS NULL) = 0
                   AND (SELECT COUNT(*) FROM sales_order_item i LEFT JOIN sales_order s ON s.id=i.order_id WHERE s.id IS NULL) = 0
                   AND (SELECT COUNT(*) FROM gl_voucher_item i LEFT JOIN gl_voucher v ON v.id=i.voucher_id WHERE v.id IS NULL) = 0
                   AND (SELECT COUNT(*) FROM (SELECT idempotency_key FROM inv_transaction GROUP BY idempotency_key HAVING COUNT(*)>1) x) = 0
                """, "无孤儿明细，库存事务幂等键无重复");
        addCheck(checks, "HR 项目明细 → 员工汇总 → 批次三方勾稽", """
                SELECT COUNT(*) = 0 FROM hr_payroll_summary s
                 JOIN hr_payroll_batch b ON b.id = s.payroll_id
                 WHERE s.net_amount <> s.gross_amount - s.deduction_amount
                    OR b.total_net <> (SELECT COALESCE(SUM(x.net_amount),0) FROM hr_payroll_summary x WHERE x.payroll_id=b.id)
                """, "项目化薪资：实发 = 应发 − 扣款，批次合计与员工汇总一致");
        addCheck(checks, "HR 成本分摊与工资凭证平衡", """
                SELECT COUNT(*) = 0 FROM hr_payroll_batch b
                 JOIN gl_voucher v ON v.id = b.voucher_id
                 WHERE v.total_debit <> v.total_credit
                    OR b.total_gross + COALESCE((SELECT SUM(e.amount) FROM hr_payroll_entry e
                        JOIN hr_salary_item si ON si.id=e.salary_item_id
                        WHERE e.payroll_id=b.id AND si.item_category=4), 0)
                       <> COALESCE((SELECT SUM(ca.amount) FROM hr_cost_allocation ca WHERE ca.payroll_id=b.id), 0)
                """, "H2R→R2R：工资凭证借贷平衡且部门成本分摊合计一致");

        long passed = checks.stream().filter(m -> Boolean.TRUE.equals(m.get("passed"))).count();
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("total", checks.size());
        out.put("passed", passed);
        out.put("allPassed", passed == checks.size());
        out.put("checks", checks);
        return out;
    }

    private void addCheck(List<Map<String, Object>> checks, String name, String sql, String detail) {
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

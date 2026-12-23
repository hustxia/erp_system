package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoBudgetCheck 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_budget_check:*）。
 */
@Component
public class ErpPoBudgetCheckApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_budget_check/page", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/tree", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/options", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/bind-values", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/{id}", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/{id}/with-children", "erp_cloud_erp_po_budget_check:list");
        m.put("POST /erp_po_budget_check/export", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/import-template", "erp_cloud_erp_po_budget_check:list");
        m.put("GET /erp_po_budget_check/import/failed", "erp_cloud_erp_po_budget_check:list");
        m.put("POST /erp_po_budget_check", "erp_cloud_erp_po_budget_check:add");
        m.put("PUT /erp_po_budget_check", "erp_cloud_erp_po_budget_check:edit");
        m.put("POST /erp_po_budget_check/import", "erp_cloud_erp_po_budget_check:add");
        m.put("POST /erp_po_budget_check/save-with-children", "erp_cloud_erp_po_budget_check:edit");
        m.put("DELETE /erp_po_budget_check/{id}", "erp_cloud_erp_po_budget_check:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlBudgetExec 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_budget_exec:*）。
 */
@Component
public class ErpGlBudgetExecApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_budget_exec/page", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/tree", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/options", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/bind-values", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/{id}", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/{id}/with-children", "erp_cloud_erp_gl_budget_exec:list");
        m.put("POST /erp_gl_budget_exec/export", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/import-template", "erp_cloud_erp_gl_budget_exec:list");
        m.put("GET /erp_gl_budget_exec/import/failed", "erp_cloud_erp_gl_budget_exec:list");
        m.put("POST /erp_gl_budget_exec", "erp_cloud_erp_gl_budget_exec:add");
        m.put("PUT /erp_gl_budget_exec", "erp_cloud_erp_gl_budget_exec:edit");
        m.put("POST /erp_gl_budget_exec/import", "erp_cloud_erp_gl_budget_exec:add");
        m.put("POST /erp_gl_budget_exec/save-with-children", "erp_cloud_erp_gl_budget_exec:edit");
        m.put("DELETE /erp_gl_budget_exec/{id}", "erp_cloud_erp_gl_budget_exec:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlBudget 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_budget:*）。
 */
@Component
public class ErpGlBudgetApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_budget/page", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/tree", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/options", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/bind-values", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/{id}", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/{id}/with-children", "erp_cloud_erp_gl_budget:list");
        m.put("POST /erp_gl_budget/export", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/import-template", "erp_cloud_erp_gl_budget:list");
        m.put("GET /erp_gl_budget/import/failed", "erp_cloud_erp_gl_budget:list");
        m.put("POST /erp_gl_budget", "erp_cloud_erp_gl_budget:add");
        m.put("PUT /erp_gl_budget", "erp_cloud_erp_gl_budget:edit");
        m.put("POST /erp_gl_budget/import", "erp_cloud_erp_gl_budget:add");
        m.put("POST /erp_gl_budget/save-with-children", "erp_cloud_erp_gl_budget:edit");
        m.put("DELETE /erp_gl_budget/{id}", "erp_cloud_erp_gl_budget:remove");
        return m;
    }
}

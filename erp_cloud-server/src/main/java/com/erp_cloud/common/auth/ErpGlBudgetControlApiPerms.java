package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlBudgetControl 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_budget_control:*）。
 */
@Component
public class ErpGlBudgetControlApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_budget_control/page", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/tree", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/options", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/bind-values", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/{id}", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/{id}/with-children", "erp_cloud_erp_gl_budget_control:list");
        m.put("POST /erp_gl_budget_control/export", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/import-template", "erp_cloud_erp_gl_budget_control:list");
        m.put("GET /erp_gl_budget_control/import/failed", "erp_cloud_erp_gl_budget_control:list");
        m.put("POST /erp_gl_budget_control", "erp_cloud_erp_gl_budget_control:add");
        m.put("PUT /erp_gl_budget_control", "erp_cloud_erp_gl_budget_control:edit");
        m.put("POST /erp_gl_budget_control/import", "erp_cloud_erp_gl_budget_control:add");
        m.put("POST /erp_gl_budget_control/save-with-children", "erp_cloud_erp_gl_budget_control:edit");
        m.put("DELETE /erp_gl_budget_control/{id}", "erp_cloud_erp_gl_budget_control:remove");
        return m;
    }
}

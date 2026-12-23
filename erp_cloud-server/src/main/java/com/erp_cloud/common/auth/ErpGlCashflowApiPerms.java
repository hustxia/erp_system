package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlCashflow 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_cashflow:*）。
 */
@Component
public class ErpGlCashflowApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_cashflow/page", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/tree", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/options", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/bind-values", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/{id}", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/{id}/with-children", "erp_cloud_erp_gl_cashflow:list");
        m.put("POST /erp_gl_cashflow/export", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/import-template", "erp_cloud_erp_gl_cashflow:list");
        m.put("GET /erp_gl_cashflow/import/failed", "erp_cloud_erp_gl_cashflow:list");
        m.put("POST /erp_gl_cashflow", "erp_cloud_erp_gl_cashflow:add");
        m.put("PUT /erp_gl_cashflow", "erp_cloud_erp_gl_cashflow:edit");
        m.put("POST /erp_gl_cashflow/import", "erp_cloud_erp_gl_cashflow:add");
        m.put("POST /erp_gl_cashflow/save-with-children", "erp_cloud_erp_gl_cashflow:edit");
        m.put("DELETE /erp_gl_cashflow/{id}", "erp_cloud_erp_gl_cashflow:remove");
        return m;
    }
}

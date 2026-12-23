package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlAudit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_audit:*）。
 */
@Component
public class ErpGlAuditApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_audit/page", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/tree", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/options", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/bind-values", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/{id}", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/{id}/with-children", "erp_cloud_erp_gl_audit:list");
        m.put("POST /erp_gl_audit/export", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/import-template", "erp_cloud_erp_gl_audit:list");
        m.put("GET /erp_gl_audit/import/failed", "erp_cloud_erp_gl_audit:list");
        m.put("POST /erp_gl_audit", "erp_cloud_erp_gl_audit:add");
        m.put("PUT /erp_gl_audit", "erp_cloud_erp_gl_audit:edit");
        m.put("POST /erp_gl_audit/import", "erp_cloud_erp_gl_audit:add");
        m.put("POST /erp_gl_audit/save-with-children", "erp_cloud_erp_gl_audit:edit");
        m.put("DELETE /erp_gl_audit/{id}", "erp_cloud_erp_gl_audit:remove");
        return m;
    }
}

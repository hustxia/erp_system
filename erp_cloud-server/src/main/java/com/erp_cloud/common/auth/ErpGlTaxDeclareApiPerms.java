package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlTaxDeclare 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_tax_declare:*）。
 */
@Component
public class ErpGlTaxDeclareApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_tax_declare/page", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/tree", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/options", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/bind-values", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/{id}", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/{id}/with-children", "erp_cloud_erp_gl_tax_declare:list");
        m.put("POST /erp_gl_tax_declare/export", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/import-template", "erp_cloud_erp_gl_tax_declare:list");
        m.put("GET /erp_gl_tax_declare/import/failed", "erp_cloud_erp_gl_tax_declare:list");
        m.put("POST /erp_gl_tax_declare", "erp_cloud_erp_gl_tax_declare:add");
        m.put("PUT /erp_gl_tax_declare", "erp_cloud_erp_gl_tax_declare:edit");
        m.put("POST /erp_gl_tax_declare/import", "erp_cloud_erp_gl_tax_declare:add");
        m.put("POST /erp_gl_tax_declare/save-with-children", "erp_cloud_erp_gl_tax_declare:edit");
        m.put("DELETE /erp_gl_tax_declare/{id}", "erp_cloud_erp_gl_tax_declare:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlIntercompany 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_intercompany:*）。
 */
@Component
public class ErpGlIntercompanyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_intercompany/page", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/tree", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/options", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/bind-values", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/{id}", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/{id}/with-children", "erp_cloud_erp_gl_intercompany:list");
        m.put("POST /erp_gl_intercompany/export", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/import-template", "erp_cloud_erp_gl_intercompany:list");
        m.put("GET /erp_gl_intercompany/import/failed", "erp_cloud_erp_gl_intercompany:list");
        m.put("POST /erp_gl_intercompany", "erp_cloud_erp_gl_intercompany:add");
        m.put("PUT /erp_gl_intercompany", "erp_cloud_erp_gl_intercompany:edit");
        m.put("POST /erp_gl_intercompany/import", "erp_cloud_erp_gl_intercompany:add");
        m.put("POST /erp_gl_intercompany/save-with-children", "erp_cloud_erp_gl_intercompany:edit");
        m.put("DELETE /erp_gl_intercompany/{id}", "erp_cloud_erp_gl_intercompany:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlElimination 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_elimination:*）。
 */
@Component
public class ErpGlEliminationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_elimination/page", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/tree", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/options", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/bind-values", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/{id}", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/{id}/with-children", "erp_cloud_erp_gl_elimination:list");
        m.put("POST /erp_gl_elimination/export", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/import-template", "erp_cloud_erp_gl_elimination:list");
        m.put("GET /erp_gl_elimination/import/failed", "erp_cloud_erp_gl_elimination:list");
        m.put("POST /erp_gl_elimination", "erp_cloud_erp_gl_elimination:add");
        m.put("PUT /erp_gl_elimination", "erp_cloud_erp_gl_elimination:edit");
        m.put("POST /erp_gl_elimination/import", "erp_cloud_erp_gl_elimination:add");
        m.put("POST /erp_gl_elimination/save-with-children", "erp_cloud_erp_gl_elimination:edit");
        m.put("DELETE /erp_gl_elimination/{id}", "erp_cloud_erp_gl_elimination:remove");
        return m;
    }
}

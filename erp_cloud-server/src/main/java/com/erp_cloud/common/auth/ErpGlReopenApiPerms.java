package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlReopen 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_reopen:*）。
 */
@Component
public class ErpGlReopenApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_reopen/page", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/tree", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/options", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/bind-values", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/{id}", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/{id}/with-children", "erp_cloud_erp_gl_reopen:list");
        m.put("POST /erp_gl_reopen/export", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/import-template", "erp_cloud_erp_gl_reopen:list");
        m.put("GET /erp_gl_reopen/import/failed", "erp_cloud_erp_gl_reopen:list");
        m.put("POST /erp_gl_reopen", "erp_cloud_erp_gl_reopen:add");
        m.put("PUT /erp_gl_reopen", "erp_cloud_erp_gl_reopen:edit");
        m.put("POST /erp_gl_reopen/import", "erp_cloud_erp_gl_reopen:add");
        m.put("POST /erp_gl_reopen/save-with-children", "erp_cloud_erp_gl_reopen:edit");
        m.put("DELETE /erp_gl_reopen/{id}", "erp_cloud_erp_gl_reopen:remove");
        return m;
    }
}

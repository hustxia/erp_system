package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlSync 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_sync:*）。
 */
@Component
public class ErpGlSyncApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_sync/page", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/tree", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/options", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/bind-values", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/{id}", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/{id}/with-children", "erp_cloud_erp_gl_sync:list");
        m.put("POST /erp_gl_sync/export", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/import-template", "erp_cloud_erp_gl_sync:list");
        m.put("GET /erp_gl_sync/import/failed", "erp_cloud_erp_gl_sync:list");
        m.put("POST /erp_gl_sync", "erp_cloud_erp_gl_sync:add");
        m.put("PUT /erp_gl_sync", "erp_cloud_erp_gl_sync:edit");
        m.put("POST /erp_gl_sync/import", "erp_cloud_erp_gl_sync:add");
        m.put("POST /erp_gl_sync/save-with-children", "erp_cloud_erp_gl_sync:edit");
        m.put("DELETE /erp_gl_sync/{id}", "erp_cloud_erp_gl_sync:remove");
        return m;
    }
}

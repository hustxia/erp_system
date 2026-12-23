package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlLock 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_lock:*）。
 */
@Component
public class ErpGlLockApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_lock/page", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/tree", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/options", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/bind-values", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/{id}", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/{id}/with-children", "erp_cloud_erp_gl_lock:list");
        m.put("POST /erp_gl_lock/export", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/import-template", "erp_cloud_erp_gl_lock:list");
        m.put("GET /erp_gl_lock/import/failed", "erp_cloud_erp_gl_lock:list");
        m.put("POST /erp_gl_lock", "erp_cloud_erp_gl_lock:add");
        m.put("PUT /erp_gl_lock", "erp_cloud_erp_gl_lock:edit");
        m.put("POST /erp_gl_lock/import", "erp_cloud_erp_gl_lock:add");
        m.put("POST /erp_gl_lock/save-with-children", "erp_cloud_erp_gl_lock:edit");
        m.put("DELETE /erp_gl_lock/{id}", "erp_cloud_erp_gl_lock:remove");
        return m;
    }
}

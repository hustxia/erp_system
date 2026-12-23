package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlCf 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_cf:*）。
 */
@Component
public class ErpGlCfApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_cf/page", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/tree", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/options", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/bind-values", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/{id}", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/{id}/with-children", "erp_cloud_erp_gl_cf:list");
        m.put("POST /erp_gl_cf/export", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/import-template", "erp_cloud_erp_gl_cf:list");
        m.put("GET /erp_gl_cf/import/failed", "erp_cloud_erp_gl_cf:list");
        m.put("POST /erp_gl_cf", "erp_cloud_erp_gl_cf:add");
        m.put("PUT /erp_gl_cf", "erp_cloud_erp_gl_cf:edit");
        m.put("POST /erp_gl_cf/import", "erp_cloud_erp_gl_cf:add");
        m.put("POST /erp_gl_cf/save-with-children", "erp_cloud_erp_gl_cf:edit");
        m.put("DELETE /erp_gl_cf/{id}", "erp_cloud_erp_gl_cf:remove");
        return m;
    }
}

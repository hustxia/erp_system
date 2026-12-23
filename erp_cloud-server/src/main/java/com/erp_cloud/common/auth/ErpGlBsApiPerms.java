package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlBs 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_bs:*）。
 */
@Component
public class ErpGlBsApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_bs/page", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/tree", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/options", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/bind-values", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/{id}", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/{id}/with-children", "erp_cloud_erp_gl_bs:list");
        m.put("POST /erp_gl_bs/export", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/import-template", "erp_cloud_erp_gl_bs:list");
        m.put("GET /erp_gl_bs/import/failed", "erp_cloud_erp_gl_bs:list");
        m.put("POST /erp_gl_bs", "erp_cloud_erp_gl_bs:add");
        m.put("PUT /erp_gl_bs", "erp_cloud_erp_gl_bs:edit");
        m.put("POST /erp_gl_bs/import", "erp_cloud_erp_gl_bs:add");
        m.put("POST /erp_gl_bs/save-with-children", "erp_cloud_erp_gl_bs:edit");
        m.put("DELETE /erp_gl_bs/{id}", "erp_cloud_erp_gl_bs:remove");
        return m;
    }
}

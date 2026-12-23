package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlPeriod 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_period:*）。
 */
@Component
public class ErpGlPeriodApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_period/page", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/tree", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/options", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/bind-values", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/{id}", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/{id}/with-children", "erp_cloud_erp_gl_period:list");
        m.put("POST /erp_gl_period/export", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/import-template", "erp_cloud_erp_gl_period:list");
        m.put("GET /erp_gl_period/import/failed", "erp_cloud_erp_gl_period:list");
        m.put("POST /erp_gl_period", "erp_cloud_erp_gl_period:add");
        m.put("PUT /erp_gl_period", "erp_cloud_erp_gl_period:edit");
        m.put("POST /erp_gl_period/import", "erp_cloud_erp_gl_period:add");
        m.put("POST /erp_gl_period/save-with-children", "erp_cloud_erp_gl_period:edit");
        m.put("DELETE /erp_gl_period/{id}", "erp_cloud_erp_gl_period:remove");
        return m;
    }
}

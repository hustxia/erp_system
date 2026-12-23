package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysIntegrationAuth 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_integration_auth:*）。
 */
@Component
public class ErpSysIntegrationAuthApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_integration_auth/page", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/tree", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/options", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/bind-values", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/{id}", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/{id}/with-children", "erp_cloud_erp_sys_integration_auth:list");
        m.put("POST /erp_sys_integration_auth/export", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/import-template", "erp_cloud_erp_sys_integration_auth:list");
        m.put("GET /erp_sys_integration_auth/import/failed", "erp_cloud_erp_sys_integration_auth:list");
        m.put("POST /erp_sys_integration_auth", "erp_cloud_erp_sys_integration_auth:add");
        m.put("PUT /erp_sys_integration_auth", "erp_cloud_erp_sys_integration_auth:edit");
        m.put("POST /erp_sys_integration_auth/import", "erp_cloud_erp_sys_integration_auth:add");
        m.put("POST /erp_sys_integration_auth/save-with-children", "erp_cloud_erp_sys_integration_auth:edit");
        m.put("DELETE /erp_sys_integration_auth/{id}", "erp_cloud_erp_sys_integration_auth:remove");
        return m;
    }
}

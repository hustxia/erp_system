package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysIntegration 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_integration:*）。
 */
@Component
public class ErpSysIntegrationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_integration/page", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/tree", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/options", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/bind-values", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/{id}", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/{id}/with-children", "erp_cloud_erp_sys_integration:list");
        m.put("POST /erp_sys_integration/export", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/import-template", "erp_cloud_erp_sys_integration:list");
        m.put("GET /erp_sys_integration/import/failed", "erp_cloud_erp_sys_integration:list");
        m.put("POST /erp_sys_integration", "erp_cloud_erp_sys_integration:add");
        m.put("PUT /erp_sys_integration", "erp_cloud_erp_sys_integration:edit");
        m.put("POST /erp_sys_integration/import", "erp_cloud_erp_sys_integration:add");
        m.put("POST /erp_sys_integration/save-with-children", "erp_cloud_erp_sys_integration:edit");
        m.put("DELETE /erp_sys_integration/{id}", "erp_cloud_erp_sys_integration:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysHealth 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_health:*）。
 */
@Component
public class ErpSysHealthApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_health/page", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/tree", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/options", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/bind-values", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/{id}", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/{id}/with-children", "erp_cloud_erp_sys_health:list");
        m.put("POST /erp_sys_health/export", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/import-template", "erp_cloud_erp_sys_health:list");
        m.put("GET /erp_sys_health/import/failed", "erp_cloud_erp_sys_health:list");
        m.put("POST /erp_sys_health", "erp_cloud_erp_sys_health:add");
        m.put("PUT /erp_sys_health", "erp_cloud_erp_sys_health:edit");
        m.put("POST /erp_sys_health/import", "erp_cloud_erp_sys_health:add");
        m.put("POST /erp_sys_health/save-with-children", "erp_cloud_erp_sys_health:edit");
        m.put("DELETE /erp_sys_health/{id}", "erp_cloud_erp_sys_health:remove");
        return m;
    }
}

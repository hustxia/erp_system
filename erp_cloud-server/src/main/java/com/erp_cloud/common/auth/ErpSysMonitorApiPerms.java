package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysMonitor 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_monitor:*）。
 */
@Component
public class ErpSysMonitorApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_monitor/page", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/tree", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/options", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/bind-values", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/{id}", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/{id}/with-children", "erp_cloud_erp_sys_monitor:list");
        m.put("POST /erp_sys_monitor/export", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/import-template", "erp_cloud_erp_sys_monitor:list");
        m.put("GET /erp_sys_monitor/import/failed", "erp_cloud_erp_sys_monitor:list");
        m.put("POST /erp_sys_monitor", "erp_cloud_erp_sys_monitor:add");
        m.put("PUT /erp_sys_monitor", "erp_cloud_erp_sys_monitor:edit");
        m.put("POST /erp_sys_monitor/import", "erp_cloud_erp_sys_monitor:add");
        m.put("POST /erp_sys_monitor/save-with-children", "erp_cloud_erp_sys_monitor:edit");
        m.put("DELETE /erp_sys_monitor/{id}", "erp_cloud_erp_sys_monitor:remove");
        return m;
    }
}

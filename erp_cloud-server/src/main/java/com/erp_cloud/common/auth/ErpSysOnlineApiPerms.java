package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysOnline 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_online:*）。
 */
@Component
public class ErpSysOnlineApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_online/page", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/tree", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/options", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/bind-values", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/{id}", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/{id}/with-children", "erp_cloud_erp_sys_online:list");
        m.put("POST /erp_sys_online/export", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/import-template", "erp_cloud_erp_sys_online:list");
        m.put("GET /erp_sys_online/import/failed", "erp_cloud_erp_sys_online:list");
        m.put("POST /erp_sys_online", "erp_cloud_erp_sys_online:add");
        m.put("PUT /erp_sys_online", "erp_cloud_erp_sys_online:edit");
        m.put("POST /erp_sys_online/import", "erp_cloud_erp_sys_online:add");
        m.put("POST /erp_sys_online/save-with-children", "erp_cloud_erp_sys_online:edit");
        m.put("DELETE /erp_sys_online/{id}", "erp_cloud_erp_sys_online:remove");
        return m;
    }
}

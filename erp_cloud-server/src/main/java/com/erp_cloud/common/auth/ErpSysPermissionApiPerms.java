package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysPermission 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_permission:*）。
 */
@Component
public class ErpSysPermissionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_permission/page", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/tree", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/options", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/bind-values", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/{id}", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/{id}/with-children", "erp_cloud_erp_sys_permission:list");
        m.put("POST /erp_sys_permission/export", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/import-template", "erp_cloud_erp_sys_permission:list");
        m.put("GET /erp_sys_permission/import/failed", "erp_cloud_erp_sys_permission:list");
        m.put("POST /erp_sys_permission", "erp_cloud_erp_sys_permission:add");
        m.put("PUT /erp_sys_permission", "erp_cloud_erp_sys_permission:edit");
        m.put("POST /erp_sys_permission/import", "erp_cloud_erp_sys_permission:add");
        m.put("POST /erp_sys_permission/save-with-children", "erp_cloud_erp_sys_permission:edit");
        m.put("DELETE /erp_sys_permission/{id}", "erp_cloud_erp_sys_permission:remove");
        return m;
    }
}

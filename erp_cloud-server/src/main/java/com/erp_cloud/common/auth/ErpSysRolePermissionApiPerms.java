package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysRolePermission 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_role_permission:*）。
 */
@Component
public class ErpSysRolePermissionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_role_permission/page", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/tree", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/options", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/bind-values", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/{id}", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/{id}/with-children", "erp_cloud_erp_sys_role_permission:list");
        m.put("POST /erp_sys_role_permission/export", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/import-template", "erp_cloud_erp_sys_role_permission:list");
        m.put("GET /erp_sys_role_permission/import/failed", "erp_cloud_erp_sys_role_permission:list");
        m.put("POST /erp_sys_role_permission", "erp_cloud_erp_sys_role_permission:add");
        m.put("PUT /erp_sys_role_permission", "erp_cloud_erp_sys_role_permission:edit");
        m.put("POST /erp_sys_role_permission/import", "erp_cloud_erp_sys_role_permission:add");
        m.put("POST /erp_sys_role_permission/save-with-children", "erp_cloud_erp_sys_role_permission:edit");
        m.put("DELETE /erp_sys_role_permission/{id}", "erp_cloud_erp_sys_role_permission:remove");
        return m;
    }
}

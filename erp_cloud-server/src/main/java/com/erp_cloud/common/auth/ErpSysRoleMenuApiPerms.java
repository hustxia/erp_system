package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysRoleMenu 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_role_menu:*）。
 */
@Component
public class ErpSysRoleMenuApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_role_menu/page", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/tree", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/options", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/bind-values", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/{id}", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/{id}/with-children", "erp_cloud_erp_sys_role_menu:list");
        m.put("POST /erp_sys_role_menu/export", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/import-template", "erp_cloud_erp_sys_role_menu:list");
        m.put("GET /erp_sys_role_menu/import/failed", "erp_cloud_erp_sys_role_menu:list");
        m.put("POST /erp_sys_role_menu", "erp_cloud_erp_sys_role_menu:add");
        m.put("PUT /erp_sys_role_menu", "erp_cloud_erp_sys_role_menu:edit");
        m.put("POST /erp_sys_role_menu/import", "erp_cloud_erp_sys_role_menu:add");
        m.put("POST /erp_sys_role_menu/save-with-children", "erp_cloud_erp_sys_role_menu:edit");
        m.put("DELETE /erp_sys_role_menu/{id}", "erp_cloud_erp_sys_role_menu:remove");
        return m;
    }
}

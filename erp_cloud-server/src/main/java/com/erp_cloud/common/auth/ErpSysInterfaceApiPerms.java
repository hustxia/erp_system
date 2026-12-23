package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysInterface 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_interface:*）。
 */
@Component
public class ErpSysInterfaceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_interface/page", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/tree", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/options", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/bind-values", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/{id}", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/{id}/with-children", "erp_cloud_erp_sys_interface:list");
        m.put("POST /erp_sys_interface/export", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/import-template", "erp_cloud_erp_sys_interface:list");
        m.put("GET /erp_sys_interface/import/failed", "erp_cloud_erp_sys_interface:list");
        m.put("POST /erp_sys_interface", "erp_cloud_erp_sys_interface:add");
        m.put("PUT /erp_sys_interface", "erp_cloud_erp_sys_interface:edit");
        m.put("POST /erp_sys_interface/import", "erp_cloud_erp_sys_interface:add");
        m.put("POST /erp_sys_interface/save-with-children", "erp_cloud_erp_sys_interface:edit");
        m.put("DELETE /erp_sys_interface/{id}", "erp_cloud_erp_sys_interface:remove");
        return m;
    }
}

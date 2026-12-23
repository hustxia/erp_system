package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysIpWhite 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_ip_white:*）。
 */
@Component
public class ErpSysIpWhiteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_ip_white/page", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/tree", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/options", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/bind-values", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/{id}", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/{id}/with-children", "erp_cloud_erp_sys_ip_white:list");
        m.put("POST /erp_sys_ip_white/export", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/import-template", "erp_cloud_erp_sys_ip_white:list");
        m.put("GET /erp_sys_ip_white/import/failed", "erp_cloud_erp_sys_ip_white:list");
        m.put("POST /erp_sys_ip_white", "erp_cloud_erp_sys_ip_white:add");
        m.put("PUT /erp_sys_ip_white", "erp_cloud_erp_sys_ip_white:edit");
        m.put("POST /erp_sys_ip_white/import", "erp_cloud_erp_sys_ip_white:add");
        m.put("POST /erp_sys_ip_white/save-with-children", "erp_cloud_erp_sys_ip_white:edit");
        m.put("DELETE /erp_sys_ip_white/{id}", "erp_cloud_erp_sys_ip_white:remove");
        return m;
    }
}

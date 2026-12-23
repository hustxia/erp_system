package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysNotify 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_notify:*）。
 */
@Component
public class ErpSysNotifyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_notify/page", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/tree", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/options", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/bind-values", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/{id}", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/{id}/with-children", "erp_cloud_erp_sys_notify:list");
        m.put("POST /erp_sys_notify/export", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/import-template", "erp_cloud_erp_sys_notify:list");
        m.put("GET /erp_sys_notify/import/failed", "erp_cloud_erp_sys_notify:list");
        m.put("POST /erp_sys_notify", "erp_cloud_erp_sys_notify:add");
        m.put("PUT /erp_sys_notify", "erp_cloud_erp_sys_notify:edit");
        m.put("POST /erp_sys_notify/import", "erp_cloud_erp_sys_notify:add");
        m.put("POST /erp_sys_notify/save-with-children", "erp_cloud_erp_sys_notify:edit");
        m.put("DELETE /erp_sys_notify/{id}", "erp_cloud_erp_sys_notify:remove");
        return m;
    }
}

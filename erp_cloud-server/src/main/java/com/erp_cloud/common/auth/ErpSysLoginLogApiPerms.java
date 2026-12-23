package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysLoginLog 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_login_log:*）。
 */
@Component
public class ErpSysLoginLogApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_login_log/page", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/tree", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/options", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/bind-values", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/{id}", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/{id}/with-children", "erp_cloud_erp_sys_login_log:list");
        m.put("POST /erp_sys_login_log/export", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/import-template", "erp_cloud_erp_sys_login_log:list");
        m.put("GET /erp_sys_login_log/import/failed", "erp_cloud_erp_sys_login_log:list");
        m.put("POST /erp_sys_login_log", "erp_cloud_erp_sys_login_log:add");
        m.put("PUT /erp_sys_login_log", "erp_cloud_erp_sys_login_log:edit");
        m.put("POST /erp_sys_login_log/import", "erp_cloud_erp_sys_login_log:add");
        m.put("POST /erp_sys_login_log/save-with-children", "erp_cloud_erp_sys_login_log:edit");
        m.put("DELETE /erp_sys_login_log/{id}", "erp_cloud_erp_sys_login_log:remove");
        return m;
    }
}

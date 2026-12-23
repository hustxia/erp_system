package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysRestore 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_restore:*）。
 */
@Component
public class ErpSysRestoreApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_restore/page", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/tree", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/options", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/bind-values", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/{id}", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/{id}/with-children", "erp_cloud_erp_sys_restore:list");
        m.put("POST /erp_sys_restore/export", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/import-template", "erp_cloud_erp_sys_restore:list");
        m.put("GET /erp_sys_restore/import/failed", "erp_cloud_erp_sys_restore:list");
        m.put("POST /erp_sys_restore", "erp_cloud_erp_sys_restore:add");
        m.put("PUT /erp_sys_restore", "erp_cloud_erp_sys_restore:edit");
        m.put("POST /erp_sys_restore/import", "erp_cloud_erp_sys_restore:add");
        m.put("POST /erp_sys_restore/save-with-children", "erp_cloud_erp_sys_restore:edit");
        m.put("DELETE /erp_sys_restore/{id}", "erp_cloud_erp_sys_restore:remove");
        return m;
    }
}

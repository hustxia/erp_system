package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysBackup 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_backup:*）。
 */
@Component
public class ErpSysBackupApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_backup/page", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/tree", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/options", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/bind-values", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/{id}", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/{id}/with-children", "erp_cloud_erp_sys_backup:list");
        m.put("POST /erp_sys_backup/export", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/import-template", "erp_cloud_erp_sys_backup:list");
        m.put("GET /erp_sys_backup/import/failed", "erp_cloud_erp_sys_backup:list");
        m.put("POST /erp_sys_backup", "erp_cloud_erp_sys_backup:add");
        m.put("PUT /erp_sys_backup", "erp_cloud_erp_sys_backup:edit");
        m.put("POST /erp_sys_backup/import", "erp_cloud_erp_sys_backup:add");
        m.put("POST /erp_sys_backup/save-with-children", "erp_cloud_erp_sys_backup:edit");
        m.put("DELETE /erp_sys_backup/{id}", "erp_cloud_erp_sys_backup:remove");
        return m;
    }
}

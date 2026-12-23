package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysUpgrade 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_upgrade:*）。
 */
@Component
public class ErpSysUpgradeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_upgrade/page", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/tree", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/options", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/bind-values", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/{id}", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/{id}/with-children", "erp_cloud_erp_sys_upgrade:list");
        m.put("POST /erp_sys_upgrade/export", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/import-template", "erp_cloud_erp_sys_upgrade:list");
        m.put("GET /erp_sys_upgrade/import/failed", "erp_cloud_erp_sys_upgrade:list");
        m.put("POST /erp_sys_upgrade", "erp_cloud_erp_sys_upgrade:add");
        m.put("PUT /erp_sys_upgrade", "erp_cloud_erp_sys_upgrade:edit");
        m.put("POST /erp_sys_upgrade/import", "erp_cloud_erp_sys_upgrade:add");
        m.put("POST /erp_sys_upgrade/save-with-children", "erp_cloud_erp_sys_upgrade:edit");
        m.put("DELETE /erp_sys_upgrade/{id}", "erp_cloud_erp_sys_upgrade:remove");
        return m;
    }
}

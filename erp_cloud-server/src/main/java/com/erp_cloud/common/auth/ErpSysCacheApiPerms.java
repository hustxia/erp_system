package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysCache 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_cache:*）。
 */
@Component
public class ErpSysCacheApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_cache/page", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/tree", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/options", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/bind-values", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/{id}", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/{id}/with-children", "erp_cloud_erp_sys_cache:list");
        m.put("POST /erp_sys_cache/export", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/import-template", "erp_cloud_erp_sys_cache:list");
        m.put("GET /erp_sys_cache/import/failed", "erp_cloud_erp_sys_cache:list");
        m.put("POST /erp_sys_cache", "erp_cloud_erp_sys_cache:add");
        m.put("PUT /erp_sys_cache", "erp_cloud_erp_sys_cache:edit");
        m.put("POST /erp_sys_cache/import", "erp_cloud_erp_sys_cache:add");
        m.put("POST /erp_sys_cache/save-with-children", "erp_cloud_erp_sys_cache:edit");
        m.put("DELETE /erp_sys_cache/{id}", "erp_cloud_erp_sys_cache:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomSubstitute 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_substitute:*）。
 */
@Component
public class ErpBomSubstituteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_substitute/page", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/tree", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/options", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/bind-values", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/{id}", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/{id}/with-children", "erp_cloud_erp_bom_substitute:list");
        m.put("POST /erp_bom_substitute/export", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/import-template", "erp_cloud_erp_bom_substitute:list");
        m.put("GET /erp_bom_substitute/import/failed", "erp_cloud_erp_bom_substitute:list");
        m.put("POST /erp_bom_substitute", "erp_cloud_erp_bom_substitute:add");
        m.put("PUT /erp_bom_substitute", "erp_cloud_erp_bom_substitute:edit");
        m.put("POST /erp_bom_substitute/import", "erp_cloud_erp_bom_substitute:add");
        m.put("POST /erp_bom_substitute/save-with-children", "erp_cloud_erp_bom_substitute:edit");
        m.put("DELETE /erp_bom_substitute/{id}", "erp_cloud_erp_bom_substitute:remove");
        return m;
    }
}

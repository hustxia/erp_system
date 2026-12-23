package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMaterialSubstitute 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_material_substitute:*）。
 */
@Component
public class ErpMaterialSubstituteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_material_substitute/page", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/tree", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/options", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/bind-values", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/{id}", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/{id}/with-children", "erp_cloud_erp_material_substitute:list");
        m.put("POST /erp_material_substitute/export", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/import-template", "erp_cloud_erp_material_substitute:list");
        m.put("GET /erp_material_substitute/import/failed", "erp_cloud_erp_material_substitute:list");
        m.put("POST /erp_material_substitute", "erp_cloud_erp_material_substitute:add");
        m.put("PUT /erp_material_substitute", "erp_cloud_erp_material_substitute:edit");
        m.put("POST /erp_material_substitute/import", "erp_cloud_erp_material_substitute:add");
        m.put("POST /erp_material_substitute/save-with-children", "erp_cloud_erp_material_substitute:edit");
        m.put("DELETE /erp_material_substitute/{id}", "erp_cloud_erp_material_substitute:remove");
        return m;
    }
}

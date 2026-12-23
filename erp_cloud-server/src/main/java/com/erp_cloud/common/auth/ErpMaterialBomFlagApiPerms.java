package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMaterialBomFlag 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_material_bom_flag:*）。
 */
@Component
public class ErpMaterialBomFlagApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_material_bom_flag/page", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/tree", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/options", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/bind-values", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/{id}", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/{id}/with-children", "erp_cloud_erp_material_bom_flag:list");
        m.put("POST /erp_material_bom_flag/export", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/import-template", "erp_cloud_erp_material_bom_flag:list");
        m.put("GET /erp_material_bom_flag/import/failed", "erp_cloud_erp_material_bom_flag:list");
        m.put("POST /erp_material_bom_flag", "erp_cloud_erp_material_bom_flag:add");
        m.put("PUT /erp_material_bom_flag", "erp_cloud_erp_material_bom_flag:edit");
        m.put("POST /erp_material_bom_flag/import", "erp_cloud_erp_material_bom_flag:add");
        m.put("POST /erp_material_bom_flag/save-with-children", "erp_cloud_erp_material_bom_flag:edit");
        m.put("DELETE /erp_material_bom_flag/{id}", "erp_cloud_erp_material_bom_flag:remove");
        return m;
    }
}

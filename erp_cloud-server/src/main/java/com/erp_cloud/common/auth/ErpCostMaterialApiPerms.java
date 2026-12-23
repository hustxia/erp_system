package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostMaterial 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_material:*）。
 */
@Component
public class ErpCostMaterialApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_material/page", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/tree", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/options", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/bind-values", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/{id}", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/{id}/with-children", "erp_cloud_erp_cost_material:list");
        m.put("POST /erp_cost_material/export", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/import-template", "erp_cloud_erp_cost_material:list");
        m.put("GET /erp_cost_material/import/failed", "erp_cloud_erp_cost_material:list");
        m.put("POST /erp_cost_material", "erp_cloud_erp_cost_material:add");
        m.put("PUT /erp_cost_material", "erp_cloud_erp_cost_material:edit");
        m.put("POST /erp_cost_material/import", "erp_cloud_erp_cost_material:add");
        m.put("POST /erp_cost_material/save-with-children", "erp_cloud_erp_cost_material:edit");
        m.put("DELETE /erp_cost_material/{id}", "erp_cloud_erp_cost_material:remove");
        return m;
    }
}

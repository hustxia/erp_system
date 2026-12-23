package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostObject 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_object:*）。
 */
@Component
public class ErpCostObjectApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_object/page", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/tree", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/options", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/bind-values", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/{id}", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/{id}/with-children", "erp_cloud_erp_cost_object:list");
        m.put("POST /erp_cost_object/export", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/import-template", "erp_cloud_erp_cost_object:list");
        m.put("GET /erp_cost_object/import/failed", "erp_cloud_erp_cost_object:list");
        m.put("POST /erp_cost_object", "erp_cloud_erp_cost_object:add");
        m.put("PUT /erp_cost_object", "erp_cloud_erp_cost_object:edit");
        m.put("POST /erp_cost_object/import", "erp_cloud_erp_cost_object:add");
        m.put("POST /erp_cost_object/save-with-children", "erp_cloud_erp_cost_object:edit");
        m.put("DELETE /erp_cost_object/{id}", "erp_cloud_erp_cost_object:remove");
        return m;
    }
}

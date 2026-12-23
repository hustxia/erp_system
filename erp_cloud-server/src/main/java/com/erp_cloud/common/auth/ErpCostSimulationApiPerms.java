package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostSimulation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_simulation:*）。
 */
@Component
public class ErpCostSimulationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_simulation/page", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/tree", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/options", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/bind-values", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/{id}", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/{id}/with-children", "erp_cloud_erp_cost_simulation:list");
        m.put("POST /erp_cost_simulation/export", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/import-template", "erp_cloud_erp_cost_simulation:list");
        m.put("GET /erp_cost_simulation/import/failed", "erp_cloud_erp_cost_simulation:list");
        m.put("POST /erp_cost_simulation", "erp_cloud_erp_cost_simulation:add");
        m.put("PUT /erp_cost_simulation", "erp_cloud_erp_cost_simulation:edit");
        m.put("POST /erp_cost_simulation/import", "erp_cloud_erp_cost_simulation:add");
        m.put("POST /erp_cost_simulation/save-with-children", "erp_cloud_erp_cost_simulation:edit");
        m.put("DELETE /erp_cost_simulation/{id}", "erp_cloud_erp_cost_simulation:remove");
        return m;
    }
}

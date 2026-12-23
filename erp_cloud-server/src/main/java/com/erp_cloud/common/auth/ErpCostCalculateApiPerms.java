package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostCalculate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_calculate:*）。
 */
@Component
public class ErpCostCalculateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_calculate/page", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/tree", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/options", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/bind-values", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/{id}", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/{id}/with-children", "erp_cloud_erp_cost_calculate:list");
        m.put("POST /erp_cost_calculate/export", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/import-template", "erp_cloud_erp_cost_calculate:list");
        m.put("GET /erp_cost_calculate/import/failed", "erp_cloud_erp_cost_calculate:list");
        m.put("POST /erp_cost_calculate", "erp_cloud_erp_cost_calculate:add");
        m.put("PUT /erp_cost_calculate", "erp_cloud_erp_cost_calculate:edit");
        m.put("POST /erp_cost_calculate/import", "erp_cloud_erp_cost_calculate:add");
        m.put("POST /erp_cost_calculate/save-with-children", "erp_cloud_erp_cost_calculate:edit");
        m.put("DELETE /erp_cost_calculate/{id}", "erp_cloud_erp_cost_calculate:remove");
        return m;
    }
}

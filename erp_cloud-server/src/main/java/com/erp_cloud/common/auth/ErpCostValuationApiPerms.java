package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostValuation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_valuation:*）。
 */
@Component
public class ErpCostValuationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_valuation/page", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/tree", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/options", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/bind-values", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/{id}", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/{id}/with-children", "erp_cloud_erp_cost_valuation:list");
        m.put("POST /erp_cost_valuation/export", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/import-template", "erp_cloud_erp_cost_valuation:list");
        m.put("GET /erp_cost_valuation/import/failed", "erp_cloud_erp_cost_valuation:list");
        m.put("POST /erp_cost_valuation", "erp_cloud_erp_cost_valuation:add");
        m.put("PUT /erp_cost_valuation", "erp_cloud_erp_cost_valuation:edit");
        m.put("POST /erp_cost_valuation/import", "erp_cloud_erp_cost_valuation:add");
        m.put("POST /erp_cost_valuation/save-with-children", "erp_cloud_erp_cost_valuation:edit");
        m.put("DELETE /erp_cost_valuation/{id}", "erp_cloud_erp_cost_valuation:remove");
        return m;
    }
}

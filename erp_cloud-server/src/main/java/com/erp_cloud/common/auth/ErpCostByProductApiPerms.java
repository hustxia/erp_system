package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostByProduct 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_by_product:*）。
 */
@Component
public class ErpCostByProductApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_by_product/page", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/tree", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/options", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/bind-values", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/{id}", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/{id}/with-children", "erp_cloud_erp_cost_by_product:list");
        m.put("POST /erp_cost_by_product/export", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/import-template", "erp_cloud_erp_cost_by_product:list");
        m.put("GET /erp_cost_by_product/import/failed", "erp_cloud_erp_cost_by_product:list");
        m.put("POST /erp_cost_by_product", "erp_cloud_erp_cost_by_product:add");
        m.put("PUT /erp_cost_by_product", "erp_cloud_erp_cost_by_product:edit");
        m.put("POST /erp_cost_by_product/import", "erp_cloud_erp_cost_by_product:add");
        m.put("POST /erp_cost_by_product/save-with-children", "erp_cloud_erp_cost_by_product:edit");
        m.put("DELETE /erp_cost_by_product/{id}", "erp_cloud_erp_cost_by_product:remove");
        return m;
    }
}

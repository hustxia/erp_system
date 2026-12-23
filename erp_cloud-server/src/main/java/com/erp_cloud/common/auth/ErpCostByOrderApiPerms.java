package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostByOrder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_by_order:*）。
 */
@Component
public class ErpCostByOrderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_by_order/page", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/tree", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/options", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/bind-values", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/{id}", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/{id}/with-children", "erp_cloud_erp_cost_by_order:list");
        m.put("POST /erp_cost_by_order/export", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/import-template", "erp_cloud_erp_cost_by_order:list");
        m.put("GET /erp_cost_by_order/import/failed", "erp_cloud_erp_cost_by_order:list");
        m.put("POST /erp_cost_by_order", "erp_cloud_erp_cost_by_order:add");
        m.put("PUT /erp_cost_by_order", "erp_cloud_erp_cost_by_order:edit");
        m.put("POST /erp_cost_by_order/import", "erp_cloud_erp_cost_by_order:add");
        m.put("POST /erp_cost_by_order/save-with-children", "erp_cloud_erp_cost_by_order:edit");
        m.put("DELETE /erp_cost_by_order/{id}", "erp_cloud_erp_cost_by_order:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostOverhead 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_overhead:*）。
 */
@Component
public class ErpCostOverheadApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_overhead/page", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/tree", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/options", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/bind-values", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/{id}", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/{id}/with-children", "erp_cloud_erp_cost_overhead:list");
        m.put("POST /erp_cost_overhead/export", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/import-template", "erp_cloud_erp_cost_overhead:list");
        m.put("GET /erp_cost_overhead/import/failed", "erp_cloud_erp_cost_overhead:list");
        m.put("POST /erp_cost_overhead", "erp_cloud_erp_cost_overhead:add");
        m.put("PUT /erp_cost_overhead", "erp_cloud_erp_cost_overhead:edit");
        m.put("POST /erp_cost_overhead/import", "erp_cloud_erp_cost_overhead:add");
        m.put("POST /erp_cost_overhead/save-with-children", "erp_cloud_erp_cost_overhead:edit");
        m.put("DELETE /erp_cost_overhead/{id}", "erp_cloud_erp_cost_overhead:remove");
        return m;
    }
}

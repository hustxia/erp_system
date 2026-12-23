package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostActivity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_activity:*）。
 */
@Component
public class ErpCostActivityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_activity/page", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/tree", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/options", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/bind-values", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/{id}", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/{id}/with-children", "erp_cloud_erp_cost_activity:list");
        m.put("POST /erp_cost_activity/export", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/import-template", "erp_cloud_erp_cost_activity:list");
        m.put("GET /erp_cost_activity/import/failed", "erp_cloud_erp_cost_activity:list");
        m.put("POST /erp_cost_activity", "erp_cloud_erp_cost_activity:add");
        m.put("PUT /erp_cost_activity", "erp_cloud_erp_cost_activity:edit");
        m.put("POST /erp_cost_activity/import", "erp_cloud_erp_cost_activity:add");
        m.put("POST /erp_cost_activity/save-with-children", "erp_cloud_erp_cost_activity:edit");
        m.put("DELETE /erp_cost_activity/{id}", "erp_cloud_erp_cost_activity:remove");
        return m;
    }
}

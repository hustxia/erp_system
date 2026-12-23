package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostCenterStat 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_center_stat:*）。
 */
@Component
public class ErpCostCenterStatApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_center_stat/page", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/tree", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/options", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/bind-values", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/{id}", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/{id}/with-children", "erp_cloud_erp_cost_center_stat:list");
        m.put("POST /erp_cost_center_stat/export", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/import-template", "erp_cloud_erp_cost_center_stat:list");
        m.put("GET /erp_cost_center_stat/import/failed", "erp_cloud_erp_cost_center_stat:list");
        m.put("POST /erp_cost_center_stat", "erp_cloud_erp_cost_center_stat:add");
        m.put("PUT /erp_cost_center_stat", "erp_cloud_erp_cost_center_stat:edit");
        m.put("POST /erp_cost_center_stat/import", "erp_cloud_erp_cost_center_stat:add");
        m.put("POST /erp_cost_center_stat/save-with-children", "erp_cloud_erp_cost_center_stat:edit");
        m.put("DELETE /erp_cost_center_stat/{id}", "erp_cloud_erp_cost_center_stat:remove");
        return m;
    }
}

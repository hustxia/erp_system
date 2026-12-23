package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostActivityDriver 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_activity_driver:*）。
 */
@Component
public class ErpCostActivityDriverApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_activity_driver/page", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/tree", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/options", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/bind-values", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/{id}", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/{id}/with-children", "erp_cloud_erp_cost_activity_driver:list");
        m.put("POST /erp_cost_activity_driver/export", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/import-template", "erp_cloud_erp_cost_activity_driver:list");
        m.put("GET /erp_cost_activity_driver/import/failed", "erp_cloud_erp_cost_activity_driver:list");
        m.put("POST /erp_cost_activity_driver", "erp_cloud_erp_cost_activity_driver:add");
        m.put("PUT /erp_cost_activity_driver", "erp_cloud_erp_cost_activity_driver:edit");
        m.put("POST /erp_cost_activity_driver/import", "erp_cloud_erp_cost_activity_driver:add");
        m.put("POST /erp_cost_activity_driver/save-with-children", "erp_cloud_erp_cost_activity_driver:edit");
        m.put("DELETE /erp_cost_activity_driver/{id}", "erp_cloud_erp_cost_activity_driver:remove");
        return m;
    }
}

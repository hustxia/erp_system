package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostDriver 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_driver:*）。
 */
@Component
public class ErpCostDriverApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_driver/page", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/tree", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/options", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/bind-values", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/{id}", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/{id}/with-children", "erp_cloud_erp_cost_driver:list");
        m.put("POST /erp_cost_driver/export", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/import-template", "erp_cloud_erp_cost_driver:list");
        m.put("GET /erp_cost_driver/import/failed", "erp_cloud_erp_cost_driver:list");
        m.put("POST /erp_cost_driver", "erp_cloud_erp_cost_driver:add");
        m.put("PUT /erp_cost_driver", "erp_cloud_erp_cost_driver:edit");
        m.put("POST /erp_cost_driver/import", "erp_cloud_erp_cost_driver:add");
        m.put("POST /erp_cost_driver/save-with-children", "erp_cloud_erp_cost_driver:edit");
        m.put("DELETE /erp_cost_driver/{id}", "erp_cloud_erp_cost_driver:remove");
        return m;
    }
}

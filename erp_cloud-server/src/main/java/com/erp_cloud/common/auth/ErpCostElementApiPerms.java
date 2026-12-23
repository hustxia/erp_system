package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostElement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_element:*）。
 */
@Component
public class ErpCostElementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_element/page", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/tree", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/options", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/bind-values", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/{id}", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/{id}/with-children", "erp_cloud_erp_cost_element:list");
        m.put("POST /erp_cost_element/export", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/import-template", "erp_cloud_erp_cost_element:list");
        m.put("GET /erp_cost_element/import/failed", "erp_cloud_erp_cost_element:list");
        m.put("POST /erp_cost_element", "erp_cloud_erp_cost_element:add");
        m.put("PUT /erp_cost_element", "erp_cloud_erp_cost_element:edit");
        m.put("POST /erp_cost_element/import", "erp_cloud_erp_cost_element:add");
        m.put("POST /erp_cost_element/save-with-children", "erp_cloud_erp_cost_element:edit");
        m.put("DELETE /erp_cost_element/{id}", "erp_cloud_erp_cost_element:remove");
        return m;
    }
}

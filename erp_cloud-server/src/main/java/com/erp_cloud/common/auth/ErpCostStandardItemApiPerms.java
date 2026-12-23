package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostStandardItem 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_standard_item:*）。
 */
@Component
public class ErpCostStandardItemApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_standard_item/page", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/tree", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/options", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/bind-values", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/{id}", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/{id}/with-children", "erp_cloud_erp_cost_standard_item:list");
        m.put("POST /erp_cost_standard_item/export", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/import-template", "erp_cloud_erp_cost_standard_item:list");
        m.put("GET /erp_cost_standard_item/import/failed", "erp_cloud_erp_cost_standard_item:list");
        m.put("POST /erp_cost_standard_item", "erp_cloud_erp_cost_standard_item:add");
        m.put("PUT /erp_cost_standard_item", "erp_cloud_erp_cost_standard_item:edit");
        m.put("POST /erp_cost_standard_item/import", "erp_cloud_erp_cost_standard_item:add");
        m.put("POST /erp_cost_standard_item/save-with-children", "erp_cloud_erp_cost_standard_item:edit");
        m.put("DELETE /erp_cost_standard_item/{id}", "erp_cloud_erp_cost_standard_item:remove");
        return m;
    }
}

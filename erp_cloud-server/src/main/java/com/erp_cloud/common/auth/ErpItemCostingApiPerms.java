package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemCosting 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_costing:*）。
 */
@Component
public class ErpItemCostingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_costing/page", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/tree", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/options", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/bind-values", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/{id}", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/{id}/with-children", "erp_cloud_erp_item_costing:list");
        m.put("POST /erp_item_costing/export", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/import-template", "erp_cloud_erp_item_costing:list");
        m.put("GET /erp_item_costing/import/failed", "erp_cloud_erp_item_costing:list");
        m.put("POST /erp_item_costing", "erp_cloud_erp_item_costing:add");
        m.put("PUT /erp_item_costing", "erp_cloud_erp_item_costing:edit");
        m.put("POST /erp_item_costing/import", "erp_cloud_erp_item_costing:add");
        m.put("POST /erp_item_costing/save-with-children", "erp_cloud_erp_item_costing:edit");
        m.put("DELETE /erp_item_costing/{id}", "erp_cloud_erp_item_costing:remove");
        return m;
    }
}

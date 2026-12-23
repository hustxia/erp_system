package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostCenterAlloc 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_center_alloc:*）。
 */
@Component
public class ErpCostCenterAllocApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_center_alloc/page", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/tree", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/options", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/bind-values", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/{id}", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/{id}/with-children", "erp_cloud_erp_cost_center_alloc:list");
        m.put("POST /erp_cost_center_alloc/export", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/import-template", "erp_cloud_erp_cost_center_alloc:list");
        m.put("GET /erp_cost_center_alloc/import/failed", "erp_cloud_erp_cost_center_alloc:list");
        m.put("POST /erp_cost_center_alloc", "erp_cloud_erp_cost_center_alloc:add");
        m.put("PUT /erp_cost_center_alloc", "erp_cloud_erp_cost_center_alloc:edit");
        m.put("POST /erp_cost_center_alloc/import", "erp_cloud_erp_cost_center_alloc:add");
        m.put("POST /erp_cost_center_alloc/save-with-children", "erp_cloud_erp_cost_center_alloc:edit");
        m.put("DELETE /erp_cost_center_alloc/{id}", "erp_cloud_erp_cost_center_alloc:remove");
        return m;
    }
}

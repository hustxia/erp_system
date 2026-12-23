package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostActual 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_actual:*）。
 */
@Component
public class ErpCostActualApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_actual/page", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/tree", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/options", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/bind-values", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/{id}", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/{id}/with-children", "erp_cloud_erp_cost_actual:list");
        m.put("POST /erp_cost_actual/export", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/import-template", "erp_cloud_erp_cost_actual:list");
        m.put("GET /erp_cost_actual/import/failed", "erp_cloud_erp_cost_actual:list");
        m.put("POST /erp_cost_actual", "erp_cloud_erp_cost_actual:add");
        m.put("PUT /erp_cost_actual", "erp_cloud_erp_cost_actual:edit");
        m.put("POST /erp_cost_actual/import", "erp_cloud_erp_cost_actual:add");
        m.put("POST /erp_cost_actual/save-with-children", "erp_cloud_erp_cost_actual:edit");
        m.put("DELETE /erp_cost_actual/{id}", "erp_cloud_erp_cost_actual:remove");
        return m;
    }
}

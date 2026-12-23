package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostStandard 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_standard:*）。
 */
@Component
public class ErpCostStandardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_standard/page", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/tree", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/options", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/bind-values", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/{id}", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/{id}/with-children", "erp_cloud_erp_cost_standard:list");
        m.put("POST /erp_cost_standard/export", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/import-template", "erp_cloud_erp_cost_standard:list");
        m.put("GET /erp_cost_standard/import/failed", "erp_cloud_erp_cost_standard:list");
        m.put("POST /erp_cost_standard", "erp_cloud_erp_cost_standard:add");
        m.put("PUT /erp_cost_standard", "erp_cloud_erp_cost_standard:edit");
        m.put("POST /erp_cost_standard/import", "erp_cloud_erp_cost_standard:add");
        m.put("POST /erp_cost_standard/save-with-children", "erp_cloud_erp_cost_standard:edit");
        m.put("DELETE /erp_cost_standard/{id}", "erp_cloud_erp_cost_standard:remove");
        return m;
    }
}

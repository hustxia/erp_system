package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomCost 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_cost:*）。
 */
@Component
public class ErpBomCostApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_cost/page", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/tree", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/options", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/bind-values", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/{id}", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/{id}/with-children", "erp_cloud_erp_bom_cost:list");
        m.put("POST /erp_bom_cost/export", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/import-template", "erp_cloud_erp_bom_cost:list");
        m.put("GET /erp_bom_cost/import/failed", "erp_cloud_erp_bom_cost:list");
        m.put("POST /erp_bom_cost", "erp_cloud_erp_bom_cost:add");
        m.put("PUT /erp_bom_cost", "erp_cloud_erp_bom_cost:edit");
        m.put("POST /erp_bom_cost/import", "erp_cloud_erp_bom_cost:add");
        m.put("POST /erp_bom_cost/save-with-children", "erp_cloud_erp_bom_cost:edit");
        m.put("DELETE /erp_bom_cost/{id}", "erp_cloud_erp_bom_cost:remove");
        return m;
    }
}

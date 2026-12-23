package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvCost 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_cost:*）。
 */
@Component
public class ErpInvCostApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_cost/page", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/tree", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/options", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/bind-values", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/{id}", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/{id}/with-children", "erp_cloud_erp_inv_cost:list");
        m.put("POST /erp_inv_cost/export", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/import-template", "erp_cloud_erp_inv_cost:list");
        m.put("GET /erp_inv_cost/import/failed", "erp_cloud_erp_inv_cost:list");
        m.put("POST /erp_inv_cost", "erp_cloud_erp_inv_cost:add");
        m.put("PUT /erp_inv_cost", "erp_cloud_erp_inv_cost:edit");
        m.put("POST /erp_inv_cost/import", "erp_cloud_erp_inv_cost:add");
        m.put("POST /erp_inv_cost/save-with-children", "erp_cloud_erp_inv_cost:edit");
        m.put("DELETE /erp_inv_cost/{id}", "erp_cloud_erp_inv_cost:remove");
        return m;
    }
}

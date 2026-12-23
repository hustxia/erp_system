package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostVariance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_variance:*）。
 */
@Component
public class ErpCostVarianceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_variance/page", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/tree", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/options", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/bind-values", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/{id}", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/{id}/with-children", "erp_cloud_erp_cost_variance:list");
        m.put("POST /erp_cost_variance/export", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/import-template", "erp_cloud_erp_cost_variance:list");
        m.put("GET /erp_cost_variance/import/failed", "erp_cloud_erp_cost_variance:list");
        m.put("POST /erp_cost_variance", "erp_cloud_erp_cost_variance:add");
        m.put("PUT /erp_cost_variance", "erp_cloud_erp_cost_variance:edit");
        m.put("POST /erp_cost_variance/import", "erp_cloud_erp_cost_variance:add");
        m.put("POST /erp_cost_variance/save-with-children", "erp_cloud_erp_cost_variance:edit");
        m.put("DELETE /erp_cost_variance/{id}", "erp_cloud_erp_cost_variance:remove");
        return m;
    }
}

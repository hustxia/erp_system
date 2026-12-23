package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostLabor 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_labor:*）。
 */
@Component
public class ErpCostLaborApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_labor/page", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/tree", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/options", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/bind-values", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/{id}", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/{id}/with-children", "erp_cloud_erp_cost_labor:list");
        m.put("POST /erp_cost_labor/export", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/import-template", "erp_cloud_erp_cost_labor:list");
        m.put("GET /erp_cost_labor/import/failed", "erp_cloud_erp_cost_labor:list");
        m.put("POST /erp_cost_labor", "erp_cloud_erp_cost_labor:add");
        m.put("PUT /erp_cost_labor", "erp_cloud_erp_cost_labor:edit");
        m.put("POST /erp_cost_labor/import", "erp_cloud_erp_cost_labor:add");
        m.put("POST /erp_cost_labor/save-with-children", "erp_cloud_erp_cost_labor:edit");
        m.put("DELETE /erp_cost_labor/{id}", "erp_cloud_erp_cost_labor:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostStep 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_step:*）。
 */
@Component
public class ErpCostStepApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_step/page", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/tree", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/options", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/bind-values", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/{id}", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/{id}/with-children", "erp_cloud_erp_cost_step:list");
        m.put("POST /erp_cost_step/export", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/import-template", "erp_cloud_erp_cost_step:list");
        m.put("GET /erp_cost_step/import/failed", "erp_cloud_erp_cost_step:list");
        m.put("POST /erp_cost_step", "erp_cloud_erp_cost_step:add");
        m.put("PUT /erp_cost_step", "erp_cloud_erp_cost_step:edit");
        m.put("POST /erp_cost_step/import", "erp_cloud_erp_cost_step:add");
        m.put("POST /erp_cost_step/save-with-children", "erp_cloud_erp_cost_step:edit");
        m.put("DELETE /erp_cost_step/{id}", "erp_cloud_erp_cost_step:remove");
        return m;
    }
}

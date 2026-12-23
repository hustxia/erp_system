package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostFinished 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_finished:*）。
 */
@Component
public class ErpCostFinishedApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_finished/page", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/tree", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/options", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/bind-values", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/{id}", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/{id}/with-children", "erp_cloud_erp_cost_finished:list");
        m.put("POST /erp_cost_finished/export", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/import-template", "erp_cloud_erp_cost_finished:list");
        m.put("GET /erp_cost_finished/import/failed", "erp_cloud_erp_cost_finished:list");
        m.put("POST /erp_cost_finished", "erp_cloud_erp_cost_finished:add");
        m.put("PUT /erp_cost_finished", "erp_cloud_erp_cost_finished:edit");
        m.put("POST /erp_cost_finished/import", "erp_cloud_erp_cost_finished:add");
        m.put("POST /erp_cost_finished/save-with-children", "erp_cloud_erp_cost_finished:edit");
        m.put("DELETE /erp_cost_finished/{id}", "erp_cloud_erp_cost_finished:remove");
        return m;
    }
}

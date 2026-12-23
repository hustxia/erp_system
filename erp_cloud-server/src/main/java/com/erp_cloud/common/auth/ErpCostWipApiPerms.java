package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostWip 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_wip:*）。
 */
@Component
public class ErpCostWipApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_wip/page", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/tree", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/options", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/bind-values", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/{id}", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/{id}/with-children", "erp_cloud_erp_cost_wip:list");
        m.put("POST /erp_cost_wip/export", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/import-template", "erp_cloud_erp_cost_wip:list");
        m.put("GET /erp_cost_wip/import/failed", "erp_cloud_erp_cost_wip:list");
        m.put("POST /erp_cost_wip", "erp_cloud_erp_cost_wip:add");
        m.put("PUT /erp_cost_wip", "erp_cloud_erp_cost_wip:edit");
        m.put("POST /erp_cost_wip/import", "erp_cloud_erp_cost_wip:add");
        m.put("POST /erp_cost_wip/save-with-children", "erp_cloud_erp_cost_wip:edit");
        m.put("DELETE /erp_cost_wip/{id}", "erp_cloud_erp_cost_wip:remove");
        return m;
    }
}

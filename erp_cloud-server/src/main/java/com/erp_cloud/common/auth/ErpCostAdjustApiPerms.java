package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostAdjust 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_adjust:*）。
 */
@Component
public class ErpCostAdjustApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_adjust/page", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/tree", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/options", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/bind-values", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/{id}", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/{id}/with-children", "erp_cloud_erp_cost_adjust:list");
        m.put("POST /erp_cost_adjust/export", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/import-template", "erp_cloud_erp_cost_adjust:list");
        m.put("GET /erp_cost_adjust/import/failed", "erp_cloud_erp_cost_adjust:list");
        m.put("POST /erp_cost_adjust", "erp_cloud_erp_cost_adjust:add");
        m.put("PUT /erp_cost_adjust", "erp_cloud_erp_cost_adjust:edit");
        m.put("POST /erp_cost_adjust/import", "erp_cloud_erp_cost_adjust:add");
        m.put("POST /erp_cost_adjust/save-with-children", "erp_cloud_erp_cost_adjust:edit");
        m.put("DELETE /erp_cost_adjust/{id}", "erp_cloud_erp_cost_adjust:remove");
        return m;
    }
}

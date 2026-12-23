package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostOutsource 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_outsource:*）。
 */
@Component
public class ErpCostOutsourceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_outsource/page", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/tree", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/options", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/bind-values", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/{id}", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/{id}/with-children", "erp_cloud_erp_cost_outsource:list");
        m.put("POST /erp_cost_outsource/export", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/import-template", "erp_cloud_erp_cost_outsource:list");
        m.put("GET /erp_cost_outsource/import/failed", "erp_cloud_erp_cost_outsource:list");
        m.put("POST /erp_cost_outsource", "erp_cloud_erp_cost_outsource:add");
        m.put("PUT /erp_cost_outsource", "erp_cloud_erp_cost_outsource:edit");
        m.put("POST /erp_cost_outsource/import", "erp_cloud_erp_cost_outsource:add");
        m.put("POST /erp_cost_outsource/save-with-children", "erp_cloud_erp_cost_outsource:edit");
        m.put("DELETE /erp_cost_outsource/{id}", "erp_cloud_erp_cost_outsource:remove");
        return m;
    }
}

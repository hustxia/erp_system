package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCostCenter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_cost_center:*）。
 */
@Component
public class ErpCostCenterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_cost_center/page", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/tree", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/options", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/bind-values", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/{id}", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/{id}/with-children", "erp_cloud_erp_cost_center:list");
        m.put("POST /erp_cost_center/export", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/import-template", "erp_cloud_erp_cost_center:list");
        m.put("GET /erp_cost_center/import/failed", "erp_cloud_erp_cost_center:list");
        m.put("POST /erp_cost_center", "erp_cloud_erp_cost_center:add");
        m.put("PUT /erp_cost_center", "erp_cloud_erp_cost_center:edit");
        m.put("POST /erp_cost_center/import", "erp_cloud_erp_cost_center:add");
        m.put("POST /erp_cost_center/save-with-children", "erp_cloud_erp_cost_center:edit");
        m.put("DELETE /erp_cost_center/{id}", "erp_cloud_erp_cost_center:remove");
        return m;
    }
}

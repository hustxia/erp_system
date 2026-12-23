package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpDemand 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_demand:*）。
 */
@Component
public class ErpMrpDemandApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_demand/page", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/tree", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/options", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/bind-values", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/{id}", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/{id}/with-children", "erp_cloud_erp_mrp_demand:list");
        m.put("POST /erp_mrp_demand/export", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/import-template", "erp_cloud_erp_mrp_demand:list");
        m.put("GET /erp_mrp_demand/import/failed", "erp_cloud_erp_mrp_demand:list");
        m.put("POST /erp_mrp_demand", "erp_cloud_erp_mrp_demand:add");
        m.put("PUT /erp_mrp_demand", "erp_cloud_erp_mrp_demand:edit");
        m.put("POST /erp_mrp_demand/import", "erp_cloud_erp_mrp_demand:add");
        m.put("POST /erp_mrp_demand/save-with-children", "erp_cloud_erp_mrp_demand:edit");
        m.put("DELETE /erp_mrp_demand/{id}", "erp_cloud_erp_mrp_demand:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpCapacity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_capacity:*）。
 */
@Component
public class ErpMrpCapacityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_capacity/page", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/tree", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/options", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/bind-values", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/{id}", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/{id}/with-children", "erp_cloud_erp_mrp_capacity:list");
        m.put("POST /erp_mrp_capacity/export", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/import-template", "erp_cloud_erp_mrp_capacity:list");
        m.put("GET /erp_mrp_capacity/import/failed", "erp_cloud_erp_mrp_capacity:list");
        m.put("POST /erp_mrp_capacity", "erp_cloud_erp_mrp_capacity:add");
        m.put("PUT /erp_mrp_capacity", "erp_cloud_erp_mrp_capacity:edit");
        m.put("POST /erp_mrp_capacity/import", "erp_cloud_erp_mrp_capacity:add");
        m.put("POST /erp_mrp_capacity/save-with-children", "erp_cloud_erp_mrp_capacity:edit");
        m.put("DELETE /erp_mrp_capacity/{id}", "erp_cloud_erp_mrp_capacity:remove");
        return m;
    }
}

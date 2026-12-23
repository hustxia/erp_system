package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpAllocation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_allocation:*）。
 */
@Component
public class ErpMrpAllocationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_allocation/page", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/tree", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/options", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/bind-values", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/{id}", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/{id}/with-children", "erp_cloud_erp_mrp_allocation:list");
        m.put("POST /erp_mrp_allocation/export", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/import-template", "erp_cloud_erp_mrp_allocation:list");
        m.put("GET /erp_mrp_allocation/import/failed", "erp_cloud_erp_mrp_allocation:list");
        m.put("POST /erp_mrp_allocation", "erp_cloud_erp_mrp_allocation:add");
        m.put("PUT /erp_mrp_allocation", "erp_cloud_erp_mrp_allocation:edit");
        m.put("POST /erp_mrp_allocation/import", "erp_cloud_erp_mrp_allocation:add");
        m.put("POST /erp_mrp_allocation/save-with-children", "erp_cloud_erp_mrp_allocation:edit");
        m.put("DELETE /erp_mrp_allocation/{id}", "erp_cloud_erp_mrp_allocation:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvAllocation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_allocation:*）。
 */
@Component
public class ErpInvAllocationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_allocation/page", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/tree", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/options", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/bind-values", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/{id}", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/{id}/with-children", "erp_cloud_erp_inv_allocation:list");
        m.put("POST /erp_inv_allocation/export", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/import-template", "erp_cloud_erp_inv_allocation:list");
        m.put("GET /erp_inv_allocation/import/failed", "erp_cloud_erp_inv_allocation:list");
        m.put("POST /erp_inv_allocation", "erp_cloud_erp_inv_allocation:add");
        m.put("PUT /erp_inv_allocation", "erp_cloud_erp_inv_allocation:edit");
        m.put("POST /erp_inv_allocation/import", "erp_cloud_erp_inv_allocation:add");
        m.put("POST /erp_inv_allocation/save-with-children", "erp_cloud_erp_inv_allocation:edit");
        m.put("DELETE /erp_inv_allocation/{id}", "erp_cloud_erp_inv_allocation:remove");
        return m;
    }
}

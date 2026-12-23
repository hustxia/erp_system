package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWarehouse 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_warehouse:*）。
 */
@Component
public class ErpWarehouseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_warehouse/page", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/tree", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/options", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/bind-values", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/{id}", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/{id}/with-children", "erp_cloud_erp_warehouse:list");
        m.put("POST /erp_warehouse/export", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/import-template", "erp_cloud_erp_warehouse:list");
        m.put("GET /erp_warehouse/import/failed", "erp_cloud_erp_warehouse:list");
        m.put("POST /erp_warehouse", "erp_cloud_erp_warehouse:add");
        m.put("PUT /erp_warehouse", "erp_cloud_erp_warehouse:edit");
        m.put("POST /erp_warehouse/import", "erp_cloud_erp_warehouse:add");
        m.put("POST /erp_warehouse/save-with-children", "erp_cloud_erp_warehouse:edit");
        m.put("DELETE /erp_warehouse/{id}", "erp_cloud_erp_warehouse:remove");
        return m;
    }
}

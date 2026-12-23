package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvLocationStock 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_location_stock:*）。
 */
@Component
public class ErpInvLocationStockApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_location_stock/page", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/tree", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/options", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/bind-values", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/{id}", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/{id}/with-children", "erp_cloud_erp_inv_location_stock:list");
        m.put("POST /erp_inv_location_stock/export", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/import-template", "erp_cloud_erp_inv_location_stock:list");
        m.put("GET /erp_inv_location_stock/import/failed", "erp_cloud_erp_inv_location_stock:list");
        m.put("POST /erp_inv_location_stock", "erp_cloud_erp_inv_location_stock:add");
        m.put("PUT /erp_inv_location_stock", "erp_cloud_erp_inv_location_stock:edit");
        m.put("POST /erp_inv_location_stock/import", "erp_cloud_erp_inv_location_stock:add");
        m.put("POST /erp_inv_location_stock/save-with-children", "erp_cloud_erp_inv_location_stock:edit");
        m.put("DELETE /erp_inv_location_stock/{id}", "erp_cloud_erp_inv_location_stock:remove");
        return m;
    }
}

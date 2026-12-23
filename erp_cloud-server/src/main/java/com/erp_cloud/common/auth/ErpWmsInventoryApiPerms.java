package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsInventory 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_inventory:*）。
 */
@Component
public class ErpWmsInventoryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_inventory/page", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/tree", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/options", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/bind-values", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/{id}", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/{id}/with-children", "erp_cloud_erp_wms_inventory:list");
        m.put("POST /erp_wms_inventory/export", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/import-template", "erp_cloud_erp_wms_inventory:list");
        m.put("GET /erp_wms_inventory/import/failed", "erp_cloud_erp_wms_inventory:list");
        m.put("POST /erp_wms_inventory", "erp_cloud_erp_wms_inventory:add");
        m.put("PUT /erp_wms_inventory", "erp_cloud_erp_wms_inventory:edit");
        m.put("POST /erp_wms_inventory/import", "erp_cloud_erp_wms_inventory:add");
        m.put("POST /erp_wms_inventory/save-with-children", "erp_cloud_erp_wms_inventory:edit");
        m.put("DELETE /erp_wms_inventory/{id}", "erp_cloud_erp_wms_inventory:remove");
        return m;
    }
}

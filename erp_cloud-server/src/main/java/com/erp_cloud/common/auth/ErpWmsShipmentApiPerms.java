package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsShipment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_shipment:*）。
 */
@Component
public class ErpWmsShipmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_shipment/page", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/tree", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/options", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/bind-values", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/{id}", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/{id}/with-children", "erp_cloud_erp_wms_shipment:list");
        m.put("POST /erp_wms_shipment/export", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/import-template", "erp_cloud_erp_wms_shipment:list");
        m.put("GET /erp_wms_shipment/import/failed", "erp_cloud_erp_wms_shipment:list");
        m.put("POST /erp_wms_shipment", "erp_cloud_erp_wms_shipment:add");
        m.put("PUT /erp_wms_shipment", "erp_cloud_erp_wms_shipment:edit");
        m.put("POST /erp_wms_shipment/import", "erp_cloud_erp_wms_shipment:add");
        m.put("POST /erp_wms_shipment/save-with-children", "erp_cloud_erp_wms_shipment:edit");
        m.put("DELETE /erp_wms_shipment/{id}", "erp_cloud_erp_wms_shipment:remove");
        return m;
    }
}

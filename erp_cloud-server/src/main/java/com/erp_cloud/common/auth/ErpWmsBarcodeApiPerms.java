package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsBarcode 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_barcode:*）。
 */
@Component
public class ErpWmsBarcodeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_barcode/page", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/tree", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/options", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/bind-values", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/{id}", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/{id}/with-children", "erp_cloud_erp_wms_barcode:list");
        m.put("POST /erp_wms_barcode/export", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/import-template", "erp_cloud_erp_wms_barcode:list");
        m.put("GET /erp_wms_barcode/import/failed", "erp_cloud_erp_wms_barcode:list");
        m.put("POST /erp_wms_barcode", "erp_cloud_erp_wms_barcode:add");
        m.put("PUT /erp_wms_barcode", "erp_cloud_erp_wms_barcode:edit");
        m.put("POST /erp_wms_barcode/import", "erp_cloud_erp_wms_barcode:add");
        m.put("POST /erp_wms_barcode/save-with-children", "erp_cloud_erp_wms_barcode:edit");
        m.put("DELETE /erp_wms_barcode/{id}", "erp_cloud_erp_wms_barcode:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductBarcode 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_barcode:*）。
 */
@Component
public class ErpProductBarcodeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_barcode/page", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/tree", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/options", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/bind-values", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/{id}", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/{id}/with-children", "erp_cloud_erp_product_barcode:list");
        m.put("POST /erp_product_barcode/export", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/import-template", "erp_cloud_erp_product_barcode:list");
        m.put("GET /erp_product_barcode/import/failed", "erp_cloud_erp_product_barcode:list");
        m.put("POST /erp_product_barcode", "erp_cloud_erp_product_barcode:add");
        m.put("PUT /erp_product_barcode", "erp_cloud_erp_product_barcode:edit");
        m.put("POST /erp_product_barcode/import", "erp_cloud_erp_product_barcode:add");
        m.put("POST /erp_product_barcode/save-with-children", "erp_cloud_erp_product_barcode:edit");
        m.put("DELETE /erp_product_barcode/{id}", "erp_cloud_erp_product_barcode:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsReceiptSign 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_receipt_sign:*）。
 */
@Component
public class ErpWmsReceiptSignApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_receipt_sign/page", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/tree", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/options", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/bind-values", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/{id}", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/{id}/with-children", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("POST /erp_wms_receipt_sign/export", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/import-template", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("GET /erp_wms_receipt_sign/import/failed", "erp_cloud_erp_wms_receipt_sign:list");
        m.put("POST /erp_wms_receipt_sign", "erp_cloud_erp_wms_receipt_sign:add");
        m.put("PUT /erp_wms_receipt_sign", "erp_cloud_erp_wms_receipt_sign:edit");
        m.put("POST /erp_wms_receipt_sign/import", "erp_cloud_erp_wms_receipt_sign:add");
        m.put("POST /erp_wms_receipt_sign/save-with-children", "erp_cloud_erp_wms_receipt_sign:edit");
        m.put("DELETE /erp_wms_receipt_sign/{id}", "erp_cloud_erp_wms_receipt_sign:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoReceipt 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_receipt:*）。
 */
@Component
public class ErpPoReceiptApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_receipt/page", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/tree", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/options", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/bind-values", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/{id}", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/{id}/with-children", "erp_cloud_erp_po_receipt:list");
        m.put("POST /erp_po_receipt/export", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/import-template", "erp_cloud_erp_po_receipt:list");
        m.put("GET /erp_po_receipt/import/failed", "erp_cloud_erp_po_receipt:list");
        m.put("POST /erp_po_receipt", "erp_cloud_erp_po_receipt:add");
        m.put("PUT /erp_po_receipt", "erp_cloud_erp_po_receipt:edit");
        m.put("POST /erp_po_receipt/import", "erp_cloud_erp_po_receipt:add");
        m.put("POST /erp_po_receipt/save-with-children", "erp_cloud_erp_po_receipt:edit");
        m.put("DELETE /erp_po_receipt/{id}", "erp_cloud_erp_po_receipt:remove");
        return m;
    }
}

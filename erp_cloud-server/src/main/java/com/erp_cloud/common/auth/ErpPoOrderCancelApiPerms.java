package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoOrderCancel 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_order_cancel:*）。
 */
@Component
public class ErpPoOrderCancelApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_order_cancel/page", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/tree", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/options", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/bind-values", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/{id}", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/{id}/with-children", "erp_cloud_erp_po_order_cancel:list");
        m.put("POST /erp_po_order_cancel/export", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/import-template", "erp_cloud_erp_po_order_cancel:list");
        m.put("GET /erp_po_order_cancel/import/failed", "erp_cloud_erp_po_order_cancel:list");
        m.put("POST /erp_po_order_cancel", "erp_cloud_erp_po_order_cancel:add");
        m.put("PUT /erp_po_order_cancel", "erp_cloud_erp_po_order_cancel:edit");
        m.put("POST /erp_po_order_cancel/import", "erp_cloud_erp_po_order_cancel:add");
        m.put("POST /erp_po_order_cancel/save-with-children", "erp_cloud_erp_po_order_cancel:edit");
        m.put("DELETE /erp_po_order_cancel/{id}", "erp_cloud_erp_po_order_cancel:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoOrderClose 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_order_close:*）。
 */
@Component
public class ErpPoOrderCloseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_order_close/page", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/tree", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/options", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/bind-values", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/{id}", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/{id}/with-children", "erp_cloud_erp_po_order_close:list");
        m.put("POST /erp_po_order_close/export", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/import-template", "erp_cloud_erp_po_order_close:list");
        m.put("GET /erp_po_order_close/import/failed", "erp_cloud_erp_po_order_close:list");
        m.put("POST /erp_po_order_close", "erp_cloud_erp_po_order_close:add");
        m.put("PUT /erp_po_order_close", "erp_cloud_erp_po_order_close:edit");
        m.put("POST /erp_po_order_close/import", "erp_cloud_erp_po_order_close:add");
        m.put("POST /erp_po_order_close/save-with-children", "erp_cloud_erp_po_order_close:edit");
        m.put("DELETE /erp_po_order_close/{id}", "erp_cloud_erp_po_order_close:remove");
        return m;
    }
}

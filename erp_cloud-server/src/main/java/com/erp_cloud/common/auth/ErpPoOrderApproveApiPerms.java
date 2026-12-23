package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoOrderApprove 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_order_approve:*）。
 */
@Component
public class ErpPoOrderApproveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_order_approve/page", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/tree", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/options", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/bind-values", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/{id}", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/{id}/with-children", "erp_cloud_erp_po_order_approve:list");
        m.put("POST /erp_po_order_approve/export", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/import-template", "erp_cloud_erp_po_order_approve:list");
        m.put("GET /erp_po_order_approve/import/failed", "erp_cloud_erp_po_order_approve:list");
        m.put("POST /erp_po_order_approve", "erp_cloud_erp_po_order_approve:add");
        m.put("PUT /erp_po_order_approve", "erp_cloud_erp_po_order_approve:edit");
        m.put("POST /erp_po_order_approve/import", "erp_cloud_erp_po_order_approve:add");
        m.put("POST /erp_po_order_approve/save-with-children", "erp_cloud_erp_po_order_approve:edit");
        m.put("DELETE /erp_po_order_approve/{id}", "erp_cloud_erp_po_order_approve:remove");
        return m;
    }
}

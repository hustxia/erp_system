package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoRfq 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_rfq:*）。
 */
@Component
public class ErpPoRfqApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_rfq/page", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/tree", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/options", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/bind-values", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/{id}", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/{id}/with-children", "erp_cloud_erp_po_rfq:list");
        m.put("POST /erp_po_rfq/export", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/import-template", "erp_cloud_erp_po_rfq:list");
        m.put("GET /erp_po_rfq/import/failed", "erp_cloud_erp_po_rfq:list");
        m.put("POST /erp_po_rfq", "erp_cloud_erp_po_rfq:add");
        m.put("PUT /erp_po_rfq", "erp_cloud_erp_po_rfq:edit");
        m.put("POST /erp_po_rfq/import", "erp_cloud_erp_po_rfq:add");
        m.put("POST /erp_po_rfq/save-with-children", "erp_cloud_erp_po_rfq:edit");
        m.put("DELETE /erp_po_rfq/{id}", "erp_cloud_erp_po_rfq:remove");
        return m;
    }
}

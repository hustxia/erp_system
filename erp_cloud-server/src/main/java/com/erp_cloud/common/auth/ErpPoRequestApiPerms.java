package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoRequest 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_request:*）。
 */
@Component
public class ErpPoRequestApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_request/page", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/tree", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/options", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/bind-values", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/{id}", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/{id}/with-children", "erp_cloud_erp_po_request:list");
        m.put("POST /erp_po_request/export", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/import-template", "erp_cloud_erp_po_request:list");
        m.put("GET /erp_po_request/import/failed", "erp_cloud_erp_po_request:list");
        m.put("POST /erp_po_request", "erp_cloud_erp_po_request:add");
        m.put("PUT /erp_po_request", "erp_cloud_erp_po_request:edit");
        m.put("POST /erp_po_request/import", "erp_cloud_erp_po_request:add");
        m.put("POST /erp_po_request/save-with-children", "erp_cloud_erp_po_request:edit");
        m.put("DELETE /erp_po_request/{id}", "erp_cloud_erp_po_request:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoAudit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_audit:*）。
 */
@Component
public class ErpPoAuditApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_audit/page", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/tree", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/options", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/bind-values", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/{id}", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/{id}/with-children", "erp_cloud_erp_po_audit:list");
        m.put("POST /erp_po_audit/export", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/import-template", "erp_cloud_erp_po_audit:list");
        m.put("GET /erp_po_audit/import/failed", "erp_cloud_erp_po_audit:list");
        m.put("POST /erp_po_audit", "erp_cloud_erp_po_audit:add");
        m.put("PUT /erp_po_audit", "erp_cloud_erp_po_audit:edit");
        m.put("POST /erp_po_audit/import", "erp_cloud_erp_po_audit:add");
        m.put("POST /erp_po_audit/save-with-children", "erp_cloud_erp_po_audit:edit");
        m.put("DELETE /erp_po_audit/{id}", "erp_cloud_erp_po_audit:remove");
        return m;
    }
}

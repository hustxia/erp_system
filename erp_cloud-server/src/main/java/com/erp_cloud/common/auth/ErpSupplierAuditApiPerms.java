package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierAudit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_audit:*）。
 */
@Component
public class ErpSupplierAuditApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_audit/page", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/tree", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/options", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/bind-values", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/{id}", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/{id}/with-children", "erp_cloud_erp_supplier_audit:list");
        m.put("POST /erp_supplier_audit/export", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/import-template", "erp_cloud_erp_supplier_audit:list");
        m.put("GET /erp_supplier_audit/import/failed", "erp_cloud_erp_supplier_audit:list");
        m.put("POST /erp_supplier_audit", "erp_cloud_erp_supplier_audit:add");
        m.put("PUT /erp_supplier_audit", "erp_cloud_erp_supplier_audit:edit");
        m.put("POST /erp_supplier_audit/import", "erp_cloud_erp_supplier_audit:add");
        m.put("POST /erp_supplier_audit/save-with-children", "erp_cloud_erp_supplier_audit:edit");
        m.put("DELETE /erp_supplier_audit/{id}", "erp_cloud_erp_supplier_audit:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierContact 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_contact:*）。
 */
@Component
public class ErpSupplierContactApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_contact/page", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/tree", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/options", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/bind-values", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/{id}", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/{id}/with-children", "erp_cloud_erp_supplier_contact:list");
        m.put("POST /erp_supplier_contact/export", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/import-template", "erp_cloud_erp_supplier_contact:list");
        m.put("GET /erp_supplier_contact/import/failed", "erp_cloud_erp_supplier_contact:list");
        m.put("POST /erp_supplier_contact", "erp_cloud_erp_supplier_contact:add");
        m.put("PUT /erp_supplier_contact", "erp_cloud_erp_supplier_contact:edit");
        m.put("POST /erp_supplier_contact/import", "erp_cloud_erp_supplier_contact:add");
        m.put("POST /erp_supplier_contact/save-with-children", "erp_cloud_erp_supplier_contact:edit");
        m.put("DELETE /erp_supplier_contact/{id}", "erp_cloud_erp_supplier_contact:remove");
        return m;
    }
}

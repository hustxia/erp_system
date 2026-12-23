package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierAp 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_ap:*）。
 */
@Component
public class ErpSupplierApApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_ap/page", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/tree", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/options", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/bind-values", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/{id}", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/{id}/with-children", "erp_cloud_erp_supplier_ap:list");
        m.put("POST /erp_supplier_ap/export", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/import-template", "erp_cloud_erp_supplier_ap:list");
        m.put("GET /erp_supplier_ap/import/failed", "erp_cloud_erp_supplier_ap:list");
        m.put("POST /erp_supplier_ap", "erp_cloud_erp_supplier_ap:add");
        m.put("PUT /erp_supplier_ap", "erp_cloud_erp_supplier_ap:edit");
        m.put("POST /erp_supplier_ap/import", "erp_cloud_erp_supplier_ap:add");
        m.put("POST /erp_supplier_ap/save-with-children", "erp_cloud_erp_supplier_ap:edit");
        m.put("DELETE /erp_supplier_ap/{id}", "erp_cloud_erp_supplier_ap:remove");
        return m;
    }
}

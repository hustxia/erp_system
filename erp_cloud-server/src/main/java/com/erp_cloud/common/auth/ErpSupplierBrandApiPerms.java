package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierBrand 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_brand:*）。
 */
@Component
public class ErpSupplierBrandApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_brand/page", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/tree", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/options", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/bind-values", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/{id}", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/{id}/with-children", "erp_cloud_erp_supplier_brand:list");
        m.put("POST /erp_supplier_brand/export", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/import-template", "erp_cloud_erp_supplier_brand:list");
        m.put("GET /erp_supplier_brand/import/failed", "erp_cloud_erp_supplier_brand:list");
        m.put("POST /erp_supplier_brand", "erp_cloud_erp_supplier_brand:add");
        m.put("PUT /erp_supplier_brand", "erp_cloud_erp_supplier_brand:edit");
        m.put("POST /erp_supplier_brand/import", "erp_cloud_erp_supplier_brand:add");
        m.put("POST /erp_supplier_brand/save-with-children", "erp_cloud_erp_supplier_brand:edit");
        m.put("DELETE /erp_supplier_brand/{id}", "erp_cloud_erp_supplier_brand:remove");
        return m;
    }
}

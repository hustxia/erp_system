package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierQualification 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_qualification:*）。
 */
@Component
public class ErpSupplierQualificationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_qualification/page", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/tree", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/options", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/bind-values", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/{id}", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/{id}/with-children", "erp_cloud_erp_supplier_qualification:list");
        m.put("POST /erp_supplier_qualification/export", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/import-template", "erp_cloud_erp_supplier_qualification:list");
        m.put("GET /erp_supplier_qualification/import/failed", "erp_cloud_erp_supplier_qualification:list");
        m.put("POST /erp_supplier_qualification", "erp_cloud_erp_supplier_qualification:add");
        m.put("PUT /erp_supplier_qualification", "erp_cloud_erp_supplier_qualification:edit");
        m.put("POST /erp_supplier_qualification/import", "erp_cloud_erp_supplier_qualification:add");
        m.put("POST /erp_supplier_qualification/save-with-children", "erp_cloud_erp_supplier_qualification:edit");
        m.put("DELETE /erp_supplier_qualification/{id}", "erp_cloud_erp_supplier_qualification:remove");
        return m;
    }
}

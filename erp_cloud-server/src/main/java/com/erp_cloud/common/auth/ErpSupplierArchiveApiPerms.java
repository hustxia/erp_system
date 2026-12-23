package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplierArchive 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier_archive:*）。
 */
@Component
public class ErpSupplierArchiveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier_archive/page", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/tree", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/options", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/bind-values", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/{id}", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/{id}/with-children", "erp_cloud_erp_supplier_archive:list");
        m.put("POST /erp_supplier_archive/export", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/import-template", "erp_cloud_erp_supplier_archive:list");
        m.put("GET /erp_supplier_archive/import/failed", "erp_cloud_erp_supplier_archive:list");
        m.put("POST /erp_supplier_archive", "erp_cloud_erp_supplier_archive:add");
        m.put("PUT /erp_supplier_archive", "erp_cloud_erp_supplier_archive:edit");
        m.put("POST /erp_supplier_archive/import", "erp_cloud_erp_supplier_archive:add");
        m.put("POST /erp_supplier_archive/save-with-children", "erp_cloud_erp_supplier_archive:edit");
        m.put("DELETE /erp_supplier_archive/{id}", "erp_cloud_erp_supplier_archive:remove");
        return m;
    }
}

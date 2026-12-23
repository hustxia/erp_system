package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSupplier 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_supplier:*）。
 */
@Component
public class ErpSupplierApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_supplier/page", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/tree", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/options", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/bind-values", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/{id}", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/{id}/with-children", "erp_cloud_erp_supplier:list");
        m.put("POST /erp_supplier/export", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/import-template", "erp_cloud_erp_supplier:list");
        m.put("GET /erp_supplier/import/failed", "erp_cloud_erp_supplier:list");
        m.put("POST /erp_supplier", "erp_cloud_erp_supplier:add");
        m.put("PUT /erp_supplier", "erp_cloud_erp_supplier:edit");
        m.put("POST /erp_supplier/import", "erp_cloud_erp_supplier:add");
        m.put("POST /erp_supplier/save-with-children", "erp_cloud_erp_supplier:edit");
        m.put("DELETE /erp_supplier/{id}", "erp_cloud_erp_supplier:remove");
        return m;
    }
}

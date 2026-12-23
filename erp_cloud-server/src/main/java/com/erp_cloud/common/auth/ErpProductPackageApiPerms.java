package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductPackage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_package:*）。
 */
@Component
public class ErpProductPackageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_package/page", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/tree", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/options", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/bind-values", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/{id}", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/{id}/with-children", "erp_cloud_erp_product_package:list");
        m.put("POST /erp_product_package/export", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/import-template", "erp_cloud_erp_product_package:list");
        m.put("GET /erp_product_package/import/failed", "erp_cloud_erp_product_package:list");
        m.put("POST /erp_product_package", "erp_cloud_erp_product_package:add");
        m.put("PUT /erp_product_package", "erp_cloud_erp_product_package:edit");
        m.put("POST /erp_product_package/import", "erp_cloud_erp_product_package:add");
        m.put("POST /erp_product_package/save-with-children", "erp_cloud_erp_product_package:edit");
        m.put("DELETE /erp_product_package/{id}", "erp_cloud_erp_product_package:remove");
        return m;
    }
}

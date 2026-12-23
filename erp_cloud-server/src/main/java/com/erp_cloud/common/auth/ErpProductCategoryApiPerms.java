package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductCategory 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_category:*）。
 */
@Component
public class ErpProductCategoryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_category/page", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/tree", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/options", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/bind-values", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/{id}", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/{id}/with-children", "erp_cloud_erp_product_category:list");
        m.put("POST /erp_product_category/export", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/import-template", "erp_cloud_erp_product_category:list");
        m.put("GET /erp_product_category/import/failed", "erp_cloud_erp_product_category:list");
        m.put("POST /erp_product_category", "erp_cloud_erp_product_category:add");
        m.put("PUT /erp_product_category", "erp_cloud_erp_product_category:edit");
        m.put("POST /erp_product_category/import", "erp_cloud_erp_product_category:add");
        m.put("POST /erp_product_category/save-with-children", "erp_cloud_erp_product_category:edit");
        m.put("DELETE /erp_product_category/{id}", "erp_cloud_erp_product_category:remove");
        return m;
    }
}

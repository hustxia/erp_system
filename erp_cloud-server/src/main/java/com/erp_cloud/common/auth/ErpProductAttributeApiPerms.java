package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductAttribute 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_attribute:*）。
 */
@Component
public class ErpProductAttributeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_attribute/page", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/tree", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/options", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/bind-values", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/{id}", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/{id}/with-children", "erp_cloud_erp_product_attribute:list");
        m.put("POST /erp_product_attribute/export", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/import-template", "erp_cloud_erp_product_attribute:list");
        m.put("GET /erp_product_attribute/import/failed", "erp_cloud_erp_product_attribute:list");
        m.put("POST /erp_product_attribute", "erp_cloud_erp_product_attribute:add");
        m.put("PUT /erp_product_attribute", "erp_cloud_erp_product_attribute:edit");
        m.put("POST /erp_product_attribute/import", "erp_cloud_erp_product_attribute:add");
        m.put("POST /erp_product_attribute/save-with-children", "erp_cloud_erp_product_attribute:edit");
        m.put("DELETE /erp_product_attribute/{id}", "erp_cloud_erp_product_attribute:remove");
        return m;
    }
}

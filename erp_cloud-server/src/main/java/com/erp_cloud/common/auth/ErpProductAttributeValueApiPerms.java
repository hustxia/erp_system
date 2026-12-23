package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductAttributeValue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_attribute_value:*）。
 */
@Component
public class ErpProductAttributeValueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_attribute_value/page", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/tree", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/options", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/bind-values", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/{id}", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/{id}/with-children", "erp_cloud_erp_product_attribute_value:list");
        m.put("POST /erp_product_attribute_value/export", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/import-template", "erp_cloud_erp_product_attribute_value:list");
        m.put("GET /erp_product_attribute_value/import/failed", "erp_cloud_erp_product_attribute_value:list");
        m.put("POST /erp_product_attribute_value", "erp_cloud_erp_product_attribute_value:add");
        m.put("PUT /erp_product_attribute_value", "erp_cloud_erp_product_attribute_value:edit");
        m.put("POST /erp_product_attribute_value/import", "erp_cloud_erp_product_attribute_value:add");
        m.put("POST /erp_product_attribute_value/save-with-children", "erp_cloud_erp_product_attribute_value:edit");
        m.put("DELETE /erp_product_attribute_value/{id}", "erp_cloud_erp_product_attribute_value:remove");
        return m;
    }
}

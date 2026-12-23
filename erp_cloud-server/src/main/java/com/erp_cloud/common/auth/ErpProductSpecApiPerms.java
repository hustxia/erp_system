package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductSpec 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_spec:*）。
 */
@Component
public class ErpProductSpecApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_spec/page", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/tree", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/options", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/bind-values", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/{id}", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/{id}/with-children", "erp_cloud_erp_product_spec:list");
        m.put("POST /erp_product_spec/export", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/import-template", "erp_cloud_erp_product_spec:list");
        m.put("GET /erp_product_spec/import/failed", "erp_cloud_erp_product_spec:list");
        m.put("POST /erp_product_spec", "erp_cloud_erp_product_spec:add");
        m.put("PUT /erp_product_spec", "erp_cloud_erp_product_spec:edit");
        m.put("POST /erp_product_spec/import", "erp_cloud_erp_product_spec:add");
        m.put("POST /erp_product_spec/save-with-children", "erp_cloud_erp_product_spec:edit");
        m.put("DELETE /erp_product_spec/{id}", "erp_cloud_erp_product_spec:remove");
        return m;
    }
}

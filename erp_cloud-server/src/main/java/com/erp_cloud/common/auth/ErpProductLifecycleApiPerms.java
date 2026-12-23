package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductLifecycle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_lifecycle:*）。
 */
@Component
public class ErpProductLifecycleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_lifecycle/page", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/tree", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/options", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/bind-values", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/{id}", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/{id}/with-children", "erp_cloud_erp_product_lifecycle:list");
        m.put("POST /erp_product_lifecycle/export", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/import-template", "erp_cloud_erp_product_lifecycle:list");
        m.put("GET /erp_product_lifecycle/import/failed", "erp_cloud_erp_product_lifecycle:list");
        m.put("POST /erp_product_lifecycle", "erp_cloud_erp_product_lifecycle:add");
        m.put("PUT /erp_product_lifecycle", "erp_cloud_erp_product_lifecycle:edit");
        m.put("POST /erp_product_lifecycle/import", "erp_cloud_erp_product_lifecycle:add");
        m.put("POST /erp_product_lifecycle/save-with-children", "erp_cloud_erp_product_lifecycle:edit");
        m.put("DELETE /erp_product_lifecycle/{id}", "erp_cloud_erp_product_lifecycle:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerAr 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_ar:*）。
 */
@Component
public class ErpCustomerArApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_ar/page", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/tree", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/options", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/bind-values", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/{id}", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/{id}/with-children", "erp_cloud_erp_customer_ar:list");
        m.put("POST /erp_customer_ar/export", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/import-template", "erp_cloud_erp_customer_ar:list");
        m.put("GET /erp_customer_ar/import/failed", "erp_cloud_erp_customer_ar:list");
        m.put("POST /erp_customer_ar", "erp_cloud_erp_customer_ar:add");
        m.put("PUT /erp_customer_ar", "erp_cloud_erp_customer_ar:edit");
        m.put("POST /erp_customer_ar/import", "erp_cloud_erp_customer_ar:add");
        m.put("POST /erp_customer_ar/save-with-children", "erp_cloud_erp_customer_ar:edit");
        m.put("DELETE /erp_customer_ar/{id}", "erp_cloud_erp_customer_ar:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerTax 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_tax:*）。
 */
@Component
public class ErpCustomerTaxApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_tax/page", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/tree", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/options", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/bind-values", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/{id}", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/{id}/with-children", "erp_cloud_erp_customer_tax:list");
        m.put("POST /erp_customer_tax/export", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/import-template", "erp_cloud_erp_customer_tax:list");
        m.put("GET /erp_customer_tax/import/failed", "erp_cloud_erp_customer_tax:list");
        m.put("POST /erp_customer_tax", "erp_cloud_erp_customer_tax:add");
        m.put("PUT /erp_customer_tax", "erp_cloud_erp_customer_tax:edit");
        m.put("POST /erp_customer_tax/import", "erp_cloud_erp_customer_tax:add");
        m.put("POST /erp_customer_tax/save-with-children", "erp_cloud_erp_customer_tax:edit");
        m.put("DELETE /erp_customer_tax/{id}", "erp_cloud_erp_customer_tax:remove");
        return m;
    }
}

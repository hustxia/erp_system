package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoCustomerPrice 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_customer_price:*）。
 */
@Component
public class ErpSoCustomerPriceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_customer_price/page", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/tree", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/options", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/bind-values", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/{id}", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/{id}/with-children", "erp_cloud_erp_so_customer_price:list");
        m.put("POST /erp_so_customer_price/export", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/import-template", "erp_cloud_erp_so_customer_price:list");
        m.put("GET /erp_so_customer_price/import/failed", "erp_cloud_erp_so_customer_price:list");
        m.put("POST /erp_so_customer_price", "erp_cloud_erp_so_customer_price:add");
        m.put("PUT /erp_so_customer_price", "erp_cloud_erp_so_customer_price:edit");
        m.put("POST /erp_so_customer_price/import", "erp_cloud_erp_so_customer_price:add");
        m.put("POST /erp_so_customer_price/save-with-children", "erp_cloud_erp_so_customer_price:edit");
        m.put("DELETE /erp_so_customer_price/{id}", "erp_cloud_erp_so_customer_price:remove");
        return m;
    }
}

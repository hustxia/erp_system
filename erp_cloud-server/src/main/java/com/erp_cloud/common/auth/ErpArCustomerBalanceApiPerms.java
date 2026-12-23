package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArCustomerBalance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_customer_balance:*）。
 */
@Component
public class ErpArCustomerBalanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_customer_balance/page", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/tree", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/options", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/bind-values", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/{id}", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/{id}/with-children", "erp_cloud_erp_ar_customer_balance:list");
        m.put("POST /erp_ar_customer_balance/export", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/import-template", "erp_cloud_erp_ar_customer_balance:list");
        m.put("GET /erp_ar_customer_balance/import/failed", "erp_cloud_erp_ar_customer_balance:list");
        m.put("POST /erp_ar_customer_balance", "erp_cloud_erp_ar_customer_balance:add");
        m.put("PUT /erp_ar_customer_balance", "erp_cloud_erp_ar_customer_balance:edit");
        m.put("POST /erp_ar_customer_balance/import", "erp_cloud_erp_ar_customer_balance:add");
        m.put("POST /erp_ar_customer_balance/save-with-children", "erp_cloud_erp_ar_customer_balance:edit");
        m.put("DELETE /erp_ar_customer_balance/{id}", "erp_cloud_erp_ar_customer_balance:remove");
        return m;
    }
}

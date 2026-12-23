package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerCreditLimit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_credit_limit:*）。
 */
@Component
public class ErpCustomerCreditLimitApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_credit_limit/page", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/tree", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/options", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/bind-values", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/{id}", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/{id}/with-children", "erp_cloud_erp_customer_credit_limit:list");
        m.put("POST /erp_customer_credit_limit/export", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/import-template", "erp_cloud_erp_customer_credit_limit:list");
        m.put("GET /erp_customer_credit_limit/import/failed", "erp_cloud_erp_customer_credit_limit:list");
        m.put("POST /erp_customer_credit_limit", "erp_cloud_erp_customer_credit_limit:add");
        m.put("PUT /erp_customer_credit_limit", "erp_cloud_erp_customer_credit_limit:edit");
        m.put("POST /erp_customer_credit_limit/import", "erp_cloud_erp_customer_credit_limit:add");
        m.put("POST /erp_customer_credit_limit/save-with-children", "erp_cloud_erp_customer_credit_limit:edit");
        m.put("DELETE /erp_customer_credit_limit/{id}", "erp_cloud_erp_customer_credit_limit:remove");
        return m;
    }
}

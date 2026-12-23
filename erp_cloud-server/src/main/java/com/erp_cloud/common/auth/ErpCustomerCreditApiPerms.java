package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerCredit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_credit:*）。
 */
@Component
public class ErpCustomerCreditApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_credit/page", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/tree", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/options", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/bind-values", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/{id}", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/{id}/with-children", "erp_cloud_erp_customer_credit:list");
        m.put("POST /erp_customer_credit/export", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/import-template", "erp_cloud_erp_customer_credit:list");
        m.put("GET /erp_customer_credit/import/failed", "erp_cloud_erp_customer_credit:list");
        m.put("POST /erp_customer_credit", "erp_cloud_erp_customer_credit:add");
        m.put("PUT /erp_customer_credit", "erp_cloud_erp_customer_credit:edit");
        m.put("POST /erp_customer_credit/import", "erp_cloud_erp_customer_credit:add");
        m.put("POST /erp_customer_credit/save-with-children", "erp_cloud_erp_customer_credit:edit");
        m.put("DELETE /erp_customer_credit/{id}", "erp_cloud_erp_customer_credit:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerChange 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_change:*）。
 */
@Component
public class ErpCustomerChangeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_change/page", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/tree", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/options", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/bind-values", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/{id}", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/{id}/with-children", "erp_cloud_erp_customer_change:list");
        m.put("POST /erp_customer_change/export", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/import-template", "erp_cloud_erp_customer_change:list");
        m.put("GET /erp_customer_change/import/failed", "erp_cloud_erp_customer_change:list");
        m.put("POST /erp_customer_change", "erp_cloud_erp_customer_change:add");
        m.put("PUT /erp_customer_change", "erp_cloud_erp_customer_change:edit");
        m.put("POST /erp_customer_change/import", "erp_cloud_erp_customer_change:add");
        m.put("POST /erp_customer_change/save-with-children", "erp_cloud_erp_customer_change:edit");
        m.put("DELETE /erp_customer_change/{id}", "erp_cloud_erp_customer_change:remove");
        return m;
    }
}

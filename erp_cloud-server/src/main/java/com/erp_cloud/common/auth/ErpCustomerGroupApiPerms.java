package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerGroup 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_group:*）。
 */
@Component
public class ErpCustomerGroupApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_group/page", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/tree", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/options", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/bind-values", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/{id}", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/{id}/with-children", "erp_cloud_erp_customer_group:list");
        m.put("POST /erp_customer_group/export", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/import-template", "erp_cloud_erp_customer_group:list");
        m.put("GET /erp_customer_group/import/failed", "erp_cloud_erp_customer_group:list");
        m.put("POST /erp_customer_group", "erp_cloud_erp_customer_group:add");
        m.put("PUT /erp_customer_group", "erp_cloud_erp_customer_group:edit");
        m.put("POST /erp_customer_group/import", "erp_cloud_erp_customer_group:add");
        m.put("POST /erp_customer_group/save-with-children", "erp_cloud_erp_customer_group:edit");
        m.put("DELETE /erp_customer_group/{id}", "erp_cloud_erp_customer_group:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerWhitelist 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_whitelist:*）。
 */
@Component
public class ErpCustomerWhitelistApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_whitelist/page", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/tree", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/options", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/bind-values", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/{id}", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/{id}/with-children", "erp_cloud_erp_customer_whitelist:list");
        m.put("POST /erp_customer_whitelist/export", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/import-template", "erp_cloud_erp_customer_whitelist:list");
        m.put("GET /erp_customer_whitelist/import/failed", "erp_cloud_erp_customer_whitelist:list");
        m.put("POST /erp_customer_whitelist", "erp_cloud_erp_customer_whitelist:add");
        m.put("PUT /erp_customer_whitelist", "erp_cloud_erp_customer_whitelist:edit");
        m.put("POST /erp_customer_whitelist/import", "erp_cloud_erp_customer_whitelist:add");
        m.put("POST /erp_customer_whitelist/save-with-children", "erp_cloud_erp_customer_whitelist:edit");
        m.put("DELETE /erp_customer_whitelist/{id}", "erp_cloud_erp_customer_whitelist:remove");
        return m;
    }
}

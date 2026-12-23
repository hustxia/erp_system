package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerBlacklist 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_blacklist:*）。
 */
@Component
public class ErpCustomerBlacklistApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_blacklist/page", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/tree", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/options", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/bind-values", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/{id}", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/{id}/with-children", "erp_cloud_erp_customer_blacklist:list");
        m.put("POST /erp_customer_blacklist/export", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/import-template", "erp_cloud_erp_customer_blacklist:list");
        m.put("GET /erp_customer_blacklist/import/failed", "erp_cloud_erp_customer_blacklist:list");
        m.put("POST /erp_customer_blacklist", "erp_cloud_erp_customer_blacklist:add");
        m.put("PUT /erp_customer_blacklist", "erp_cloud_erp_customer_blacklist:edit");
        m.put("POST /erp_customer_blacklist/import", "erp_cloud_erp_customer_blacklist:add");
        m.put("POST /erp_customer_blacklist/save-with-children", "erp_cloud_erp_customer_blacklist:edit");
        m.put("DELETE /erp_customer_blacklist/{id}", "erp_cloud_erp_customer_blacklist:remove");
        return m;
    }
}

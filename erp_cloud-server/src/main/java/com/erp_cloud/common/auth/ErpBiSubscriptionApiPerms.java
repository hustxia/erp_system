package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiSubscription 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_subscription:*）。
 */
@Component
public class ErpBiSubscriptionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_subscription/page", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/tree", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/options", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/bind-values", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/{id}", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/{id}/with-children", "erp_cloud_erp_bi_subscription:list");
        m.put("POST /erp_bi_subscription/export", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/import-template", "erp_cloud_erp_bi_subscription:list");
        m.put("GET /erp_bi_subscription/import/failed", "erp_cloud_erp_bi_subscription:list");
        m.put("POST /erp_bi_subscription", "erp_cloud_erp_bi_subscription:add");
        m.put("PUT /erp_bi_subscription", "erp_cloud_erp_bi_subscription:edit");
        m.put("POST /erp_bi_subscription/import", "erp_cloud_erp_bi_subscription:add");
        m.put("POST /erp_bi_subscription/save-with-children", "erp_cloud_erp_bi_subscription:edit");
        m.put("DELETE /erp_bi_subscription/{id}", "erp_cloud_erp_bi_subscription:remove");
        return m;
    }
}

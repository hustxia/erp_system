package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpToolingUsage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tooling_usage:*）。
 */
@Component
public class ErpToolingUsageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tooling_usage/page", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/tree", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/options", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/bind-values", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/{id}", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/{id}/with-children", "erp_cloud_erp_tooling_usage:list");
        m.put("POST /erp_tooling_usage/export", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/import-template", "erp_cloud_erp_tooling_usage:list");
        m.put("GET /erp_tooling_usage/import/failed", "erp_cloud_erp_tooling_usage:list");
        m.put("POST /erp_tooling_usage", "erp_cloud_erp_tooling_usage:add");
        m.put("PUT /erp_tooling_usage", "erp_cloud_erp_tooling_usage:edit");
        m.put("POST /erp_tooling_usage/import", "erp_cloud_erp_tooling_usage:add");
        m.put("POST /erp_tooling_usage/save-with-children", "erp_cloud_erp_tooling_usage:edit");
        m.put("DELETE /erp_tooling_usage/{id}", "erp_cloud_erp_tooling_usage:remove");
        return m;
    }
}

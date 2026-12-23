package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiQuery 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_query:*）。
 */
@Component
public class ErpBiQueryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_query/page", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/tree", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/options", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/bind-values", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/{id}", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/{id}/with-children", "erp_cloud_erp_bi_query:list");
        m.put("POST /erp_bi_query/export", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/import-template", "erp_cloud_erp_bi_query:list");
        m.put("GET /erp_bi_query/import/failed", "erp_cloud_erp_bi_query:list");
        m.put("POST /erp_bi_query", "erp_cloud_erp_bi_query:add");
        m.put("PUT /erp_bi_query", "erp_cloud_erp_bi_query:edit");
        m.put("POST /erp_bi_query/import", "erp_cloud_erp_bi_query:add");
        m.put("POST /erp_bi_query/save-with-children", "erp_cloud_erp_bi_query:edit");
        m.put("DELETE /erp_bi_query/{id}", "erp_cloud_erp_bi_query:remove");
        return m;
    }
}

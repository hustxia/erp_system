package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiFilter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_filter:*）。
 */
@Component
public class ErpBiFilterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_filter/page", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/tree", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/options", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/bind-values", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/{id}", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/{id}/with-children", "erp_cloud_erp_bi_filter:list");
        m.put("POST /erp_bi_filter/export", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/import-template", "erp_cloud_erp_bi_filter:list");
        m.put("GET /erp_bi_filter/import/failed", "erp_cloud_erp_bi_filter:list");
        m.put("POST /erp_bi_filter", "erp_cloud_erp_bi_filter:add");
        m.put("PUT /erp_bi_filter", "erp_cloud_erp_bi_filter:edit");
        m.put("POST /erp_bi_filter/import", "erp_cloud_erp_bi_filter:add");
        m.put("POST /erp_bi_filter/save-with-children", "erp_cloud_erp_bi_filter:edit");
        m.put("DELETE /erp_bi_filter/{id}", "erp_cloud_erp_bi_filter:remove");
        return m;
    }
}

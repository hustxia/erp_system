package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiRanking 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_ranking:*）。
 */
@Component
public class ErpBiRankingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_ranking/page", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/tree", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/options", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/bind-values", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/{id}", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/{id}/with-children", "erp_cloud_erp_bi_ranking:list");
        m.put("POST /erp_bi_ranking/export", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/import-template", "erp_cloud_erp_bi_ranking:list");
        m.put("GET /erp_bi_ranking/import/failed", "erp_cloud_erp_bi_ranking:list");
        m.put("POST /erp_bi_ranking", "erp_cloud_erp_bi_ranking:add");
        m.put("PUT /erp_bi_ranking", "erp_cloud_erp_bi_ranking:edit");
        m.put("POST /erp_bi_ranking/import", "erp_cloud_erp_bi_ranking:add");
        m.put("POST /erp_bi_ranking/save-with-children", "erp_cloud_erp_bi_ranking:edit");
        m.put("DELETE /erp_bi_ranking/{id}", "erp_cloud_erp_bi_ranking:remove");
        return m;
    }
}

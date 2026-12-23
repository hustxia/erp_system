package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiFavorite 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_favorite:*）。
 */
@Component
public class ErpBiFavoriteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_favorite/page", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/tree", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/options", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/bind-values", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/{id}", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/{id}/with-children", "erp_cloud_erp_bi_favorite:list");
        m.put("POST /erp_bi_favorite/export", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/import-template", "erp_cloud_erp_bi_favorite:list");
        m.put("GET /erp_bi_favorite/import/failed", "erp_cloud_erp_bi_favorite:list");
        m.put("POST /erp_bi_favorite", "erp_cloud_erp_bi_favorite:add");
        m.put("PUT /erp_bi_favorite", "erp_cloud_erp_bi_favorite:edit");
        m.put("POST /erp_bi_favorite/import", "erp_cloud_erp_bi_favorite:add");
        m.put("POST /erp_bi_favorite/save-with-children", "erp_cloud_erp_bi_favorite:edit");
        m.put("DELETE /erp_bi_favorite/{id}", "erp_cloud_erp_bi_favorite:remove");
        return m;
    }
}

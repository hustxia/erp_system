package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiTrend 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_trend:*）。
 */
@Component
public class ErpBiTrendApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_trend/page", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/tree", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/options", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/bind-values", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/{id}", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/{id}/with-children", "erp_cloud_erp_bi_trend:list");
        m.put("POST /erp_bi_trend/export", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/import-template", "erp_cloud_erp_bi_trend:list");
        m.put("GET /erp_bi_trend/import/failed", "erp_cloud_erp_bi_trend:list");
        m.put("POST /erp_bi_trend", "erp_cloud_erp_bi_trend:add");
        m.put("PUT /erp_bi_trend", "erp_cloud_erp_bi_trend:edit");
        m.put("POST /erp_bi_trend/import", "erp_cloud_erp_bi_trend:add");
        m.put("POST /erp_bi_trend/save-with-children", "erp_cloud_erp_bi_trend:edit");
        m.put("DELETE /erp_bi_trend/{id}", "erp_cloud_erp_bi_trend:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiMetric 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_metric:*）。
 */
@Component
public class ErpBiMetricApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_metric/page", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/tree", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/options", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/bind-values", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/{id}", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/{id}/with-children", "erp_cloud_erp_bi_metric:list");
        m.put("POST /erp_bi_metric/export", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/import-template", "erp_cloud_erp_bi_metric:list");
        m.put("GET /erp_bi_metric/import/failed", "erp_cloud_erp_bi_metric:list");
        m.put("POST /erp_bi_metric", "erp_cloud_erp_bi_metric:add");
        m.put("PUT /erp_bi_metric", "erp_cloud_erp_bi_metric:edit");
        m.put("POST /erp_bi_metric/import", "erp_cloud_erp_bi_metric:add");
        m.put("POST /erp_bi_metric/save-with-children", "erp_cloud_erp_bi_metric:edit");
        m.put("DELETE /erp_bi_metric/{id}", "erp_cloud_erp_bi_metric:remove");
        return m;
    }
}

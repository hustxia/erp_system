package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiCustomerAnalysis 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_customer_analysis:*）。
 */
@Component
public class ErpBiCustomerAnalysisApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_customer_analysis/page", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/tree", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/options", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/bind-values", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/{id}", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/{id}/with-children", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("POST /erp_bi_customer_analysis/export", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/import-template", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("GET /erp_bi_customer_analysis/import/failed", "erp_cloud_erp_bi_customer_analysis:list");
        m.put("POST /erp_bi_customer_analysis", "erp_cloud_erp_bi_customer_analysis:add");
        m.put("PUT /erp_bi_customer_analysis", "erp_cloud_erp_bi_customer_analysis:edit");
        m.put("POST /erp_bi_customer_analysis/import", "erp_cloud_erp_bi_customer_analysis:add");
        m.put("POST /erp_bi_customer_analysis/save-with-children", "erp_cloud_erp_bi_customer_analysis:edit");
        m.put("DELETE /erp_bi_customer_analysis/{id}", "erp_cloud_erp_bi_customer_analysis:remove");
        return m;
    }
}

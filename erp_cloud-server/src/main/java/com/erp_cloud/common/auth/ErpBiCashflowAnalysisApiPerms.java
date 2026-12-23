package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiCashflowAnalysis 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_cashflow_analysis:*）。
 */
@Component
public class ErpBiCashflowAnalysisApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_cashflow_analysis/page", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/tree", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/options", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/bind-values", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/{id}", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/{id}/with-children", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("POST /erp_bi_cashflow_analysis/export", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/import-template", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("GET /erp_bi_cashflow_analysis/import/failed", "erp_cloud_erp_bi_cashflow_analysis:list");
        m.put("POST /erp_bi_cashflow_analysis", "erp_cloud_erp_bi_cashflow_analysis:add");
        m.put("PUT /erp_bi_cashflow_analysis", "erp_cloud_erp_bi_cashflow_analysis:edit");
        m.put("POST /erp_bi_cashflow_analysis/import", "erp_cloud_erp_bi_cashflow_analysis:add");
        m.put("POST /erp_bi_cashflow_analysis/save-with-children", "erp_cloud_erp_bi_cashflow_analysis:edit");
        m.put("DELETE /erp_bi_cashflow_analysis/{id}", "erp_cloud_erp_bi_cashflow_analysis:remove");
        return m;
    }
}

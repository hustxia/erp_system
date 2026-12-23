package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiKpiSnapshot 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_kpi_snapshot:*）。
 */
@Component
public class ErpBiKpiSnapshotApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_kpi_snapshot/page", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/tree", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/options", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/bind-values", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/{id}", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/{id}/with-children", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("POST /erp_bi_kpi_snapshot/export", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/import-template", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("GET /erp_bi_kpi_snapshot/import/failed", "erp_cloud_erp_bi_kpi_snapshot:list");
        m.put("POST /erp_bi_kpi_snapshot", "erp_cloud_erp_bi_kpi_snapshot:add");
        m.put("PUT /erp_bi_kpi_snapshot", "erp_cloud_erp_bi_kpi_snapshot:edit");
        m.put("POST /erp_bi_kpi_snapshot/import", "erp_cloud_erp_bi_kpi_snapshot:add");
        m.put("POST /erp_bi_kpi_snapshot/save-with-children", "erp_cloud_erp_bi_kpi_snapshot:edit");
        m.put("DELETE /erp_bi_kpi_snapshot/{id}", "erp_cloud_erp_bi_kpi_snapshot:remove");
        return m;
    }
}

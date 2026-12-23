package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiExport 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_export:*）。
 */
@Component
public class ErpBiExportApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_export/page", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/tree", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/options", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/bind-values", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/{id}", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/{id}/with-children", "erp_cloud_erp_bi_export:list");
        m.put("POST /erp_bi_export/export", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/import-template", "erp_cloud_erp_bi_export:list");
        m.put("GET /erp_bi_export/import/failed", "erp_cloud_erp_bi_export:list");
        m.put("POST /erp_bi_export", "erp_cloud_erp_bi_export:add");
        m.put("PUT /erp_bi_export", "erp_cloud_erp_bi_export:edit");
        m.put("POST /erp_bi_export/import", "erp_cloud_erp_bi_export:add");
        m.put("POST /erp_bi_export/save-with-children", "erp_cloud_erp_bi_export:edit");
        m.put("DELETE /erp_bi_export/{id}", "erp_cloud_erp_bi_export:remove");
        return m;
    }
}

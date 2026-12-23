package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArExport 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_export:*）。
 */
@Component
public class ErpArExportApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_export/page", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/tree", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/options", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/bind-values", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/{id}", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/{id}/with-children", "erp_cloud_erp_ar_export:list");
        m.put("POST /erp_ar_export/export", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/import-template", "erp_cloud_erp_ar_export:list");
        m.put("GET /erp_ar_export/import/failed", "erp_cloud_erp_ar_export:list");
        m.put("POST /erp_ar_export", "erp_cloud_erp_ar_export:add");
        m.put("PUT /erp_ar_export", "erp_cloud_erp_ar_export:edit");
        m.put("POST /erp_ar_export/import", "erp_cloud_erp_ar_export:add");
        m.put("POST /erp_ar_export/save-with-children", "erp_cloud_erp_ar_export:edit");
        m.put("DELETE /erp_ar_export/{id}", "erp_cloud_erp_ar_export:remove");
        return m;
    }
}

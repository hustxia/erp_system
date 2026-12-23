package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmImport 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_import:*）。
 */
@Component
public class ErpCrmImportApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_import/page", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/tree", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/options", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/bind-values", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/{id}", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/{id}/with-children", "erp_cloud_erp_crm_import:list");
        m.put("POST /erp_crm_import/export", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/import-template", "erp_cloud_erp_crm_import:list");
        m.put("GET /erp_crm_import/import/failed", "erp_cloud_erp_crm_import:list");
        m.put("POST /erp_crm_import", "erp_cloud_erp_crm_import:add");
        m.put("PUT /erp_crm_import", "erp_cloud_erp_crm_import:edit");
        m.put("POST /erp_crm_import/import", "erp_cloud_erp_crm_import:add");
        m.put("POST /erp_crm_import/save-with-children", "erp_cloud_erp_crm_import:edit");
        m.put("DELETE /erp_crm_import/{id}", "erp_cloud_erp_crm_import:remove");
        return m;
    }
}

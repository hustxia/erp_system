package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmArchive 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_archive:*）。
 */
@Component
public class ErpCrmArchiveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_archive/page", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/tree", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/options", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/bind-values", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/{id}", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/{id}/with-children", "erp_cloud_erp_crm_archive:list");
        m.put("POST /erp_crm_archive/export", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/import-template", "erp_cloud_erp_crm_archive:list");
        m.put("GET /erp_crm_archive/import/failed", "erp_cloud_erp_crm_archive:list");
        m.put("POST /erp_crm_archive", "erp_cloud_erp_crm_archive:add");
        m.put("PUT /erp_crm_archive", "erp_cloud_erp_crm_archive:edit");
        m.put("POST /erp_crm_archive/import", "erp_cloud_erp_crm_archive:add");
        m.put("POST /erp_crm_archive/save-with-children", "erp_cloud_erp_crm_archive:edit");
        m.put("DELETE /erp_crm_archive/{id}", "erp_cloud_erp_crm_archive:remove");
        return m;
    }
}

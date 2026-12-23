package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmSource 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_source:*）。
 */
@Component
public class ErpCrmSourceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_source/page", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/tree", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/options", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/bind-values", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/{id}", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/{id}/with-children", "erp_cloud_erp_crm_source:list");
        m.put("POST /erp_crm_source/export", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/import-template", "erp_cloud_erp_crm_source:list");
        m.put("GET /erp_crm_source/import/failed", "erp_cloud_erp_crm_source:list");
        m.put("POST /erp_crm_source", "erp_cloud_erp_crm_source:add");
        m.put("PUT /erp_crm_source", "erp_cloud_erp_crm_source:edit");
        m.put("POST /erp_crm_source/import", "erp_cloud_erp_crm_source:add");
        m.put("POST /erp_crm_source/save-with-children", "erp_cloud_erp_crm_source:edit");
        m.put("DELETE /erp_crm_source/{id}", "erp_cloud_erp_crm_source:remove");
        return m;
    }
}

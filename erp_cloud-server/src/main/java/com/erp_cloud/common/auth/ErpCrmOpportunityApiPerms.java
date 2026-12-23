package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmOpportunity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_opportunity:*）。
 */
@Component
public class ErpCrmOpportunityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_opportunity/page", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/tree", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/options", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/bind-values", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/{id}", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/{id}/with-children", "erp_cloud_erp_crm_opportunity:list");
        m.put("POST /erp_crm_opportunity/export", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/import-template", "erp_cloud_erp_crm_opportunity:list");
        m.put("GET /erp_crm_opportunity/import/failed", "erp_cloud_erp_crm_opportunity:list");
        m.put("POST /erp_crm_opportunity", "erp_cloud_erp_crm_opportunity:add");
        m.put("PUT /erp_crm_opportunity", "erp_cloud_erp_crm_opportunity:edit");
        m.put("POST /erp_crm_opportunity/import", "erp_cloud_erp_crm_opportunity:add");
        m.put("POST /erp_crm_opportunity/save-with-children", "erp_cloud_erp_crm_opportunity:edit");
        m.put("DELETE /erp_crm_opportunity/{id}", "erp_cloud_erp_crm_opportunity:remove");
        return m;
    }
}

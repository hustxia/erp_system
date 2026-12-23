package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmLead 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_lead:*）。
 */
@Component
public class ErpCrmLeadApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_lead/page", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/tree", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/options", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/bind-values", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/{id}", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/{id}/with-children", "erp_cloud_erp_crm_lead:list");
        m.put("POST /erp_crm_lead/export", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/import-template", "erp_cloud_erp_crm_lead:list");
        m.put("GET /erp_crm_lead/import/failed", "erp_cloud_erp_crm_lead:list");
        m.put("POST /erp_crm_lead", "erp_cloud_erp_crm_lead:add");
        m.put("PUT /erp_crm_lead", "erp_cloud_erp_crm_lead:edit");
        m.put("POST /erp_crm_lead/import", "erp_cloud_erp_crm_lead:add");
        m.put("POST /erp_crm_lead/save-with-children", "erp_cloud_erp_crm_lead:edit");
        m.put("DELETE /erp_crm_lead/{id}", "erp_cloud_erp_crm_lead:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmLeadAssign 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_lead_assign:*）。
 */
@Component
public class ErpCrmLeadAssignApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_lead_assign/page", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/tree", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/options", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/bind-values", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/{id}", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/{id}/with-children", "erp_cloud_erp_crm_lead_assign:list");
        m.put("POST /erp_crm_lead_assign/export", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/import-template", "erp_cloud_erp_crm_lead_assign:list");
        m.put("GET /erp_crm_lead_assign/import/failed", "erp_cloud_erp_crm_lead_assign:list");
        m.put("POST /erp_crm_lead_assign", "erp_cloud_erp_crm_lead_assign:add");
        m.put("PUT /erp_crm_lead_assign", "erp_cloud_erp_crm_lead_assign:edit");
        m.put("POST /erp_crm_lead_assign/import", "erp_cloud_erp_crm_lead_assign:add");
        m.put("POST /erp_crm_lead_assign/save-with-children", "erp_cloud_erp_crm_lead_assign:edit");
        m.put("DELETE /erp_crm_lead_assign/{id}", "erp_cloud_erp_crm_lead_assign:remove");
        return m;
    }
}

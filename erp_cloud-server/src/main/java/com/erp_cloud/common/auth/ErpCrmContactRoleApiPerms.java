package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmContactRole 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_contact_role:*）。
 */
@Component
public class ErpCrmContactRoleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_contact_role/page", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/tree", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/options", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/bind-values", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/{id}", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/{id}/with-children", "erp_cloud_erp_crm_contact_role:list");
        m.put("POST /erp_crm_contact_role/export", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/import-template", "erp_cloud_erp_crm_contact_role:list");
        m.put("GET /erp_crm_contact_role/import/failed", "erp_cloud_erp_crm_contact_role:list");
        m.put("POST /erp_crm_contact_role", "erp_cloud_erp_crm_contact_role:add");
        m.put("PUT /erp_crm_contact_role", "erp_cloud_erp_crm_contact_role:edit");
        m.put("POST /erp_crm_contact_role/import", "erp_cloud_erp_crm_contact_role:add");
        m.put("POST /erp_crm_contact_role/save-with-children", "erp_cloud_erp_crm_contact_role:edit");
        m.put("DELETE /erp_crm_contact_role/{id}", "erp_cloud_erp_crm_contact_role:remove");
        return m;
    }
}

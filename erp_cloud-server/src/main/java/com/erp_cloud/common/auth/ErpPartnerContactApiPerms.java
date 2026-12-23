package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPartnerContact 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_partner_contact:*）。
 */
@Component
public class ErpPartnerContactApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_partner_contact/page", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/tree", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/options", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/bind-values", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/{id}", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/{id}/with-children", "erp_cloud_erp_partner_contact:list");
        m.put("POST /erp_partner_contact/export", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/import-template", "erp_cloud_erp_partner_contact:list");
        m.put("GET /erp_partner_contact/import/failed", "erp_cloud_erp_partner_contact:list");
        m.put("POST /erp_partner_contact", "erp_cloud_erp_partner_contact:add");
        m.put("PUT /erp_partner_contact", "erp_cloud_erp_partner_contact:edit");
        m.put("POST /erp_partner_contact/import", "erp_cloud_erp_partner_contact:add");
        m.put("POST /erp_partner_contact/save-with-children", "erp_cloud_erp_partner_contact:edit");
        m.put("DELETE /erp_partner_contact/{id}", "erp_cloud_erp_partner_contact:remove");
        return m;
    }
}

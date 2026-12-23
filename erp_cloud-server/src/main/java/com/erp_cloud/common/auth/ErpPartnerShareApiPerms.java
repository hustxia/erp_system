package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPartnerShare 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_partner_share:*）。
 */
@Component
public class ErpPartnerShareApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_partner_share/page", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/tree", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/options", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/bind-values", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/{id}", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/{id}/with-children", "erp_cloud_erp_partner_share:list");
        m.put("POST /erp_partner_share/export", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/import-template", "erp_cloud_erp_partner_share:list");
        m.put("GET /erp_partner_share/import/failed", "erp_cloud_erp_partner_share:list");
        m.put("POST /erp_partner_share", "erp_cloud_erp_partner_share:add");
        m.put("PUT /erp_partner_share", "erp_cloud_erp_partner_share:edit");
        m.put("POST /erp_partner_share/import", "erp_cloud_erp_partner_share:add");
        m.put("POST /erp_partner_share/save-with-children", "erp_cloud_erp_partner_share:edit");
        m.put("DELETE /erp_partner_share/{id}", "erp_cloud_erp_partner_share:remove");
        return m;
    }
}

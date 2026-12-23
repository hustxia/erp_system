package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPartnerAgreement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_partner_agreement:*）。
 */
@Component
public class ErpPartnerAgreementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_partner_agreement/page", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/tree", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/options", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/bind-values", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/{id}", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/{id}/with-children", "erp_cloud_erp_partner_agreement:list");
        m.put("POST /erp_partner_agreement/export", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/import-template", "erp_cloud_erp_partner_agreement:list");
        m.put("GET /erp_partner_agreement/import/failed", "erp_cloud_erp_partner_agreement:list");
        m.put("POST /erp_partner_agreement", "erp_cloud_erp_partner_agreement:add");
        m.put("PUT /erp_partner_agreement", "erp_cloud_erp_partner_agreement:edit");
        m.put("POST /erp_partner_agreement/import", "erp_cloud_erp_partner_agreement:add");
        m.put("POST /erp_partner_agreement/save-with-children", "erp_cloud_erp_partner_agreement:edit");
        m.put("DELETE /erp_partner_agreement/{id}", "erp_cloud_erp_partner_agreement:remove");
        return m;
    }
}

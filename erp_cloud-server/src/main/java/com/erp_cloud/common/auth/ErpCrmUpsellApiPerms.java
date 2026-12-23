package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmUpsell 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_upsell:*）。
 */
@Component
public class ErpCrmUpsellApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_upsell/page", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/tree", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/options", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/bind-values", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/{id}", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/{id}/with-children", "erp_cloud_erp_crm_upsell:list");
        m.put("POST /erp_crm_upsell/export", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/import-template", "erp_cloud_erp_crm_upsell:list");
        m.put("GET /erp_crm_upsell/import/failed", "erp_cloud_erp_crm_upsell:list");
        m.put("POST /erp_crm_upsell", "erp_cloud_erp_crm_upsell:add");
        m.put("PUT /erp_crm_upsell", "erp_cloud_erp_crm_upsell:edit");
        m.put("POST /erp_crm_upsell/import", "erp_cloud_erp_crm_upsell:add");
        m.put("POST /erp_crm_upsell/save-with-children", "erp_cloud_erp_crm_upsell:edit");
        m.put("DELETE /erp_crm_upsell/{id}", "erp_cloud_erp_crm_upsell:remove");
        return m;
    }
}

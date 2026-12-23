package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmCampaign 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_campaign:*）。
 */
@Component
public class ErpCrmCampaignApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_campaign/page", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/tree", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/options", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/bind-values", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/{id}", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/{id}/with-children", "erp_cloud_erp_crm_campaign:list");
        m.put("POST /erp_crm_campaign/export", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/import-template", "erp_cloud_erp_crm_campaign:list");
        m.put("GET /erp_crm_campaign/import/failed", "erp_cloud_erp_crm_campaign:list");
        m.put("POST /erp_crm_campaign", "erp_cloud_erp_crm_campaign:add");
        m.put("PUT /erp_crm_campaign", "erp_cloud_erp_crm_campaign:edit");
        m.put("POST /erp_crm_campaign/import", "erp_cloud_erp_crm_campaign:add");
        m.put("POST /erp_crm_campaign/save-with-children", "erp_cloud_erp_crm_campaign:edit");
        m.put("DELETE /erp_crm_campaign/{id}", "erp_cloud_erp_crm_campaign:remove");
        return m;
    }
}

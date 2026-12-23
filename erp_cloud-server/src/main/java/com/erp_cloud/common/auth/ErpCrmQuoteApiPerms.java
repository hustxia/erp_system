package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmQuote 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_quote:*）。
 */
@Component
public class ErpCrmQuoteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_quote/page", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/tree", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/options", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/bind-values", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/{id}", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/{id}/with-children", "erp_cloud_erp_crm_quote:list");
        m.put("POST /erp_crm_quote/export", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/import-template", "erp_cloud_erp_crm_quote:list");
        m.put("GET /erp_crm_quote/import/failed", "erp_cloud_erp_crm_quote:list");
        m.put("POST /erp_crm_quote", "erp_cloud_erp_crm_quote:add");
        m.put("PUT /erp_crm_quote", "erp_cloud_erp_crm_quote:edit");
        m.put("POST /erp_crm_quote/import", "erp_cloud_erp_crm_quote:add");
        m.put("POST /erp_crm_quote/save-with-children", "erp_cloud_erp_crm_quote:edit");
        m.put("DELETE /erp_crm_quote/{id}", "erp_cloud_erp_crm_quote:remove");
        return m;
    }
}

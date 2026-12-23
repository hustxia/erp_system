package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmRenewal 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_renewal:*）。
 */
@Component
public class ErpCrmRenewalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_renewal/page", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/tree", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/options", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/bind-values", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/{id}", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/{id}/with-children", "erp_cloud_erp_crm_renewal:list");
        m.put("POST /erp_crm_renewal/export", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/import-template", "erp_cloud_erp_crm_renewal:list");
        m.put("GET /erp_crm_renewal/import/failed", "erp_cloud_erp_crm_renewal:list");
        m.put("POST /erp_crm_renewal", "erp_cloud_erp_crm_renewal:add");
        m.put("PUT /erp_crm_renewal", "erp_cloud_erp_crm_renewal:edit");
        m.put("POST /erp_crm_renewal/import", "erp_cloud_erp_crm_renewal:add");
        m.put("POST /erp_crm_renewal/save-with-children", "erp_cloud_erp_crm_renewal:edit");
        m.put("DELETE /erp_crm_renewal/{id}", "erp_cloud_erp_crm_renewal:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmAccount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_account:*）。
 */
@Component
public class ErpCrmAccountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_account/page", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/tree", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/options", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/bind-values", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/{id}", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/{id}/with-children", "erp_cloud_erp_crm_account:list");
        m.put("POST /erp_crm_account/export", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/import-template", "erp_cloud_erp_crm_account:list");
        m.put("GET /erp_crm_account/import/failed", "erp_cloud_erp_crm_account:list");
        m.put("POST /erp_crm_account", "erp_cloud_erp_crm_account:add");
        m.put("PUT /erp_crm_account", "erp_cloud_erp_crm_account:edit");
        m.put("POST /erp_crm_account/import", "erp_cloud_erp_crm_account:add");
        m.put("POST /erp_crm_account/save-with-children", "erp_cloud_erp_crm_account:edit");
        m.put("DELETE /erp_crm_account/{id}", "erp_cloud_erp_crm_account:remove");
        return m;
    }
}

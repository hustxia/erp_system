package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmEmail 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_email:*）。
 */
@Component
public class ErpCrmEmailApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_email/page", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/tree", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/options", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/bind-values", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/{id}", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/{id}/with-children", "erp_cloud_erp_crm_email:list");
        m.put("POST /erp_crm_email/export", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/import-template", "erp_cloud_erp_crm_email:list");
        m.put("GET /erp_crm_email/import/failed", "erp_cloud_erp_crm_email:list");
        m.put("POST /erp_crm_email", "erp_cloud_erp_crm_email:add");
        m.put("PUT /erp_crm_email", "erp_cloud_erp_crm_email:edit");
        m.put("POST /erp_crm_email/import", "erp_cloud_erp_crm_email:add");
        m.put("POST /erp_crm_email/save-with-children", "erp_cloud_erp_crm_email:edit");
        m.put("DELETE /erp_crm_email/{id}", "erp_cloud_erp_crm_email:remove");
        return m;
    }
}

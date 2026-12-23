package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmSla 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_sla:*）。
 */
@Component
public class ErpCrmSlaApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_sla/page", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/tree", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/options", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/bind-values", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/{id}", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/{id}/with-children", "erp_cloud_erp_crm_sla:list");
        m.put("POST /erp_crm_sla/export", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/import-template", "erp_cloud_erp_crm_sla:list");
        m.put("GET /erp_crm_sla/import/failed", "erp_cloud_erp_crm_sla:list");
        m.put("POST /erp_crm_sla", "erp_cloud_erp_crm_sla:add");
        m.put("PUT /erp_crm_sla", "erp_cloud_erp_crm_sla:edit");
        m.put("POST /erp_crm_sla/import", "erp_cloud_erp_crm_sla:add");
        m.put("POST /erp_crm_sla/save-with-children", "erp_cloud_erp_crm_sla:edit");
        m.put("DELETE /erp_crm_sla/{id}", "erp_cloud_erp_crm_sla:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmService 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_service:*）。
 */
@Component
public class ErpCrmServiceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_service/page", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/tree", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/options", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/bind-values", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/{id}", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/{id}/with-children", "erp_cloud_erp_crm_service:list");
        m.put("POST /erp_crm_service/export", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/import-template", "erp_cloud_erp_crm_service:list");
        m.put("GET /erp_crm_service/import/failed", "erp_cloud_erp_crm_service:list");
        m.put("POST /erp_crm_service", "erp_cloud_erp_crm_service:add");
        m.put("PUT /erp_crm_service", "erp_cloud_erp_crm_service:edit");
        m.put("POST /erp_crm_service/import", "erp_cloud_erp_crm_service:add");
        m.put("POST /erp_crm_service/save-with-children", "erp_cloud_erp_crm_service:edit");
        m.put("DELETE /erp_crm_service/{id}", "erp_cloud_erp_crm_service:remove");
        return m;
    }
}

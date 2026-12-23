package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmVisit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_visit:*）。
 */
@Component
public class ErpCrmVisitApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_visit/page", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/tree", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/options", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/bind-values", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/{id}", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/{id}/with-children", "erp_cloud_erp_crm_visit:list");
        m.put("POST /erp_crm_visit/export", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/import-template", "erp_cloud_erp_crm_visit:list");
        m.put("GET /erp_crm_visit/import/failed", "erp_cloud_erp_crm_visit:list");
        m.put("POST /erp_crm_visit", "erp_cloud_erp_crm_visit:add");
        m.put("PUT /erp_crm_visit", "erp_cloud_erp_crm_visit:edit");
        m.put("POST /erp_crm_visit/import", "erp_cloud_erp_crm_visit:add");
        m.put("POST /erp_crm_visit/save-with-children", "erp_cloud_erp_crm_visit:edit");
        m.put("DELETE /erp_crm_visit/{id}", "erp_cloud_erp_crm_visit:remove");
        return m;
    }
}

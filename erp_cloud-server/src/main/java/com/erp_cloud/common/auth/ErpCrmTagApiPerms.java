package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmTag 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_tag:*）。
 */
@Component
public class ErpCrmTagApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_tag/page", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/tree", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/options", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/bind-values", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/{id}", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/{id}/with-children", "erp_cloud_erp_crm_tag:list");
        m.put("POST /erp_crm_tag/export", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/import-template", "erp_cloud_erp_crm_tag:list");
        m.put("GET /erp_crm_tag/import/failed", "erp_cloud_erp_crm_tag:list");
        m.put("POST /erp_crm_tag", "erp_cloud_erp_crm_tag:add");
        m.put("PUT /erp_crm_tag", "erp_cloud_erp_crm_tag:edit");
        m.put("POST /erp_crm_tag/import", "erp_cloud_erp_crm_tag:add");
        m.put("POST /erp_crm_tag/save-with-children", "erp_cloud_erp_crm_tag:edit");
        m.put("DELETE /erp_crm_tag/{id}", "erp_cloud_erp_crm_tag:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmTagRef 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_tag_ref:*）。
 */
@Component
public class ErpCrmTagRefApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_tag_ref/page", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/tree", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/options", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/bind-values", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/{id}", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/{id}/with-children", "erp_cloud_erp_crm_tag_ref:list");
        m.put("POST /erp_crm_tag_ref/export", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/import-template", "erp_cloud_erp_crm_tag_ref:list");
        m.put("GET /erp_crm_tag_ref/import/failed", "erp_cloud_erp_crm_tag_ref:list");
        m.put("POST /erp_crm_tag_ref", "erp_cloud_erp_crm_tag_ref:add");
        m.put("PUT /erp_crm_tag_ref", "erp_cloud_erp_crm_tag_ref:edit");
        m.put("POST /erp_crm_tag_ref/import", "erp_cloud_erp_crm_tag_ref:add");
        m.put("POST /erp_crm_tag_ref/save-with-children", "erp_cloud_erp_crm_tag_ref:edit");
        m.put("DELETE /erp_crm_tag_ref/{id}", "erp_cloud_erp_crm_tag_ref:remove");
        return m;
    }
}

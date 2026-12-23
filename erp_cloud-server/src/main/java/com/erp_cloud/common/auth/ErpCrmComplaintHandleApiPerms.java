package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmComplaintHandle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_complaint_handle:*）。
 */
@Component
public class ErpCrmComplaintHandleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_complaint_handle/page", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/tree", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/options", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/bind-values", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/{id}", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/{id}/with-children", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("POST /erp_crm_complaint_handle/export", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/import-template", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("GET /erp_crm_complaint_handle/import/failed", "erp_cloud_erp_crm_complaint_handle:list");
        m.put("POST /erp_crm_complaint_handle", "erp_cloud_erp_crm_complaint_handle:add");
        m.put("PUT /erp_crm_complaint_handle", "erp_cloud_erp_crm_complaint_handle:edit");
        m.put("POST /erp_crm_complaint_handle/import", "erp_cloud_erp_crm_complaint_handle:add");
        m.put("POST /erp_crm_complaint_handle/save-with-children", "erp_cloud_erp_crm_complaint_handle:edit");
        m.put("DELETE /erp_crm_complaint_handle/{id}", "erp_cloud_erp_crm_complaint_handle:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmComplaint 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_complaint:*）。
 */
@Component
public class ErpQmComplaintApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_complaint/page", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/tree", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/options", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/bind-values", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/{id}", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/{id}/with-children", "erp_cloud_erp_qm_complaint:list");
        m.put("POST /erp_qm_complaint/export", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/import-template", "erp_cloud_erp_qm_complaint:list");
        m.put("GET /erp_qm_complaint/import/failed", "erp_cloud_erp_qm_complaint:list");
        m.put("POST /erp_qm_complaint", "erp_cloud_erp_qm_complaint:add");
        m.put("PUT /erp_qm_complaint", "erp_cloud_erp_qm_complaint:edit");
        m.put("POST /erp_qm_complaint/import", "erp_cloud_erp_qm_complaint:add");
        m.put("POST /erp_qm_complaint/save-with-children", "erp_cloud_erp_qm_complaint:edit");
        m.put("DELETE /erp_qm_complaint/{id}", "erp_cloud_erp_qm_complaint:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrCandidate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_candidate:*）。
 */
@Component
public class ErpHrCandidateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_candidate/page", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/tree", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/options", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/bind-values", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/{id}", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/{id}/with-children", "erp_cloud_erp_hr_candidate:list");
        m.put("POST /erp_hr_candidate/export", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/import-template", "erp_cloud_erp_hr_candidate:list");
        m.put("GET /erp_hr_candidate/import/failed", "erp_cloud_erp_hr_candidate:list");
        m.put("POST /erp_hr_candidate", "erp_cloud_erp_hr_candidate:add");
        m.put("PUT /erp_hr_candidate", "erp_cloud_erp_hr_candidate:edit");
        m.put("POST /erp_hr_candidate/import", "erp_cloud_erp_hr_candidate:add");
        m.put("POST /erp_hr_candidate/save-with-children", "erp_cloud_erp_hr_candidate:edit");
        m.put("DELETE /erp_hr_candidate/{id}", "erp_cloud_erp_hr_candidate:remove");
        return m;
    }
}

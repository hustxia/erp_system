package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrInterview 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_interview:*）。
 */
@Component
public class ErpHrInterviewApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_interview/page", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/tree", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/options", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/bind-values", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/{id}", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/{id}/with-children", "erp_cloud_erp_hr_interview:list");
        m.put("POST /erp_hr_interview/export", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/import-template", "erp_cloud_erp_hr_interview:list");
        m.put("GET /erp_hr_interview/import/failed", "erp_cloud_erp_hr_interview:list");
        m.put("POST /erp_hr_interview", "erp_cloud_erp_hr_interview:add");
        m.put("PUT /erp_hr_interview", "erp_cloud_erp_hr_interview:edit");
        m.put("POST /erp_hr_interview/import", "erp_cloud_erp_hr_interview:add");
        m.put("POST /erp_hr_interview/save-with-children", "erp_cloud_erp_hr_interview:edit");
        m.put("DELETE /erp_hr_interview/{id}", "erp_cloud_erp_hr_interview:remove");
        return m;
    }
}

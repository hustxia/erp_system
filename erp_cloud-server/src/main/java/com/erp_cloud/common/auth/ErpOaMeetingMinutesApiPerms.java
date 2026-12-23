package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaMeetingMinutes 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_meeting_minutes:*）。
 */
@Component
public class ErpOaMeetingMinutesApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_meeting_minutes/page", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/tree", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/options", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/bind-values", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/{id}", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/{id}/with-children", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("POST /erp_oa_meeting_minutes/export", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/import-template", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("GET /erp_oa_meeting_minutes/import/failed", "erp_cloud_erp_oa_meeting_minutes:list");
        m.put("POST /erp_oa_meeting_minutes", "erp_cloud_erp_oa_meeting_minutes:add");
        m.put("PUT /erp_oa_meeting_minutes", "erp_cloud_erp_oa_meeting_minutes:edit");
        m.put("POST /erp_oa_meeting_minutes/import", "erp_cloud_erp_oa_meeting_minutes:add");
        m.put("POST /erp_oa_meeting_minutes/save-with-children", "erp_cloud_erp_oa_meeting_minutes:edit");
        m.put("DELETE /erp_oa_meeting_minutes/{id}", "erp_cloud_erp_oa_meeting_minutes:remove");
        return m;
    }
}

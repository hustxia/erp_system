package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaMeeting 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_meeting:*）。
 */
@Component
public class ErpOaMeetingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_meeting/page", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/tree", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/options", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/bind-values", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/{id}", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/{id}/with-children", "erp_cloud_erp_oa_meeting:list");
        m.put("POST /erp_oa_meeting/export", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/import-template", "erp_cloud_erp_oa_meeting:list");
        m.put("GET /erp_oa_meeting/import/failed", "erp_cloud_erp_oa_meeting:list");
        m.put("POST /erp_oa_meeting", "erp_cloud_erp_oa_meeting:add");
        m.put("PUT /erp_oa_meeting", "erp_cloud_erp_oa_meeting:edit");
        m.put("POST /erp_oa_meeting/import", "erp_cloud_erp_oa_meeting:add");
        m.put("POST /erp_oa_meeting/save-with-children", "erp_cloud_erp_oa_meeting:edit");
        m.put("DELETE /erp_oa_meeting/{id}", "erp_cloud_erp_oa_meeting:remove");
        return m;
    }
}

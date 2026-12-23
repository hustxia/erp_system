package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrAttendanceSummary 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_attendance_summary:*）。
 */
@Component
public class ErpHrAttendanceSummaryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_attendance_summary/page", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/tree", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/options", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/bind-values", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/{id}", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/{id}/with-children", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("POST /erp_hr_attendance_summary/export", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/import-template", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("GET /erp_hr_attendance_summary/import/failed", "erp_cloud_erp_hr_attendance_summary:list");
        m.put("POST /erp_hr_attendance_summary", "erp_cloud_erp_hr_attendance_summary:add");
        m.put("PUT /erp_hr_attendance_summary", "erp_cloud_erp_hr_attendance_summary:edit");
        m.put("POST /erp_hr_attendance_summary/import", "erp_cloud_erp_hr_attendance_summary:add");
        m.put("POST /erp_hr_attendance_summary/save-with-children", "erp_cloud_erp_hr_attendance_summary:edit");
        m.put("DELETE /erp_hr_attendance_summary/{id}", "erp_cloud_erp_hr_attendance_summary:remove");
        return m;
    }
}

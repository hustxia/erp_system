package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrAttendance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_attendance:*）。
 */
@Component
public class ErpHrAttendanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_attendance/page", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/tree", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/options", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/bind-values", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/{id}", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/{id}/with-children", "erp_cloud_erp_hr_attendance:list");
        m.put("POST /erp_hr_attendance/export", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/import-template", "erp_cloud_erp_hr_attendance:list");
        m.put("GET /erp_hr_attendance/import/failed", "erp_cloud_erp_hr_attendance:list");
        m.put("POST /erp_hr_attendance", "erp_cloud_erp_hr_attendance:add");
        m.put("PUT /erp_hr_attendance", "erp_cloud_erp_hr_attendance:edit");
        m.put("POST /erp_hr_attendance/import", "erp_cloud_erp_hr_attendance:add");
        m.put("POST /erp_hr_attendance/save-with-children", "erp_cloud_erp_hr_attendance:edit");
        m.put("DELETE /erp_hr_attendance/{id}", "erp_cloud_erp_hr_attendance:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrAttendanceDevice 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_attendance_device:*）。
 */
@Component
public class ErpHrAttendanceDeviceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_attendance_device/page", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/tree", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/options", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/bind-values", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/{id}", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/{id}/with-children", "erp_cloud_erp_hr_attendance_device:list");
        m.put("POST /erp_hr_attendance_device/export", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/import-template", "erp_cloud_erp_hr_attendance_device:list");
        m.put("GET /erp_hr_attendance_device/import/failed", "erp_cloud_erp_hr_attendance_device:list");
        m.put("POST /erp_hr_attendance_device", "erp_cloud_erp_hr_attendance_device:add");
        m.put("PUT /erp_hr_attendance_device", "erp_cloud_erp_hr_attendance_device:edit");
        m.put("POST /erp_hr_attendance_device/import", "erp_cloud_erp_hr_attendance_device:add");
        m.put("POST /erp_hr_attendance_device/save-with-children", "erp_cloud_erp_hr_attendance_device:edit");
        m.put("DELETE /erp_hr_attendance_device/{id}", "erp_cloud_erp_hr_attendance_device:remove");
        return m;
    }
}

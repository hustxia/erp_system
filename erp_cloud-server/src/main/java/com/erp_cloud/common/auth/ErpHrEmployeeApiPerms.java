package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrEmployee 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_employee:*）。
 */
@Component
public class ErpHrEmployeeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_employee/page", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/tree", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/options", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/bind-values", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/{id}", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/{id}/with-children", "erp_cloud_erp_hr_employee:list");
        m.put("POST /erp_hr_employee/export", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/import-template", "erp_cloud_erp_hr_employee:list");
        m.put("GET /erp_hr_employee/import/failed", "erp_cloud_erp_hr_employee:list");
        m.put("POST /erp_hr_employee", "erp_cloud_erp_hr_employee:add");
        m.put("PUT /erp_hr_employee", "erp_cloud_erp_hr_employee:edit");
        m.put("POST /erp_hr_employee/import", "erp_cloud_erp_hr_employee:add");
        m.put("POST /erp_hr_employee/save-with-children", "erp_cloud_erp_hr_employee:edit");
        m.put("DELETE /erp_hr_employee/{id}", "erp_cloud_erp_hr_employee:remove");
        return m;
    }
}

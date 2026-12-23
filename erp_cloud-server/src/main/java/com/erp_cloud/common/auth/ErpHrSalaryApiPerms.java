package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrSalary 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_salary:*）。
 */
@Component
public class ErpHrSalaryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_salary/page", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/tree", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/options", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/bind-values", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/{id}", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/{id}/with-children", "erp_cloud_erp_hr_salary:list");
        m.put("POST /erp_hr_salary/export", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/import-template", "erp_cloud_erp_hr_salary:list");
        m.put("GET /erp_hr_salary/import/failed", "erp_cloud_erp_hr_salary:list");
        m.put("POST /erp_hr_salary", "erp_cloud_erp_hr_salary:add");
        m.put("PUT /erp_hr_salary", "erp_cloud_erp_hr_salary:edit");
        m.put("POST /erp_hr_salary/import", "erp_cloud_erp_hr_salary:add");
        m.put("POST /erp_hr_salary/save-with-children", "erp_cloud_erp_hr_salary:edit");
        m.put("DELETE /erp_hr_salary/{id}", "erp_cloud_erp_hr_salary:remove");
        return m;
    }
}

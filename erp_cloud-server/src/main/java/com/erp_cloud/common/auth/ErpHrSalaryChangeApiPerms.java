package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrSalaryChange 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_salary_change:*）。
 */
@Component
public class ErpHrSalaryChangeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_salary_change/page", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/tree", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/options", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/bind-values", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/{id}", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/{id}/with-children", "erp_cloud_erp_hr_salary_change:list");
        m.put("POST /erp_hr_salary_change/export", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/import-template", "erp_cloud_erp_hr_salary_change:list");
        m.put("GET /erp_hr_salary_change/import/failed", "erp_cloud_erp_hr_salary_change:list");
        m.put("POST /erp_hr_salary_change", "erp_cloud_erp_hr_salary_change:add");
        m.put("PUT /erp_hr_salary_change", "erp_cloud_erp_hr_salary_change:edit");
        m.put("POST /erp_hr_salary_change/import", "erp_cloud_erp_hr_salary_change:add");
        m.put("POST /erp_hr_salary_change/save-with-children", "erp_cloud_erp_hr_salary_change:edit");
        m.put("DELETE /erp_hr_salary_change/{id}", "erp_cloud_erp_hr_salary_change:remove");
        return m;
    }
}

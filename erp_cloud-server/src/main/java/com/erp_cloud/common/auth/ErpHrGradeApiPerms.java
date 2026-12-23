package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrGrade 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_grade:*）。
 */
@Component
public class ErpHrGradeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_grade/page", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/tree", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/options", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/bind-values", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/{id}", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/{id}/with-children", "erp_cloud_erp_hr_grade:list");
        m.put("POST /erp_hr_grade/export", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/import-template", "erp_cloud_erp_hr_grade:list");
        m.put("GET /erp_hr_grade/import/failed", "erp_cloud_erp_hr_grade:list");
        m.put("POST /erp_hr_grade", "erp_cloud_erp_hr_grade:add");
        m.put("PUT /erp_hr_grade", "erp_cloud_erp_hr_grade:edit");
        m.put("POST /erp_hr_grade/import", "erp_cloud_erp_hr_grade:add");
        m.put("POST /erp_hr_grade/save-with-children", "erp_cloud_erp_hr_grade:edit");
        m.put("DELETE /erp_hr_grade/{id}", "erp_cloud_erp_hr_grade:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrDepartment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_department:*）。
 */
@Component
public class ErpHrDepartmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_department/page", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/tree", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/options", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/bind-values", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/{id}", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/{id}/with-children", "erp_cloud_erp_hr_department:list");
        m.put("POST /erp_hr_department/export", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/import-template", "erp_cloud_erp_hr_department:list");
        m.put("GET /erp_hr_department/import/failed", "erp_cloud_erp_hr_department:list");
        m.put("POST /erp_hr_department", "erp_cloud_erp_hr_department:add");
        m.put("PUT /erp_hr_department", "erp_cloud_erp_hr_department:edit");
        m.put("POST /erp_hr_department/import", "erp_cloud_erp_hr_department:add");
        m.put("POST /erp_hr_department/save-with-children", "erp_cloud_erp_hr_department:edit");
        m.put("DELETE /erp_hr_department/{id}", "erp_cloud_erp_hr_department:remove");
        return m;
    }
}

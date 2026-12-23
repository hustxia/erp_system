package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpDepartment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_department:*）。
 */
@Component
public class ErpDepartmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_department/page", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/tree", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/options", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/bind-values", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/{id}", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/{id}/with-children", "erp_cloud_erp_department:list");
        m.put("POST /erp_department/export", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/import-template", "erp_cloud_erp_department:list");
        m.put("GET /erp_department/import/failed", "erp_cloud_erp_department:list");
        m.put("POST /erp_department", "erp_cloud_erp_department:add");
        m.put("PUT /erp_department", "erp_cloud_erp_department:edit");
        m.put("POST /erp_department/import", "erp_cloud_erp_department:add");
        m.put("POST /erp_department/save-with-children", "erp_cloud_erp_department:edit");
        m.put("DELETE /erp_department/{id}", "erp_cloud_erp_department:remove");
        return m;
    }
}

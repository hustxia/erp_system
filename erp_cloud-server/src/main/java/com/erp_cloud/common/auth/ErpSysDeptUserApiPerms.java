package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysDeptUser 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_dept_user:*）。
 */
@Component
public class ErpSysDeptUserApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_dept_user/page", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/tree", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/options", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/bind-values", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/{id}", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/{id}/with-children", "erp_cloud_erp_sys_dept_user:list");
        m.put("POST /erp_sys_dept_user/export", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/import-template", "erp_cloud_erp_sys_dept_user:list");
        m.put("GET /erp_sys_dept_user/import/failed", "erp_cloud_erp_sys_dept_user:list");
        m.put("POST /erp_sys_dept_user", "erp_cloud_erp_sys_dept_user:add");
        m.put("PUT /erp_sys_dept_user", "erp_cloud_erp_sys_dept_user:edit");
        m.put("POST /erp_sys_dept_user/import", "erp_cloud_erp_sys_dept_user:add");
        m.put("POST /erp_sys_dept_user/save-with-children", "erp_cloud_erp_sys_dept_user:edit");
        m.put("DELETE /erp_sys_dept_user/{id}", "erp_cloud_erp_sys_dept_user:remove");
        return m;
    }
}

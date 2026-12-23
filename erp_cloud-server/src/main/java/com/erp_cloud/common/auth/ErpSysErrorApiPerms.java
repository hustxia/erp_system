package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysError 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_error:*）。
 */
@Component
public class ErpSysErrorApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_error/page", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/tree", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/options", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/bind-values", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/{id}", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/{id}/with-children", "erp_cloud_erp_sys_error:list");
        m.put("POST /erp_sys_error/export", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/import-template", "erp_cloud_erp_sys_error:list");
        m.put("GET /erp_sys_error/import/failed", "erp_cloud_erp_sys_error:list");
        m.put("POST /erp_sys_error", "erp_cloud_erp_sys_error:add");
        m.put("PUT /erp_sys_error", "erp_cloud_erp_sys_error:edit");
        m.put("POST /erp_sys_error/import", "erp_cloud_erp_sys_error:add");
        m.put("POST /erp_sys_error/save-with-children", "erp_cloud_erp_sys_error:edit");
        m.put("DELETE /erp_sys_error/{id}", "erp_cloud_erp_sys_error:remove");
        return m;
    }
}

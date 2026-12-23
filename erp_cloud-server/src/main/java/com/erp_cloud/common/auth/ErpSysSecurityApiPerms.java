package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysSecurity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_security:*）。
 */
@Component
public class ErpSysSecurityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_security/page", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/tree", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/options", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/bind-values", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/{id}", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/{id}/with-children", "erp_cloud_erp_sys_security:list");
        m.put("POST /erp_sys_security/export", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/import-template", "erp_cloud_erp_sys_security:list");
        m.put("GET /erp_sys_security/import/failed", "erp_cloud_erp_sys_security:list");
        m.put("POST /erp_sys_security", "erp_cloud_erp_sys_security:add");
        m.put("PUT /erp_sys_security", "erp_cloud_erp_sys_security:edit");
        m.put("POST /erp_sys_security/import", "erp_cloud_erp_sys_security:add");
        m.put("POST /erp_sys_security/save-with-children", "erp_cloud_erp_sys_security:edit");
        m.put("DELETE /erp_sys_security/{id}", "erp_cloud_erp_sys_security:remove");
        return m;
    }
}

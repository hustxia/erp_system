package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysCredential 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_credential:*）。
 */
@Component
public class ErpSysCredentialApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_credential/page", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/tree", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/options", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/bind-values", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/{id}", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/{id}/with-children", "erp_cloud_erp_sys_credential:list");
        m.put("POST /erp_sys_credential/export", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/import-template", "erp_cloud_erp_sys_credential:list");
        m.put("GET /erp_sys_credential/import/failed", "erp_cloud_erp_sys_credential:list");
        m.put("POST /erp_sys_credential", "erp_cloud_erp_sys_credential:add");
        m.put("PUT /erp_sys_credential", "erp_cloud_erp_sys_credential:edit");
        m.put("POST /erp_sys_credential/import", "erp_cloud_erp_sys_credential:add");
        m.put("POST /erp_sys_credential/save-with-children", "erp_cloud_erp_sys_credential:edit");
        m.put("DELETE /erp_sys_credential/{id}", "erp_cloud_erp_sys_credential:remove");
        return m;
    }
}

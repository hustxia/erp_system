package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApStatement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_statement:*）。
 */
@Component
public class ErpApStatementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_statement/page", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/tree", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/options", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/bind-values", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/{id}", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/{id}/with-children", "erp_cloud_erp_ap_statement:list");
        m.put("POST /erp_ap_statement/export", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/import-template", "erp_cloud_erp_ap_statement:list");
        m.put("GET /erp_ap_statement/import/failed", "erp_cloud_erp_ap_statement:list");
        m.put("POST /erp_ap_statement", "erp_cloud_erp_ap_statement:add");
        m.put("PUT /erp_ap_statement", "erp_cloud_erp_ap_statement:edit");
        m.put("POST /erp_ap_statement/import", "erp_cloud_erp_ap_statement:add");
        m.put("POST /erp_ap_statement/save-with-children", "erp_cloud_erp_ap_statement:edit");
        m.put("DELETE /erp_ap_statement/{id}", "erp_cloud_erp_ap_statement:remove");
        return m;
    }
}

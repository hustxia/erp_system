package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCompanyAuth 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_company_auth:*）。
 */
@Component
public class ErpCompanyAuthApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_company_auth/page", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/tree", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/options", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/bind-values", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/{id}", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/{id}/with-children", "erp_cloud_erp_company_auth:list");
        m.put("POST /erp_company_auth/export", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/import-template", "erp_cloud_erp_company_auth:list");
        m.put("GET /erp_company_auth/import/failed", "erp_cloud_erp_company_auth:list");
        m.put("POST /erp_company_auth", "erp_cloud_erp_company_auth:add");
        m.put("PUT /erp_company_auth", "erp_cloud_erp_company_auth:edit");
        m.put("POST /erp_company_auth/import", "erp_cloud_erp_company_auth:add");
        m.put("POST /erp_company_auth/save-with-children", "erp_cloud_erp_company_auth:edit");
        m.put("DELETE /erp_company_auth/{id}", "erp_cloud_erp_company_auth:remove");
        return m;
    }
}

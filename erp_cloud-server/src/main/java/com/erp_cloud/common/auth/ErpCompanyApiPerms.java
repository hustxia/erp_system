package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCompany 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_company:*）。
 */
@Component
public class ErpCompanyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_company/page", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/tree", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/options", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/bind-values", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/{id}", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/{id}/with-children", "erp_cloud_erp_company:list");
        m.put("POST /erp_company/export", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/import-template", "erp_cloud_erp_company:list");
        m.put("GET /erp_company/import/failed", "erp_cloud_erp_company:list");
        m.put("POST /erp_company", "erp_cloud_erp_company:add");
        m.put("PUT /erp_company", "erp_cloud_erp_company:edit");
        m.put("POST /erp_company/import", "erp_cloud_erp_company:add");
        m.put("POST /erp_company/save-with-children", "erp_cloud_erp_company:edit");
        m.put("DELETE /erp_company/{id}", "erp_cloud_erp_company:remove");
        return m;
    }
}

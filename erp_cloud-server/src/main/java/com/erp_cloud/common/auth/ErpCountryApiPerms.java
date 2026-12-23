package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCountry 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_country:*）。
 */
@Component
public class ErpCountryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_country/page", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/tree", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/options", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/bind-values", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/{id}", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/{id}/with-children", "erp_cloud_erp_country:list");
        m.put("POST /erp_country/export", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/import-template", "erp_cloud_erp_country:list");
        m.put("GET /erp_country/import/failed", "erp_cloud_erp_country:list");
        m.put("POST /erp_country", "erp_cloud_erp_country:add");
        m.put("PUT /erp_country", "erp_cloud_erp_country:edit");
        m.put("POST /erp_country/import", "erp_cloud_erp_country:add");
        m.put("POST /erp_country/save-with-children", "erp_cloud_erp_country:edit");
        m.put("DELETE /erp_country/{id}", "erp_cloud_erp_country:remove");
        return m;
    }
}

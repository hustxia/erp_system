package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSite 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_site:*）。
 */
@Component
public class ErpSiteApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_site/page", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/tree", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/options", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/bind-values", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/{id}", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/{id}/with-children", "erp_cloud_erp_site:list");
        m.put("POST /erp_site/export", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/import-template", "erp_cloud_erp_site:list");
        m.put("GET /erp_site/import/failed", "erp_cloud_erp_site:list");
        m.put("POST /erp_site", "erp_cloud_erp_site:add");
        m.put("PUT /erp_site", "erp_cloud_erp_site:edit");
        m.put("POST /erp_site/import", "erp_cloud_erp_site:add");
        m.put("POST /erp_site/save-with-children", "erp_cloud_erp_site:edit");
        m.put("DELETE /erp_site/{id}", "erp_cloud_erp_site:remove");
        return m;
    }
}

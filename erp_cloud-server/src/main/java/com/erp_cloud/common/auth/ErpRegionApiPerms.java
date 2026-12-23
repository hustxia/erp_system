package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpRegion 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_region:*）。
 */
@Component
public class ErpRegionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_region/page", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/tree", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/options", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/bind-values", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/{id}", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/{id}/with-children", "erp_cloud_erp_region:list");
        m.put("POST /erp_region/export", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/import-template", "erp_cloud_erp_region:list");
        m.put("GET /erp_region/import/failed", "erp_cloud_erp_region:list");
        m.put("POST /erp_region", "erp_cloud_erp_region:add");
        m.put("PUT /erp_region", "erp_cloud_erp_region:edit");
        m.put("POST /erp_region/import", "erp_cloud_erp_region:add");
        m.put("POST /erp_region/save-with-children", "erp_cloud_erp_region:edit");
        m.put("DELETE /erp_region/{id}", "erp_cloud_erp_region:remove");
        return m;
    }
}

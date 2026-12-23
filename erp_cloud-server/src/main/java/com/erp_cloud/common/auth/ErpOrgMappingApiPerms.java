package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOrgMapping 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_org_mapping:*）。
 */
@Component
public class ErpOrgMappingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_org_mapping/page", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/tree", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/options", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/bind-values", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/{id}", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/{id}/with-children", "erp_cloud_erp_org_mapping:list");
        m.put("POST /erp_org_mapping/export", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/import-template", "erp_cloud_erp_org_mapping:list");
        m.put("GET /erp_org_mapping/import/failed", "erp_cloud_erp_org_mapping:list");
        m.put("POST /erp_org_mapping", "erp_cloud_erp_org_mapping:add");
        m.put("PUT /erp_org_mapping", "erp_cloud_erp_org_mapping:edit");
        m.put("POST /erp_org_mapping/import", "erp_cloud_erp_org_mapping:add");
        m.put("POST /erp_org_mapping/save-with-children", "erp_cloud_erp_org_mapping:edit");
        m.put("DELETE /erp_org_mapping/{id}", "erp_cloud_erp_org_mapping:remove");
        return m;
    }
}

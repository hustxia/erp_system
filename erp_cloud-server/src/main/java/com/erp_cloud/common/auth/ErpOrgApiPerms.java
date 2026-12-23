package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOrg 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_org:*）。
 */
@Component
public class ErpOrgApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_org/page", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/tree", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/options", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/bind-values", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/{id}", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/{id}/with-children", "erp_cloud_erp_org:list");
        m.put("POST /erp_org/export", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/import-template", "erp_cloud_erp_org:list");
        m.put("GET /erp_org/import/failed", "erp_cloud_erp_org:list");
        m.put("POST /erp_org", "erp_cloud_erp_org:add");
        m.put("PUT /erp_org", "erp_cloud_erp_org:edit");
        m.put("POST /erp_org/import", "erp_cloud_erp_org:add");
        m.put("POST /erp_org/save-with-children", "erp_cloud_erp_org:edit");
        m.put("DELETE /erp_org/{id}", "erp_cloud_erp_org:remove");
        return m;
    }
}

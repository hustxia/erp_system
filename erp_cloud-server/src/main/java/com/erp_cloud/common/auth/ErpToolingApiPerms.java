package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTooling 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tooling:*）。
 */
@Component
public class ErpToolingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tooling/page", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/tree", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/options", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/bind-values", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/{id}", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/{id}/with-children", "erp_cloud_erp_tooling:list");
        m.put("POST /erp_tooling/export", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/import-template", "erp_cloud_erp_tooling:list");
        m.put("GET /erp_tooling/import/failed", "erp_cloud_erp_tooling:list");
        m.put("POST /erp_tooling", "erp_cloud_erp_tooling:add");
        m.put("PUT /erp_tooling", "erp_cloud_erp_tooling:edit");
        m.put("POST /erp_tooling/import", "erp_cloud_erp_tooling:add");
        m.put("POST /erp_tooling/save-with-children", "erp_cloud_erp_tooling:edit");
        m.put("DELETE /erp_tooling/{id}", "erp_cloud_erp_tooling:remove");
        return m;
    }
}

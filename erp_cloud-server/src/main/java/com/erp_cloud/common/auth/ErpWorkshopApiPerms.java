package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWorkshop 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_workshop:*）。
 */
@Component
public class ErpWorkshopApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_workshop/page", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/tree", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/options", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/bind-values", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/{id}", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/{id}/with-children", "erp_cloud_erp_workshop:list");
        m.put("POST /erp_workshop/export", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/import-template", "erp_cloud_erp_workshop:list");
        m.put("GET /erp_workshop/import/failed", "erp_cloud_erp_workshop:list");
        m.put("POST /erp_workshop", "erp_cloud_erp_workshop:add");
        m.put("PUT /erp_workshop", "erp_cloud_erp_workshop:edit");
        m.put("POST /erp_workshop/import", "erp_cloud_erp_workshop:add");
        m.put("POST /erp_workshop/save-with-children", "erp_cloud_erp_workshop:edit");
        m.put("DELETE /erp_workshop/{id}", "erp_cloud_erp_workshop:remove");
        return m;
    }
}

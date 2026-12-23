package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpRoutingHeader 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_routing_header:*）。
 */
@Component
public class ErpRoutingHeaderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_routing_header/page", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/tree", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/options", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/bind-values", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/{id}", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/{id}/with-children", "erp_cloud_erp_routing_header:list");
        m.put("POST /erp_routing_header/export", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/import-template", "erp_cloud_erp_routing_header:list");
        m.put("GET /erp_routing_header/import/failed", "erp_cloud_erp_routing_header:list");
        m.put("POST /erp_routing_header", "erp_cloud_erp_routing_header:add");
        m.put("PUT /erp_routing_header", "erp_cloud_erp_routing_header:edit");
        m.put("POST /erp_routing_header/import", "erp_cloud_erp_routing_header:add");
        m.put("POST /erp_routing_header/save-with-children", "erp_cloud_erp_routing_header:edit");
        m.put("DELETE /erp_routing_header/{id}", "erp_cloud_erp_routing_header:remove");
        return m;
    }
}

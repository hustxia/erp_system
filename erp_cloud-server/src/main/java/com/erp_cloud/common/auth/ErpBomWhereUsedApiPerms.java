package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomWhereUsed 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_where_used:*）。
 */
@Component
public class ErpBomWhereUsedApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_where_used/page", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/tree", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/options", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/bind-values", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/{id}", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/{id}/with-children", "erp_cloud_erp_bom_where_used:list");
        m.put("POST /erp_bom_where_used/export", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/import-template", "erp_cloud_erp_bom_where_used:list");
        m.put("GET /erp_bom_where_used/import/failed", "erp_cloud_erp_bom_where_used:list");
        m.put("POST /erp_bom_where_used", "erp_cloud_erp_bom_where_used:add");
        m.put("PUT /erp_bom_where_used", "erp_cloud_erp_bom_where_used:edit");
        m.put("POST /erp_bom_where_used/import", "erp_cloud_erp_bom_where_used:add");
        m.put("POST /erp_bom_where_used/save-with-children", "erp_cloud_erp_bom_where_used:edit");
        m.put("DELETE /erp_bom_where_used/{id}", "erp_cloud_erp_bom_where_used:remove");
        return m;
    }
}

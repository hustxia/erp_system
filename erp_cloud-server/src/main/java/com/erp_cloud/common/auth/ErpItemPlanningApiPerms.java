package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemPlanning 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_planning:*）。
 */
@Component
public class ErpItemPlanningApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_planning/page", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/tree", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/options", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/bind-values", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/{id}", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/{id}/with-children", "erp_cloud_erp_item_planning:list");
        m.put("POST /erp_item_planning/export", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/import-template", "erp_cloud_erp_item_planning:list");
        m.put("GET /erp_item_planning/import/failed", "erp_cloud_erp_item_planning:list");
        m.put("POST /erp_item_planning", "erp_cloud_erp_item_planning:add");
        m.put("PUT /erp_item_planning", "erp_cloud_erp_item_planning:edit");
        m.put("POST /erp_item_planning/import", "erp_cloud_erp_item_planning:add");
        m.put("POST /erp_item_planning/save-with-children", "erp_cloud_erp_item_planning:edit");
        m.put("DELETE /erp_item_planning/{id}", "erp_cloud_erp_item_planning:remove");
        return m;
    }
}

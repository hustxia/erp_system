package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoKanban 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_kanban:*）。
 */
@Component
public class ErpWoKanbanApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_kanban/page", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/tree", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/options", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/bind-values", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/{id}", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/{id}/with-children", "erp_cloud_erp_wo_kanban:list");
        m.put("POST /erp_wo_kanban/export", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/import-template", "erp_cloud_erp_wo_kanban:list");
        m.put("GET /erp_wo_kanban/import/failed", "erp_cloud_erp_wo_kanban:list");
        m.put("POST /erp_wo_kanban", "erp_cloud_erp_wo_kanban:add");
        m.put("PUT /erp_wo_kanban", "erp_cloud_erp_wo_kanban:edit");
        m.put("POST /erp_wo_kanban/import", "erp_cloud_erp_wo_kanban:add");
        m.put("POST /erp_wo_kanban/save-with-children", "erp_cloud_erp_wo_kanban:edit");
        m.put("DELETE /erp_wo_kanban/{id}", "erp_cloud_erp_wo_kanban:remove");
        return m;
    }
}

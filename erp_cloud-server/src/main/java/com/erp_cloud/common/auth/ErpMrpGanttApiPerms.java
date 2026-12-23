package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpGantt 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_gantt:*）。
 */
@Component
public class ErpMrpGanttApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_gantt/page", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/tree", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/options", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/bind-values", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/{id}", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/{id}/with-children", "erp_cloud_erp_mrp_gantt:list");
        m.put("POST /erp_mrp_gantt/export", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/import-template", "erp_cloud_erp_mrp_gantt:list");
        m.put("GET /erp_mrp_gantt/import/failed", "erp_cloud_erp_mrp_gantt:list");
        m.put("POST /erp_mrp_gantt", "erp_cloud_erp_mrp_gantt:add");
        m.put("PUT /erp_mrp_gantt", "erp_cloud_erp_mrp_gantt:edit");
        m.put("POST /erp_mrp_gantt/import", "erp_cloud_erp_mrp_gantt:add");
        m.put("POST /erp_mrp_gantt/save-with-children", "erp_cloud_erp_mrp_gantt:edit");
        m.put("DELETE /erp_mrp_gantt/{id}", "erp_cloud_erp_mrp_gantt:remove");
        return m;
    }
}

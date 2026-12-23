package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoPlan 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_plan:*）。
 */
@Component
public class ErpPoPlanApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_plan/page", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/tree", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/options", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/bind-values", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/{id}", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/{id}/with-children", "erp_cloud_erp_po_plan:list");
        m.put("POST /erp_po_plan/export", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/import-template", "erp_cloud_erp_po_plan:list");
        m.put("GET /erp_po_plan/import/failed", "erp_cloud_erp_po_plan:list");
        m.put("POST /erp_po_plan", "erp_cloud_erp_po_plan:add");
        m.put("PUT /erp_po_plan", "erp_cloud_erp_po_plan:edit");
        m.put("POST /erp_po_plan/import", "erp_cloud_erp_po_plan:add");
        m.put("POST /erp_po_plan/save-with-children", "erp_cloud_erp_po_plan:edit");
        m.put("DELETE /erp_po_plan/{id}", "erp_cloud_erp_po_plan:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoRisk 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_risk:*）。
 */
@Component
public class ErpPoRiskApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_risk/page", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/tree", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/options", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/bind-values", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/{id}", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/{id}/with-children", "erp_cloud_erp_po_risk:list");
        m.put("POST /erp_po_risk/export", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/import-template", "erp_cloud_erp_po_risk:list");
        m.put("GET /erp_po_risk/import/failed", "erp_cloud_erp_po_risk:list");
        m.put("POST /erp_po_risk", "erp_cloud_erp_po_risk:add");
        m.put("PUT /erp_po_risk", "erp_cloud_erp_po_risk:edit");
        m.put("POST /erp_po_risk/import", "erp_cloud_erp_po_risk:add");
        m.put("POST /erp_po_risk/save-with-children", "erp_cloud_erp_po_risk:edit");
        m.put("DELETE /erp_po_risk/{id}", "erp_cloud_erp_po_risk:remove");
        return m;
    }
}

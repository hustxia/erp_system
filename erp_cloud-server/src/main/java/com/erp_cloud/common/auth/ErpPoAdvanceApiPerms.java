package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoAdvance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_advance:*）。
 */
@Component
public class ErpPoAdvanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_advance/page", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/tree", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/options", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/bind-values", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/{id}", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/{id}/with-children", "erp_cloud_erp_po_advance:list");
        m.put("POST /erp_po_advance/export", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/import-template", "erp_cloud_erp_po_advance:list");
        m.put("GET /erp_po_advance/import/failed", "erp_cloud_erp_po_advance:list");
        m.put("POST /erp_po_advance", "erp_cloud_erp_po_advance:add");
        m.put("PUT /erp_po_advance", "erp_cloud_erp_po_advance:edit");
        m.put("POST /erp_po_advance/import", "erp_cloud_erp_po_advance:add");
        m.put("POST /erp_po_advance/save-with-children", "erp_cloud_erp_po_advance:edit");
        m.put("DELETE /erp_po_advance/{id}", "erp_cloud_erp_po_advance:remove");
        return m;
    }
}

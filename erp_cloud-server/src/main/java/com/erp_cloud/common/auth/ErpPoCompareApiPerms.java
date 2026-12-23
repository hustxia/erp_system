package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoCompare 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_compare:*）。
 */
@Component
public class ErpPoCompareApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_compare/page", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/tree", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/options", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/bind-values", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/{id}", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/{id}/with-children", "erp_cloud_erp_po_compare:list");
        m.put("POST /erp_po_compare/export", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/import-template", "erp_cloud_erp_po_compare:list");
        m.put("GET /erp_po_compare/import/failed", "erp_cloud_erp_po_compare:list");
        m.put("POST /erp_po_compare", "erp_cloud_erp_po_compare:add");
        m.put("PUT /erp_po_compare", "erp_cloud_erp_po_compare:edit");
        m.put("POST /erp_po_compare/import", "erp_cloud_erp_po_compare:add");
        m.put("POST /erp_po_compare/save-with-children", "erp_cloud_erp_po_compare:edit");
        m.put("DELETE /erp_po_compare/{id}", "erp_cloud_erp_po_compare:remove");
        return m;
    }
}

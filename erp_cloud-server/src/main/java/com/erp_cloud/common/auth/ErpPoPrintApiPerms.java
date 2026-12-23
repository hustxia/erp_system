package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoPrint 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_print:*）。
 */
@Component
public class ErpPoPrintApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_print/page", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/tree", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/options", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/bind-values", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/{id}", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/{id}/with-children", "erp_cloud_erp_po_print:list");
        m.put("POST /erp_po_print/export", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/import-template", "erp_cloud_erp_po_print:list");
        m.put("GET /erp_po_print/import/failed", "erp_cloud_erp_po_print:list");
        m.put("POST /erp_po_print", "erp_cloud_erp_po_print:add");
        m.put("PUT /erp_po_print", "erp_cloud_erp_po_print:edit");
        m.put("POST /erp_po_print/import", "erp_cloud_erp_po_print:add");
        m.put("POST /erp_po_print/save-with-children", "erp_cloud_erp_po_print:edit");
        m.put("DELETE /erp_po_print/{id}", "erp_cloud_erp_po_print:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoQuotation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_quotation:*）。
 */
@Component
public class ErpPoQuotationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_quotation/page", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/tree", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/options", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/bind-values", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/{id}", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/{id}/with-children", "erp_cloud_erp_po_quotation:list");
        m.put("POST /erp_po_quotation/export", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/import-template", "erp_cloud_erp_po_quotation:list");
        m.put("GET /erp_po_quotation/import/failed", "erp_cloud_erp_po_quotation:list");
        m.put("POST /erp_po_quotation", "erp_cloud_erp_po_quotation:add");
        m.put("PUT /erp_po_quotation", "erp_cloud_erp_po_quotation:edit");
        m.put("POST /erp_po_quotation/import", "erp_cloud_erp_po_quotation:add");
        m.put("POST /erp_po_quotation/save-with-children", "erp_cloud_erp_po_quotation:edit");
        m.put("DELETE /erp_po_quotation/{id}", "erp_cloud_erp_po_quotation:remove");
        return m;
    }
}

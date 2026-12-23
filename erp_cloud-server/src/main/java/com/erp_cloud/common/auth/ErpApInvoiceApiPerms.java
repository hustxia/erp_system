package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApInvoice 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_invoice:*）。
 */
@Component
public class ErpApInvoiceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_invoice/page", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/tree", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/options", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/bind-values", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/{id}", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/{id}/with-children", "erp_cloud_erp_ap_invoice:list");
        m.put("POST /erp_ap_invoice/export", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/import-template", "erp_cloud_erp_ap_invoice:list");
        m.put("GET /erp_ap_invoice/import/failed", "erp_cloud_erp_ap_invoice:list");
        m.put("POST /erp_ap_invoice", "erp_cloud_erp_ap_invoice:add");
        m.put("PUT /erp_ap_invoice", "erp_cloud_erp_ap_invoice:edit");
        m.put("POST /erp_ap_invoice/import", "erp_cloud_erp_ap_invoice:add");
        m.put("POST /erp_ap_invoice/save-with-children", "erp_cloud_erp_ap_invoice:edit");
        m.put("DELETE /erp_ap_invoice/{id}", "erp_cloud_erp_ap_invoice:remove");
        return m;
    }
}

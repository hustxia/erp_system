package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlInvoiceRegister 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_invoice_register:*）。
 */
@Component
public class ErpGlInvoiceRegisterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_invoice_register/page", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/tree", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/options", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/bind-values", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/{id}", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/{id}/with-children", "erp_cloud_erp_gl_invoice_register:list");
        m.put("POST /erp_gl_invoice_register/export", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/import-template", "erp_cloud_erp_gl_invoice_register:list");
        m.put("GET /erp_gl_invoice_register/import/failed", "erp_cloud_erp_gl_invoice_register:list");
        m.put("POST /erp_gl_invoice_register", "erp_cloud_erp_gl_invoice_register:add");
        m.put("PUT /erp_gl_invoice_register", "erp_cloud_erp_gl_invoice_register:edit");
        m.put("POST /erp_gl_invoice_register/import", "erp_cloud_erp_gl_invoice_register:add");
        m.put("POST /erp_gl_invoice_register/save-with-children", "erp_cloud_erp_gl_invoice_register:edit");
        m.put("DELETE /erp_gl_invoice_register/{id}", "erp_cloud_erp_gl_invoice_register:remove");
        return m;
    }
}

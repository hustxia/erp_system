package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlVoucherAttach 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_voucher_attach:*）。
 */
@Component
public class ErpGlVoucherAttachApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_voucher_attach/page", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/tree", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/options", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/bind-values", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/{id}", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/{id}/with-children", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("POST /erp_gl_voucher_attach/export", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/import-template", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("GET /erp_gl_voucher_attach/import/failed", "erp_cloud_erp_gl_voucher_attach:list");
        m.put("POST /erp_gl_voucher_attach", "erp_cloud_erp_gl_voucher_attach:add");
        m.put("PUT /erp_gl_voucher_attach", "erp_cloud_erp_gl_voucher_attach:edit");
        m.put("POST /erp_gl_voucher_attach/import", "erp_cloud_erp_gl_voucher_attach:add");
        m.put("POST /erp_gl_voucher_attach/save-with-children", "erp_cloud_erp_gl_voucher_attach:edit");
        m.put("DELETE /erp_gl_voucher_attach/{id}", "erp_cloud_erp_gl_voucher_attach:remove");
        return m;
    }
}

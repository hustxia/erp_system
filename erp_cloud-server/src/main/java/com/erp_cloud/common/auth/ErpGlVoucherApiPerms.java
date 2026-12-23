package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlVoucher 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_voucher:*）。
 */
@Component
public class ErpGlVoucherApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_voucher/page", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/tree", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/options", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/bind-values", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/{id}", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/{id}/with-children", "erp_cloud_erp_gl_voucher:list");
        m.put("POST /erp_gl_voucher/export", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/import-template", "erp_cloud_erp_gl_voucher:list");
        m.put("GET /erp_gl_voucher/import/failed", "erp_cloud_erp_gl_voucher:list");
        m.put("POST /erp_gl_voucher", "erp_cloud_erp_gl_voucher:add");
        m.put("PUT /erp_gl_voucher", "erp_cloud_erp_gl_voucher:edit");
        m.put("POST /erp_gl_voucher/import", "erp_cloud_erp_gl_voucher:add");
        m.put("POST /erp_gl_voucher/save-with-children", "erp_cloud_erp_gl_voucher:edit");
        m.put("DELETE /erp_gl_voucher/{id}", "erp_cloud_erp_gl_voucher:remove");
        return m;
    }
}

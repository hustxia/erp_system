package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlVoucherReverse 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_voucher_reverse:*）。
 */
@Component
public class ErpGlVoucherReverseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_voucher_reverse/page", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/tree", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/options", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/bind-values", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/{id}", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/{id}/with-children", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("POST /erp_gl_voucher_reverse/export", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/import-template", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("GET /erp_gl_voucher_reverse/import/failed", "erp_cloud_erp_gl_voucher_reverse:list");
        m.put("POST /erp_gl_voucher_reverse", "erp_cloud_erp_gl_voucher_reverse:add");
        m.put("PUT /erp_gl_voucher_reverse", "erp_cloud_erp_gl_voucher_reverse:edit");
        m.put("POST /erp_gl_voucher_reverse/import", "erp_cloud_erp_gl_voucher_reverse:add");
        m.put("POST /erp_gl_voucher_reverse/save-with-children", "erp_cloud_erp_gl_voucher_reverse:edit");
        m.put("DELETE /erp_gl_voucher_reverse/{id}", "erp_cloud_erp_gl_voucher_reverse:remove");
        return m;
    }
}

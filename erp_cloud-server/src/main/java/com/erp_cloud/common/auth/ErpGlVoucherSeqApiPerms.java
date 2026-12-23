package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlVoucherSeq 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_voucher_seq:*）。
 */
@Component
public class ErpGlVoucherSeqApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_voucher_seq/page", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/tree", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/options", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/bind-values", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/{id}", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/{id}/with-children", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("POST /erp_gl_voucher_seq/export", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/import-template", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("GET /erp_gl_voucher_seq/import/failed", "erp_cloud_erp_gl_voucher_seq:list");
        m.put("POST /erp_gl_voucher_seq", "erp_cloud_erp_gl_voucher_seq:add");
        m.put("PUT /erp_gl_voucher_seq", "erp_cloud_erp_gl_voucher_seq:edit");
        m.put("POST /erp_gl_voucher_seq/import", "erp_cloud_erp_gl_voucher_seq:add");
        m.put("POST /erp_gl_voucher_seq/save-with-children", "erp_cloud_erp_gl_voucher_seq:edit");
        m.put("DELETE /erp_gl_voucher_seq/{id}", "erp_cloud_erp_gl_voucher_seq:remove");
        return m;
    }
}

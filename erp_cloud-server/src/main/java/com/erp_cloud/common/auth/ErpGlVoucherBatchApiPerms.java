package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlVoucherBatch 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_voucher_batch:*）。
 */
@Component
public class ErpGlVoucherBatchApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_voucher_batch/page", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/tree", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/options", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/bind-values", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/{id}", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/{id}/with-children", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("POST /erp_gl_voucher_batch/export", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/import-template", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("GET /erp_gl_voucher_batch/import/failed", "erp_cloud_erp_gl_voucher_batch:list");
        m.put("POST /erp_gl_voucher_batch", "erp_cloud_erp_gl_voucher_batch:add");
        m.put("PUT /erp_gl_voucher_batch", "erp_cloud_erp_gl_voucher_batch:edit");
        m.put("POST /erp_gl_voucher_batch/import", "erp_cloud_erp_gl_voucher_batch:add");
        m.put("POST /erp_gl_voucher_batch/save-with-children", "erp_cloud_erp_gl_voucher_batch:edit");
        m.put("DELETE /erp_gl_voucher_batch/{id}", "erp_cloud_erp_gl_voucher_batch:remove");
        return m;
    }
}

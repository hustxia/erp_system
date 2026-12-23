package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlReversalBatch 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_reversal_batch:*）。
 */
@Component
public class ErpGlReversalBatchApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_reversal_batch/page", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/tree", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/options", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/bind-values", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/{id}", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/{id}/with-children", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("POST /erp_gl_reversal_batch/export", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/import-template", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("GET /erp_gl_reversal_batch/import/failed", "erp_cloud_erp_gl_reversal_batch:list");
        m.put("POST /erp_gl_reversal_batch", "erp_cloud_erp_gl_reversal_batch:add");
        m.put("PUT /erp_gl_reversal_batch", "erp_cloud_erp_gl_reversal_batch:edit");
        m.put("POST /erp_gl_reversal_batch/import", "erp_cloud_erp_gl_reversal_batch:add");
        m.put("POST /erp_gl_reversal_batch/save-with-children", "erp_cloud_erp_gl_reversal_batch:edit");
        m.put("DELETE /erp_gl_reversal_batch/{id}", "erp_cloud_erp_gl_reversal_batch:remove");
        return m;
    }
}

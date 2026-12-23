package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlConsolidation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_consolidation:*）。
 */
@Component
public class ErpGlConsolidationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_consolidation/page", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/tree", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/options", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/bind-values", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/{id}", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/{id}/with-children", "erp_cloud_erp_gl_consolidation:list");
        m.put("POST /erp_gl_consolidation/export", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/import-template", "erp_cloud_erp_gl_consolidation:list");
        m.put("GET /erp_gl_consolidation/import/failed", "erp_cloud_erp_gl_consolidation:list");
        m.put("POST /erp_gl_consolidation", "erp_cloud_erp_gl_consolidation:add");
        m.put("PUT /erp_gl_consolidation", "erp_cloud_erp_gl_consolidation:edit");
        m.put("POST /erp_gl_consolidation/import", "erp_cloud_erp_gl_consolidation:add");
        m.put("POST /erp_gl_consolidation/save-with-children", "erp_cloud_erp_gl_consolidation:edit");
        m.put("DELETE /erp_gl_consolidation/{id}", "erp_cloud_erp_gl_consolidation:remove");
        return m;
    }
}

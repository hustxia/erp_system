package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlJournal 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_journal:*）。
 */
@Component
public class ErpGlJournalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_journal/page", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/tree", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/options", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/bind-values", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/{id}", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/{id}/with-children", "erp_cloud_erp_gl_journal:list");
        m.put("POST /erp_gl_journal/export", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/import-template", "erp_cloud_erp_gl_journal:list");
        m.put("GET /erp_gl_journal/import/failed", "erp_cloud_erp_gl_journal:list");
        m.put("POST /erp_gl_journal", "erp_cloud_erp_gl_journal:add");
        m.put("PUT /erp_gl_journal", "erp_cloud_erp_gl_journal:edit");
        m.put("POST /erp_gl_journal/import", "erp_cloud_erp_gl_journal:add");
        m.put("POST /erp_gl_journal/save-with-children", "erp_cloud_erp_gl_journal:edit");
        m.put("DELETE /erp_gl_journal/{id}", "erp_cloud_erp_gl_journal:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlSubledger 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_subledger:*）。
 */
@Component
public class ErpGlSubledgerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_subledger/page", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/tree", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/options", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/bind-values", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/{id}", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/{id}/with-children", "erp_cloud_erp_gl_subledger:list");
        m.put("POST /erp_gl_subledger/export", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/import-template", "erp_cloud_erp_gl_subledger:list");
        m.put("GET /erp_gl_subledger/import/failed", "erp_cloud_erp_gl_subledger:list");
        m.put("POST /erp_gl_subledger", "erp_cloud_erp_gl_subledger:add");
        m.put("PUT /erp_gl_subledger", "erp_cloud_erp_gl_subledger:edit");
        m.put("POST /erp_gl_subledger/import", "erp_cloud_erp_gl_subledger:add");
        m.put("POST /erp_gl_subledger/save-with-children", "erp_cloud_erp_gl_subledger:edit");
        m.put("DELETE /erp_gl_subledger/{id}", "erp_cloud_erp_gl_subledger:remove");
        return m;
    }
}

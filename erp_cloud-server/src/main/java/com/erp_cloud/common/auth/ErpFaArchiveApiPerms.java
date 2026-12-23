package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaArchive 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_archive:*）。
 */
@Component
public class ErpFaArchiveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_archive/page", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/tree", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/options", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/bind-values", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/{id}", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/{id}/with-children", "erp_cloud_erp_fa_archive:list");
        m.put("POST /erp_fa_archive/export", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/import-template", "erp_cloud_erp_fa_archive:list");
        m.put("GET /erp_fa_archive/import/failed", "erp_cloud_erp_fa_archive:list");
        m.put("POST /erp_fa_archive", "erp_cloud_erp_fa_archive:add");
        m.put("PUT /erp_fa_archive", "erp_cloud_erp_fa_archive:edit");
        m.put("POST /erp_fa_archive/import", "erp_cloud_erp_fa_archive:add");
        m.put("POST /erp_fa_archive/save-with-children", "erp_cloud_erp_fa_archive:edit");
        m.put("DELETE /erp_fa_archive/{id}", "erp_cloud_erp_fa_archive:remove");
        return m;
    }
}

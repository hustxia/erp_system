package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmInstall 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_install:*）。
 */
@Component
public class ErpEmInstallApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_install/page", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/tree", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/options", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/bind-values", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/{id}", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/{id}/with-children", "erp_cloud_erp_em_install:list");
        m.put("POST /erp_em_install/export", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/import-template", "erp_cloud_erp_em_install:list");
        m.put("GET /erp_em_install/import/failed", "erp_cloud_erp_em_install:list");
        m.put("POST /erp_em_install", "erp_cloud_erp_em_install:add");
        m.put("PUT /erp_em_install", "erp_cloud_erp_em_install:edit");
        m.put("POST /erp_em_install/import", "erp_cloud_erp_em_install:add");
        m.put("POST /erp_em_install/save-with-children", "erp_cloud_erp_em_install:edit");
        m.put("DELETE /erp_em_install/{id}", "erp_cloud_erp_em_install:remove");
        return m;
    }
}

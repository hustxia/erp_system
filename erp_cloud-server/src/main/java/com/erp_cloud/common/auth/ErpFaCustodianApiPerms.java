package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaCustodian 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_custodian:*）。
 */
@Component
public class ErpFaCustodianApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_custodian/page", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/tree", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/options", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/bind-values", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/{id}", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/{id}/with-children", "erp_cloud_erp_fa_custodian:list");
        m.put("POST /erp_fa_custodian/export", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/import-template", "erp_cloud_erp_fa_custodian:list");
        m.put("GET /erp_fa_custodian/import/failed", "erp_cloud_erp_fa_custodian:list");
        m.put("POST /erp_fa_custodian", "erp_cloud_erp_fa_custodian:add");
        m.put("PUT /erp_fa_custodian", "erp_cloud_erp_fa_custodian:edit");
        m.put("POST /erp_fa_custodian/import", "erp_cloud_erp_fa_custodian:add");
        m.put("POST /erp_fa_custodian/save-with-children", "erp_cloud_erp_fa_custodian:edit");
        m.put("DELETE /erp_fa_custodian/{id}", "erp_cloud_erp_fa_custodian:remove");
        return m;
    }
}

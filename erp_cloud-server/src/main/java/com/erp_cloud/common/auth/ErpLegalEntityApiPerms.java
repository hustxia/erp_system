package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpLegalEntity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_legal_entity:*）。
 */
@Component
public class ErpLegalEntityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_legal_entity/page", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/tree", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/options", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/bind-values", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/{id}", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/{id}/with-children", "erp_cloud_erp_legal_entity:list");
        m.put("POST /erp_legal_entity/export", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/import-template", "erp_cloud_erp_legal_entity:list");
        m.put("GET /erp_legal_entity/import/failed", "erp_cloud_erp_legal_entity:list");
        m.put("POST /erp_legal_entity", "erp_cloud_erp_legal_entity:add");
        m.put("PUT /erp_legal_entity", "erp_cloud_erp_legal_entity:edit");
        m.put("POST /erp_legal_entity/import", "erp_cloud_erp_legal_entity:add");
        m.put("POST /erp_legal_entity/save-with-children", "erp_cloud_erp_legal_entity:edit");
        m.put("DELETE /erp_legal_entity/{id}", "erp_cloud_erp_legal_entity:remove");
        return m;
    }
}

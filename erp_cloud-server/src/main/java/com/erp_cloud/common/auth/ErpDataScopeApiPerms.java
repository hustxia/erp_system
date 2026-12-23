package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpDataScope 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_data_scope:*）。
 */
@Component
public class ErpDataScopeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_data_scope/page", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/tree", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/options", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/bind-values", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/{id}", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/{id}/with-children", "erp_cloud_erp_data_scope:list");
        m.put("POST /erp_data_scope/export", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/import-template", "erp_cloud_erp_data_scope:list");
        m.put("GET /erp_data_scope/import/failed", "erp_cloud_erp_data_scope:list");
        m.put("POST /erp_data_scope", "erp_cloud_erp_data_scope:add");
        m.put("PUT /erp_data_scope", "erp_cloud_erp_data_scope:edit");
        m.put("POST /erp_data_scope/import", "erp_cloud_erp_data_scope:add");
        m.put("POST /erp_data_scope/save-with-children", "erp_cloud_erp_data_scope:edit");
        m.put("DELETE /erp_data_scope/{id}", "erp_cloud_erp_data_scope:remove");
        return m;
    }
}

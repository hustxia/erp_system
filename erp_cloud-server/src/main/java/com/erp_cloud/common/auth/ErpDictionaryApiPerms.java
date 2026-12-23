package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpDictionary 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_dictionary:*）。
 */
@Component
public class ErpDictionaryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_dictionary/page", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/tree", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/options", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/bind-values", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/{id}", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/{id}/with-children", "erp_cloud_erp_dictionary:list");
        m.put("POST /erp_dictionary/export", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/import-template", "erp_cloud_erp_dictionary:list");
        m.put("GET /erp_dictionary/import/failed", "erp_cloud_erp_dictionary:list");
        m.put("POST /erp_dictionary", "erp_cloud_erp_dictionary:add");
        m.put("PUT /erp_dictionary", "erp_cloud_erp_dictionary:edit");
        m.put("POST /erp_dictionary/import", "erp_cloud_erp_dictionary:add");
        m.put("POST /erp_dictionary/save-with-children", "erp_cloud_erp_dictionary:edit");
        m.put("DELETE /erp_dictionary/{id}", "erp_cloud_erp_dictionary:remove");
        return m;
    }
}

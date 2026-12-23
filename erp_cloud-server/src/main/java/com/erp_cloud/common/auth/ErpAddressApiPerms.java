package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpAddress 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_address:*）。
 */
@Component
public class ErpAddressApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_address/page", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/tree", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/options", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/bind-values", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/{id}", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/{id}/with-children", "erp_cloud_erp_address:list");
        m.put("POST /erp_address/export", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/import-template", "erp_cloud_erp_address:list");
        m.put("GET /erp_address/import/failed", "erp_cloud_erp_address:list");
        m.put("POST /erp_address", "erp_cloud_erp_address:add");
        m.put("PUT /erp_address", "erp_cloud_erp_address:edit");
        m.put("POST /erp_address/import", "erp_cloud_erp_address:add");
        m.put("POST /erp_address/save-with-children", "erp_cloud_erp_address:edit");
        m.put("DELETE /erp_address/{id}", "erp_cloud_erp_address:remove");
        return m;
    }
}

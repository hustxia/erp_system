package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemExpiry 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_expiry:*）。
 */
@Component
public class ErpItemExpiryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_expiry/page", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/tree", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/options", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/bind-values", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/{id}", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/{id}/with-children", "erp_cloud_erp_item_expiry:list");
        m.put("POST /erp_item_expiry/export", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/import-template", "erp_cloud_erp_item_expiry:list");
        m.put("GET /erp_item_expiry/import/failed", "erp_cloud_erp_item_expiry:list");
        m.put("POST /erp_item_expiry", "erp_cloud_erp_item_expiry:add");
        m.put("PUT /erp_item_expiry", "erp_cloud_erp_item_expiry:edit");
        m.put("POST /erp_item_expiry/import", "erp_cloud_erp_item_expiry:add");
        m.put("POST /erp_item_expiry/save-with-children", "erp_cloud_erp_item_expiry:edit");
        m.put("DELETE /erp_item_expiry/{id}", "erp_cloud_erp_item_expiry:remove");
        return m;
    }
}

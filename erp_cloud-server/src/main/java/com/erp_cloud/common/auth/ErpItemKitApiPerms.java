package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemKit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_kit:*）。
 */
@Component
public class ErpItemKitApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_kit/page", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/tree", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/options", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/bind-values", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/{id}", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/{id}/with-children", "erp_cloud_erp_item_kit:list");
        m.put("POST /erp_item_kit/export", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/import-template", "erp_cloud_erp_item_kit:list");
        m.put("GET /erp_item_kit/import/failed", "erp_cloud_erp_item_kit:list");
        m.put("POST /erp_item_kit", "erp_cloud_erp_item_kit:add");
        m.put("PUT /erp_item_kit", "erp_cloud_erp_item_kit:edit");
        m.put("POST /erp_item_kit/import", "erp_cloud_erp_item_kit:add");
        m.put("POST /erp_item_kit/save-with-children", "erp_cloud_erp_item_kit:edit");
        m.put("DELETE /erp_item_kit/{id}", "erp_cloud_erp_item_kit:remove");
        return m;
    }
}

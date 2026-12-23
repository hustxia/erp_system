package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemOrigin 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_origin:*）。
 */
@Component
public class ErpItemOriginApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_origin/page", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/tree", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/options", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/bind-values", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/{id}", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/{id}/with-children", "erp_cloud_erp_item_origin:list");
        m.put("POST /erp_item_origin/export", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/import-template", "erp_cloud_erp_item_origin:list");
        m.put("GET /erp_item_origin/import/failed", "erp_cloud_erp_item_origin:list");
        m.put("POST /erp_item_origin", "erp_cloud_erp_item_origin:add");
        m.put("PUT /erp_item_origin", "erp_cloud_erp_item_origin:edit");
        m.put("POST /erp_item_origin/import", "erp_cloud_erp_item_origin:add");
        m.put("POST /erp_item_origin/save-with-children", "erp_cloud_erp_item_origin:edit");
        m.put("DELETE /erp_item_origin/{id}", "erp_cloud_erp_item_origin:remove");
        return m;
    }
}

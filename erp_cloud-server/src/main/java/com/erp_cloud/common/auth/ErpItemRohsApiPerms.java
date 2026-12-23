package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemRohs 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_rohs:*）。
 */
@Component
public class ErpItemRohsApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_rohs/page", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/tree", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/options", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/bind-values", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/{id}", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/{id}/with-children", "erp_cloud_erp_item_rohs:list");
        m.put("POST /erp_item_rohs/export", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/import-template", "erp_cloud_erp_item_rohs:list");
        m.put("GET /erp_item_rohs/import/failed", "erp_cloud_erp_item_rohs:list");
        m.put("POST /erp_item_rohs", "erp_cloud_erp_item_rohs:add");
        m.put("PUT /erp_item_rohs", "erp_cloud_erp_item_rohs:edit");
        m.put("POST /erp_item_rohs/import", "erp_cloud_erp_item_rohs:add");
        m.put("POST /erp_item_rohs/save-with-children", "erp_cloud_erp_item_rohs:edit");
        m.put("DELETE /erp_item_rohs/{id}", "erp_cloud_erp_item_rohs:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemBundle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_bundle:*）。
 */
@Component
public class ErpItemBundleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_bundle/page", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/tree", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/options", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/bind-values", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/{id}", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/{id}/with-children", "erp_cloud_erp_item_bundle:list");
        m.put("POST /erp_item_bundle/export", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/import-template", "erp_cloud_erp_item_bundle:list");
        m.put("GET /erp_item_bundle/import/failed", "erp_cloud_erp_item_bundle:list");
        m.put("POST /erp_item_bundle", "erp_cloud_erp_item_bundle:add");
        m.put("PUT /erp_item_bundle", "erp_cloud_erp_item_bundle:edit");
        m.put("POST /erp_item_bundle/import", "erp_cloud_erp_item_bundle:add");
        m.put("POST /erp_item_bundle/save-with-children", "erp_cloud_erp_item_bundle:edit");
        m.put("DELETE /erp_item_bundle/{id}", "erp_cloud_erp_item_bundle:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemStorage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_storage:*）。
 */
@Component
public class ErpItemStorageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_storage/page", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/tree", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/options", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/bind-values", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/{id}", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/{id}/with-children", "erp_cloud_erp_item_storage:list");
        m.put("POST /erp_item_storage/export", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/import-template", "erp_cloud_erp_item_storage:list");
        m.put("GET /erp_item_storage/import/failed", "erp_cloud_erp_item_storage:list");
        m.put("POST /erp_item_storage", "erp_cloud_erp_item_storage:add");
        m.put("PUT /erp_item_storage", "erp_cloud_erp_item_storage:edit");
        m.put("POST /erp_item_storage/import", "erp_cloud_erp_item_storage:add");
        m.put("POST /erp_item_storage/save-with-children", "erp_cloud_erp_item_storage:edit");
        m.put("DELETE /erp_item_storage/{id}", "erp_cloud_erp_item_storage:remove");
        return m;
    }
}

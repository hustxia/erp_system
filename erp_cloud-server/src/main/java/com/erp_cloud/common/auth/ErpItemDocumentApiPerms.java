package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemDocument 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_document:*）。
 */
@Component
public class ErpItemDocumentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_document/page", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/tree", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/options", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/bind-values", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/{id}", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/{id}/with-children", "erp_cloud_erp_item_document:list");
        m.put("POST /erp_item_document/export", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/import-template", "erp_cloud_erp_item_document:list");
        m.put("GET /erp_item_document/import/failed", "erp_cloud_erp_item_document:list");
        m.put("POST /erp_item_document", "erp_cloud_erp_item_document:add");
        m.put("PUT /erp_item_document", "erp_cloud_erp_item_document:edit");
        m.put("POST /erp_item_document/import", "erp_cloud_erp_item_document:add");
        m.put("POST /erp_item_document/save-with-children", "erp_cloud_erp_item_document:edit");
        m.put("DELETE /erp_item_document/{id}", "erp_cloud_erp_item_document:remove");
        return m;
    }
}

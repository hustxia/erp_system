package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOperation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_operation:*）。
 */
@Component
public class ErpOperationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_operation/page", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/tree", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/options", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/bind-values", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/{id}", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/{id}/with-children", "erp_cloud_erp_operation:list");
        m.put("POST /erp_operation/export", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/import-template", "erp_cloud_erp_operation:list");
        m.put("GET /erp_operation/import/failed", "erp_cloud_erp_operation:list");
        m.put("POST /erp_operation", "erp_cloud_erp_operation:add");
        m.put("PUT /erp_operation", "erp_cloud_erp_operation:edit");
        m.put("POST /erp_operation/import", "erp_cloud_erp_operation:add");
        m.put("POST /erp_operation/save-with-children", "erp_cloud_erp_operation:edit");
        m.put("DELETE /erp_operation/{id}", "erp_cloud_erp_operation:remove");
        return m;
    }
}

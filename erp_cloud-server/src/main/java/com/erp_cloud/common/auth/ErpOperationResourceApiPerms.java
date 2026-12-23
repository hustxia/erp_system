package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOperationResource 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_operation_resource:*）。
 */
@Component
public class ErpOperationResourceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_operation_resource/page", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/tree", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/options", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/bind-values", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/{id}", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/{id}/with-children", "erp_cloud_erp_operation_resource:list");
        m.put("POST /erp_operation_resource/export", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/import-template", "erp_cloud_erp_operation_resource:list");
        m.put("GET /erp_operation_resource/import/failed", "erp_cloud_erp_operation_resource:list");
        m.put("POST /erp_operation_resource", "erp_cloud_erp_operation_resource:add");
        m.put("PUT /erp_operation_resource", "erp_cloud_erp_operation_resource:edit");
        m.put("POST /erp_operation_resource/import", "erp_cloud_erp_operation_resource:add");
        m.put("POST /erp_operation_resource/save-with-children", "erp_cloud_erp_operation_resource:edit");
        m.put("DELETE /erp_operation_resource/{id}", "erp_cloud_erp_operation_resource:remove");
        return m;
    }
}

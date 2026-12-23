package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpParameter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_parameter:*）。
 */
@Component
public class ErpParameterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_parameter/page", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/tree", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/options", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/bind-values", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/{id}", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/{id}/with-children", "erp_cloud_erp_parameter:list");
        m.put("POST /erp_parameter/export", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/import-template", "erp_cloud_erp_parameter:list");
        m.put("GET /erp_parameter/import/failed", "erp_cloud_erp_parameter:list");
        m.put("POST /erp_parameter", "erp_cloud_erp_parameter:add");
        m.put("PUT /erp_parameter", "erp_cloud_erp_parameter:edit");
        m.put("POST /erp_parameter/import", "erp_cloud_erp_parameter:add");
        m.put("POST /erp_parameter/save-with-children", "erp_cloud_erp_parameter:edit");
        m.put("DELETE /erp_parameter/{id}", "erp_cloud_erp_parameter:remove");
        return m;
    }
}

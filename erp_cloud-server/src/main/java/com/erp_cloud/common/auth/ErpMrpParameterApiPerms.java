package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpParameter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_parameter:*）。
 */
@Component
public class ErpMrpParameterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_parameter/page", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/tree", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/options", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/bind-values", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/{id}", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/{id}/with-children", "erp_cloud_erp_mrp_parameter:list");
        m.put("POST /erp_mrp_parameter/export", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/import-template", "erp_cloud_erp_mrp_parameter:list");
        m.put("GET /erp_mrp_parameter/import/failed", "erp_cloud_erp_mrp_parameter:list");
        m.put("POST /erp_mrp_parameter", "erp_cloud_erp_mrp_parameter:add");
        m.put("PUT /erp_mrp_parameter", "erp_cloud_erp_mrp_parameter:edit");
        m.put("POST /erp_mrp_parameter/import", "erp_cloud_erp_mrp_parameter:add");
        m.put("POST /erp_mrp_parameter/save-with-children", "erp_cloud_erp_mrp_parameter:edit");
        m.put("DELETE /erp_mrp_parameter/{id}", "erp_cloud_erp_mrp_parameter:remove");
        return m;
    }
}

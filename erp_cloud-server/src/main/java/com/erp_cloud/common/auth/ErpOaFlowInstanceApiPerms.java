package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaFlowInstance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_flow_instance:*）。
 */
@Component
public class ErpOaFlowInstanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_flow_instance/page", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/tree", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/options", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/bind-values", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/{id}", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/{id}/with-children", "erp_cloud_erp_oa_flow_instance:list");
        m.put("POST /erp_oa_flow_instance/export", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/import-template", "erp_cloud_erp_oa_flow_instance:list");
        m.put("GET /erp_oa_flow_instance/import/failed", "erp_cloud_erp_oa_flow_instance:list");
        m.put("POST /erp_oa_flow_instance", "erp_cloud_erp_oa_flow_instance:add");
        m.put("PUT /erp_oa_flow_instance", "erp_cloud_erp_oa_flow_instance:edit");
        m.put("POST /erp_oa_flow_instance/import", "erp_cloud_erp_oa_flow_instance:add");
        m.put("POST /erp_oa_flow_instance/save-with-children", "erp_cloud_erp_oa_flow_instance:edit");
        m.put("DELETE /erp_oa_flow_instance/{id}", "erp_cloud_erp_oa_flow_instance:remove");
        return m;
    }
}

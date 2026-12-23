package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaFlowVariable 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_flow_variable:*）。
 */
@Component
public class ErpOaFlowVariableApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_flow_variable/page", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/tree", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/options", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/bind-values", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/{id}", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/{id}/with-children", "erp_cloud_erp_oa_flow_variable:list");
        m.put("POST /erp_oa_flow_variable/export", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/import-template", "erp_cloud_erp_oa_flow_variable:list");
        m.put("GET /erp_oa_flow_variable/import/failed", "erp_cloud_erp_oa_flow_variable:list");
        m.put("POST /erp_oa_flow_variable", "erp_cloud_erp_oa_flow_variable:add");
        m.put("PUT /erp_oa_flow_variable", "erp_cloud_erp_oa_flow_variable:edit");
        m.put("POST /erp_oa_flow_variable/import", "erp_cloud_erp_oa_flow_variable:add");
        m.put("POST /erp_oa_flow_variable/save-with-children", "erp_cloud_erp_oa_flow_variable:edit");
        m.put("DELETE /erp_oa_flow_variable/{id}", "erp_cloud_erp_oa_flow_variable:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaFlowNode 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_flow_node:*）。
 */
@Component
public class ErpOaFlowNodeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_flow_node/page", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/tree", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/options", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/bind-values", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/{id}", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/{id}/with-children", "erp_cloud_erp_oa_flow_node:list");
        m.put("POST /erp_oa_flow_node/export", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/import-template", "erp_cloud_erp_oa_flow_node:list");
        m.put("GET /erp_oa_flow_node/import/failed", "erp_cloud_erp_oa_flow_node:list");
        m.put("POST /erp_oa_flow_node", "erp_cloud_erp_oa_flow_node:add");
        m.put("PUT /erp_oa_flow_node", "erp_cloud_erp_oa_flow_node:edit");
        m.put("POST /erp_oa_flow_node/import", "erp_cloud_erp_oa_flow_node:add");
        m.put("POST /erp_oa_flow_node/save-with-children", "erp_cloud_erp_oa_flow_node:edit");
        m.put("DELETE /erp_oa_flow_node/{id}", "erp_cloud_erp_oa_flow_node:remove");
        return m;
    }
}

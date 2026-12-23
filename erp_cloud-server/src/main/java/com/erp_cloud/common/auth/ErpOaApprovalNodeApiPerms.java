package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaApprovalNode 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_approval_node:*）。
 */
@Component
public class ErpOaApprovalNodeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_approval_node/page", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/tree", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/options", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/bind-values", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/{id}", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/{id}/with-children", "erp_cloud_erp_oa_approval_node:list");
        m.put("POST /erp_oa_approval_node/export", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/import-template", "erp_cloud_erp_oa_approval_node:list");
        m.put("GET /erp_oa_approval_node/import/failed", "erp_cloud_erp_oa_approval_node:list");
        m.put("POST /erp_oa_approval_node", "erp_cloud_erp_oa_approval_node:add");
        m.put("PUT /erp_oa_approval_node", "erp_cloud_erp_oa_approval_node:edit");
        m.put("POST /erp_oa_approval_node/import", "erp_cloud_erp_oa_approval_node:add");
        m.put("POST /erp_oa_approval_node/save-with-children", "erp_cloud_erp_oa_approval_node:edit");
        m.put("DELETE /erp_oa_approval_node/{id}", "erp_cloud_erp_oa_approval_node:remove");
        return m;
    }
}

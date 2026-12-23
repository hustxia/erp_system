package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApprovalFlow 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_approval_flow:*）。
 */
@Component
public class ErpApprovalFlowApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_approval_flow/page", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/tree", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/options", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/bind-values", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/{id}", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/{id}/with-children", "erp_cloud_erp_approval_flow:list");
        m.put("POST /erp_approval_flow/export", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/import-template", "erp_cloud_erp_approval_flow:list");
        m.put("GET /erp_approval_flow/import/failed", "erp_cloud_erp_approval_flow:list");
        m.put("POST /erp_approval_flow", "erp_cloud_erp_approval_flow:add");
        m.put("PUT /erp_approval_flow", "erp_cloud_erp_approval_flow:edit");
        m.put("POST /erp_approval_flow/import", "erp_cloud_erp_approval_flow:add");
        m.put("POST /erp_approval_flow/save-with-children", "erp_cloud_erp_approval_flow:edit");
        m.put("DELETE /erp_approval_flow/{id}", "erp_cloud_erp_approval_flow:remove");
        return m;
    }
}

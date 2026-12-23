package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvIssue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_issue:*）。
 */
@Component
public class ErpInvIssueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_issue/page", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/tree", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/options", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/bind-values", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/{id}", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/{id}/with-children", "erp_cloud_erp_inv_issue:list");
        m.put("POST /erp_inv_issue/export", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/import-template", "erp_cloud_erp_inv_issue:list");
        m.put("GET /erp_inv_issue/import/failed", "erp_cloud_erp_inv_issue:list");
        m.put("POST /erp_inv_issue", "erp_cloud_erp_inv_issue:add");
        m.put("PUT /erp_inv_issue", "erp_cloud_erp_inv_issue:edit");
        m.put("POST /erp_inv_issue/import", "erp_cloud_erp_inv_issue:add");
        m.put("POST /erp_inv_issue/save-with-children", "erp_cloud_erp_inv_issue:edit");
        m.put("DELETE /erp_inv_issue/{id}", "erp_cloud_erp_inv_issue:remove");
        return m;
    }
}

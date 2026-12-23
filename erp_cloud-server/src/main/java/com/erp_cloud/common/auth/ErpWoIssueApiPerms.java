package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoIssue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_issue:*）。
 */
@Component
public class ErpWoIssueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_issue/page", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/tree", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/options", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/bind-values", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/{id}", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/{id}/with-children", "erp_cloud_erp_wo_issue:list");
        m.put("POST /erp_wo_issue/export", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/import-template", "erp_cloud_erp_wo_issue:list");
        m.put("GET /erp_wo_issue/import/failed", "erp_cloud_erp_wo_issue:list");
        m.put("POST /erp_wo_issue", "erp_cloud_erp_wo_issue:add");
        m.put("PUT /erp_wo_issue", "erp_cloud_erp_wo_issue:edit");
        m.put("POST /erp_wo_issue/import", "erp_cloud_erp_wo_issue:add");
        m.put("POST /erp_wo_issue/save-with-children", "erp_cloud_erp_wo_issue:edit");
        m.put("DELETE /erp_wo_issue/{id}", "erp_cloud_erp_wo_issue:remove");
        return m;
    }
}

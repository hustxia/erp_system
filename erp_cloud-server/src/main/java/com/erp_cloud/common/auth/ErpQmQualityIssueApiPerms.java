package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmQualityIssue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_quality_issue:*）。
 */
@Component
public class ErpQmQualityIssueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_quality_issue/page", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/tree", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/options", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/bind-values", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/{id}", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/{id}/with-children", "erp_cloud_erp_qm_quality_issue:list");
        m.put("POST /erp_qm_quality_issue/export", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/import-template", "erp_cloud_erp_qm_quality_issue:list");
        m.put("GET /erp_qm_quality_issue/import/failed", "erp_cloud_erp_qm_quality_issue:list");
        m.put("POST /erp_qm_quality_issue", "erp_cloud_erp_qm_quality_issue:add");
        m.put("PUT /erp_qm_quality_issue", "erp_cloud_erp_qm_quality_issue:edit");
        m.put("POST /erp_qm_quality_issue/import", "erp_cloud_erp_qm_quality_issue:add");
        m.put("POST /erp_qm_quality_issue/save-with-children", "erp_cloud_erp_qm_quality_issue:edit");
        m.put("DELETE /erp_qm_quality_issue/{id}", "erp_cloud_erp_qm_quality_issue:remove");
        return m;
    }
}

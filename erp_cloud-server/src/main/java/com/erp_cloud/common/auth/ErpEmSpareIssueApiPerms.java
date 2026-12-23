package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmSpareIssue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_spare_issue:*）。
 */
@Component
public class ErpEmSpareIssueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_spare_issue/page", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/tree", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/options", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/bind-values", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/{id}", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/{id}/with-children", "erp_cloud_erp_em_spare_issue:list");
        m.put("POST /erp_em_spare_issue/export", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/import-template", "erp_cloud_erp_em_spare_issue:list");
        m.put("GET /erp_em_spare_issue/import/failed", "erp_cloud_erp_em_spare_issue:list");
        m.put("POST /erp_em_spare_issue", "erp_cloud_erp_em_spare_issue:add");
        m.put("PUT /erp_em_spare_issue", "erp_cloud_erp_em_spare_issue:edit");
        m.put("POST /erp_em_spare_issue/import", "erp_cloud_erp_em_spare_issue:add");
        m.put("POST /erp_em_spare_issue/save-with-children", "erp_cloud_erp_em_spare_issue:edit");
        m.put("DELETE /erp_em_spare_issue/{id}", "erp_cloud_erp_em_spare_issue:remove");
        return m;
    }
}

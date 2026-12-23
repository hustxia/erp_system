package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaFeedback 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_feedback:*）。
 */
@Component
public class ErpOaFeedbackApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_feedback/page", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/tree", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/options", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/bind-values", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/{id}", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/{id}/with-children", "erp_cloud_erp_oa_feedback:list");
        m.put("POST /erp_oa_feedback/export", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/import-template", "erp_cloud_erp_oa_feedback:list");
        m.put("GET /erp_oa_feedback/import/failed", "erp_cloud_erp_oa_feedback:list");
        m.put("POST /erp_oa_feedback", "erp_cloud_erp_oa_feedback:add");
        m.put("PUT /erp_oa_feedback", "erp_cloud_erp_oa_feedback:edit");
        m.put("POST /erp_oa_feedback/import", "erp_cloud_erp_oa_feedback:add");
        m.put("POST /erp_oa_feedback/save-with-children", "erp_cloud_erp_oa_feedback:edit");
        m.put("DELETE /erp_oa_feedback/{id}", "erp_cloud_erp_oa_feedback:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmSurvey 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_survey:*）。
 */
@Component
public class ErpCrmSurveyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_survey/page", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/tree", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/options", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/bind-values", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/{id}", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/{id}/with-children", "erp_cloud_erp_crm_survey:list");
        m.put("POST /erp_crm_survey/export", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/import-template", "erp_cloud_erp_crm_survey:list");
        m.put("GET /erp_crm_survey/import/failed", "erp_cloud_erp_crm_survey:list");
        m.put("POST /erp_crm_survey", "erp_cloud_erp_crm_survey:add");
        m.put("PUT /erp_crm_survey", "erp_cloud_erp_crm_survey:edit");
        m.put("POST /erp_crm_survey/import", "erp_cloud_erp_crm_survey:add");
        m.put("POST /erp_crm_survey/save-with-children", "erp_cloud_erp_crm_survey:edit");
        m.put("DELETE /erp_crm_survey/{id}", "erp_cloud_erp_crm_survey:remove");
        return m;
    }
}

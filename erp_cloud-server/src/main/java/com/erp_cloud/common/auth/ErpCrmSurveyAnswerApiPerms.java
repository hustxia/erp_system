package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmSurveyAnswer 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_survey_answer:*）。
 */
@Component
public class ErpCrmSurveyAnswerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_survey_answer/page", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/tree", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/options", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/bind-values", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/{id}", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/{id}/with-children", "erp_cloud_erp_crm_survey_answer:list");
        m.put("POST /erp_crm_survey_answer/export", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/import-template", "erp_cloud_erp_crm_survey_answer:list");
        m.put("GET /erp_crm_survey_answer/import/failed", "erp_cloud_erp_crm_survey_answer:list");
        m.put("POST /erp_crm_survey_answer", "erp_cloud_erp_crm_survey_answer:add");
        m.put("PUT /erp_crm_survey_answer", "erp_cloud_erp_crm_survey_answer:edit");
        m.put("POST /erp_crm_survey_answer/import", "erp_cloud_erp_crm_survey_answer:add");
        m.put("POST /erp_crm_survey_answer/save-with-children", "erp_cloud_erp_crm_survey_answer:edit");
        m.put("DELETE /erp_crm_survey_answer/{id}", "erp_cloud_erp_crm_survey_answer:remove");
        return m;
    }
}

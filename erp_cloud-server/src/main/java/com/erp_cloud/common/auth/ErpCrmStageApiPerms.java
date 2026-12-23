package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmStage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_stage:*）。
 */
@Component
public class ErpCrmStageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_stage/page", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/tree", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/options", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/bind-values", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/{id}", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/{id}/with-children", "erp_cloud_erp_crm_stage:list");
        m.put("POST /erp_crm_stage/export", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/import-template", "erp_cloud_erp_crm_stage:list");
        m.put("GET /erp_crm_stage/import/failed", "erp_cloud_erp_crm_stage:list");
        m.put("POST /erp_crm_stage", "erp_cloud_erp_crm_stage:add");
        m.put("PUT /erp_crm_stage", "erp_cloud_erp_crm_stage:edit");
        m.put("POST /erp_crm_stage/import", "erp_cloud_erp_crm_stage:add");
        m.put("POST /erp_crm_stage/save-with-children", "erp_cloud_erp_crm_stage:edit");
        m.put("DELETE /erp_crm_stage/{id}", "erp_cloud_erp_crm_stage:remove");
        return m;
    }
}

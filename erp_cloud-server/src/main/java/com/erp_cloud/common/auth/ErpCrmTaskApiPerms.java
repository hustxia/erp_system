package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmTask 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_task:*）。
 */
@Component
public class ErpCrmTaskApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_task/page", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/tree", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/options", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/bind-values", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/{id}", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/{id}/with-children", "erp_cloud_erp_crm_task:list");
        m.put("POST /erp_crm_task/export", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/import-template", "erp_cloud_erp_crm_task:list");
        m.put("GET /erp_crm_task/import/failed", "erp_cloud_erp_crm_task:list");
        m.put("POST /erp_crm_task", "erp_cloud_erp_crm_task:add");
        m.put("PUT /erp_crm_task", "erp_cloud_erp_crm_task:edit");
        m.put("POST /erp_crm_task/import", "erp_cloud_erp_crm_task:add");
        m.put("POST /erp_crm_task/save-with-children", "erp_cloud_erp_crm_task:edit");
        m.put("DELETE /erp_crm_task/{id}", "erp_cloud_erp_crm_task:remove");
        return m;
    }
}

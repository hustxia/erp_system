package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmCall 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_call:*）。
 */
@Component
public class ErpCrmCallApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_call/page", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/tree", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/options", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/bind-values", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/{id}", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/{id}/with-children", "erp_cloud_erp_crm_call:list");
        m.put("POST /erp_crm_call/export", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/import-template", "erp_cloud_erp_crm_call:list");
        m.put("GET /erp_crm_call/import/failed", "erp_cloud_erp_crm_call:list");
        m.put("POST /erp_crm_call", "erp_cloud_erp_crm_call:add");
        m.put("PUT /erp_crm_call", "erp_cloud_erp_crm_call:edit");
        m.put("POST /erp_crm_call/import", "erp_cloud_erp_crm_call:add");
        m.put("POST /erp_crm_call/save-with-children", "erp_cloud_erp_crm_call:edit");
        m.put("DELETE /erp_crm_call/{id}", "erp_cloud_erp_crm_call:remove");
        return m;
    }
}

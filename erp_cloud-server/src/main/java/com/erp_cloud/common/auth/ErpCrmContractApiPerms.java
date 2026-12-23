package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmContract 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_contract:*）。
 */
@Component
public class ErpCrmContractApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_contract/page", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/tree", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/options", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/bind-values", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/{id}", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/{id}/with-children", "erp_cloud_erp_crm_contract:list");
        m.put("POST /erp_crm_contract/export", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/import-template", "erp_cloud_erp_crm_contract:list");
        m.put("GET /erp_crm_contract/import/failed", "erp_cloud_erp_crm_contract:list");
        m.put("POST /erp_crm_contract", "erp_cloud_erp_crm_contract:add");
        m.put("PUT /erp_crm_contract", "erp_cloud_erp_crm_contract:edit");
        m.put("POST /erp_crm_contract/import", "erp_cloud_erp_crm_contract:add");
        m.put("POST /erp_crm_contract/save-with-children", "erp_cloud_erp_crm_contract:edit");
        m.put("DELETE /erp_crm_contract/{id}", "erp_cloud_erp_crm_contract:remove");
        return m;
    }
}

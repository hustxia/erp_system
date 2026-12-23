package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrContract 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_contract:*）。
 */
@Component
public class ErpHrContractApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_contract/page", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/tree", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/options", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/bind-values", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/{id}", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/{id}/with-children", "erp_cloud_erp_hr_contract:list");
        m.put("POST /erp_hr_contract/export", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/import-template", "erp_cloud_erp_hr_contract:list");
        m.put("GET /erp_hr_contract/import/failed", "erp_cloud_erp_hr_contract:list");
        m.put("POST /erp_hr_contract", "erp_cloud_erp_hr_contract:add");
        m.put("PUT /erp_hr_contract", "erp_cloud_erp_hr_contract:edit");
        m.put("POST /erp_hr_contract/import", "erp_cloud_erp_hr_contract:add");
        m.put("POST /erp_hr_contract/save-with-children", "erp_cloud_erp_hr_contract:edit");
        m.put("DELETE /erp_hr_contract/{id}", "erp_cloud_erp_hr_contract:remove");
        return m;
    }
}

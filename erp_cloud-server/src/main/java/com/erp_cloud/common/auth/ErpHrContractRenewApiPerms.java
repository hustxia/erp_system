package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrContractRenew 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_contract_renew:*）。
 */
@Component
public class ErpHrContractRenewApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_contract_renew/page", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/tree", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/options", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/bind-values", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/{id}", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/{id}/with-children", "erp_cloud_erp_hr_contract_renew:list");
        m.put("POST /erp_hr_contract_renew/export", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/import-template", "erp_cloud_erp_hr_contract_renew:list");
        m.put("GET /erp_hr_contract_renew/import/failed", "erp_cloud_erp_hr_contract_renew:list");
        m.put("POST /erp_hr_contract_renew", "erp_cloud_erp_hr_contract_renew:add");
        m.put("PUT /erp_hr_contract_renew", "erp_cloud_erp_hr_contract_renew:edit");
        m.put("POST /erp_hr_contract_renew/import", "erp_cloud_erp_hr_contract_renew:add");
        m.put("POST /erp_hr_contract_renew/save-with-children", "erp_cloud_erp_hr_contract_renew:edit");
        m.put("DELETE /erp_hr_contract_renew/{id}", "erp_cloud_erp_hr_contract_renew:remove");
        return m;
    }
}

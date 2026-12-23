package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoContract 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_contract:*）。
 */
@Component
public class ErpSoContractApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_contract/page", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/tree", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/options", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/bind-values", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/{id}", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/{id}/with-children", "erp_cloud_erp_so_contract:list");
        m.put("POST /erp_so_contract/export", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/import-template", "erp_cloud_erp_so_contract:list");
        m.put("GET /erp_so_contract/import/failed", "erp_cloud_erp_so_contract:list");
        m.put("POST /erp_so_contract", "erp_cloud_erp_so_contract:add");
        m.put("PUT /erp_so_contract", "erp_cloud_erp_so_contract:edit");
        m.put("POST /erp_so_contract/import", "erp_cloud_erp_so_contract:add");
        m.put("POST /erp_so_contract/save-with-children", "erp_cloud_erp_so_contract:edit");
        m.put("DELETE /erp_so_contract/{id}", "erp_cloud_erp_so_contract:remove");
        return m;
    }
}

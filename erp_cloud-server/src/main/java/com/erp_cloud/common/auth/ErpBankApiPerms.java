package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBank 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bank:*）。
 */
@Component
public class ErpBankApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bank/page", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/tree", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/options", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/bind-values", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/{id}", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/{id}/with-children", "erp_cloud_erp_bank:list");
        m.put("POST /erp_bank/export", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/import-template", "erp_cloud_erp_bank:list");
        m.put("GET /erp_bank/import/failed", "erp_cloud_erp_bank:list");
        m.put("POST /erp_bank", "erp_cloud_erp_bank:add");
        m.put("PUT /erp_bank", "erp_cloud_erp_bank:edit");
        m.put("POST /erp_bank/import", "erp_cloud_erp_bank:add");
        m.put("POST /erp_bank/save-with-children", "erp_cloud_erp_bank:edit");
        m.put("DELETE /erp_bank/{id}", "erp_cloud_erp_bank:remove");
        return m;
    }
}

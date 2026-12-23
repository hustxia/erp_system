package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaLedger 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_ledger:*）。
 */
@Component
public class ErpFaLedgerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_ledger/page", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/tree", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/options", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/bind-values", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/{id}", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/{id}/with-children", "erp_cloud_erp_fa_ledger:list");
        m.put("POST /erp_fa_ledger/export", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/import-template", "erp_cloud_erp_fa_ledger:list");
        m.put("GET /erp_fa_ledger/import/failed", "erp_cloud_erp_fa_ledger:list");
        m.put("POST /erp_fa_ledger", "erp_cloud_erp_fa_ledger:add");
        m.put("PUT /erp_fa_ledger", "erp_cloud_erp_fa_ledger:edit");
        m.put("POST /erp_fa_ledger/import", "erp_cloud_erp_fa_ledger:add");
        m.put("POST /erp_fa_ledger/save-with-children", "erp_cloud_erp_fa_ledger:edit");
        m.put("DELETE /erp_fa_ledger/{id}", "erp_cloud_erp_fa_ledger:remove");
        return m;
    }
}

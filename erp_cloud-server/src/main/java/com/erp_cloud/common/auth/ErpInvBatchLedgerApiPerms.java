package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvBatchLedger 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_batch_ledger:*）。
 */
@Component
public class ErpInvBatchLedgerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_batch_ledger/page", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/tree", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/options", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/bind-values", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/{id}", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/{id}/with-children", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("POST /erp_inv_batch_ledger/export", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/import-template", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("GET /erp_inv_batch_ledger/import/failed", "erp_cloud_erp_inv_batch_ledger:list");
        m.put("POST /erp_inv_batch_ledger", "erp_cloud_erp_inv_batch_ledger:add");
        m.put("PUT /erp_inv_batch_ledger", "erp_cloud_erp_inv_batch_ledger:edit");
        m.put("POST /erp_inv_batch_ledger/import", "erp_cloud_erp_inv_batch_ledger:add");
        m.put("POST /erp_inv_batch_ledger/save-with-children", "erp_cloud_erp_inv_batch_ledger:edit");
        m.put("DELETE /erp_inv_batch_ledger/{id}", "erp_cloud_erp_inv_batch_ledger:remove");
        return m;
    }
}

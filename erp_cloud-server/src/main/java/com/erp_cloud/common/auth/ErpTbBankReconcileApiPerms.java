package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBankReconcile 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bank_reconcile:*）。
 */
@Component
public class ErpTbBankReconcileApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bank_reconcile/page", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/tree", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/options", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/bind-values", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/{id}", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/{id}/with-children", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("POST /erp_tb_bank_reconcile/export", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/import-template", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("GET /erp_tb_bank_reconcile/import/failed", "erp_cloud_erp_tb_bank_reconcile:list");
        m.put("POST /erp_tb_bank_reconcile", "erp_cloud_erp_tb_bank_reconcile:add");
        m.put("PUT /erp_tb_bank_reconcile", "erp_cloud_erp_tb_bank_reconcile:edit");
        m.put("POST /erp_tb_bank_reconcile/import", "erp_cloud_erp_tb_bank_reconcile:add");
        m.put("POST /erp_tb_bank_reconcile/save-with-children", "erp_cloud_erp_tb_bank_reconcile:edit");
        m.put("DELETE /erp_tb_bank_reconcile/{id}", "erp_cloud_erp_tb_bank_reconcile:remove");
        return m;
    }
}

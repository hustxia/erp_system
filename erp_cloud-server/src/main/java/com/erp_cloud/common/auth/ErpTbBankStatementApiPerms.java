package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBankStatement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bank_statement:*）。
 */
@Component
public class ErpTbBankStatementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bank_statement/page", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/tree", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/options", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/bind-values", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/{id}", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/{id}/with-children", "erp_cloud_erp_tb_bank_statement:list");
        m.put("POST /erp_tb_bank_statement/export", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/import-template", "erp_cloud_erp_tb_bank_statement:list");
        m.put("GET /erp_tb_bank_statement/import/failed", "erp_cloud_erp_tb_bank_statement:list");
        m.put("POST /erp_tb_bank_statement", "erp_cloud_erp_tb_bank_statement:add");
        m.put("PUT /erp_tb_bank_statement", "erp_cloud_erp_tb_bank_statement:edit");
        m.put("POST /erp_tb_bank_statement/import", "erp_cloud_erp_tb_bank_statement:add");
        m.put("POST /erp_tb_bank_statement/save-with-children", "erp_cloud_erp_tb_bank_statement:edit");
        m.put("DELETE /erp_tb_bank_statement/{id}", "erp_cloud_erp_tb_bank_statement:remove");
        return m;
    }
}

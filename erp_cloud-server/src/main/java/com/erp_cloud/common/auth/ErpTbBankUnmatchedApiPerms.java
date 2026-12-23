package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBankUnmatched 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bank_unmatched:*）。
 */
@Component
public class ErpTbBankUnmatchedApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bank_unmatched/page", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/tree", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/options", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/bind-values", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/{id}", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/{id}/with-children", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("POST /erp_tb_bank_unmatched/export", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/import-template", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("GET /erp_tb_bank_unmatched/import/failed", "erp_cloud_erp_tb_bank_unmatched:list");
        m.put("POST /erp_tb_bank_unmatched", "erp_cloud_erp_tb_bank_unmatched:add");
        m.put("PUT /erp_tb_bank_unmatched", "erp_cloud_erp_tb_bank_unmatched:edit");
        m.put("POST /erp_tb_bank_unmatched/import", "erp_cloud_erp_tb_bank_unmatched:add");
        m.put("POST /erp_tb_bank_unmatched/save-with-children", "erp_cloud_erp_tb_bank_unmatched:edit");
        m.put("DELETE /erp_tb_bank_unmatched/{id}", "erp_cloud_erp_tb_bank_unmatched:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbLoanRepay 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_loan_repay:*）。
 */
@Component
public class ErpTbLoanRepayApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_loan_repay/page", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/tree", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/options", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/bind-values", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/{id}", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/{id}/with-children", "erp_cloud_erp_tb_loan_repay:list");
        m.put("POST /erp_tb_loan_repay/export", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/import-template", "erp_cloud_erp_tb_loan_repay:list");
        m.put("GET /erp_tb_loan_repay/import/failed", "erp_cloud_erp_tb_loan_repay:list");
        m.put("POST /erp_tb_loan_repay", "erp_cloud_erp_tb_loan_repay:add");
        m.put("PUT /erp_tb_loan_repay", "erp_cloud_erp_tb_loan_repay:edit");
        m.put("POST /erp_tb_loan_repay/import", "erp_cloud_erp_tb_loan_repay:add");
        m.put("POST /erp_tb_loan_repay/save-with-children", "erp_cloud_erp_tb_loan_repay:edit");
        m.put("DELETE /erp_tb_loan_repay/{id}", "erp_cloud_erp_tb_loan_repay:remove");
        return m;
    }
}

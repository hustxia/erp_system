package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbLoan 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_loan:*）。
 */
@Component
public class ErpTbLoanApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_loan/page", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/tree", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/options", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/bind-values", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/{id}", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/{id}/with-children", "erp_cloud_erp_tb_loan:list");
        m.put("POST /erp_tb_loan/export", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/import-template", "erp_cloud_erp_tb_loan:list");
        m.put("GET /erp_tb_loan/import/failed", "erp_cloud_erp_tb_loan:list");
        m.put("POST /erp_tb_loan", "erp_cloud_erp_tb_loan:add");
        m.put("PUT /erp_tb_loan", "erp_cloud_erp_tb_loan:edit");
        m.put("POST /erp_tb_loan/import", "erp_cloud_erp_tb_loan:add");
        m.put("POST /erp_tb_loan/save-with-children", "erp_cloud_erp_tb_loan:edit");
        m.put("DELETE /erp_tb_loan/{id}", "erp_cloud_erp_tb_loan:remove");
        return m;
    }
}

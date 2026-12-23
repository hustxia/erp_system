package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbCredit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_credit:*）。
 */
@Component
public class ErpTbCreditApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_credit/page", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/tree", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/options", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/bind-values", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/{id}", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/{id}/with-children", "erp_cloud_erp_tb_credit:list");
        m.put("POST /erp_tb_credit/export", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/import-template", "erp_cloud_erp_tb_credit:list");
        m.put("GET /erp_tb_credit/import/failed", "erp_cloud_erp_tb_credit:list");
        m.put("POST /erp_tb_credit", "erp_cloud_erp_tb_credit:add");
        m.put("PUT /erp_tb_credit", "erp_cloud_erp_tb_credit:edit");
        m.put("POST /erp_tb_credit/import", "erp_cloud_erp_tb_credit:add");
        m.put("POST /erp_tb_credit/save-with-children", "erp_cloud_erp_tb_credit:edit");
        m.put("DELETE /erp_tb_credit/{id}", "erp_cloud_erp_tb_credit:remove");
        return m;
    }
}

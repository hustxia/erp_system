package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbBillPay 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_bill_pay:*）。
 */
@Component
public class ErpTbBillPayApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_bill_pay/page", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/tree", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/options", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/bind-values", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/{id}", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/{id}/with-children", "erp_cloud_erp_tb_bill_pay:list");
        m.put("POST /erp_tb_bill_pay/export", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/import-template", "erp_cloud_erp_tb_bill_pay:list");
        m.put("GET /erp_tb_bill_pay/import/failed", "erp_cloud_erp_tb_bill_pay:list");
        m.put("POST /erp_tb_bill_pay", "erp_cloud_erp_tb_bill_pay:add");
        m.put("PUT /erp_tb_bill_pay", "erp_cloud_erp_tb_bill_pay:edit");
        m.put("POST /erp_tb_bill_pay/import", "erp_cloud_erp_tb_bill_pay:add");
        m.put("POST /erp_tb_bill_pay/save-with-children", "erp_cloud_erp_tb_bill_pay:edit");
        m.put("DELETE /erp_tb_bill_pay/{id}", "erp_cloud_erp_tb_bill_pay:remove");
        return m;
    }
}

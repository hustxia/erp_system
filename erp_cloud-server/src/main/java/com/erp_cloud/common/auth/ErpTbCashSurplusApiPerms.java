package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbCashSurplus 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_cash_surplus:*）。
 */
@Component
public class ErpTbCashSurplusApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_cash_surplus/page", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/tree", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/options", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/bind-values", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/{id}", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/{id}/with-children", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("POST /erp_tb_cash_surplus/export", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/import-template", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("GET /erp_tb_cash_surplus/import/failed", "erp_cloud_erp_tb_cash_surplus:list");
        m.put("POST /erp_tb_cash_surplus", "erp_cloud_erp_tb_cash_surplus:add");
        m.put("PUT /erp_tb_cash_surplus", "erp_cloud_erp_tb_cash_surplus:edit");
        m.put("POST /erp_tb_cash_surplus/import", "erp_cloud_erp_tb_cash_surplus:add");
        m.put("POST /erp_tb_cash_surplus/save-with-children", "erp_cloud_erp_tb_cash_surplus:edit");
        m.put("DELETE /erp_tb_cash_surplus/{id}", "erp_cloud_erp_tb_cash_surplus:remove");
        return m;
    }
}

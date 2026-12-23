package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbFundForecast 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_fund_forecast:*）。
 */
@Component
public class ErpTbFundForecastApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_fund_forecast/page", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/tree", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/options", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/bind-values", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/{id}", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/{id}/with-children", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("POST /erp_tb_fund_forecast/export", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/import-template", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("GET /erp_tb_fund_forecast/import/failed", "erp_cloud_erp_tb_fund_forecast:list");
        m.put("POST /erp_tb_fund_forecast", "erp_cloud_erp_tb_fund_forecast:add");
        m.put("PUT /erp_tb_fund_forecast", "erp_cloud_erp_tb_fund_forecast:edit");
        m.put("POST /erp_tb_fund_forecast/import", "erp_cloud_erp_tb_fund_forecast:add");
        m.put("POST /erp_tb_fund_forecast/save-with-children", "erp_cloud_erp_tb_fund_forecast:edit");
        m.put("DELETE /erp_tb_fund_forecast/{id}", "erp_cloud_erp_tb_fund_forecast:remove");
        return m;
    }
}

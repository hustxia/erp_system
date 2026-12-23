package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoForecast 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_forecast:*）。
 */
@Component
public class ErpSoForecastApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_forecast/page", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/tree", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/options", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/bind-values", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/{id}", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/{id}/with-children", "erp_cloud_erp_so_forecast:list");
        m.put("POST /erp_so_forecast/export", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/import-template", "erp_cloud_erp_so_forecast:list");
        m.put("GET /erp_so_forecast/import/failed", "erp_cloud_erp_so_forecast:list");
        m.put("POST /erp_so_forecast", "erp_cloud_erp_so_forecast:add");
        m.put("PUT /erp_so_forecast", "erp_cloud_erp_so_forecast:edit");
        m.put("POST /erp_so_forecast/import", "erp_cloud_erp_so_forecast:add");
        m.put("POST /erp_so_forecast/save-with-children", "erp_cloud_erp_so_forecast:edit");
        m.put("DELETE /erp_so_forecast/{id}", "erp_cloud_erp_so_forecast:remove");
        return m;
    }
}

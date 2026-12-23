package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrPerformance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_performance:*）。
 */
@Component
public class ErpHrPerformanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_performance/page", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/tree", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/options", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/bind-values", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/{id}", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/{id}/with-children", "erp_cloud_erp_hr_performance:list");
        m.put("POST /erp_hr_performance/export", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/import-template", "erp_cloud_erp_hr_performance:list");
        m.put("GET /erp_hr_performance/import/failed", "erp_cloud_erp_hr_performance:list");
        m.put("POST /erp_hr_performance", "erp_cloud_erp_hr_performance:add");
        m.put("PUT /erp_hr_performance", "erp_cloud_erp_hr_performance:edit");
        m.put("POST /erp_hr_performance/import", "erp_cloud_erp_hr_performance:add");
        m.put("POST /erp_hr_performance/save-with-children", "erp_cloud_erp_hr_performance:edit");
        m.put("DELETE /erp_hr_performance/{id}", "erp_cloud_erp_hr_performance:remove");
        return m;
    }
}

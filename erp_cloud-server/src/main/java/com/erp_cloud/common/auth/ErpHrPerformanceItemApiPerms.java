package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrPerformanceItem 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_performance_item:*）。
 */
@Component
public class ErpHrPerformanceItemApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_performance_item/page", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/tree", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/options", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/bind-values", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/{id}", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/{id}/with-children", "erp_cloud_erp_hr_performance_item:list");
        m.put("POST /erp_hr_performance_item/export", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/import-template", "erp_cloud_erp_hr_performance_item:list");
        m.put("GET /erp_hr_performance_item/import/failed", "erp_cloud_erp_hr_performance_item:list");
        m.put("POST /erp_hr_performance_item", "erp_cloud_erp_hr_performance_item:add");
        m.put("PUT /erp_hr_performance_item", "erp_cloud_erp_hr_performance_item:edit");
        m.put("POST /erp_hr_performance_item/import", "erp_cloud_erp_hr_performance_item:add");
        m.put("POST /erp_hr_performance_item/save-with-children", "erp_cloud_erp_hr_performance_item:edit");
        m.put("DELETE /erp_hr_performance_item/{id}", "erp_cloud_erp_hr_performance_item:remove");
        return m;
    }
}

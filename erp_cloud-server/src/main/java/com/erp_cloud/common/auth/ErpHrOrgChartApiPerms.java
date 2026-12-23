package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrOrgChart 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_org_chart:*）。
 */
@Component
public class ErpHrOrgChartApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_org_chart/page", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/tree", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/options", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/bind-values", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/{id}", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/{id}/with-children", "erp_cloud_erp_hr_org_chart:list");
        m.put("POST /erp_hr_org_chart/export", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/import-template", "erp_cloud_erp_hr_org_chart:list");
        m.put("GET /erp_hr_org_chart/import/failed", "erp_cloud_erp_hr_org_chart:list");
        m.put("POST /erp_hr_org_chart", "erp_cloud_erp_hr_org_chart:add");
        m.put("PUT /erp_hr_org_chart", "erp_cloud_erp_hr_org_chart:edit");
        m.put("POST /erp_hr_org_chart/import", "erp_cloud_erp_hr_org_chart:add");
        m.put("POST /erp_hr_org_chart/save-with-children", "erp_cloud_erp_hr_org_chart:edit");
        m.put("DELETE /erp_hr_org_chart/{id}", "erp_cloud_erp_hr_org_chart:remove");
        return m;
    }
}

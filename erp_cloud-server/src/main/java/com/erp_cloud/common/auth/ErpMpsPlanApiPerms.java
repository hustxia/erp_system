package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMpsPlan 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mps_plan:*）。
 */
@Component
public class ErpMpsPlanApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mps_plan/page", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/tree", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/options", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/bind-values", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/{id}", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/{id}/with-children", "erp_cloud_erp_mps_plan:list");
        m.put("POST /erp_mps_plan/export", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/import-template", "erp_cloud_erp_mps_plan:list");
        m.put("GET /erp_mps_plan/import/failed", "erp_cloud_erp_mps_plan:list");
        m.put("POST /erp_mps_plan", "erp_cloud_erp_mps_plan:add");
        m.put("PUT /erp_mps_plan", "erp_cloud_erp_mps_plan:edit");
        m.put("POST /erp_mps_plan/import", "erp_cloud_erp_mps_plan:add");
        m.put("POST /erp_mps_plan/save-with-children", "erp_cloud_erp_mps_plan:edit");
        m.put("DELETE /erp_mps_plan/{id}", "erp_cloud_erp_mps_plan:remove");
        return m;
    }
}

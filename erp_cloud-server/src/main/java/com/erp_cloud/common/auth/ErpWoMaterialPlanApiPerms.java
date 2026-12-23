package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoMaterialPlan 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_material_plan:*）。
 */
@Component
public class ErpWoMaterialPlanApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_material_plan/page", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/tree", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/options", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/bind-values", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/{id}", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/{id}/with-children", "erp_cloud_erp_wo_material_plan:list");
        m.put("POST /erp_wo_material_plan/export", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/import-template", "erp_cloud_erp_wo_material_plan:list");
        m.put("GET /erp_wo_material_plan/import/failed", "erp_cloud_erp_wo_material_plan:list");
        m.put("POST /erp_wo_material_plan", "erp_cloud_erp_wo_material_plan:add");
        m.put("PUT /erp_wo_material_plan", "erp_cloud_erp_wo_material_plan:edit");
        m.put("POST /erp_wo_material_plan/import", "erp_cloud_erp_wo_material_plan:add");
        m.put("POST /erp_wo_material_plan/save-with-children", "erp_cloud_erp_wo_material_plan:edit");
        m.put("DELETE /erp_wo_material_plan/{id}", "erp_cloud_erp_wo_material_plan:remove");
        return m;
    }
}

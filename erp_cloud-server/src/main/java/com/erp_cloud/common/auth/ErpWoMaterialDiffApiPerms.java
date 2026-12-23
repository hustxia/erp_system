package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoMaterialDiff 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_material_diff:*）。
 */
@Component
public class ErpWoMaterialDiffApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_material_diff/page", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/tree", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/options", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/bind-values", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/{id}", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/{id}/with-children", "erp_cloud_erp_wo_material_diff:list");
        m.put("POST /erp_wo_material_diff/export", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/import-template", "erp_cloud_erp_wo_material_diff:list");
        m.put("GET /erp_wo_material_diff/import/failed", "erp_cloud_erp_wo_material_diff:list");
        m.put("POST /erp_wo_material_diff", "erp_cloud_erp_wo_material_diff:add");
        m.put("PUT /erp_wo_material_diff", "erp_cloud_erp_wo_material_diff:edit");
        m.put("POST /erp_wo_material_diff/import", "erp_cloud_erp_wo_material_diff:add");
        m.put("POST /erp_wo_material_diff/save-with-children", "erp_cloud_erp_wo_material_diff:edit");
        m.put("DELETE /erp_wo_material_diff/{id}", "erp_cloud_erp_wo_material_diff:remove");
        return m;
    }
}

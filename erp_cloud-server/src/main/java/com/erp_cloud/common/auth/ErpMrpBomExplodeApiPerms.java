package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpBomExplode 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_bom_explode:*）。
 */
@Component
public class ErpMrpBomExplodeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_bom_explode/page", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/tree", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/options", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/bind-values", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/{id}", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/{id}/with-children", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("POST /erp_mrp_bom_explode/export", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/import-template", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("GET /erp_mrp_bom_explode/import/failed", "erp_cloud_erp_mrp_bom_explode:list");
        m.put("POST /erp_mrp_bom_explode", "erp_cloud_erp_mrp_bom_explode:add");
        m.put("PUT /erp_mrp_bom_explode", "erp_cloud_erp_mrp_bom_explode:edit");
        m.put("POST /erp_mrp_bom_explode/import", "erp_cloud_erp_mrp_bom_explode:add");
        m.put("POST /erp_mrp_bom_explode/save-with-children", "erp_cloud_erp_mrp_bom_explode:edit");
        m.put("DELETE /erp_mrp_bom_explode/{id}", "erp_cloud_erp_mrp_bom_explode:remove");
        return m;
    }
}

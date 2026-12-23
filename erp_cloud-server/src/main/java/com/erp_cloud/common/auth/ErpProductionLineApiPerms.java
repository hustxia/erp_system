package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductionLine 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_production_line:*）。
 */
@Component
public class ErpProductionLineApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_production_line/page", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/tree", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/options", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/bind-values", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/{id}", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/{id}/with-children", "erp_cloud_erp_production_line:list");
        m.put("POST /erp_production_line/export", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/import-template", "erp_cloud_erp_production_line:list");
        m.put("GET /erp_production_line/import/failed", "erp_cloud_erp_production_line:list");
        m.put("POST /erp_production_line", "erp_cloud_erp_production_line:add");
        m.put("PUT /erp_production_line", "erp_cloud_erp_production_line:edit");
        m.put("POST /erp_production_line/import", "erp_cloud_erp_production_line:add");
        m.put("POST /erp_production_line/save-with-children", "erp_cloud_erp_production_line:edit");
        m.put("DELETE /erp_production_line/{id}", "erp_cloud_erp_production_line:remove");
        return m;
    }
}

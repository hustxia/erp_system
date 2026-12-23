package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomChange 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_change:*）。
 */
@Component
public class ErpBomChangeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_change/page", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/tree", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/options", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/bind-values", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/{id}", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/{id}/with-children", "erp_cloud_erp_bom_change:list");
        m.put("POST /erp_bom_change/export", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/import-template", "erp_cloud_erp_bom_change:list");
        m.put("GET /erp_bom_change/import/failed", "erp_cloud_erp_bom_change:list");
        m.put("POST /erp_bom_change", "erp_cloud_erp_bom_change:add");
        m.put("PUT /erp_bom_change", "erp_cloud_erp_bom_change:edit");
        m.put("POST /erp_bom_change/import", "erp_cloud_erp_bom_change:add");
        m.put("POST /erp_bom_change/save-with-children", "erp_cloud_erp_bom_change:edit");
        m.put("DELETE /erp_bom_change/{id}", "erp_cloud_erp_bom_change:remove");
        return m;
    }
}

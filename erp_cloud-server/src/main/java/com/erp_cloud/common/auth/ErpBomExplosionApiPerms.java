package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomExplosion 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_explosion:*）。
 */
@Component
public class ErpBomExplosionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_explosion/page", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/tree", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/options", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/bind-values", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/{id}", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/{id}/with-children", "erp_cloud_erp_bom_explosion:list");
        m.put("POST /erp_bom_explosion/export", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/import-template", "erp_cloud_erp_bom_explosion:list");
        m.put("GET /erp_bom_explosion/import/failed", "erp_cloud_erp_bom_explosion:list");
        m.put("POST /erp_bom_explosion", "erp_cloud_erp_bom_explosion:add");
        m.put("PUT /erp_bom_explosion", "erp_cloud_erp_bom_explosion:edit");
        m.put("POST /erp_bom_explosion/import", "erp_cloud_erp_bom_explosion:add");
        m.put("POST /erp_bom_explosion/save-with-children", "erp_cloud_erp_bom_explosion:edit");
        m.put("DELETE /erp_bom_explosion/{id}", "erp_cloud_erp_bom_explosion:remove");
        return m;
    }
}

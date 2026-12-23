package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomPhantom 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_phantom:*）。
 */
@Component
public class ErpBomPhantomApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_phantom/page", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/tree", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/options", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/bind-values", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/{id}", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/{id}/with-children", "erp_cloud_erp_bom_phantom:list");
        m.put("POST /erp_bom_phantom/export", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/import-template", "erp_cloud_erp_bom_phantom:list");
        m.put("GET /erp_bom_phantom/import/failed", "erp_cloud_erp_bom_phantom:list");
        m.put("POST /erp_bom_phantom", "erp_cloud_erp_bom_phantom:add");
        m.put("PUT /erp_bom_phantom", "erp_cloud_erp_bom_phantom:edit");
        m.put("POST /erp_bom_phantom/import", "erp_cloud_erp_bom_phantom:add");
        m.put("POST /erp_bom_phantom/save-with-children", "erp_cloud_erp_bom_phantom:edit");
        m.put("DELETE /erp_bom_phantom/{id}", "erp_cloud_erp_bom_phantom:remove");
        return m;
    }
}

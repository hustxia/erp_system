package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomConfig 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_config:*）。
 */
@Component
public class ErpBomConfigApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_config/page", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/tree", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/options", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/bind-values", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/{id}", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/{id}/with-children", "erp_cloud_erp_bom_config:list");
        m.put("POST /erp_bom_config/export", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/import-template", "erp_cloud_erp_bom_config:list");
        m.put("GET /erp_bom_config/import/failed", "erp_cloud_erp_bom_config:list");
        m.put("POST /erp_bom_config", "erp_cloud_erp_bom_config:add");
        m.put("PUT /erp_bom_config", "erp_cloud_erp_bom_config:edit");
        m.put("POST /erp_bom_config/import", "erp_cloud_erp_bom_config:add");
        m.put("POST /erp_bom_config/save-with-children", "erp_cloud_erp_bom_config:edit");
        m.put("DELETE /erp_bom_config/{id}", "erp_cloud_erp_bom_config:remove");
        return m;
    }
}

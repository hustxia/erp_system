package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBomTemplate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bom_template:*）。
 */
@Component
public class ErpBomTemplateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bom_template/page", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/tree", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/options", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/bind-values", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/{id}", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/{id}/with-children", "erp_cloud_erp_bom_template:list");
        m.put("POST /erp_bom_template/export", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/import-template", "erp_cloud_erp_bom_template:list");
        m.put("GET /erp_bom_template/import/failed", "erp_cloud_erp_bom_template:list");
        m.put("POST /erp_bom_template", "erp_cloud_erp_bom_template:add");
        m.put("PUT /erp_bom_template", "erp_cloud_erp_bom_template:edit");
        m.put("POST /erp_bom_template/import", "erp_cloud_erp_bom_template:add");
        m.put("POST /erp_bom_template/save-with-children", "erp_cloud_erp_bom_template:edit");
        m.put("DELETE /erp_bom_template/{id}", "erp_cloud_erp_bom_template:remove");
        return m;
    }
}

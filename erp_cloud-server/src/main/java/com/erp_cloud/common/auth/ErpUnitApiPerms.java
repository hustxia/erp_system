package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpUnit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_unit:*）。
 */
@Component
public class ErpUnitApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_unit/page", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/tree", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/options", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/bind-values", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/{id}", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/{id}/with-children", "erp_cloud_erp_unit:list");
        m.put("POST /erp_unit/export", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/import-template", "erp_cloud_erp_unit:list");
        m.put("GET /erp_unit/import/failed", "erp_cloud_erp_unit:list");
        m.put("POST /erp_unit", "erp_cloud_erp_unit:add");
        m.put("PUT /erp_unit", "erp_cloud_erp_unit:edit");
        m.put("POST /erp_unit/import", "erp_cloud_erp_unit:add");
        m.put("POST /erp_unit/save-with-children", "erp_cloud_erp_unit:edit");
        m.put("DELETE /erp_unit/{id}", "erp_cloud_erp_unit:remove");
        return m;
    }
}

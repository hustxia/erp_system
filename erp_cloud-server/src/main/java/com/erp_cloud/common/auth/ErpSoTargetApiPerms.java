package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoTarget 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_target:*）。
 */
@Component
public class ErpSoTargetApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_target/page", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/tree", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/options", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/bind-values", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/{id}", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/{id}/with-children", "erp_cloud_erp_so_target:list");
        m.put("POST /erp_so_target/export", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/import-template", "erp_cloud_erp_so_target:list");
        m.put("GET /erp_so_target/import/failed", "erp_cloud_erp_so_target:list");
        m.put("POST /erp_so_target", "erp_cloud_erp_so_target:add");
        m.put("PUT /erp_so_target", "erp_cloud_erp_so_target:edit");
        m.put("POST /erp_so_target/import", "erp_cloud_erp_so_target:add");
        m.put("POST /erp_so_target/save-with-children", "erp_cloud_erp_so_target:edit");
        m.put("DELETE /erp_so_target/{id}", "erp_cloud_erp_so_target:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaMaintenance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_maintenance:*）。
 */
@Component
public class ErpFaMaintenanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_maintenance/page", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/tree", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/options", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/bind-values", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/{id}", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/{id}/with-children", "erp_cloud_erp_fa_maintenance:list");
        m.put("POST /erp_fa_maintenance/export", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/import-template", "erp_cloud_erp_fa_maintenance:list");
        m.put("GET /erp_fa_maintenance/import/failed", "erp_cloud_erp_fa_maintenance:list");
        m.put("POST /erp_fa_maintenance", "erp_cloud_erp_fa_maintenance:add");
        m.put("PUT /erp_fa_maintenance", "erp_cloud_erp_fa_maintenance:edit");
        m.put("POST /erp_fa_maintenance/import", "erp_cloud_erp_fa_maintenance:add");
        m.put("POST /erp_fa_maintenance/save-with-children", "erp_cloud_erp_fa_maintenance:edit");
        m.put("DELETE /erp_fa_maintenance/{id}", "erp_cloud_erp_fa_maintenance:remove");
        return m;
    }
}

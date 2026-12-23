package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmMaintenance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_maintenance:*）。
 */
@Component
public class ErpEmMaintenanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_maintenance/page", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/tree", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/options", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/bind-values", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/{id}", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/{id}/with-children", "erp_cloud_erp_em_maintenance:list");
        m.put("POST /erp_em_maintenance/export", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/import-template", "erp_cloud_erp_em_maintenance:list");
        m.put("GET /erp_em_maintenance/import/failed", "erp_cloud_erp_em_maintenance:list");
        m.put("POST /erp_em_maintenance", "erp_cloud_erp_em_maintenance:add");
        m.put("PUT /erp_em_maintenance", "erp_cloud_erp_em_maintenance:edit");
        m.put("POST /erp_em_maintenance/import", "erp_cloud_erp_em_maintenance:add");
        m.put("POST /erp_em_maintenance/save-with-children", "erp_cloud_erp_em_maintenance:edit");
        m.put("DELETE /erp_em_maintenance/{id}", "erp_cloud_erp_em_maintenance:remove");
        return m;
    }
}

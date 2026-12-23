package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWorkstation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_workstation:*）。
 */
@Component
public class ErpWorkstationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_workstation/page", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/tree", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/options", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/bind-values", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/{id}", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/{id}/with-children", "erp_cloud_erp_workstation:list");
        m.put("POST /erp_workstation/export", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/import-template", "erp_cloud_erp_workstation:list");
        m.put("GET /erp_workstation/import/failed", "erp_cloud_erp_workstation:list");
        m.put("POST /erp_workstation", "erp_cloud_erp_workstation:add");
        m.put("PUT /erp_workstation", "erp_cloud_erp_workstation:edit");
        m.put("POST /erp_workstation/import", "erp_cloud_erp_workstation:add");
        m.put("POST /erp_workstation/save-with-children", "erp_cloud_erp_workstation:edit");
        m.put("DELETE /erp_workstation/{id}", "erp_cloud_erp_workstation:remove");
        return m;
    }
}

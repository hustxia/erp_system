package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmFault 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_fault:*）。
 */
@Component
public class ErpEmFaultApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_fault/page", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/tree", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/options", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/bind-values", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/{id}", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/{id}/with-children", "erp_cloud_erp_em_fault:list");
        m.put("POST /erp_em_fault/export", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/import-template", "erp_cloud_erp_em_fault:list");
        m.put("GET /erp_em_fault/import/failed", "erp_cloud_erp_em_fault:list");
        m.put("POST /erp_em_fault", "erp_cloud_erp_em_fault:add");
        m.put("PUT /erp_em_fault", "erp_cloud_erp_em_fault:edit");
        m.put("POST /erp_em_fault/import", "erp_cloud_erp_em_fault:add");
        m.put("POST /erp_em_fault/save-with-children", "erp_cloud_erp_em_fault:edit");
        m.put("DELETE /erp_em_fault/{id}", "erp_cloud_erp_em_fault:remove");
        return m;
    }
}

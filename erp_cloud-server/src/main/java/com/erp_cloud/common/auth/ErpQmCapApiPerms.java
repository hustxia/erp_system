package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmCap 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_cap:*）。
 */
@Component
public class ErpQmCapApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_cap/page", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/tree", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/options", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/bind-values", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/{id}", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/{id}/with-children", "erp_cloud_erp_qm_cap:list");
        m.put("POST /erp_qm_cap/export", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/import-template", "erp_cloud_erp_qm_cap:list");
        m.put("GET /erp_qm_cap/import/failed", "erp_cloud_erp_qm_cap:list");
        m.put("POST /erp_qm_cap", "erp_cloud_erp_qm_cap:add");
        m.put("PUT /erp_qm_cap", "erp_cloud_erp_qm_cap:edit");
        m.put("POST /erp_qm_cap/import", "erp_cloud_erp_qm_cap:add");
        m.put("POST /erp_qm_cap/save-with-children", "erp_cloud_erp_qm_cap:edit");
        m.put("DELETE /erp_qm_cap/{id}", "erp_cloud_erp_qm_cap:remove");
        return m;
    }
}

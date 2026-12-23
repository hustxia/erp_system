package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmIncoming 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_incoming:*）。
 */
@Component
public class ErpQmIncomingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_incoming/page", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/tree", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/options", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/bind-values", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/{id}", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/{id}/with-children", "erp_cloud_erp_qm_incoming:list");
        m.put("POST /erp_qm_incoming/export", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/import-template", "erp_cloud_erp_qm_incoming:list");
        m.put("GET /erp_qm_incoming/import/failed", "erp_cloud_erp_qm_incoming:list");
        m.put("POST /erp_qm_incoming", "erp_cloud_erp_qm_incoming:add");
        m.put("PUT /erp_qm_incoming", "erp_cloud_erp_qm_incoming:edit");
        m.put("POST /erp_qm_incoming/import", "erp_cloud_erp_qm_incoming:add");
        m.put("POST /erp_qm_incoming/save-with-children", "erp_cloud_erp_qm_incoming:edit");
        m.put("DELETE /erp_qm_incoming/{id}", "erp_cloud_erp_qm_incoming:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmClaim 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_claim:*）。
 */
@Component
public class ErpQmClaimApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_claim/page", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/tree", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/options", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/bind-values", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/{id}", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/{id}/with-children", "erp_cloud_erp_qm_claim:list");
        m.put("POST /erp_qm_claim/export", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/import-template", "erp_cloud_erp_qm_claim:list");
        m.put("GET /erp_qm_claim/import/failed", "erp_cloud_erp_qm_claim:list");
        m.put("POST /erp_qm_claim", "erp_cloud_erp_qm_claim:add");
        m.put("PUT /erp_qm_claim", "erp_cloud_erp_qm_claim:edit");
        m.put("POST /erp_qm_claim/import", "erp_cloud_erp_qm_claim:add");
        m.put("POST /erp_qm_claim/save-with-children", "erp_cloud_erp_qm_claim:edit");
        m.put("DELETE /erp_qm_claim/{id}", "erp_cloud_erp_qm_claim:remove");
        return m;
    }
}

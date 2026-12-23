package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoClaim 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_claim:*）。
 */
@Component
public class ErpPoClaimApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_claim/page", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/tree", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/options", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/bind-values", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/{id}", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/{id}/with-children", "erp_cloud_erp_po_claim:list");
        m.put("POST /erp_po_claim/export", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/import-template", "erp_cloud_erp_po_claim:list");
        m.put("GET /erp_po_claim/import/failed", "erp_cloud_erp_po_claim:list");
        m.put("POST /erp_po_claim", "erp_cloud_erp_po_claim:add");
        m.put("PUT /erp_po_claim", "erp_cloud_erp_po_claim:edit");
        m.put("POST /erp_po_claim/import", "erp_cloud_erp_po_claim:add");
        m.put("POST /erp_po_claim/save-with-children", "erp_cloud_erp_po_claim:edit");
        m.put("DELETE /erp_po_claim/{id}", "erp_cloud_erp_po_claim:remove");
        return m;
    }
}

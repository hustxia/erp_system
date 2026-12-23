package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSettlementTerm 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_settlement_term:*）。
 */
@Component
public class ErpSettlementTermApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_settlement_term/page", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/tree", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/options", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/bind-values", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/{id}", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/{id}/with-children", "erp_cloud_erp_settlement_term:list");
        m.put("POST /erp_settlement_term/export", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/import-template", "erp_cloud_erp_settlement_term:list");
        m.put("GET /erp_settlement_term/import/failed", "erp_cloud_erp_settlement_term:list");
        m.put("POST /erp_settlement_term", "erp_cloud_erp_settlement_term:add");
        m.put("PUT /erp_settlement_term", "erp_cloud_erp_settlement_term:edit");
        m.put("POST /erp_settlement_term/import", "erp_cloud_erp_settlement_term:add");
        m.put("POST /erp_settlement_term/save-with-children", "erp_cloud_erp_settlement_term:edit");
        m.put("DELETE /erp_settlement_term/{id}", "erp_cloud_erp_settlement_term:remove");
        return m;
    }
}

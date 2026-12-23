package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApDispute 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_dispute:*）。
 */
@Component
public class ErpApDisputeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_dispute/page", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/tree", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/options", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/bind-values", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/{id}", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/{id}/with-children", "erp_cloud_erp_ap_dispute:list");
        m.put("POST /erp_ap_dispute/export", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/import-template", "erp_cloud_erp_ap_dispute:list");
        m.put("GET /erp_ap_dispute/import/failed", "erp_cloud_erp_ap_dispute:list");
        m.put("POST /erp_ap_dispute", "erp_cloud_erp_ap_dispute:add");
        m.put("PUT /erp_ap_dispute", "erp_cloud_erp_ap_dispute:edit");
        m.put("POST /erp_ap_dispute/import", "erp_cloud_erp_ap_dispute:add");
        m.put("POST /erp_ap_dispute/save-with-children", "erp_cloud_erp_ap_dispute:edit");
        m.put("DELETE /erp_ap_dispute/{id}", "erp_cloud_erp_ap_dispute:remove");
        return m;
    }
}

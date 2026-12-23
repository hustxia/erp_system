package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArDispute 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_dispute:*）。
 */
@Component
public class ErpArDisputeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_dispute/page", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/tree", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/options", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/bind-values", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/{id}", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/{id}/with-children", "erp_cloud_erp_ar_dispute:list");
        m.put("POST /erp_ar_dispute/export", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/import-template", "erp_cloud_erp_ar_dispute:list");
        m.put("GET /erp_ar_dispute/import/failed", "erp_cloud_erp_ar_dispute:list");
        m.put("POST /erp_ar_dispute", "erp_cloud_erp_ar_dispute:add");
        m.put("PUT /erp_ar_dispute", "erp_cloud_erp_ar_dispute:edit");
        m.put("POST /erp_ar_dispute/import", "erp_cloud_erp_ar_dispute:add");
        m.put("POST /erp_ar_dispute/save-with-children", "erp_cloud_erp_ar_dispute:edit");
        m.put("DELETE /erp_ar_dispute/{id}", "erp_cloud_erp_ar_dispute:remove");
        return m;
    }
}

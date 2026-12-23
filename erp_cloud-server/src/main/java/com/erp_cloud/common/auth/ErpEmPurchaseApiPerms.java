package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmPurchase 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_purchase:*）。
 */
@Component
public class ErpEmPurchaseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_purchase/page", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/tree", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/options", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/bind-values", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/{id}", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/{id}/with-children", "erp_cloud_erp_em_purchase:list");
        m.put("POST /erp_em_purchase/export", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/import-template", "erp_cloud_erp_em_purchase:list");
        m.put("GET /erp_em_purchase/import/failed", "erp_cloud_erp_em_purchase:list");
        m.put("POST /erp_em_purchase", "erp_cloud_erp_em_purchase:add");
        m.put("PUT /erp_em_purchase", "erp_cloud_erp_em_purchase:edit");
        m.put("POST /erp_em_purchase/import", "erp_cloud_erp_em_purchase:add");
        m.put("POST /erp_em_purchase/save-with-children", "erp_cloud_erp_em_purchase:edit");
        m.put("DELETE /erp_em_purchase/{id}", "erp_cloud_erp_em_purchase:remove");
        return m;
    }
}

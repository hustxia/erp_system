package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApPurchaseSettle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_purchase_settle:*）。
 */
@Component
public class ErpApPurchaseSettleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_purchase_settle/page", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/tree", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/options", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/bind-values", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/{id}", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/{id}/with-children", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("POST /erp_ap_purchase_settle/export", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/import-template", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("GET /erp_ap_purchase_settle/import/failed", "erp_cloud_erp_ap_purchase_settle:list");
        m.put("POST /erp_ap_purchase_settle", "erp_cloud_erp_ap_purchase_settle:add");
        m.put("PUT /erp_ap_purchase_settle", "erp_cloud_erp_ap_purchase_settle:edit");
        m.put("POST /erp_ap_purchase_settle/import", "erp_cloud_erp_ap_purchase_settle:add");
        m.put("POST /erp_ap_purchase_settle/save-with-children", "erp_cloud_erp_ap_purchase_settle:edit");
        m.put("DELETE /erp_ap_purchase_settle/{id}", "erp_cloud_erp_ap_purchase_settle:remove");
        return m;
    }
}

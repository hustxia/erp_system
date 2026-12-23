package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApBill 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_bill:*）。
 */
@Component
public class ErpApBillApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_bill/page", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/tree", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/options", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/bind-values", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/{id}", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/{id}/with-children", "erp_cloud_erp_ap_bill:list");
        m.put("POST /erp_ap_bill/export", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/import-template", "erp_cloud_erp_ap_bill:list");
        m.put("GET /erp_ap_bill/import/failed", "erp_cloud_erp_ap_bill:list");
        m.put("POST /erp_ap_bill", "erp_cloud_erp_ap_bill:add");
        m.put("PUT /erp_ap_bill", "erp_cloud_erp_ap_bill:edit");
        m.put("POST /erp_ap_bill/import", "erp_cloud_erp_ap_bill:add");
        m.put("POST /erp_ap_bill/save-with-children", "erp_cloud_erp_ap_bill:edit");
        m.put("DELETE /erp_ap_bill/{id}", "erp_cloud_erp_ap_bill:remove");
        return m;
    }
}

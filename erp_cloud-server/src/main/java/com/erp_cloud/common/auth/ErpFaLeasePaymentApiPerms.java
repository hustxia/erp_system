package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaLeasePayment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_lease_payment:*）。
 */
@Component
public class ErpFaLeasePaymentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_lease_payment/page", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/tree", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/options", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/bind-values", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/{id}", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/{id}/with-children", "erp_cloud_erp_fa_lease_payment:list");
        m.put("POST /erp_fa_lease_payment/export", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/import-template", "erp_cloud_erp_fa_lease_payment:list");
        m.put("GET /erp_fa_lease_payment/import/failed", "erp_cloud_erp_fa_lease_payment:list");
        m.put("POST /erp_fa_lease_payment", "erp_cloud_erp_fa_lease_payment:add");
        m.put("PUT /erp_fa_lease_payment", "erp_cloud_erp_fa_lease_payment:edit");
        m.put("POST /erp_fa_lease_payment/import", "erp_cloud_erp_fa_lease_payment:add");
        m.put("POST /erp_fa_lease_payment/save-with-children", "erp_cloud_erp_fa_lease_payment:edit");
        m.put("DELETE /erp_fa_lease_payment/{id}", "erp_cloud_erp_fa_lease_payment:remove");
        return m;
    }
}

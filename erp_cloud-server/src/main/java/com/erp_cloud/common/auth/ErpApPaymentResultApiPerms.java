package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApPaymentResult 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_payment_result:*）。
 */
@Component
public class ErpApPaymentResultApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_payment_result/page", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/tree", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/options", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/bind-values", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/{id}", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/{id}/with-children", "erp_cloud_erp_ap_payment_result:list");
        m.put("POST /erp_ap_payment_result/export", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/import-template", "erp_cloud_erp_ap_payment_result:list");
        m.put("GET /erp_ap_payment_result/import/failed", "erp_cloud_erp_ap_payment_result:list");
        m.put("POST /erp_ap_payment_result", "erp_cloud_erp_ap_payment_result:add");
        m.put("PUT /erp_ap_payment_result", "erp_cloud_erp_ap_payment_result:edit");
        m.put("POST /erp_ap_payment_result/import", "erp_cloud_erp_ap_payment_result:add");
        m.put("POST /erp_ap_payment_result/save-with-children", "erp_cloud_erp_ap_payment_result:edit");
        m.put("DELETE /erp_ap_payment_result/{id}", "erp_cloud_erp_ap_payment_result:remove");
        return m;
    }
}

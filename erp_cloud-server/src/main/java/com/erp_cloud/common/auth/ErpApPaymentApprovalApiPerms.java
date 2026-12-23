package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApPaymentApproval 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_payment_approval:*）。
 */
@Component
public class ErpApPaymentApprovalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_payment_approval/page", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/tree", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/options", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/bind-values", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/{id}", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/{id}/with-children", "erp_cloud_erp_ap_payment_approval:list");
        m.put("POST /erp_ap_payment_approval/export", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/import-template", "erp_cloud_erp_ap_payment_approval:list");
        m.put("GET /erp_ap_payment_approval/import/failed", "erp_cloud_erp_ap_payment_approval:list");
        m.put("POST /erp_ap_payment_approval", "erp_cloud_erp_ap_payment_approval:add");
        m.put("PUT /erp_ap_payment_approval", "erp_cloud_erp_ap_payment_approval:edit");
        m.put("POST /erp_ap_payment_approval/import", "erp_cloud_erp_ap_payment_approval:add");
        m.put("POST /erp_ap_payment_approval/save-with-children", "erp_cloud_erp_ap_payment_approval:edit");
        m.put("DELETE /erp_ap_payment_approval/{id}", "erp_cloud_erp_ap_payment_approval:remove");
        return m;
    }
}

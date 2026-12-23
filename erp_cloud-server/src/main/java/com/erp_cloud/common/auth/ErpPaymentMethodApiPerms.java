package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPaymentMethod 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_payment_method:*）。
 */
@Component
public class ErpPaymentMethodApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_payment_method/page", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/tree", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/options", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/bind-values", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/{id}", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/{id}/with-children", "erp_cloud_erp_payment_method:list");
        m.put("POST /erp_payment_method/export", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/import-template", "erp_cloud_erp_payment_method:list");
        m.put("GET /erp_payment_method/import/failed", "erp_cloud_erp_payment_method:list");
        m.put("POST /erp_payment_method", "erp_cloud_erp_payment_method:add");
        m.put("PUT /erp_payment_method", "erp_cloud_erp_payment_method:edit");
        m.put("POST /erp_payment_method/import", "erp_cloud_erp_payment_method:add");
        m.put("POST /erp_payment_method/save-with-children", "erp_cloud_erp_payment_method:edit");
        m.put("DELETE /erp_payment_method/{id}", "erp_cloud_erp_payment_method:remove");
        return m;
    }
}

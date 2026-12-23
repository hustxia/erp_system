package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArCreditHold 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_credit_hold:*）。
 */
@Component
public class ErpArCreditHoldApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_credit_hold/page", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/tree", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/options", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/bind-values", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/{id}", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/{id}/with-children", "erp_cloud_erp_ar_credit_hold:list");
        m.put("POST /erp_ar_credit_hold/export", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/import-template", "erp_cloud_erp_ar_credit_hold:list");
        m.put("GET /erp_ar_credit_hold/import/failed", "erp_cloud_erp_ar_credit_hold:list");
        m.put("POST /erp_ar_credit_hold", "erp_cloud_erp_ar_credit_hold:add");
        m.put("PUT /erp_ar_credit_hold", "erp_cloud_erp_ar_credit_hold:edit");
        m.put("POST /erp_ar_credit_hold/import", "erp_cloud_erp_ar_credit_hold:add");
        m.put("POST /erp_ar_credit_hold/save-with-children", "erp_cloud_erp_ar_credit_hold:edit");
        m.put("DELETE /erp_ar_credit_hold/{id}", "erp_cloud_erp_ar_credit_hold:remove");
        return m;
    }
}

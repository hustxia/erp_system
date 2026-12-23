package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArInstallment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_installment:*）。
 */
@Component
public class ErpArInstallmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_installment/page", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/tree", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/options", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/bind-values", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/{id}", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/{id}/with-children", "erp_cloud_erp_ar_installment:list");
        m.put("POST /erp_ar_installment/export", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/import-template", "erp_cloud_erp_ar_installment:list");
        m.put("GET /erp_ar_installment/import/failed", "erp_cloud_erp_ar_installment:list");
        m.put("POST /erp_ar_installment", "erp_cloud_erp_ar_installment:add");
        m.put("PUT /erp_ar_installment", "erp_cloud_erp_ar_installment:edit");
        m.put("POST /erp_ar_installment/import", "erp_cloud_erp_ar_installment:add");
        m.put("POST /erp_ar_installment/save-with-children", "erp_cloud_erp_ar_installment:edit");
        m.put("DELETE /erp_ar_installment/{id}", "erp_cloud_erp_ar_installment:remove");
        return m;
    }
}

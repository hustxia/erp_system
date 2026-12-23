package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApPrepayment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_prepayment:*）。
 */
@Component
public class ErpApPrepaymentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_prepayment/page", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/tree", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/options", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/bind-values", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/{id}", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/{id}/with-children", "erp_cloud_erp_ap_prepayment:list");
        m.put("POST /erp_ap_prepayment/export", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/import-template", "erp_cloud_erp_ap_prepayment:list");
        m.put("GET /erp_ap_prepayment/import/failed", "erp_cloud_erp_ap_prepayment:list");
        m.put("POST /erp_ap_prepayment", "erp_cloud_erp_ap_prepayment:add");
        m.put("PUT /erp_ap_prepayment", "erp_cloud_erp_ap_prepayment:edit");
        m.put("POST /erp_ap_prepayment/import", "erp_cloud_erp_ap_prepayment:add");
        m.put("POST /erp_ap_prepayment/save-with-children", "erp_cloud_erp_ap_prepayment:edit");
        m.put("DELETE /erp_ap_prepayment/{id}", "erp_cloud_erp_ap_prepayment:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApDeduction 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_deduction:*）。
 */
@Component
public class ErpApDeductionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_deduction/page", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/tree", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/options", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/bind-values", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/{id}", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/{id}/with-children", "erp_cloud_erp_ap_deduction:list");
        m.put("POST /erp_ap_deduction/export", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/import-template", "erp_cloud_erp_ap_deduction:list");
        m.put("GET /erp_ap_deduction/import/failed", "erp_cloud_erp_ap_deduction:list");
        m.put("POST /erp_ap_deduction", "erp_cloud_erp_ap_deduction:add");
        m.put("PUT /erp_ap_deduction", "erp_cloud_erp_ap_deduction:edit");
        m.put("POST /erp_ap_deduction/import", "erp_cloud_erp_ap_deduction:add");
        m.put("POST /erp_ap_deduction/save-with-children", "erp_cloud_erp_ap_deduction:edit");
        m.put("DELETE /erp_ap_deduction/{id}", "erp_cloud_erp_ap_deduction:remove");
        return m;
    }
}

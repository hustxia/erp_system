package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApBankFile 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_bank_file:*）。
 */
@Component
public class ErpApBankFileApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_bank_file/page", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/tree", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/options", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/bind-values", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/{id}", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/{id}/with-children", "erp_cloud_erp_ap_bank_file:list");
        m.put("POST /erp_ap_bank_file/export", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/import-template", "erp_cloud_erp_ap_bank_file:list");
        m.put("GET /erp_ap_bank_file/import/failed", "erp_cloud_erp_ap_bank_file:list");
        m.put("POST /erp_ap_bank_file", "erp_cloud_erp_ap_bank_file:add");
        m.put("PUT /erp_ap_bank_file", "erp_cloud_erp_ap_bank_file:edit");
        m.put("POST /erp_ap_bank_file/import", "erp_cloud_erp_ap_bank_file:add");
        m.put("POST /erp_ap_bank_file/save-with-children", "erp_cloud_erp_ap_bank_file:edit");
        m.put("DELETE /erp_ap_bank_file/{id}", "erp_cloud_erp_ap_bank_file:remove");
        return m;
    }
}

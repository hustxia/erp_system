package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApCurrencyGain 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_currency_gain:*）。
 */
@Component
public class ErpApCurrencyGainApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_currency_gain/page", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/tree", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/options", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/bind-values", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/{id}", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/{id}/with-children", "erp_cloud_erp_ap_currency_gain:list");
        m.put("POST /erp_ap_currency_gain/export", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/import-template", "erp_cloud_erp_ap_currency_gain:list");
        m.put("GET /erp_ap_currency_gain/import/failed", "erp_cloud_erp_ap_currency_gain:list");
        m.put("POST /erp_ap_currency_gain", "erp_cloud_erp_ap_currency_gain:add");
        m.put("PUT /erp_ap_currency_gain", "erp_cloud_erp_ap_currency_gain:edit");
        m.put("POST /erp_ap_currency_gain/import", "erp_cloud_erp_ap_currency_gain:add");
        m.put("POST /erp_ap_currency_gain/save-with-children", "erp_cloud_erp_ap_currency_gain:edit");
        m.put("DELETE /erp_ap_currency_gain/{id}", "erp_cloud_erp_ap_currency_gain:remove");
        return m;
    }
}

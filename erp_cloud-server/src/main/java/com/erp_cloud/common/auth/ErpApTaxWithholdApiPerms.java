package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApTaxWithhold 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_tax_withhold:*）。
 */
@Component
public class ErpApTaxWithholdApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_tax_withhold/page", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/tree", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/options", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/bind-values", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/{id}", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/{id}/with-children", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("POST /erp_ap_tax_withhold/export", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/import-template", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("GET /erp_ap_tax_withhold/import/failed", "erp_cloud_erp_ap_tax_withhold:list");
        m.put("POST /erp_ap_tax_withhold", "erp_cloud_erp_ap_tax_withhold:add");
        m.put("PUT /erp_ap_tax_withhold", "erp_cloud_erp_ap_tax_withhold:edit");
        m.put("POST /erp_ap_tax_withhold/import", "erp_cloud_erp_ap_tax_withhold:add");
        m.put("POST /erp_ap_tax_withhold/save-with-children", "erp_cloud_erp_ap_tax_withhold:edit");
        m.put("DELETE /erp_ap_tax_withhold/{id}", "erp_cloud_erp_ap_tax_withhold:remove");
        return m;
    }
}

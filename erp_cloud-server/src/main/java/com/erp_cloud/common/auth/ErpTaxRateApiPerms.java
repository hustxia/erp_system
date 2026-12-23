package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTaxRate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tax_rate:*）。
 */
@Component
public class ErpTaxRateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tax_rate/page", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/tree", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/options", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/bind-values", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/{id}", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/{id}/with-children", "erp_cloud_erp_tax_rate:list");
        m.put("POST /erp_tax_rate/export", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/import-template", "erp_cloud_erp_tax_rate:list");
        m.put("GET /erp_tax_rate/import/failed", "erp_cloud_erp_tax_rate:list");
        m.put("POST /erp_tax_rate", "erp_cloud_erp_tax_rate:add");
        m.put("PUT /erp_tax_rate", "erp_cloud_erp_tax_rate:edit");
        m.put("POST /erp_tax_rate/import", "erp_cloud_erp_tax_rate:add");
        m.put("POST /erp_tax_rate/save-with-children", "erp_cloud_erp_tax_rate:edit");
        m.put("DELETE /erp_tax_rate/{id}", "erp_cloud_erp_tax_rate:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaSale 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_sale:*）。
 */
@Component
public class ErpFaSaleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_sale/page", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/tree", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/options", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/bind-values", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/{id}", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/{id}/with-children", "erp_cloud_erp_fa_sale:list");
        m.put("POST /erp_fa_sale/export", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/import-template", "erp_cloud_erp_fa_sale:list");
        m.put("GET /erp_fa_sale/import/failed", "erp_cloud_erp_fa_sale:list");
        m.put("POST /erp_fa_sale", "erp_cloud_erp_fa_sale:add");
        m.put("PUT /erp_fa_sale", "erp_cloud_erp_fa_sale:edit");
        m.put("POST /erp_fa_sale/import", "erp_cloud_erp_fa_sale:add");
        m.put("POST /erp_fa_sale/save-with-children", "erp_cloud_erp_fa_sale:edit");
        m.put("DELETE /erp_fa_sale/{id}", "erp_cloud_erp_fa_sale:remove");
        return m;
    }
}

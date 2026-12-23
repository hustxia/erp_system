package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoPrice 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_price:*）。
 */
@Component
public class ErpSoPriceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_price/page", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/tree", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/options", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/bind-values", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/{id}", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/{id}/with-children", "erp_cloud_erp_so_price:list");
        m.put("POST /erp_so_price/export", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/import-template", "erp_cloud_erp_so_price:list");
        m.put("GET /erp_so_price/import/failed", "erp_cloud_erp_so_price:list");
        m.put("POST /erp_so_price", "erp_cloud_erp_so_price:add");
        m.put("PUT /erp_so_price", "erp_cloud_erp_so_price:edit");
        m.put("POST /erp_so_price/import", "erp_cloud_erp_so_price:add");
        m.put("POST /erp_so_price/save-with-children", "erp_cloud_erp_so_price:edit");
        m.put("DELETE /erp_so_price/{id}", "erp_cloud_erp_so_price:remove");
        return m;
    }
}

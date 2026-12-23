package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBrand 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_brand:*）。
 */
@Component
public class ErpBrandApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_brand/page", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/tree", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/options", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/bind-values", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/{id}", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/{id}/with-children", "erp_cloud_erp_brand:list");
        m.put("POST /erp_brand/export", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/import-template", "erp_cloud_erp_brand:list");
        m.put("GET /erp_brand/import/failed", "erp_cloud_erp_brand:list");
        m.put("POST /erp_brand", "erp_cloud_erp_brand:add");
        m.put("PUT /erp_brand", "erp_cloud_erp_brand:edit");
        m.put("POST /erp_brand/import", "erp_cloud_erp_brand:add");
        m.put("POST /erp_brand/save-with-children", "erp_cloud_erp_brand:edit");
        m.put("DELETE /erp_brand/{id}", "erp_cloud_erp_brand:remove");
        return m;
    }
}

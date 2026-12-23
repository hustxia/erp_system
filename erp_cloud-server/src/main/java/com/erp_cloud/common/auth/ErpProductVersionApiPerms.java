package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductVersion 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_version:*）。
 */
@Component
public class ErpProductVersionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_version/page", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/tree", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/options", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/bind-values", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/{id}", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/{id}/with-children", "erp_cloud_erp_product_version:list");
        m.put("POST /erp_product_version/export", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/import-template", "erp_cloud_erp_product_version:list");
        m.put("GET /erp_product_version/import/failed", "erp_cloud_erp_product_version:list");
        m.put("POST /erp_product_version", "erp_cloud_erp_product_version:add");
        m.put("PUT /erp_product_version", "erp_cloud_erp_product_version:edit");
        m.put("POST /erp_product_version/import", "erp_cloud_erp_product_version:add");
        m.put("POST /erp_product_version/save-with-children", "erp_cloud_erp_product_version:edit");
        m.put("DELETE /erp_product_version/{id}", "erp_cloud_erp_product_version:remove");
        return m;
    }
}

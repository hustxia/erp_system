package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProductSerial 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_product_serial:*）。
 */
@Component
public class ErpProductSerialApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_product_serial/page", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/tree", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/options", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/bind-values", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/{id}", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/{id}/with-children", "erp_cloud_erp_product_serial:list");
        m.put("POST /erp_product_serial/export", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/import-template", "erp_cloud_erp_product_serial:list");
        m.put("GET /erp_product_serial/import/failed", "erp_cloud_erp_product_serial:list");
        m.put("POST /erp_product_serial", "erp_cloud_erp_product_serial:add");
        m.put("PUT /erp_product_serial", "erp_cloud_erp_product_serial:edit");
        m.put("POST /erp_product_serial/import", "erp_cloud_erp_product_serial:add");
        m.put("POST /erp_product_serial/save-with-children", "erp_cloud_erp_product_serial:edit");
        m.put("DELETE /erp_product_serial/{id}", "erp_cloud_erp_product_serial:remove");
        return m;
    }
}

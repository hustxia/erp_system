package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmVendor 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_vendor:*）。
 */
@Component
public class ErpEmVendorApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_vendor/page", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/tree", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/options", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/bind-values", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/{id}", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/{id}/with-children", "erp_cloud_erp_em_vendor:list");
        m.put("POST /erp_em_vendor/export", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/import-template", "erp_cloud_erp_em_vendor:list");
        m.put("GET /erp_em_vendor/import/failed", "erp_cloud_erp_em_vendor:list");
        m.put("POST /erp_em_vendor", "erp_cloud_erp_em_vendor:add");
        m.put("PUT /erp_em_vendor", "erp_cloud_erp_em_vendor:edit");
        m.put("POST /erp_em_vendor/import", "erp_cloud_erp_em_vendor:add");
        m.put("POST /erp_em_vendor/save-with-children", "erp_cloud_erp_em_vendor:edit");
        m.put("DELETE /erp_em_vendor/{id}", "erp_cloud_erp_em_vendor:remove");
        return m;
    }
}

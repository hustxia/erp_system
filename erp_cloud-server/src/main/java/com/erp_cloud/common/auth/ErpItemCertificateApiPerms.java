package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemCertificate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_certificate:*）。
 */
@Component
public class ErpItemCertificateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_certificate/page", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/tree", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/options", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/bind-values", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/{id}", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/{id}/with-children", "erp_cloud_erp_item_certificate:list");
        m.put("POST /erp_item_certificate/export", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/import-template", "erp_cloud_erp_item_certificate:list");
        m.put("GET /erp_item_certificate/import/failed", "erp_cloud_erp_item_certificate:list");
        m.put("POST /erp_item_certificate", "erp_cloud_erp_item_certificate:add");
        m.put("PUT /erp_item_certificate", "erp_cloud_erp_item_certificate:edit");
        m.put("POST /erp_item_certificate/import", "erp_cloud_erp_item_certificate:add");
        m.put("POST /erp_item_certificate/save-with-children", "erp_cloud_erp_item_certificate:edit");
        m.put("DELETE /erp_item_certificate/{id}", "erp_cloud_erp_item_certificate:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoFreight 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_freight:*）。
 */
@Component
public class ErpPoFreightApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_freight/page", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/tree", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/options", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/bind-values", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/{id}", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/{id}/with-children", "erp_cloud_erp_po_freight:list");
        m.put("POST /erp_po_freight/export", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/import-template", "erp_cloud_erp_po_freight:list");
        m.put("GET /erp_po_freight/import/failed", "erp_cloud_erp_po_freight:list");
        m.put("POST /erp_po_freight", "erp_cloud_erp_po_freight:add");
        m.put("PUT /erp_po_freight", "erp_cloud_erp_po_freight:edit");
        m.put("POST /erp_po_freight/import", "erp_cloud_erp_po_freight:add");
        m.put("POST /erp_po_freight/save-with-children", "erp_cloud_erp_po_freight:edit");
        m.put("DELETE /erp_po_freight/{id}", "erp_cloud_erp_po_freight:remove");
        return m;
    }
}

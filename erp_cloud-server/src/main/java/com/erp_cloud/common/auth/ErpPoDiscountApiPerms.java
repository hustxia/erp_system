package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoDiscount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_discount:*）。
 */
@Component
public class ErpPoDiscountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_discount/page", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/tree", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/options", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/bind-values", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/{id}", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/{id}/with-children", "erp_cloud_erp_po_discount:list");
        m.put("POST /erp_po_discount/export", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/import-template", "erp_cloud_erp_po_discount:list");
        m.put("GET /erp_po_discount/import/failed", "erp_cloud_erp_po_discount:list");
        m.put("POST /erp_po_discount", "erp_cloud_erp_po_discount:add");
        m.put("PUT /erp_po_discount", "erp_cloud_erp_po_discount:edit");
        m.put("POST /erp_po_discount/import", "erp_cloud_erp_po_discount:add");
        m.put("POST /erp_po_discount/save-with-children", "erp_cloud_erp_po_discount:edit");
        m.put("DELETE /erp_po_discount/{id}", "erp_cloud_erp_po_discount:remove");
        return m;
    }
}

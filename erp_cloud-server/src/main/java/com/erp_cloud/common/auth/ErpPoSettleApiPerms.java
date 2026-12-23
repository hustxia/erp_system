package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoSettle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_settle:*）。
 */
@Component
public class ErpPoSettleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_settle/page", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/tree", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/options", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/bind-values", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/{id}", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/{id}/with-children", "erp_cloud_erp_po_settle:list");
        m.put("POST /erp_po_settle/export", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/import-template", "erp_cloud_erp_po_settle:list");
        m.put("GET /erp_po_settle/import/failed", "erp_cloud_erp_po_settle:list");
        m.put("POST /erp_po_settle", "erp_cloud_erp_po_settle:add");
        m.put("PUT /erp_po_settle", "erp_cloud_erp_po_settle:edit");
        m.put("POST /erp_po_settle/import", "erp_cloud_erp_po_settle:add");
        m.put("POST /erp_po_settle/save-with-children", "erp_cloud_erp_po_settle:edit");
        m.put("DELETE /erp_po_settle/{id}", "erp_cloud_erp_po_settle:remove");
        return m;
    }
}

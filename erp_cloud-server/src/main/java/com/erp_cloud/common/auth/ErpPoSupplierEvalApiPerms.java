package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoSupplierEval 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_supplier_eval:*）。
 */
@Component
public class ErpPoSupplierEvalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_supplier_eval/page", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/tree", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/options", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/bind-values", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/{id}", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/{id}/with-children", "erp_cloud_erp_po_supplier_eval:list");
        m.put("POST /erp_po_supplier_eval/export", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/import-template", "erp_cloud_erp_po_supplier_eval:list");
        m.put("GET /erp_po_supplier_eval/import/failed", "erp_cloud_erp_po_supplier_eval:list");
        m.put("POST /erp_po_supplier_eval", "erp_cloud_erp_po_supplier_eval:add");
        m.put("PUT /erp_po_supplier_eval", "erp_cloud_erp_po_supplier_eval:edit");
        m.put("POST /erp_po_supplier_eval/import", "erp_cloud_erp_po_supplier_eval:add");
        m.put("POST /erp_po_supplier_eval/save-with-children", "erp_cloud_erp_po_supplier_eval:edit");
        m.put("DELETE /erp_po_supplier_eval/{id}", "erp_cloud_erp_po_supplier_eval:remove");
        return m;
    }
}

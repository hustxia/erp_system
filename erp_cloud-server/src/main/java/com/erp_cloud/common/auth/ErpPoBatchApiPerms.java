package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoBatch 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_batch:*）。
 */
@Component
public class ErpPoBatchApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_batch/page", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/tree", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/options", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/bind-values", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/{id}", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/{id}/with-children", "erp_cloud_erp_po_batch:list");
        m.put("POST /erp_po_batch/export", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/import-template", "erp_cloud_erp_po_batch:list");
        m.put("GET /erp_po_batch/import/failed", "erp_cloud_erp_po_batch:list");
        m.put("POST /erp_po_batch", "erp_cloud_erp_po_batch:add");
        m.put("PUT /erp_po_batch", "erp_cloud_erp_po_batch:edit");
        m.put("POST /erp_po_batch/import", "erp_cloud_erp_po_batch:add");
        m.put("POST /erp_po_batch/save-with-children", "erp_cloud_erp_po_batch:edit");
        m.put("DELETE /erp_po_batch/{id}", "erp_cloud_erp_po_batch:remove");
        return m;
    }
}

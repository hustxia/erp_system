package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPoApproval 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_po_approval:*）。
 */
@Component
public class ErpPoApprovalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_po_approval/page", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/tree", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/options", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/bind-values", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/{id}", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/{id}/with-children", "erp_cloud_erp_po_approval:list");
        m.put("POST /erp_po_approval/export", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/import-template", "erp_cloud_erp_po_approval:list");
        m.put("GET /erp_po_approval/import/failed", "erp_cloud_erp_po_approval:list");
        m.put("POST /erp_po_approval", "erp_cloud_erp_po_approval:add");
        m.put("PUT /erp_po_approval", "erp_cloud_erp_po_approval:edit");
        m.put("POST /erp_po_approval/import", "erp_cloud_erp_po_approval:add");
        m.put("POST /erp_po_approval/save-with-children", "erp_cloud_erp_po_approval:edit");
        m.put("DELETE /erp_po_approval/{id}", "erp_cloud_erp_po_approval:remove");
        return m;
    }
}

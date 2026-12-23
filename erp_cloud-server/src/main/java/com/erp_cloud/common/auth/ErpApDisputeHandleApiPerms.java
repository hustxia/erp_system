package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApDisputeHandle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_dispute_handle:*）。
 */
@Component
public class ErpApDisputeHandleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_dispute_handle/page", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/tree", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/options", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/bind-values", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/{id}", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/{id}/with-children", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("POST /erp_ap_dispute_handle/export", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/import-template", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("GET /erp_ap_dispute_handle/import/failed", "erp_cloud_erp_ap_dispute_handle:list");
        m.put("POST /erp_ap_dispute_handle", "erp_cloud_erp_ap_dispute_handle:add");
        m.put("PUT /erp_ap_dispute_handle", "erp_cloud_erp_ap_dispute_handle:edit");
        m.put("POST /erp_ap_dispute_handle/import", "erp_cloud_erp_ap_dispute_handle:add");
        m.put("POST /erp_ap_dispute_handle/save-with-children", "erp_cloud_erp_ap_dispute_handle:edit");
        m.put("DELETE /erp_ap_dispute_handle/{id}", "erp_cloud_erp_ap_dispute_handle:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApRefund 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_refund:*）。
 */
@Component
public class ErpApRefundApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_refund/page", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/tree", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/options", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/bind-values", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/{id}", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/{id}/with-children", "erp_cloud_erp_ap_refund:list");
        m.put("POST /erp_ap_refund/export", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/import-template", "erp_cloud_erp_ap_refund:list");
        m.put("GET /erp_ap_refund/import/failed", "erp_cloud_erp_ap_refund:list");
        m.put("POST /erp_ap_refund", "erp_cloud_erp_ap_refund:add");
        m.put("PUT /erp_ap_refund", "erp_cloud_erp_ap_refund:edit");
        m.put("POST /erp_ap_refund/import", "erp_cloud_erp_ap_refund:add");
        m.put("POST /erp_ap_refund/save-with-children", "erp_cloud_erp_ap_refund:edit");
        m.put("DELETE /erp_ap_refund/{id}", "erp_cloud_erp_ap_refund:remove");
        return m;
    }
}

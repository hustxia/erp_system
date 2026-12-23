package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArRefund 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_refund:*）。
 */
@Component
public class ErpArRefundApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_refund/page", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/tree", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/options", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/bind-values", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/{id}", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/{id}/with-children", "erp_cloud_erp_ar_refund:list");
        m.put("POST /erp_ar_refund/export", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/import-template", "erp_cloud_erp_ar_refund:list");
        m.put("GET /erp_ar_refund/import/failed", "erp_cloud_erp_ar_refund:list");
        m.put("POST /erp_ar_refund", "erp_cloud_erp_ar_refund:add");
        m.put("PUT /erp_ar_refund", "erp_cloud_erp_ar_refund:edit");
        m.put("POST /erp_ar_refund/import", "erp_cloud_erp_ar_refund:add");
        m.put("POST /erp_ar_refund/save-with-children", "erp_cloud_erp_ar_refund:edit");
        m.put("DELETE /erp_ar_refund/{id}", "erp_cloud_erp_ar_refund:remove");
        return m;
    }
}

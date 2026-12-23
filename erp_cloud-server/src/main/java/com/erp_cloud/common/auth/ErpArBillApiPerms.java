package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArBill 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_bill:*）。
 */
@Component
public class ErpArBillApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_bill/page", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/tree", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/options", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/bind-values", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/{id}", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/{id}/with-children", "erp_cloud_erp_ar_bill:list");
        m.put("POST /erp_ar_bill/export", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/import-template", "erp_cloud_erp_ar_bill:list");
        m.put("GET /erp_ar_bill/import/failed", "erp_cloud_erp_ar_bill:list");
        m.put("POST /erp_ar_bill", "erp_cloud_erp_ar_bill:add");
        m.put("PUT /erp_ar_bill", "erp_cloud_erp_ar_bill:edit");
        m.put("POST /erp_ar_bill/import", "erp_cloud_erp_ar_bill:add");
        m.put("POST /erp_ar_bill/save-with-children", "erp_cloud_erp_ar_bill:edit");
        m.put("DELETE /erp_ar_bill/{id}", "erp_cloud_erp_ar_bill:remove");
        return m;
    }
}

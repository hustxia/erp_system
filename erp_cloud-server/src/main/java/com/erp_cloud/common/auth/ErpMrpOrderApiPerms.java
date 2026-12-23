package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpOrder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_order:*）。
 */
@Component
public class ErpMrpOrderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_order/page", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/tree", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/options", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/bind-values", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/{id}", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/{id}/with-children", "erp_cloud_erp_mrp_order:list");
        m.put("POST /erp_mrp_order/export", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/import-template", "erp_cloud_erp_mrp_order:list");
        m.put("GET /erp_mrp_order/import/failed", "erp_cloud_erp_mrp_order:list");
        m.put("POST /erp_mrp_order", "erp_cloud_erp_mrp_order:add");
        m.put("PUT /erp_mrp_order", "erp_cloud_erp_mrp_order:edit");
        m.put("POST /erp_mrp_order/import", "erp_cloud_erp_mrp_order:add");
        m.put("POST /erp_mrp_order/save-with-children", "erp_cloud_erp_mrp_order:edit");
        m.put("DELETE /erp_mrp_order/{id}", "erp_cloud_erp_mrp_order:remove");
        return m;
    }
}

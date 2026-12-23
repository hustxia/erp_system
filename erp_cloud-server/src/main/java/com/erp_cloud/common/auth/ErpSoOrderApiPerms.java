package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoOrder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_order:*）。
 */
@Component
public class ErpSoOrderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_order/page", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/tree", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/options", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/bind-values", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/{id}", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/{id}/with-children", "erp_cloud_erp_so_order:list");
        m.put("POST /erp_so_order/export", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/import-template", "erp_cloud_erp_so_order:list");
        m.put("GET /erp_so_order/import/failed", "erp_cloud_erp_so_order:list");
        m.put("POST /erp_so_order", "erp_cloud_erp_so_order:add");
        m.put("PUT /erp_so_order", "erp_cloud_erp_so_order:edit");
        m.put("POST /erp_so_order/import", "erp_cloud_erp_so_order:add");
        m.put("POST /erp_so_order/save-with-children", "erp_cloud_erp_so_order:edit");
        m.put("DELETE /erp_so_order/{id}", "erp_cloud_erp_so_order:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoDealer 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_dealer:*）。
 */
@Component
public class ErpSoDealerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_dealer/page", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/tree", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/options", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/bind-values", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/{id}", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/{id}/with-children", "erp_cloud_erp_so_dealer:list");
        m.put("POST /erp_so_dealer/export", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/import-template", "erp_cloud_erp_so_dealer:list");
        m.put("GET /erp_so_dealer/import/failed", "erp_cloud_erp_so_dealer:list");
        m.put("POST /erp_so_dealer", "erp_cloud_erp_so_dealer:add");
        m.put("PUT /erp_so_dealer", "erp_cloud_erp_so_dealer:edit");
        m.put("POST /erp_so_dealer/import", "erp_cloud_erp_so_dealer:add");
        m.put("POST /erp_so_dealer/save-with-children", "erp_cloud_erp_so_dealer:edit");
        m.put("DELETE /erp_so_dealer/{id}", "erp_cloud_erp_so_dealer:remove");
        return m;
    }
}

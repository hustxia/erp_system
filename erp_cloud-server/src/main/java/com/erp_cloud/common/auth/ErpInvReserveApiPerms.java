package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvReserve 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_reserve:*）。
 */
@Component
public class ErpInvReserveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_reserve/page", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/tree", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/options", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/bind-values", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/{id}", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/{id}/with-children", "erp_cloud_erp_inv_reserve:list");
        m.put("POST /erp_inv_reserve/export", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/import-template", "erp_cloud_erp_inv_reserve:list");
        m.put("GET /erp_inv_reserve/import/failed", "erp_cloud_erp_inv_reserve:list");
        m.put("POST /erp_inv_reserve", "erp_cloud_erp_inv_reserve:add");
        m.put("PUT /erp_inv_reserve", "erp_cloud_erp_inv_reserve:edit");
        m.put("POST /erp_inv_reserve/import", "erp_cloud_erp_inv_reserve:add");
        m.put("POST /erp_inv_reserve/save-with-children", "erp_cloud_erp_inv_reserve:edit");
        m.put("DELETE /erp_inv_reserve/{id}", "erp_cloud_erp_inv_reserve:remove");
        return m;
    }
}

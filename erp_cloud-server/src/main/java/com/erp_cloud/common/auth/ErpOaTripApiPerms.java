package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaTrip 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_trip:*）。
 */
@Component
public class ErpOaTripApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_trip/page", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/tree", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/options", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/bind-values", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/{id}", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/{id}/with-children", "erp_cloud_erp_oa_trip:list");
        m.put("POST /erp_oa_trip/export", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/import-template", "erp_cloud_erp_oa_trip:list");
        m.put("GET /erp_oa_trip/import/failed", "erp_cloud_erp_oa_trip:list");
        m.put("POST /erp_oa_trip", "erp_cloud_erp_oa_trip:add");
        m.put("PUT /erp_oa_trip", "erp_cloud_erp_oa_trip:edit");
        m.put("POST /erp_oa_trip/import", "erp_cloud_erp_oa_trip:add");
        m.put("POST /erp_oa_trip/save-with-children", "erp_cloud_erp_oa_trip:edit");
        m.put("DELETE /erp_oa_trip/{id}", "erp_cloud_erp_oa_trip:remove");
        return m;
    }
}

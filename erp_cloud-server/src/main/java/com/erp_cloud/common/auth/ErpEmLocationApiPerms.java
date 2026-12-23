package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmLocation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_location:*）。
 */
@Component
public class ErpEmLocationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_location/page", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/tree", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/options", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/bind-values", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/{id}", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/{id}/with-children", "erp_cloud_erp_em_location:list");
        m.put("POST /erp_em_location/export", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/import-template", "erp_cloud_erp_em_location:list");
        m.put("GET /erp_em_location/import/failed", "erp_cloud_erp_em_location:list");
        m.put("POST /erp_em_location", "erp_cloud_erp_em_location:add");
        m.put("PUT /erp_em_location", "erp_cloud_erp_em_location:edit");
        m.put("POST /erp_em_location/import", "erp_cloud_erp_em_location:add");
        m.put("POST /erp_em_location/save-with-children", "erp_cloud_erp_em_location:edit");
        m.put("DELETE /erp_em_location/{id}", "erp_cloud_erp_em_location:remove");
        return m;
    }
}

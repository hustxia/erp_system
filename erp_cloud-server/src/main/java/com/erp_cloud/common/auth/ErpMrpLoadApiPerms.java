package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpLoad 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_load:*）。
 */
@Component
public class ErpMrpLoadApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_load/page", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/tree", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/options", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/bind-values", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/{id}", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/{id}/with-children", "erp_cloud_erp_mrp_load:list");
        m.put("POST /erp_mrp_load/export", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/import-template", "erp_cloud_erp_mrp_load:list");
        m.put("GET /erp_mrp_load/import/failed", "erp_cloud_erp_mrp_load:list");
        m.put("POST /erp_mrp_load", "erp_cloud_erp_mrp_load:add");
        m.put("PUT /erp_mrp_load", "erp_cloud_erp_mrp_load:edit");
        m.put("POST /erp_mrp_load/import", "erp_cloud_erp_mrp_load:add");
        m.put("POST /erp_mrp_load/save-with-children", "erp_cloud_erp_mrp_load:edit");
        m.put("DELETE /erp_mrp_load/{id}", "erp_cloud_erp_mrp_load:remove");
        return m;
    }
}

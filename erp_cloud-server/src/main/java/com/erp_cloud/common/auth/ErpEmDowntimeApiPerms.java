package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmDowntime 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_downtime:*）。
 */
@Component
public class ErpEmDowntimeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_downtime/page", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/tree", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/options", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/bind-values", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/{id}", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/{id}/with-children", "erp_cloud_erp_em_downtime:list");
        m.put("POST /erp_em_downtime/export", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/import-template", "erp_cloud_erp_em_downtime:list");
        m.put("GET /erp_em_downtime/import/failed", "erp_cloud_erp_em_downtime:list");
        m.put("POST /erp_em_downtime", "erp_cloud_erp_em_downtime:add");
        m.put("PUT /erp_em_downtime", "erp_cloud_erp_em_downtime:edit");
        m.put("POST /erp_em_downtime/import", "erp_cloud_erp_em_downtime:add");
        m.put("POST /erp_em_downtime/save-with-children", "erp_cloud_erp_em_downtime:edit");
        m.put("DELETE /erp_em_downtime/{id}", "erp_cloud_erp_em_downtime:remove");
        return m;
    }
}

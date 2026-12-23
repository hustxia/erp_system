package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSop 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sop:*）。
 */
@Component
public class ErpSopApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sop/page", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/tree", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/options", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/bind-values", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/{id}", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/{id}/with-children", "erp_cloud_erp_sop:list");
        m.put("POST /erp_sop/export", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/import-template", "erp_cloud_erp_sop:list");
        m.put("GET /erp_sop/import/failed", "erp_cloud_erp_sop:list");
        m.put("POST /erp_sop", "erp_cloud_erp_sop:add");
        m.put("PUT /erp_sop", "erp_cloud_erp_sop:edit");
        m.put("POST /erp_sop/import", "erp_cloud_erp_sop:add");
        m.put("POST /erp_sop/save-with-children", "erp_cloud_erp_sop:edit");
        m.put("DELETE /erp_sop/{id}", "erp_cloud_erp_sop:remove");
        return m;
    }
}

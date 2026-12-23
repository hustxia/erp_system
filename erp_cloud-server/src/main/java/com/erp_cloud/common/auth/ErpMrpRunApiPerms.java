package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpRun 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_run:*）。
 */
@Component
public class ErpMrpRunApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_run/page", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/tree", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/options", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/bind-values", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/{id}", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/{id}/with-children", "erp_cloud_erp_mrp_run:list");
        m.put("POST /erp_mrp_run/export", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/import-template", "erp_cloud_erp_mrp_run:list");
        m.put("GET /erp_mrp_run/import/failed", "erp_cloud_erp_mrp_run:list");
        m.put("POST /erp_mrp_run", "erp_cloud_erp_mrp_run:add");
        m.put("PUT /erp_mrp_run", "erp_cloud_erp_mrp_run:edit");
        m.put("POST /erp_mrp_run/import", "erp_cloud_erp_mrp_run:add");
        m.put("POST /erp_mrp_run/save-with-children", "erp_cloud_erp_mrp_run:edit");
        m.put("DELETE /erp_mrp_run/{id}", "erp_cloud_erp_mrp_run:remove");
        return m;
    }
}

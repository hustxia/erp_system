package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoPick 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_pick:*）。
 */
@Component
public class ErpWoPickApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_pick/page", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/tree", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/options", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/bind-values", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/{id}", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/{id}/with-children", "erp_cloud_erp_wo_pick:list");
        m.put("POST /erp_wo_pick/export", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/import-template", "erp_cloud_erp_wo_pick:list");
        m.put("GET /erp_wo_pick/import/failed", "erp_cloud_erp_wo_pick:list");
        m.put("POST /erp_wo_pick", "erp_cloud_erp_wo_pick:add");
        m.put("PUT /erp_wo_pick", "erp_cloud_erp_wo_pick:edit");
        m.put("POST /erp_wo_pick/import", "erp_cloud_erp_wo_pick:add");
        m.put("POST /erp_wo_pick/save-with-children", "erp_cloud_erp_wo_pick:edit");
        m.put("DELETE /erp_wo_pick/{id}", "erp_cloud_erp_wo_pick:remove");
        return m;
    }
}

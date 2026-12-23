package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoProgress 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_progress:*）。
 */
@Component
public class ErpWoProgressApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_progress/page", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/tree", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/options", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/bind-values", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/{id}", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/{id}/with-children", "erp_cloud_erp_wo_progress:list");
        m.put("POST /erp_wo_progress/export", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/import-template", "erp_cloud_erp_wo_progress:list");
        m.put("GET /erp_wo_progress/import/failed", "erp_cloud_erp_wo_progress:list");
        m.put("POST /erp_wo_progress", "erp_cloud_erp_wo_progress:add");
        m.put("PUT /erp_wo_progress", "erp_cloud_erp_wo_progress:edit");
        m.put("POST /erp_wo_progress/import", "erp_cloud_erp_wo_progress:add");
        m.put("POST /erp_wo_progress/save-with-children", "erp_cloud_erp_wo_progress:edit");
        m.put("DELETE /erp_wo_progress/{id}", "erp_cloud_erp_wo_progress:remove");
        return m;
    }
}

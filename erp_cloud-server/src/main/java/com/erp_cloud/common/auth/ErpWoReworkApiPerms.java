package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoRework 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_rework:*）。
 */
@Component
public class ErpWoReworkApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_rework/page", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/tree", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/options", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/bind-values", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/{id}", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/{id}/with-children", "erp_cloud_erp_wo_rework:list");
        m.put("POST /erp_wo_rework/export", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/import-template", "erp_cloud_erp_wo_rework:list");
        m.put("GET /erp_wo_rework/import/failed", "erp_cloud_erp_wo_rework:list");
        m.put("POST /erp_wo_rework", "erp_cloud_erp_wo_rework:add");
        m.put("PUT /erp_wo_rework", "erp_cloud_erp_wo_rework:edit");
        m.put("POST /erp_wo_rework/import", "erp_cloud_erp_wo_rework:add");
        m.put("POST /erp_wo_rework/save-with-children", "erp_cloud_erp_wo_rework:edit");
        m.put("DELETE /erp_wo_rework/{id}", "erp_cloud_erp_wo_rework:remove");
        return m;
    }
}

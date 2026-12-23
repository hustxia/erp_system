package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoAndon 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_andon:*）。
 */
@Component
public class ErpWoAndonApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_andon/page", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/tree", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/options", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/bind-values", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/{id}", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/{id}/with-children", "erp_cloud_erp_wo_andon:list");
        m.put("POST /erp_wo_andon/export", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/import-template", "erp_cloud_erp_wo_andon:list");
        m.put("GET /erp_wo_andon/import/failed", "erp_cloud_erp_wo_andon:list");
        m.put("POST /erp_wo_andon", "erp_cloud_erp_wo_andon:add");
        m.put("PUT /erp_wo_andon", "erp_cloud_erp_wo_andon:edit");
        m.put("POST /erp_wo_andon/import", "erp_cloud_erp_wo_andon:add");
        m.put("POST /erp_wo_andon/save-with-children", "erp_cloud_erp_wo_andon:edit");
        m.put("DELETE /erp_wo_andon/{id}", "erp_cloud_erp_wo_andon:remove");
        return m;
    }
}

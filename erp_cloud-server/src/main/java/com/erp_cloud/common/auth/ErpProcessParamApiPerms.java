package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProcessParam 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_process_param:*）。
 */
@Component
public class ErpProcessParamApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_process_param/page", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/tree", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/options", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/bind-values", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/{id}", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/{id}/with-children", "erp_cloud_erp_process_param:list");
        m.put("POST /erp_process_param/export", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/import-template", "erp_cloud_erp_process_param:list");
        m.put("GET /erp_process_param/import/failed", "erp_cloud_erp_process_param:list");
        m.put("POST /erp_process_param", "erp_cloud_erp_process_param:add");
        m.put("PUT /erp_process_param", "erp_cloud_erp_process_param:edit");
        m.put("POST /erp_process_param/import", "erp_cloud_erp_process_param:add");
        m.put("POST /erp_process_param/save-with-children", "erp_cloud_erp_process_param:edit");
        m.put("DELETE /erp_process_param/{id}", "erp_cloud_erp_process_param:remove");
        return m;
    }
}

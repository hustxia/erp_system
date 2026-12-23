package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProcessCard 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_process_card:*）。
 */
@Component
public class ErpProcessCardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_process_card/page", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/tree", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/options", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/bind-values", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/{id}", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/{id}/with-children", "erp_cloud_erp_process_card:list");
        m.put("POST /erp_process_card/export", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/import-template", "erp_cloud_erp_process_card:list");
        m.put("GET /erp_process_card/import/failed", "erp_cloud_erp_process_card:list");
        m.put("POST /erp_process_card", "erp_cloud_erp_process_card:add");
        m.put("PUT /erp_process_card", "erp_cloud_erp_process_card:edit");
        m.put("POST /erp_process_card/import", "erp_cloud_erp_process_card:add");
        m.put("POST /erp_process_card/save-with-children", "erp_cloud_erp_process_card:edit");
        m.put("DELETE /erp_process_card/{id}", "erp_cloud_erp_process_card:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApOffset 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_offset:*）。
 */
@Component
public class ErpApOffsetApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_offset/page", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/tree", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/options", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/bind-values", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/{id}", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/{id}/with-children", "erp_cloud_erp_ap_offset:list");
        m.put("POST /erp_ap_offset/export", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/import-template", "erp_cloud_erp_ap_offset:list");
        m.put("GET /erp_ap_offset/import/failed", "erp_cloud_erp_ap_offset:list");
        m.put("POST /erp_ap_offset", "erp_cloud_erp_ap_offset:add");
        m.put("PUT /erp_ap_offset", "erp_cloud_erp_ap_offset:edit");
        m.put("POST /erp_ap_offset/import", "erp_cloud_erp_ap_offset:add");
        m.put("POST /erp_ap_offset/save-with-children", "erp_cloud_erp_ap_offset:edit");
        m.put("DELETE /erp_ap_offset/{id}", "erp_cloud_erp_ap_offset:remove");
        return m;
    }
}

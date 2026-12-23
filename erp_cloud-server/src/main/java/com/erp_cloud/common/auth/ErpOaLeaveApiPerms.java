package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaLeave 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_leave:*）。
 */
@Component
public class ErpOaLeaveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_leave/page", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/tree", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/options", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/bind-values", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/{id}", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/{id}/with-children", "erp_cloud_erp_oa_leave:list");
        m.put("POST /erp_oa_leave/export", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/import-template", "erp_cloud_erp_oa_leave:list");
        m.put("GET /erp_oa_leave/import/failed", "erp_cloud_erp_oa_leave:list");
        m.put("POST /erp_oa_leave", "erp_cloud_erp_oa_leave:add");
        m.put("PUT /erp_oa_leave", "erp_cloud_erp_oa_leave:edit");
        m.put("POST /erp_oa_leave/import", "erp_cloud_erp_oa_leave:add");
        m.put("POST /erp_oa_leave/save-with-children", "erp_cloud_erp_oa_leave:edit");
        m.put("DELETE /erp_oa_leave/{id}", "erp_cloud_erp_oa_leave:remove");
        return m;
    }
}

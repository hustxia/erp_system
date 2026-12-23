package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSysJob 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_sys_job:*）。
 */
@Component
public class ErpSysJobApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_sys_job/page", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/tree", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/options", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/bind-values", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/{id}", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/{id}/with-children", "erp_cloud_erp_sys_job:list");
        m.put("POST /erp_sys_job/export", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/import-template", "erp_cloud_erp_sys_job:list");
        m.put("GET /erp_sys_job/import/failed", "erp_cloud_erp_sys_job:list");
        m.put("POST /erp_sys_job", "erp_cloud_erp_sys_job:add");
        m.put("PUT /erp_sys_job", "erp_cloud_erp_sys_job:edit");
        m.put("POST /erp_sys_job/import", "erp_cloud_erp_sys_job:add");
        m.put("POST /erp_sys_job/save-with-children", "erp_cloud_erp_sys_job:edit");
        m.put("DELETE /erp_sys_job/{id}", "erp_cloud_erp_sys_job:remove");
        return m;
    }
}

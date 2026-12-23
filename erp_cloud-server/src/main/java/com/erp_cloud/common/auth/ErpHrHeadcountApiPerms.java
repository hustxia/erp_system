package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrHeadcount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_headcount:*）。
 */
@Component
public class ErpHrHeadcountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_headcount/page", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/tree", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/options", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/bind-values", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/{id}", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/{id}/with-children", "erp_cloud_erp_hr_headcount:list");
        m.put("POST /erp_hr_headcount/export", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/import-template", "erp_cloud_erp_hr_headcount:list");
        m.put("GET /erp_hr_headcount/import/failed", "erp_cloud_erp_hr_headcount:list");
        m.put("POST /erp_hr_headcount", "erp_cloud_erp_hr_headcount:add");
        m.put("PUT /erp_hr_headcount", "erp_cloud_erp_hr_headcount:edit");
        m.put("POST /erp_hr_headcount/import", "erp_cloud_erp_hr_headcount:add");
        m.put("POST /erp_hr_headcount/save-with-children", "erp_cloud_erp_hr_headcount:edit");
        m.put("DELETE /erp_hr_headcount/{id}", "erp_cloud_erp_hr_headcount:remove");
        return m;
    }
}

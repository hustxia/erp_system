package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrShift 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_shift:*）。
 */
@Component
public class ErpHrShiftApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_shift/page", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/tree", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/options", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/bind-values", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/{id}", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/{id}/with-children", "erp_cloud_erp_hr_shift:list");
        m.put("POST /erp_hr_shift/export", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/import-template", "erp_cloud_erp_hr_shift:list");
        m.put("GET /erp_hr_shift/import/failed", "erp_cloud_erp_hr_shift:list");
        m.put("POST /erp_hr_shift", "erp_cloud_erp_hr_shift:add");
        m.put("PUT /erp_hr_shift", "erp_cloud_erp_hr_shift:edit");
        m.put("POST /erp_hr_shift/import", "erp_cloud_erp_hr_shift:add");
        m.put("POST /erp_hr_shift/save-with-children", "erp_cloud_erp_hr_shift:edit");
        m.put("DELETE /erp_hr_shift/{id}", "erp_cloud_erp_hr_shift:remove");
        return m;
    }
}

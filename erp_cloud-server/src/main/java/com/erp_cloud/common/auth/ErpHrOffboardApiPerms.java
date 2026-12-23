package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrOffboard 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_offboard:*）。
 */
@Component
public class ErpHrOffboardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_offboard/page", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/tree", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/options", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/bind-values", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/{id}", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/{id}/with-children", "erp_cloud_erp_hr_offboard:list");
        m.put("POST /erp_hr_offboard/export", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/import-template", "erp_cloud_erp_hr_offboard:list");
        m.put("GET /erp_hr_offboard/import/failed", "erp_cloud_erp_hr_offboard:list");
        m.put("POST /erp_hr_offboard", "erp_cloud_erp_hr_offboard:add");
        m.put("PUT /erp_hr_offboard", "erp_cloud_erp_hr_offboard:edit");
        m.put("POST /erp_hr_offboard/import", "erp_cloud_erp_hr_offboard:add");
        m.put("POST /erp_hr_offboard/save-with-children", "erp_cloud_erp_hr_offboard:edit");
        m.put("DELETE /erp_hr_offboard/{id}", "erp_cloud_erp_hr_offboard:remove");
        return m;
    }
}

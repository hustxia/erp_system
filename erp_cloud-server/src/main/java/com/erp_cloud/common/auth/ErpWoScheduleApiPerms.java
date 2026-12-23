package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoSchedule 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_schedule:*）。
 */
@Component
public class ErpWoScheduleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_schedule/page", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/tree", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/options", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/bind-values", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/{id}", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/{id}/with-children", "erp_cloud_erp_wo_schedule:list");
        m.put("POST /erp_wo_schedule/export", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/import-template", "erp_cloud_erp_wo_schedule:list");
        m.put("GET /erp_wo_schedule/import/failed", "erp_cloud_erp_wo_schedule:list");
        m.put("POST /erp_wo_schedule", "erp_cloud_erp_wo_schedule:add");
        m.put("PUT /erp_wo_schedule", "erp_cloud_erp_wo_schedule:edit");
        m.put("POST /erp_wo_schedule/import", "erp_cloud_erp_wo_schedule:add");
        m.put("POST /erp_wo_schedule/save-with-children", "erp_cloud_erp_wo_schedule:edit");
        m.put("DELETE /erp_wo_schedule/{id}", "erp_cloud_erp_wo_schedule:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWorkCalendar 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_work_calendar:*）。
 */
@Component
public class ErpWorkCalendarApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_work_calendar/page", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/tree", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/options", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/bind-values", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/{id}", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/{id}/with-children", "erp_cloud_erp_work_calendar:list");
        m.put("POST /erp_work_calendar/export", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/import-template", "erp_cloud_erp_work_calendar:list");
        m.put("GET /erp_work_calendar/import/failed", "erp_cloud_erp_work_calendar:list");
        m.put("POST /erp_work_calendar", "erp_cloud_erp_work_calendar:add");
        m.put("PUT /erp_work_calendar", "erp_cloud_erp_work_calendar:edit");
        m.put("POST /erp_work_calendar/import", "erp_cloud_erp_work_calendar:add");
        m.put("POST /erp_work_calendar/save-with-children", "erp_cloud_erp_work_calendar:edit");
        m.put("DELETE /erp_work_calendar/{id}", "erp_cloud_erp_work_calendar:remove");
        return m;
    }
}

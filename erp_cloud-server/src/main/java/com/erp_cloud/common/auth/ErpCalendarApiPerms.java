package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCalendar 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_calendar:*）。
 */
@Component
public class ErpCalendarApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_calendar/page", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/tree", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/options", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/bind-values", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/{id}", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/{id}/with-children", "erp_cloud_erp_calendar:list");
        m.put("POST /erp_calendar/export", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/import-template", "erp_cloud_erp_calendar:list");
        m.put("GET /erp_calendar/import/failed", "erp_cloud_erp_calendar:list");
        m.put("POST /erp_calendar", "erp_cloud_erp_calendar:add");
        m.put("PUT /erp_calendar", "erp_cloud_erp_calendar:edit");
        m.put("POST /erp_calendar/import", "erp_cloud_erp_calendar:add");
        m.put("POST /erp_calendar/save-with-children", "erp_cloud_erp_calendar:edit");
        m.put("DELETE /erp_calendar/{id}", "erp_cloud_erp_calendar:remove");
        return m;
    }
}

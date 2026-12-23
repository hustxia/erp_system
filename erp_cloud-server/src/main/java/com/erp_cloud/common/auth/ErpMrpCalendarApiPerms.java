package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpCalendar 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_calendar:*）。
 */
@Component
public class ErpMrpCalendarApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_calendar/page", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/tree", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/options", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/bind-values", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/{id}", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/{id}/with-children", "erp_cloud_erp_mrp_calendar:list");
        m.put("POST /erp_mrp_calendar/export", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/import-template", "erp_cloud_erp_mrp_calendar:list");
        m.put("GET /erp_mrp_calendar/import/failed", "erp_cloud_erp_mrp_calendar:list");
        m.put("POST /erp_mrp_calendar", "erp_cloud_erp_mrp_calendar:add");
        m.put("PUT /erp_mrp_calendar", "erp_cloud_erp_mrp_calendar:edit");
        m.put("POST /erp_mrp_calendar/import", "erp_cloud_erp_mrp_calendar:add");
        m.put("POST /erp_mrp_calendar/save-with-children", "erp_cloud_erp_mrp_calendar:edit");
        m.put("DELETE /erp_mrp_calendar/{id}", "erp_cloud_erp_mrp_calendar:remove");
        return m;
    }
}

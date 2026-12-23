package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHoliday 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_holiday:*）。
 */
@Component
public class ErpHolidayApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_holiday/page", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/tree", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/options", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/bind-values", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/{id}", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/{id}/with-children", "erp_cloud_erp_holiday:list");
        m.put("POST /erp_holiday/export", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/import-template", "erp_cloud_erp_holiday:list");
        m.put("GET /erp_holiday/import/failed", "erp_cloud_erp_holiday:list");
        m.put("POST /erp_holiday", "erp_cloud_erp_holiday:add");
        m.put("PUT /erp_holiday", "erp_cloud_erp_holiday:edit");
        m.put("POST /erp_holiday/import", "erp_cloud_erp_holiday:add");
        m.put("POST /erp_holiday/save-with-children", "erp_cloud_erp_holiday:edit");
        m.put("DELETE /erp_holiday/{id}", "erp_cloud_erp_holiday:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiScheduleLog 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_schedule_log:*）。
 */
@Component
public class ErpBiScheduleLogApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_schedule_log/page", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/tree", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/options", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/bind-values", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/{id}", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/{id}/with-children", "erp_cloud_erp_bi_schedule_log:list");
        m.put("POST /erp_bi_schedule_log/export", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/import-template", "erp_cloud_erp_bi_schedule_log:list");
        m.put("GET /erp_bi_schedule_log/import/failed", "erp_cloud_erp_bi_schedule_log:list");
        m.put("POST /erp_bi_schedule_log", "erp_cloud_erp_bi_schedule_log:add");
        m.put("PUT /erp_bi_schedule_log", "erp_cloud_erp_bi_schedule_log:edit");
        m.put("POST /erp_bi_schedule_log/import", "erp_cloud_erp_bi_schedule_log:add");
        m.put("POST /erp_bi_schedule_log/save-with-children", "erp_cloud_erp_bi_schedule_log:edit");
        m.put("DELETE /erp_bi_schedule_log/{id}", "erp_cloud_erp_bi_schedule_log:remove");
        return m;
    }
}

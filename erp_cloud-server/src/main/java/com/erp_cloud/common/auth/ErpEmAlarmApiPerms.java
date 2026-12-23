package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmAlarm 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_alarm:*）。
 */
@Component
public class ErpEmAlarmApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_alarm/page", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/tree", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/options", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/bind-values", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/{id}", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/{id}/with-children", "erp_cloud_erp_em_alarm:list");
        m.put("POST /erp_em_alarm/export", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/import-template", "erp_cloud_erp_em_alarm:list");
        m.put("GET /erp_em_alarm/import/failed", "erp_cloud_erp_em_alarm:list");
        m.put("POST /erp_em_alarm", "erp_cloud_erp_em_alarm:add");
        m.put("PUT /erp_em_alarm", "erp_cloud_erp_em_alarm:edit");
        m.put("POST /erp_em_alarm/import", "erp_cloud_erp_em_alarm:add");
        m.put("POST /erp_em_alarm/save-with-children", "erp_cloud_erp_em_alarm:edit");
        m.put("DELETE /erp_em_alarm/{id}", "erp_cloud_erp_em_alarm:remove");
        return m;
    }
}

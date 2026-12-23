package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmMeterReading 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_meter_reading:*）。
 */
@Component
public class ErpEmMeterReadingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_meter_reading/page", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/tree", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/options", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/bind-values", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/{id}", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/{id}/with-children", "erp_cloud_erp_em_meter_reading:list");
        m.put("POST /erp_em_meter_reading/export", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/import-template", "erp_cloud_erp_em_meter_reading:list");
        m.put("GET /erp_em_meter_reading/import/failed", "erp_cloud_erp_em_meter_reading:list");
        m.put("POST /erp_em_meter_reading", "erp_cloud_erp_em_meter_reading:add");
        m.put("PUT /erp_em_meter_reading", "erp_cloud_erp_em_meter_reading:edit");
        m.put("POST /erp_em_meter_reading/import", "erp_cloud_erp_em_meter_reading:add");
        m.put("POST /erp_em_meter_reading/save-with-children", "erp_cloud_erp_em_meter_reading:edit");
        m.put("DELETE /erp_em_meter_reading/{id}", "erp_cloud_erp_em_meter_reading:remove");
        return m;
    }
}

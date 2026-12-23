package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmMeter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_meter:*）。
 */
@Component
public class ErpEmMeterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_meter/page", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/tree", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/options", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/bind-values", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/{id}", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/{id}/with-children", "erp_cloud_erp_em_meter:list");
        m.put("POST /erp_em_meter/export", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/import-template", "erp_cloud_erp_em_meter:list");
        m.put("GET /erp_em_meter/import/failed", "erp_cloud_erp_em_meter:list");
        m.put("POST /erp_em_meter", "erp_cloud_erp_em_meter:add");
        m.put("PUT /erp_em_meter", "erp_cloud_erp_em_meter:edit");
        m.put("POST /erp_em_meter/import", "erp_cloud_erp_em_meter:add");
        m.put("POST /erp_em_meter/save-with-children", "erp_cloud_erp_em_meter:edit");
        m.put("DELETE /erp_em_meter/{id}", "erp_cloud_erp_em_meter:remove");
        return m;
    }
}

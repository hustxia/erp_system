package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsWave 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_wave:*）。
 */
@Component
public class ErpWmsWaveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_wave/page", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/tree", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/options", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/bind-values", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/{id}", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/{id}/with-children", "erp_cloud_erp_wms_wave:list");
        m.put("POST /erp_wms_wave/export", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/import-template", "erp_cloud_erp_wms_wave:list");
        m.put("GET /erp_wms_wave/import/failed", "erp_cloud_erp_wms_wave:list");
        m.put("POST /erp_wms_wave", "erp_cloud_erp_wms_wave:add");
        m.put("PUT /erp_wms_wave", "erp_cloud_erp_wms_wave:edit");
        m.put("POST /erp_wms_wave/import", "erp_cloud_erp_wms_wave:add");
        m.put("POST /erp_wms_wave/save-with-children", "erp_cloud_erp_wms_wave:edit");
        m.put("DELETE /erp_wms_wave/{id}", "erp_cloud_erp_wms_wave:remove");
        return m;
    }
}

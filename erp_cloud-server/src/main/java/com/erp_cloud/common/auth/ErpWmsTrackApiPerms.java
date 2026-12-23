package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsTrack 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_track:*）。
 */
@Component
public class ErpWmsTrackApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_track/page", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/tree", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/options", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/bind-values", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/{id}", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/{id}/with-children", "erp_cloud_erp_wms_track:list");
        m.put("POST /erp_wms_track/export", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/import-template", "erp_cloud_erp_wms_track:list");
        m.put("GET /erp_wms_track/import/failed", "erp_cloud_erp_wms_track:list");
        m.put("POST /erp_wms_track", "erp_cloud_erp_wms_track:add");
        m.put("PUT /erp_wms_track", "erp_cloud_erp_wms_track:edit");
        m.put("POST /erp_wms_track/import", "erp_cloud_erp_wms_track:add");
        m.put("POST /erp_wms_track/save-with-children", "erp_cloud_erp_wms_track:edit");
        m.put("DELETE /erp_wms_track/{id}", "erp_cloud_erp_wms_track:remove");
        return m;
    }
}

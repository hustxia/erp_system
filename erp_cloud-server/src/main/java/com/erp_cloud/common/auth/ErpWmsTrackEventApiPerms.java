package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsTrackEvent 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_track_event:*）。
 */
@Component
public class ErpWmsTrackEventApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_track_event/page", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/tree", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/options", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/bind-values", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/{id}", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/{id}/with-children", "erp_cloud_erp_wms_track_event:list");
        m.put("POST /erp_wms_track_event/export", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/import-template", "erp_cloud_erp_wms_track_event:list");
        m.put("GET /erp_wms_track_event/import/failed", "erp_cloud_erp_wms_track_event:list");
        m.put("POST /erp_wms_track_event", "erp_cloud_erp_wms_track_event:add");
        m.put("PUT /erp_wms_track_event", "erp_cloud_erp_wms_track_event:edit");
        m.put("POST /erp_wms_track_event/import", "erp_cloud_erp_wms_track_event:add");
        m.put("POST /erp_wms_track_event/save-with-children", "erp_cloud_erp_wms_track_event:edit");
        m.put("DELETE /erp_wms_track_event/{id}", "erp_cloud_erp_wms_track_event:remove");
        return m;
    }
}

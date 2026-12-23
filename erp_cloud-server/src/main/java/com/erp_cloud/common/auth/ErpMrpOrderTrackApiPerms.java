package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpOrderTrack 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_order_track:*）。
 */
@Component
public class ErpMrpOrderTrackApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_order_track/page", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/tree", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/options", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/bind-values", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/{id}", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/{id}/with-children", "erp_cloud_erp_mrp_order_track:list");
        m.put("POST /erp_mrp_order_track/export", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/import-template", "erp_cloud_erp_mrp_order_track:list");
        m.put("GET /erp_mrp_order_track/import/failed", "erp_cloud_erp_mrp_order_track:list");
        m.put("POST /erp_mrp_order_track", "erp_cloud_erp_mrp_order_track:add");
        m.put("PUT /erp_mrp_order_track", "erp_cloud_erp_mrp_order_track:edit");
        m.put("POST /erp_mrp_order_track/import", "erp_cloud_erp_mrp_order_track:add");
        m.put("POST /erp_mrp_order_track/save-with-children", "erp_cloud_erp_mrp_order_track:edit");
        m.put("DELETE /erp_mrp_order_track/{id}", "erp_cloud_erp_mrp_order_track:remove");
        return m;
    }
}

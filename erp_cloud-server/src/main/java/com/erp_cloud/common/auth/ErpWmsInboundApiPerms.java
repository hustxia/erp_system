package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsInbound 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_inbound:*）。
 */
@Component
public class ErpWmsInboundApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_inbound/page", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/tree", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/options", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/bind-values", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/{id}", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/{id}/with-children", "erp_cloud_erp_wms_inbound:list");
        m.put("POST /erp_wms_inbound/export", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/import-template", "erp_cloud_erp_wms_inbound:list");
        m.put("GET /erp_wms_inbound/import/failed", "erp_cloud_erp_wms_inbound:list");
        m.put("POST /erp_wms_inbound", "erp_cloud_erp_wms_inbound:add");
        m.put("PUT /erp_wms_inbound", "erp_cloud_erp_wms_inbound:edit");
        m.put("POST /erp_wms_inbound/import", "erp_cloud_erp_wms_inbound:add");
        m.put("POST /erp_wms_inbound/save-with-children", "erp_cloud_erp_wms_inbound:edit");
        m.put("DELETE /erp_wms_inbound/{id}", "erp_cloud_erp_wms_inbound:remove");
        return m;
    }
}

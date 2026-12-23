package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsOutbound 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_outbound:*）。
 */
@Component
public class ErpWmsOutboundApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_outbound/page", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/tree", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/options", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/bind-values", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/{id}", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/{id}/with-children", "erp_cloud_erp_wms_outbound:list");
        m.put("POST /erp_wms_outbound/export", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/import-template", "erp_cloud_erp_wms_outbound:list");
        m.put("GET /erp_wms_outbound/import/failed", "erp_cloud_erp_wms_outbound:list");
        m.put("POST /erp_wms_outbound", "erp_cloud_erp_wms_outbound:add");
        m.put("PUT /erp_wms_outbound", "erp_cloud_erp_wms_outbound:edit");
        m.put("POST /erp_wms_outbound/import", "erp_cloud_erp_wms_outbound:add");
        m.put("POST /erp_wms_outbound/save-with-children", "erp_cloud_erp_wms_outbound:edit");
        m.put("DELETE /erp_wms_outbound/{id}", "erp_cloud_erp_wms_outbound:remove");
        return m;
    }
}

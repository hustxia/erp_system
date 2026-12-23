package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsCarrier 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_carrier:*）。
 */
@Component
public class ErpWmsCarrierApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_carrier/page", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/tree", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/options", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/bind-values", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/{id}", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/{id}/with-children", "erp_cloud_erp_wms_carrier:list");
        m.put("POST /erp_wms_carrier/export", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/import-template", "erp_cloud_erp_wms_carrier:list");
        m.put("GET /erp_wms_carrier/import/failed", "erp_cloud_erp_wms_carrier:list");
        m.put("POST /erp_wms_carrier", "erp_cloud_erp_wms_carrier:add");
        m.put("PUT /erp_wms_carrier", "erp_cloud_erp_wms_carrier:edit");
        m.put("POST /erp_wms_carrier/import", "erp_cloud_erp_wms_carrier:add");
        m.put("POST /erp_wms_carrier/save-with-children", "erp_cloud_erp_wms_carrier:edit");
        m.put("DELETE /erp_wms_carrier/{id}", "erp_cloud_erp_wms_carrier:remove");
        return m;
    }
}

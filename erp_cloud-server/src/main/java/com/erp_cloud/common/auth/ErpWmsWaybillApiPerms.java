package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsWaybill 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_waybill:*）。
 */
@Component
public class ErpWmsWaybillApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_waybill/page", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/tree", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/options", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/bind-values", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/{id}", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/{id}/with-children", "erp_cloud_erp_wms_waybill:list");
        m.put("POST /erp_wms_waybill/export", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/import-template", "erp_cloud_erp_wms_waybill:list");
        m.put("GET /erp_wms_waybill/import/failed", "erp_cloud_erp_wms_waybill:list");
        m.put("POST /erp_wms_waybill", "erp_cloud_erp_wms_waybill:add");
        m.put("PUT /erp_wms_waybill", "erp_cloud_erp_wms_waybill:edit");
        m.put("POST /erp_wms_waybill/import", "erp_cloud_erp_wms_waybill:add");
        m.put("POST /erp_wms_waybill/save-with-children", "erp_cloud_erp_wms_waybill:edit");
        m.put("DELETE /erp_wms_waybill/{id}", "erp_cloud_erp_wms_waybill:remove");
        return m;
    }
}

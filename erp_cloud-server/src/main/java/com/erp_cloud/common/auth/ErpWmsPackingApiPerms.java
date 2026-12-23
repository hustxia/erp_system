package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsPacking 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_packing:*）。
 */
@Component
public class ErpWmsPackingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_packing/page", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/tree", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/options", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/bind-values", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/{id}", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/{id}/with-children", "erp_cloud_erp_wms_packing:list");
        m.put("POST /erp_wms_packing/export", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/import-template", "erp_cloud_erp_wms_packing:list");
        m.put("GET /erp_wms_packing/import/failed", "erp_cloud_erp_wms_packing:list");
        m.put("POST /erp_wms_packing", "erp_cloud_erp_wms_packing:add");
        m.put("PUT /erp_wms_packing", "erp_cloud_erp_wms_packing:edit");
        m.put("POST /erp_wms_packing/import", "erp_cloud_erp_wms_packing:add");
        m.put("POST /erp_wms_packing/save-with-children", "erp_cloud_erp_wms_packing:edit");
        m.put("DELETE /erp_wms_packing/{id}", "erp_cloud_erp_wms_packing:remove");
        return m;
    }
}

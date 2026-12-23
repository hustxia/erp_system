package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsPicking 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_picking:*）。
 */
@Component
public class ErpWmsPickingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_picking/page", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/tree", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/options", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/bind-values", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/{id}", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/{id}/with-children", "erp_cloud_erp_wms_picking:list");
        m.put("POST /erp_wms_picking/export", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/import-template", "erp_cloud_erp_wms_picking:list");
        m.put("GET /erp_wms_picking/import/failed", "erp_cloud_erp_wms_picking:list");
        m.put("POST /erp_wms_picking", "erp_cloud_erp_wms_picking:add");
        m.put("PUT /erp_wms_picking", "erp_cloud_erp_wms_picking:edit");
        m.put("POST /erp_wms_picking/import", "erp_cloud_erp_wms_picking:add");
        m.put("POST /erp_wms_picking/save-with-children", "erp_cloud_erp_wms_picking:edit");
        m.put("DELETE /erp_wms_picking/{id}", "erp_cloud_erp_wms_picking:remove");
        return m;
    }
}

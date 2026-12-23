package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsPutaway 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_putaway:*）。
 */
@Component
public class ErpWmsPutawayApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_putaway/page", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/tree", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/options", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/bind-values", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/{id}", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/{id}/with-children", "erp_cloud_erp_wms_putaway:list");
        m.put("POST /erp_wms_putaway/export", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/import-template", "erp_cloud_erp_wms_putaway:list");
        m.put("GET /erp_wms_putaway/import/failed", "erp_cloud_erp_wms_putaway:list");
        m.put("POST /erp_wms_putaway", "erp_cloud_erp_wms_putaway:add");
        m.put("PUT /erp_wms_putaway", "erp_cloud_erp_wms_putaway:edit");
        m.put("POST /erp_wms_putaway/import", "erp_cloud_erp_wms_putaway:add");
        m.put("POST /erp_wms_putaway/save-with-children", "erp_cloud_erp_wms_putaway:edit");
        m.put("DELETE /erp_wms_putaway/{id}", "erp_cloud_erp_wms_putaway:remove");
        return m;
    }
}

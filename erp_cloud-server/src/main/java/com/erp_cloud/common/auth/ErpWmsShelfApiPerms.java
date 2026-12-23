package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsShelf 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_shelf:*）。
 */
@Component
public class ErpWmsShelfApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_shelf/page", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/tree", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/options", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/bind-values", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/{id}", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/{id}/with-children", "erp_cloud_erp_wms_shelf:list");
        m.put("POST /erp_wms_shelf/export", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/import-template", "erp_cloud_erp_wms_shelf:list");
        m.put("GET /erp_wms_shelf/import/failed", "erp_cloud_erp_wms_shelf:list");
        m.put("POST /erp_wms_shelf", "erp_cloud_erp_wms_shelf:add");
        m.put("PUT /erp_wms_shelf", "erp_cloud_erp_wms_shelf:edit");
        m.put("POST /erp_wms_shelf/import", "erp_cloud_erp_wms_shelf:add");
        m.put("POST /erp_wms_shelf/save-with-children", "erp_cloud_erp_wms_shelf:edit");
        m.put("DELETE /erp_wms_shelf/{id}", "erp_cloud_erp_wms_shelf:remove");
        return m;
    }
}

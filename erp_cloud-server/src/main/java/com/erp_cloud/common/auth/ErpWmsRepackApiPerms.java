package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsRepack 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_repack:*）。
 */
@Component
public class ErpWmsRepackApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_repack/page", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/tree", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/options", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/bind-values", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/{id}", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/{id}/with-children", "erp_cloud_erp_wms_repack:list");
        m.put("POST /erp_wms_repack/export", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/import-template", "erp_cloud_erp_wms_repack:list");
        m.put("GET /erp_wms_repack/import/failed", "erp_cloud_erp_wms_repack:list");
        m.put("POST /erp_wms_repack", "erp_cloud_erp_wms_repack:add");
        m.put("PUT /erp_wms_repack", "erp_cloud_erp_wms_repack:edit");
        m.put("POST /erp_wms_repack/import", "erp_cloud_erp_wms_repack:add");
        m.put("POST /erp_wms_repack/save-with-children", "erp_cloud_erp_wms_repack:edit");
        m.put("DELETE /erp_wms_repack/{id}", "erp_cloud_erp_wms_repack:remove");
        return m;
    }
}

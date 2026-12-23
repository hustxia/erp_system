package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsBin 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_bin:*）。
 */
@Component
public class ErpWmsBinApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_bin/page", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/tree", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/options", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/bind-values", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/{id}", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/{id}/with-children", "erp_cloud_erp_wms_bin:list");
        m.put("POST /erp_wms_bin/export", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/import-template", "erp_cloud_erp_wms_bin:list");
        m.put("GET /erp_wms_bin/import/failed", "erp_cloud_erp_wms_bin:list");
        m.put("POST /erp_wms_bin", "erp_cloud_erp_wms_bin:add");
        m.put("PUT /erp_wms_bin", "erp_cloud_erp_wms_bin:edit");
        m.put("POST /erp_wms_bin/import", "erp_cloud_erp_wms_bin:add");
        m.put("POST /erp_wms_bin/save-with-children", "erp_cloud_erp_wms_bin:edit");
        m.put("DELETE /erp_wms_bin/{id}", "erp_cloud_erp_wms_bin:remove");
        return m;
    }
}

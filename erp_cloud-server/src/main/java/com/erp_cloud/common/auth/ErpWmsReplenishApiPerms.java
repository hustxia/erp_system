package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsReplenish 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_replenish:*）。
 */
@Component
public class ErpWmsReplenishApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_replenish/page", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/tree", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/options", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/bind-values", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/{id}", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/{id}/with-children", "erp_cloud_erp_wms_replenish:list");
        m.put("POST /erp_wms_replenish/export", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/import-template", "erp_cloud_erp_wms_replenish:list");
        m.put("GET /erp_wms_replenish/import/failed", "erp_cloud_erp_wms_replenish:list");
        m.put("POST /erp_wms_replenish", "erp_cloud_erp_wms_replenish:add");
        m.put("PUT /erp_wms_replenish", "erp_cloud_erp_wms_replenish:edit");
        m.put("POST /erp_wms_replenish/import", "erp_cloud_erp_wms_replenish:add");
        m.put("POST /erp_wms_replenish/save-with-children", "erp_cloud_erp_wms_replenish:edit");
        m.put("DELETE /erp_wms_replenish/{id}", "erp_cloud_erp_wms_replenish:remove");
        return m;
    }
}

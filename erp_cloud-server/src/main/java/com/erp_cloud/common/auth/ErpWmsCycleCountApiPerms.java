package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsCycleCount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_cycle_count:*）。
 */
@Component
public class ErpWmsCycleCountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_cycle_count/page", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/tree", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/options", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/bind-values", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/{id}", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/{id}/with-children", "erp_cloud_erp_wms_cycle_count:list");
        m.put("POST /erp_wms_cycle_count/export", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/import-template", "erp_cloud_erp_wms_cycle_count:list");
        m.put("GET /erp_wms_cycle_count/import/failed", "erp_cloud_erp_wms_cycle_count:list");
        m.put("POST /erp_wms_cycle_count", "erp_cloud_erp_wms_cycle_count:add");
        m.put("PUT /erp_wms_cycle_count", "erp_cloud_erp_wms_cycle_count:edit");
        m.put("POST /erp_wms_cycle_count/import", "erp_cloud_erp_wms_cycle_count:add");
        m.put("POST /erp_wms_cycle_count/save-with-children", "erp_cloud_erp_wms_cycle_count:edit");
        m.put("DELETE /erp_wms_cycle_count/{id}", "erp_cloud_erp_wms_cycle_count:remove");
        return m;
    }
}

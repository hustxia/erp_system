package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsMove 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_move:*）。
 */
@Component
public class ErpWmsMoveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_move/page", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/tree", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/options", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/bind-values", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/{id}", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/{id}/with-children", "erp_cloud_erp_wms_move:list");
        m.put("POST /erp_wms_move/export", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/import-template", "erp_cloud_erp_wms_move:list");
        m.put("GET /erp_wms_move/import/failed", "erp_cloud_erp_wms_move:list");
        m.put("POST /erp_wms_move", "erp_cloud_erp_wms_move:add");
        m.put("PUT /erp_wms_move", "erp_cloud_erp_wms_move:edit");
        m.put("POST /erp_wms_move/import", "erp_cloud_erp_wms_move:add");
        m.put("POST /erp_wms_move/save-with-children", "erp_cloud_erp_wms_move:edit");
        m.put("DELETE /erp_wms_move/{id}", "erp_cloud_erp_wms_move:remove");
        return m;
    }
}

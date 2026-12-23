package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsTask 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_task:*）。
 */
@Component
public class ErpWmsTaskApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_task/page", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/tree", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/options", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/bind-values", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/{id}", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/{id}/with-children", "erp_cloud_erp_wms_task:list");
        m.put("POST /erp_wms_task/export", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/import-template", "erp_cloud_erp_wms_task:list");
        m.put("GET /erp_wms_task/import/failed", "erp_cloud_erp_wms_task:list");
        m.put("POST /erp_wms_task", "erp_cloud_erp_wms_task:add");
        m.put("PUT /erp_wms_task", "erp_cloud_erp_wms_task:edit");
        m.put("POST /erp_wms_task/import", "erp_cloud_erp_wms_task:add");
        m.put("POST /erp_wms_task/save-with-children", "erp_cloud_erp_wms_task:edit");
        m.put("DELETE /erp_wms_task/{id}", "erp_cloud_erp_wms_task:remove");
        return m;
    }
}

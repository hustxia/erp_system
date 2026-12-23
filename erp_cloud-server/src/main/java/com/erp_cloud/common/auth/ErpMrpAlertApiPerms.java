package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpAlert 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_alert:*）。
 */
@Component
public class ErpMrpAlertApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_alert/page", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/tree", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/options", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/bind-values", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/{id}", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/{id}/with-children", "erp_cloud_erp_mrp_alert:list");
        m.put("POST /erp_mrp_alert/export", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/import-template", "erp_cloud_erp_mrp_alert:list");
        m.put("GET /erp_mrp_alert/import/failed", "erp_cloud_erp_mrp_alert:list");
        m.put("POST /erp_mrp_alert", "erp_cloud_erp_mrp_alert:add");
        m.put("PUT /erp_mrp_alert", "erp_cloud_erp_mrp_alert:edit");
        m.put("POST /erp_mrp_alert/import", "erp_cloud_erp_mrp_alert:add");
        m.put("POST /erp_mrp_alert/save-with-children", "erp_cloud_erp_mrp_alert:edit");
        m.put("DELETE /erp_mrp_alert/{id}", "erp_cloud_erp_mrp_alert:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvAlert 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_alert:*）。
 */
@Component
public class ErpInvAlertApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_alert/page", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/tree", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/options", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/bind-values", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/{id}", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/{id}/with-children", "erp_cloud_erp_inv_alert:list");
        m.put("POST /erp_inv_alert/export", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/import-template", "erp_cloud_erp_inv_alert:list");
        m.put("GET /erp_inv_alert/import/failed", "erp_cloud_erp_inv_alert:list");
        m.put("POST /erp_inv_alert", "erp_cloud_erp_inv_alert:add");
        m.put("PUT /erp_inv_alert", "erp_cloud_erp_inv_alert:edit");
        m.put("POST /erp_inv_alert/import", "erp_cloud_erp_inv_alert:add");
        m.put("POST /erp_inv_alert/save-with-children", "erp_cloud_erp_inv_alert:edit");
        m.put("DELETE /erp_inv_alert/{id}", "erp_cloud_erp_inv_alert:remove");
        return m;
    }
}

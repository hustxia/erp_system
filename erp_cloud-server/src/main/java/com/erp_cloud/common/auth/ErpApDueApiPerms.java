package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApDue 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_due:*）。
 */
@Component
public class ErpApDueApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_due/page", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/tree", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/options", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/bind-values", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/{id}", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/{id}/with-children", "erp_cloud_erp_ap_due:list");
        m.put("POST /erp_ap_due/export", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/import-template", "erp_cloud_erp_ap_due:list");
        m.put("GET /erp_ap_due/import/failed", "erp_cloud_erp_ap_due:list");
        m.put("POST /erp_ap_due", "erp_cloud_erp_ap_due:add");
        m.put("PUT /erp_ap_due", "erp_cloud_erp_ap_due:edit");
        m.put("POST /erp_ap_due/import", "erp_cloud_erp_ap_due:add");
        m.put("POST /erp_ap_due/save-with-children", "erp_cloud_erp_ap_due:edit");
        m.put("DELETE /erp_ap_due/{id}", "erp_cloud_erp_ap_due:remove");
        return m;
    }
}

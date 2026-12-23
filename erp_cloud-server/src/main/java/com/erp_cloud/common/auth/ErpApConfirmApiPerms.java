package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApConfirm 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_confirm:*）。
 */
@Component
public class ErpApConfirmApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_confirm/page", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/tree", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/options", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/bind-values", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/{id}", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/{id}/with-children", "erp_cloud_erp_ap_confirm:list");
        m.put("POST /erp_ap_confirm/export", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/import-template", "erp_cloud_erp_ap_confirm:list");
        m.put("GET /erp_ap_confirm/import/failed", "erp_cloud_erp_ap_confirm:list");
        m.put("POST /erp_ap_confirm", "erp_cloud_erp_ap_confirm:add");
        m.put("PUT /erp_ap_confirm", "erp_cloud_erp_ap_confirm:edit");
        m.put("POST /erp_ap_confirm/import", "erp_cloud_erp_ap_confirm:add");
        m.put("POST /erp_ap_confirm/save-with-children", "erp_cloud_erp_ap_confirm:edit");
        m.put("DELETE /erp_ap_confirm/{id}", "erp_cloud_erp_ap_confirm:remove");
        return m;
    }
}

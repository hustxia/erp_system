package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArConfirm 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_confirm:*）。
 */
@Component
public class ErpArConfirmApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_confirm/page", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/tree", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/options", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/bind-values", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/{id}", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/{id}/with-children", "erp_cloud_erp_ar_confirm:list");
        m.put("POST /erp_ar_confirm/export", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/import-template", "erp_cloud_erp_ar_confirm:list");
        m.put("GET /erp_ar_confirm/import/failed", "erp_cloud_erp_ar_confirm:list");
        m.put("POST /erp_ar_confirm", "erp_cloud_erp_ar_confirm:add");
        m.put("PUT /erp_ar_confirm", "erp_cloud_erp_ar_confirm:edit");
        m.put("POST /erp_ar_confirm/import", "erp_cloud_erp_ar_confirm:add");
        m.put("POST /erp_ar_confirm/save-with-children", "erp_cloud_erp_ar_confirm:edit");
        m.put("DELETE /erp_ar_confirm/{id}", "erp_cloud_erp_ar_confirm:remove");
        return m;
    }
}

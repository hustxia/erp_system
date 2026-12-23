package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpApWithholding 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ap_withholding:*）。
 */
@Component
public class ErpApWithholdingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ap_withholding/page", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/tree", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/options", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/bind-values", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/{id}", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/{id}/with-children", "erp_cloud_erp_ap_withholding:list");
        m.put("POST /erp_ap_withholding/export", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/import-template", "erp_cloud_erp_ap_withholding:list");
        m.put("GET /erp_ap_withholding/import/failed", "erp_cloud_erp_ap_withholding:list");
        m.put("POST /erp_ap_withholding", "erp_cloud_erp_ap_withholding:add");
        m.put("PUT /erp_ap_withholding", "erp_cloud_erp_ap_withholding:edit");
        m.put("POST /erp_ap_withholding/import", "erp_cloud_erp_ap_withholding:add");
        m.put("POST /erp_ap_withholding/save-with-children", "erp_cloud_erp_ap_withholding:edit");
        m.put("DELETE /erp_ap_withholding/{id}", "erp_cloud_erp_ap_withholding:remove");
        return m;
    }
}

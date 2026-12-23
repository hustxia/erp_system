package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArGuarantee 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_guarantee:*）。
 */
@Component
public class ErpArGuaranteeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_guarantee/page", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/tree", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/options", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/bind-values", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/{id}", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/{id}/with-children", "erp_cloud_erp_ar_guarantee:list");
        m.put("POST /erp_ar_guarantee/export", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/import-template", "erp_cloud_erp_ar_guarantee:list");
        m.put("GET /erp_ar_guarantee/import/failed", "erp_cloud_erp_ar_guarantee:list");
        m.put("POST /erp_ar_guarantee", "erp_cloud_erp_ar_guarantee:add");
        m.put("PUT /erp_ar_guarantee", "erp_cloud_erp_ar_guarantee:edit");
        m.put("POST /erp_ar_guarantee/import", "erp_cloud_erp_ar_guarantee:add");
        m.put("POST /erp_ar_guarantee/save-with-children", "erp_cloud_erp_ar_guarantee:edit");
        m.put("DELETE /erp_ar_guarantee/{id}", "erp_cloud_erp_ar_guarantee:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaImpairment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_impairment:*）。
 */
@Component
public class ErpFaImpairmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_impairment/page", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/tree", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/options", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/bind-values", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/{id}", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/{id}/with-children", "erp_cloud_erp_fa_impairment:list");
        m.put("POST /erp_fa_impairment/export", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/import-template", "erp_cloud_erp_fa_impairment:list");
        m.put("GET /erp_fa_impairment/import/failed", "erp_cloud_erp_fa_impairment:list");
        m.put("POST /erp_fa_impairment", "erp_cloud_erp_fa_impairment:add");
        m.put("PUT /erp_fa_impairment", "erp_cloud_erp_fa_impairment:edit");
        m.put("POST /erp_fa_impairment/import", "erp_cloud_erp_fa_impairment:add");
        m.put("POST /erp_fa_impairment/save-with-children", "erp_cloud_erp_fa_impairment:edit");
        m.put("DELETE /erp_fa_impairment/{id}", "erp_cloud_erp_fa_impairment:remove");
        return m;
    }
}

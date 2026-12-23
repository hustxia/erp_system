package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArBadDebt 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_bad_debt:*）。
 */
@Component
public class ErpArBadDebtApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_bad_debt/page", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/tree", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/options", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/bind-values", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/{id}", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/{id}/with-children", "erp_cloud_erp_ar_bad_debt:list");
        m.put("POST /erp_ar_bad_debt/export", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/import-template", "erp_cloud_erp_ar_bad_debt:list");
        m.put("GET /erp_ar_bad_debt/import/failed", "erp_cloud_erp_ar_bad_debt:list");
        m.put("POST /erp_ar_bad_debt", "erp_cloud_erp_ar_bad_debt:add");
        m.put("PUT /erp_ar_bad_debt", "erp_cloud_erp_ar_bad_debt:edit");
        m.put("POST /erp_ar_bad_debt/import", "erp_cloud_erp_ar_bad_debt:add");
        m.put("POST /erp_ar_bad_debt/save-with-children", "erp_cloud_erp_ar_bad_debt:edit");
        m.put("DELETE /erp_ar_bad_debt/{id}", "erp_cloud_erp_ar_bad_debt:remove");
        return m;
    }
}

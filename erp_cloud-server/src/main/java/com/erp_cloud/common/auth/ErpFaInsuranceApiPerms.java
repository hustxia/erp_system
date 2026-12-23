package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaInsurance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_insurance:*）。
 */
@Component
public class ErpFaInsuranceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_insurance/page", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/tree", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/options", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/bind-values", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/{id}", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/{id}/with-children", "erp_cloud_erp_fa_insurance:list");
        m.put("POST /erp_fa_insurance/export", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/import-template", "erp_cloud_erp_fa_insurance:list");
        m.put("GET /erp_fa_insurance/import/failed", "erp_cloud_erp_fa_insurance:list");
        m.put("POST /erp_fa_insurance", "erp_cloud_erp_fa_insurance:add");
        m.put("PUT /erp_fa_insurance", "erp_cloud_erp_fa_insurance:edit");
        m.put("POST /erp_fa_insurance/import", "erp_cloud_erp_fa_insurance:add");
        m.put("POST /erp_fa_insurance/save-with-children", "erp_cloud_erp_fa_insurance:edit");
        m.put("DELETE /erp_fa_insurance/{id}", "erp_cloud_erp_fa_insurance:remove");
        return m;
    }
}

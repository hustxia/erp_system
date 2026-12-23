package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaDepreciation 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_depreciation:*）。
 */
@Component
public class ErpFaDepreciationApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_depreciation/page", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/tree", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/options", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/bind-values", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/{id}", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/{id}/with-children", "erp_cloud_erp_fa_depreciation:list");
        m.put("POST /erp_fa_depreciation/export", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/import-template", "erp_cloud_erp_fa_depreciation:list");
        m.put("GET /erp_fa_depreciation/import/failed", "erp_cloud_erp_fa_depreciation:list");
        m.put("POST /erp_fa_depreciation", "erp_cloud_erp_fa_depreciation:add");
        m.put("PUT /erp_fa_depreciation", "erp_cloud_erp_fa_depreciation:edit");
        m.put("POST /erp_fa_depreciation/import", "erp_cloud_erp_fa_depreciation:add");
        m.put("POST /erp_fa_depreciation/save-with-children", "erp_cloud_erp_fa_depreciation:edit");
        m.put("DELETE /erp_fa_depreciation/{id}", "erp_cloud_erp_fa_depreciation:remove");
        return m;
    }
}

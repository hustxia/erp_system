package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaDepreciationDetail 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_depreciation_detail:*）。
 */
@Component
public class ErpFaDepreciationDetailApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_depreciation_detail/page", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/tree", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/options", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/bind-values", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/{id}", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/{id}/with-children", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("POST /erp_fa_depreciation_detail/export", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/import-template", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("GET /erp_fa_depreciation_detail/import/failed", "erp_cloud_erp_fa_depreciation_detail:list");
        m.put("POST /erp_fa_depreciation_detail", "erp_cloud_erp_fa_depreciation_detail:add");
        m.put("PUT /erp_fa_depreciation_detail", "erp_cloud_erp_fa_depreciation_detail:edit");
        m.put("POST /erp_fa_depreciation_detail/import", "erp_cloud_erp_fa_depreciation_detail:add");
        m.put("POST /erp_fa_depreciation_detail/save-with-children", "erp_cloud_erp_fa_depreciation_detail:edit");
        m.put("DELETE /erp_fa_depreciation_detail/{id}", "erp_cloud_erp_fa_depreciation_detail:remove");
        return m;
    }
}

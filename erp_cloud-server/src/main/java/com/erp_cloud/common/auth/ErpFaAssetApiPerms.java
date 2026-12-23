package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaAsset 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_asset:*）。
 */
@Component
public class ErpFaAssetApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_asset/page", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/tree", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/options", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/bind-values", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/{id}", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/{id}/with-children", "erp_cloud_erp_fa_asset:list");
        m.put("POST /erp_fa_asset/export", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/import-template", "erp_cloud_erp_fa_asset:list");
        m.put("GET /erp_fa_asset/import/failed", "erp_cloud_erp_fa_asset:list");
        m.put("POST /erp_fa_asset", "erp_cloud_erp_fa_asset:add");
        m.put("PUT /erp_fa_asset", "erp_cloud_erp_fa_asset:edit");
        m.put("POST /erp_fa_asset/import", "erp_cloud_erp_fa_asset:add");
        m.put("POST /erp_fa_asset/save-with-children", "erp_cloud_erp_fa_asset:edit");
        m.put("DELETE /erp_fa_asset/{id}", "erp_cloud_erp_fa_asset:remove");
        return m;
    }
}

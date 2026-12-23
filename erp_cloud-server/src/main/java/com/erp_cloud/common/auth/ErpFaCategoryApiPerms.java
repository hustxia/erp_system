package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaCategory 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_category:*）。
 */
@Component
public class ErpFaCategoryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_category/page", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/tree", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/options", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/bind-values", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/{id}", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/{id}/with-children", "erp_cloud_erp_fa_category:list");
        m.put("POST /erp_fa_category/export", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/import-template", "erp_cloud_erp_fa_category:list");
        m.put("GET /erp_fa_category/import/failed", "erp_cloud_erp_fa_category:list");
        m.put("POST /erp_fa_category", "erp_cloud_erp_fa_category:add");
        m.put("PUT /erp_fa_category", "erp_cloud_erp_fa_category:edit");
        m.put("POST /erp_fa_category/import", "erp_cloud_erp_fa_category:add");
        m.put("POST /erp_fa_category/save-with-children", "erp_cloud_erp_fa_category:edit");
        m.put("DELETE /erp_fa_category/{id}", "erp_cloud_erp_fa_category:remove");
        return m;
    }
}

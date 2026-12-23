package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArDunning 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_dunning:*）。
 */
@Component
public class ErpArDunningApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_dunning/page", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/tree", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/options", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/bind-values", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/{id}", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/{id}/with-children", "erp_cloud_erp_ar_dunning:list");
        m.put("POST /erp_ar_dunning/export", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/import-template", "erp_cloud_erp_ar_dunning:list");
        m.put("GET /erp_ar_dunning/import/failed", "erp_cloud_erp_ar_dunning:list");
        m.put("POST /erp_ar_dunning", "erp_cloud_erp_ar_dunning:add");
        m.put("PUT /erp_ar_dunning", "erp_cloud_erp_ar_dunning:edit");
        m.put("POST /erp_ar_dunning/import", "erp_cloud_erp_ar_dunning:add");
        m.put("POST /erp_ar_dunning/save-with-children", "erp_cloud_erp_ar_dunning:edit");
        m.put("DELETE /erp_ar_dunning/{id}", "erp_cloud_erp_ar_dunning:remove");
        return m;
    }
}

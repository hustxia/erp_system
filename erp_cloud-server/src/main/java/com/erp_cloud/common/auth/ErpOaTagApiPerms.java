package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaTag 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_tag:*）。
 */
@Component
public class ErpOaTagApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_tag/page", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/tree", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/options", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/bind-values", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/{id}", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/{id}/with-children", "erp_cloud_erp_oa_tag:list");
        m.put("POST /erp_oa_tag/export", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/import-template", "erp_cloud_erp_oa_tag:list");
        m.put("GET /erp_oa_tag/import/failed", "erp_cloud_erp_oa_tag:list");
        m.put("POST /erp_oa_tag", "erp_cloud_erp_oa_tag:add");
        m.put("PUT /erp_oa_tag", "erp_cloud_erp_oa_tag:edit");
        m.put("POST /erp_oa_tag/import", "erp_cloud_erp_oa_tag:add");
        m.put("POST /erp_oa_tag/save-with-children", "erp_cloud_erp_oa_tag:edit");
        m.put("DELETE /erp_oa_tag/{id}", "erp_cloud_erp_oa_tag:remove");
        return m;
    }
}

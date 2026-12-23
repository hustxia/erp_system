package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpRelease 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_release:*）。
 */
@Component
public class ErpMrpReleaseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_release/page", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/tree", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/options", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/bind-values", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/{id}", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/{id}/with-children", "erp_cloud_erp_mrp_release:list");
        m.put("POST /erp_mrp_release/export", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/import-template", "erp_cloud_erp_mrp_release:list");
        m.put("GET /erp_mrp_release/import/failed", "erp_cloud_erp_mrp_release:list");
        m.put("POST /erp_mrp_release", "erp_cloud_erp_mrp_release:add");
        m.put("PUT /erp_mrp_release", "erp_cloud_erp_mrp_release:edit");
        m.put("POST /erp_mrp_release/import", "erp_cloud_erp_mrp_release:add");
        m.put("POST /erp_mrp_release/save-with-children", "erp_cloud_erp_mrp_release:edit");
        m.put("DELETE /erp_mrp_release/{id}", "erp_cloud_erp_mrp_release:remove");
        return m;
    }
}

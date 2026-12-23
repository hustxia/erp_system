package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvCount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_count:*）。
 */
@Component
public class ErpInvCountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_count/page", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/tree", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/options", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/bind-values", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/{id}", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/{id}/with-children", "erp_cloud_erp_inv_count:list");
        m.put("POST /erp_inv_count/export", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/import-template", "erp_cloud_erp_inv_count:list");
        m.put("GET /erp_inv_count/import/failed", "erp_cloud_erp_inv_count:list");
        m.put("POST /erp_inv_count", "erp_cloud_erp_inv_count:add");
        m.put("PUT /erp_inv_count", "erp_cloud_erp_inv_count:edit");
        m.put("POST /erp_inv_count/import", "erp_cloud_erp_inv_count:add");
        m.put("POST /erp_inv_count/save-with-children", "erp_cloud_erp_inv_count:edit");
        m.put("DELETE /erp_inv_count/{id}", "erp_cloud_erp_inv_count:remove");
        return m;
    }
}

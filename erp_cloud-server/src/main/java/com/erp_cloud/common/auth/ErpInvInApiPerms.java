package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvIn 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_in:*）。
 */
@Component
public class ErpInvInApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_in/page", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/tree", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/options", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/bind-values", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/{id}", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/{id}/with-children", "erp_cloud_erp_inv_in:list");
        m.put("POST /erp_inv_in/export", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/import-template", "erp_cloud_erp_inv_in:list");
        m.put("GET /erp_inv_in/import/failed", "erp_cloud_erp_inv_in:list");
        m.put("POST /erp_inv_in", "erp_cloud_erp_inv_in:add");
        m.put("PUT /erp_inv_in", "erp_cloud_erp_inv_in:edit");
        m.put("POST /erp_inv_in/import", "erp_cloud_erp_inv_in:add");
        m.put("POST /erp_inv_in/save-with-children", "erp_cloud_erp_inv_in:edit");
        m.put("DELETE /erp_inv_in/{id}", "erp_cloud_erp_inv_in:remove");
        return m;
    }
}

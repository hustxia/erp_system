package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvOut 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_out:*）。
 */
@Component
public class ErpInvOutApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_out/page", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/tree", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/options", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/bind-values", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/{id}", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/{id}/with-children", "erp_cloud_erp_inv_out:list");
        m.put("POST /erp_inv_out/export", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/import-template", "erp_cloud_erp_inv_out:list");
        m.put("GET /erp_inv_out/import/failed", "erp_cloud_erp_inv_out:list");
        m.put("POST /erp_inv_out", "erp_cloud_erp_inv_out:add");
        m.put("PUT /erp_inv_out", "erp_cloud_erp_inv_out:edit");
        m.put("POST /erp_inv_out/import", "erp_cloud_erp_inv_out:add");
        m.put("POST /erp_inv_out/save-with-children", "erp_cloud_erp_inv_out:edit");
        m.put("DELETE /erp_inv_out/{id}", "erp_cloud_erp_inv_out:remove");
        return m;
    }
}

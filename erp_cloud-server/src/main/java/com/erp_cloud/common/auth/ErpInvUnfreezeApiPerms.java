package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvUnfreeze 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_unfreeze:*）。
 */
@Component
public class ErpInvUnfreezeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_unfreeze/page", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/tree", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/options", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/bind-values", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/{id}", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/{id}/with-children", "erp_cloud_erp_inv_unfreeze:list");
        m.put("POST /erp_inv_unfreeze/export", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/import-template", "erp_cloud_erp_inv_unfreeze:list");
        m.put("GET /erp_inv_unfreeze/import/failed", "erp_cloud_erp_inv_unfreeze:list");
        m.put("POST /erp_inv_unfreeze", "erp_cloud_erp_inv_unfreeze:add");
        m.put("PUT /erp_inv_unfreeze", "erp_cloud_erp_inv_unfreeze:edit");
        m.put("POST /erp_inv_unfreeze/import", "erp_cloud_erp_inv_unfreeze:add");
        m.put("POST /erp_inv_unfreeze/save-with-children", "erp_cloud_erp_inv_unfreeze:edit");
        m.put("DELETE /erp_inv_unfreeze/{id}", "erp_cloud_erp_inv_unfreeze:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvUnlock 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_unlock:*）。
 */
@Component
public class ErpInvUnlockApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_unlock/page", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/tree", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/options", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/bind-values", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/{id}", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/{id}/with-children", "erp_cloud_erp_inv_unlock:list");
        m.put("POST /erp_inv_unlock/export", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/import-template", "erp_cloud_erp_inv_unlock:list");
        m.put("GET /erp_inv_unlock/import/failed", "erp_cloud_erp_inv_unlock:list");
        m.put("POST /erp_inv_unlock", "erp_cloud_erp_inv_unlock:add");
        m.put("PUT /erp_inv_unlock", "erp_cloud_erp_inv_unlock:edit");
        m.put("POST /erp_inv_unlock/import", "erp_cloud_erp_inv_unlock:add");
        m.put("POST /erp_inv_unlock/save-with-children", "erp_cloud_erp_inv_unlock:edit");
        m.put("DELETE /erp_inv_unlock/{id}", "erp_cloud_erp_inv_unlock:remove");
        return m;
    }
}

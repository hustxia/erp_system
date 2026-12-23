package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvReorder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_reorder:*）。
 */
@Component
public class ErpInvReorderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_reorder/page", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/tree", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/options", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/bind-values", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/{id}", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/{id}/with-children", "erp_cloud_erp_inv_reorder:list");
        m.put("POST /erp_inv_reorder/export", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/import-template", "erp_cloud_erp_inv_reorder:list");
        m.put("GET /erp_inv_reorder/import/failed", "erp_cloud_erp_inv_reorder:list");
        m.put("POST /erp_inv_reorder", "erp_cloud_erp_inv_reorder:add");
        m.put("PUT /erp_inv_reorder", "erp_cloud_erp_inv_reorder:edit");
        m.put("POST /erp_inv_reorder/import", "erp_cloud_erp_inv_reorder:add");
        m.put("POST /erp_inv_reorder/save-with-children", "erp_cloud_erp_inv_reorder:edit");
        m.put("DELETE /erp_inv_reorder/{id}", "erp_cloud_erp_inv_reorder:remove");
        return m;
    }
}

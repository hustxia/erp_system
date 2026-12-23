package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvReceive 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_receive:*）。
 */
@Component
public class ErpInvReceiveApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_receive/page", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/tree", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/options", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/bind-values", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/{id}", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/{id}/with-children", "erp_cloud_erp_inv_receive:list");
        m.put("POST /erp_inv_receive/export", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/import-template", "erp_cloud_erp_inv_receive:list");
        m.put("GET /erp_inv_receive/import/failed", "erp_cloud_erp_inv_receive:list");
        m.put("POST /erp_inv_receive", "erp_cloud_erp_inv_receive:add");
        m.put("PUT /erp_inv_receive", "erp_cloud_erp_inv_receive:edit");
        m.put("POST /erp_inv_receive/import", "erp_cloud_erp_inv_receive:add");
        m.put("POST /erp_inv_receive/save-with-children", "erp_cloud_erp_inv_receive:edit");
        m.put("DELETE /erp_inv_receive/{id}", "erp_cloud_erp_inv_receive:remove");
        return m;
    }
}

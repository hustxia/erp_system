package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvSerial 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_serial:*）。
 */
@Component
public class ErpInvSerialApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_serial/page", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/tree", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/options", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/bind-values", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/{id}", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/{id}/with-children", "erp_cloud_erp_inv_serial:list");
        m.put("POST /erp_inv_serial/export", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/import-template", "erp_cloud_erp_inv_serial:list");
        m.put("GET /erp_inv_serial/import/failed", "erp_cloud_erp_inv_serial:list");
        m.put("POST /erp_inv_serial", "erp_cloud_erp_inv_serial:add");
        m.put("PUT /erp_inv_serial", "erp_cloud_erp_inv_serial:edit");
        m.put("POST /erp_inv_serial/import", "erp_cloud_erp_inv_serial:add");
        m.put("POST /erp_inv_serial/save-with-children", "erp_cloud_erp_inv_serial:edit");
        m.put("DELETE /erp_inv_serial/{id}", "erp_cloud_erp_inv_serial:remove");
        return m;
    }
}

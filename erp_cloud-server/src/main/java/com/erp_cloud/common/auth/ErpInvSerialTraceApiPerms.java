package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvSerialTrace 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_serial_trace:*）。
 */
@Component
public class ErpInvSerialTraceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_serial_trace/page", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/tree", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/options", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/bind-values", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/{id}", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/{id}/with-children", "erp_cloud_erp_inv_serial_trace:list");
        m.put("POST /erp_inv_serial_trace/export", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/import-template", "erp_cloud_erp_inv_serial_trace:list");
        m.put("GET /erp_inv_serial_trace/import/failed", "erp_cloud_erp_inv_serial_trace:list");
        m.put("POST /erp_inv_serial_trace", "erp_cloud_erp_inv_serial_trace:add");
        m.put("PUT /erp_inv_serial_trace", "erp_cloud_erp_inv_serial_trace:edit");
        m.put("POST /erp_inv_serial_trace/import", "erp_cloud_erp_inv_serial_trace:add");
        m.put("POST /erp_inv_serial_trace/save-with-children", "erp_cloud_erp_inv_serial_trace:edit");
        m.put("DELETE /erp_inv_serial_trace/{id}", "erp_cloud_erp_inv_serial_trace:remove");
        return m;
    }
}

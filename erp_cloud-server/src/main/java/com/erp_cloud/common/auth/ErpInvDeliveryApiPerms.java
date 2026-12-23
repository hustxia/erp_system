package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvDelivery 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_delivery:*）。
 */
@Component
public class ErpInvDeliveryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_delivery/page", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/tree", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/options", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/bind-values", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/{id}", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/{id}/with-children", "erp_cloud_erp_inv_delivery:list");
        m.put("POST /erp_inv_delivery/export", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/import-template", "erp_cloud_erp_inv_delivery:list");
        m.put("GET /erp_inv_delivery/import/failed", "erp_cloud_erp_inv_delivery:list");
        m.put("POST /erp_inv_delivery", "erp_cloud_erp_inv_delivery:add");
        m.put("PUT /erp_inv_delivery", "erp_cloud_erp_inv_delivery:edit");
        m.put("POST /erp_inv_delivery/import", "erp_cloud_erp_inv_delivery:add");
        m.put("POST /erp_inv_delivery/save-with-children", "erp_cloud_erp_inv_delivery:edit");
        m.put("DELETE /erp_inv_delivery/{id}", "erp_cloud_erp_inv_delivery:remove");
        return m;
    }
}

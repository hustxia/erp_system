package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmShipping 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_shipping:*）。
 */
@Component
public class ErpQmShippingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_shipping/page", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/tree", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/options", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/bind-values", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/{id}", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/{id}/with-children", "erp_cloud_erp_qm_shipping:list");
        m.put("POST /erp_qm_shipping/export", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/import-template", "erp_cloud_erp_qm_shipping:list");
        m.put("GET /erp_qm_shipping/import/failed", "erp_cloud_erp_qm_shipping:list");
        m.put("POST /erp_qm_shipping", "erp_cloud_erp_qm_shipping:add");
        m.put("PUT /erp_qm_shipping", "erp_cloud_erp_qm_shipping:edit");
        m.put("POST /erp_qm_shipping/import", "erp_cloud_erp_qm_shipping:add");
        m.put("POST /erp_qm_shipping/save-with-children", "erp_cloud_erp_qm_shipping:edit");
        m.put("DELETE /erp_qm_shipping/{id}", "erp_cloud_erp_qm_shipping:remove");
        return m;
    }
}

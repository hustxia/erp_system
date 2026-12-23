package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmOrder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_order:*）。
 */
@Component
public class ErpCrmOrderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_order/page", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/tree", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/options", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/bind-values", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/{id}", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/{id}/with-children", "erp_cloud_erp_crm_order:list");
        m.put("POST /erp_crm_order/export", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/import-template", "erp_cloud_erp_crm_order:list");
        m.put("GET /erp_crm_order/import/failed", "erp_cloud_erp_crm_order:list");
        m.put("POST /erp_crm_order", "erp_cloud_erp_crm_order:add");
        m.put("PUT /erp_crm_order", "erp_cloud_erp_crm_order:edit");
        m.put("POST /erp_crm_order/import", "erp_cloud_erp_crm_order:add");
        m.put("POST /erp_crm_order/save-with-children", "erp_cloud_erp_crm_order:edit");
        m.put("DELETE /erp_crm_order/{id}", "erp_cloud_erp_crm_order:remove");
        return m;
    }
}

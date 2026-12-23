package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmChannel 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_channel:*）。
 */
@Component
public class ErpCrmChannelApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_channel/page", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/tree", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/options", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/bind-values", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/{id}", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/{id}/with-children", "erp_cloud_erp_crm_channel:list");
        m.put("POST /erp_crm_channel/export", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/import-template", "erp_cloud_erp_crm_channel:list");
        m.put("GET /erp_crm_channel/import/failed", "erp_cloud_erp_crm_channel:list");
        m.put("POST /erp_crm_channel", "erp_cloud_erp_crm_channel:add");
        m.put("PUT /erp_crm_channel", "erp_cloud_erp_crm_channel:edit");
        m.put("POST /erp_crm_channel/import", "erp_cloud_erp_crm_channel:add");
        m.put("POST /erp_crm_channel/save-with-children", "erp_cloud_erp_crm_channel:edit");
        m.put("DELETE /erp_crm_channel/{id}", "erp_cloud_erp_crm_channel:remove");
        return m;
    }
}

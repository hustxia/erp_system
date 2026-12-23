package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmReturn 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_return:*）。
 */
@Component
public class ErpCrmReturnApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_return/page", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/tree", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/options", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/bind-values", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/{id}", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/{id}/with-children", "erp_cloud_erp_crm_return:list");
        m.put("POST /erp_crm_return/export", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/import-template", "erp_cloud_erp_crm_return:list");
        m.put("GET /erp_crm_return/import/failed", "erp_cloud_erp_crm_return:list");
        m.put("POST /erp_crm_return", "erp_cloud_erp_crm_return:add");
        m.put("PUT /erp_crm_return", "erp_cloud_erp_crm_return:edit");
        m.put("POST /erp_crm_return/import", "erp_cloud_erp_crm_return:add");
        m.put("POST /erp_crm_return/save-with-children", "erp_cloud_erp_crm_return:edit");
        m.put("DELETE /erp_crm_return/{id}", "erp_cloud_erp_crm_return:remove");
        return m;
    }
}

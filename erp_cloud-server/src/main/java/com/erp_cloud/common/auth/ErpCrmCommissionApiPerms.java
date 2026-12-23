package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCrmCommission 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_crm_commission:*）。
 */
@Component
public class ErpCrmCommissionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_crm_commission/page", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/tree", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/options", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/bind-values", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/{id}", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/{id}/with-children", "erp_cloud_erp_crm_commission:list");
        m.put("POST /erp_crm_commission/export", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/import-template", "erp_cloud_erp_crm_commission:list");
        m.put("GET /erp_crm_commission/import/failed", "erp_cloud_erp_crm_commission:list");
        m.put("POST /erp_crm_commission", "erp_cloud_erp_crm_commission:add");
        m.put("PUT /erp_crm_commission", "erp_cloud_erp_crm_commission:edit");
        m.put("POST /erp_crm_commission/import", "erp_cloud_erp_crm_commission:add");
        m.put("POST /erp_crm_commission/save-with-children", "erp_cloud_erp_crm_commission:edit");
        m.put("DELETE /erp_crm_commission/{id}", "erp_cloud_erp_crm_commission:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomerSettlement 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer_settlement:*）。
 */
@Component
public class ErpCustomerSettlementApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer_settlement/page", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/tree", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/options", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/bind-values", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/{id}", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/{id}/with-children", "erp_cloud_erp_customer_settlement:list");
        m.put("POST /erp_customer_settlement/export", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/import-template", "erp_cloud_erp_customer_settlement:list");
        m.put("GET /erp_customer_settlement/import/failed", "erp_cloud_erp_customer_settlement:list");
        m.put("POST /erp_customer_settlement", "erp_cloud_erp_customer_settlement:add");
        m.put("PUT /erp_customer_settlement", "erp_cloud_erp_customer_settlement:edit");
        m.put("POST /erp_customer_settlement/import", "erp_cloud_erp_customer_settlement:add");
        m.put("POST /erp_customer_settlement/save-with-children", "erp_cloud_erp_customer_settlement:edit");
        m.put("DELETE /erp_customer_settlement/{id}", "erp_cloud_erp_customer_settlement:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpCustomer 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_customer:*）。
 */
@Component
public class ErpCustomerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_customer/page", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/tree", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/options", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/bind-values", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/{id}", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/{id}/with-children", "erp_cloud_erp_customer:list");
        m.put("POST /erp_customer/export", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/import-template", "erp_cloud_erp_customer:list");
        m.put("GET /erp_customer/import/failed", "erp_cloud_erp_customer:list");
        m.put("POST /erp_customer", "erp_cloud_erp_customer:add");
        m.put("PUT /erp_customer", "erp_cloud_erp_customer:edit");
        m.put("POST /erp_customer/import", "erp_cloud_erp_customer:add");
        m.put("POST /erp_customer/save-with-children", "erp_cloud_erp_customer:edit");
        m.put("DELETE /erp_customer/{id}", "erp_cloud_erp_customer:remove");
        return m;
    }
}

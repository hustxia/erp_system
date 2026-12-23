package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpInvTransaction 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_inv_transaction:*）。
 */
@Component
public class ErpInvTransactionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_inv_transaction/page", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/tree", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/options", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/bind-values", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/{id}", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/{id}/with-children", "erp_cloud_erp_inv_transaction:list");
        m.put("POST /erp_inv_transaction/export", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/import-template", "erp_cloud_erp_inv_transaction:list");
        m.put("GET /erp_inv_transaction/import/failed", "erp_cloud_erp_inv_transaction:list");
        m.put("POST /erp_inv_transaction", "erp_cloud_erp_inv_transaction:add");
        m.put("PUT /erp_inv_transaction", "erp_cloud_erp_inv_transaction:edit");
        m.put("POST /erp_inv_transaction/import", "erp_cloud_erp_inv_transaction:add");
        m.put("POST /erp_inv_transaction/save-with-children", "erp_cloud_erp_inv_transaction:edit");
        m.put("DELETE /erp_inv_transaction/{id}", "erp_cloud_erp_inv_transaction:remove");
        return m;
    }
}

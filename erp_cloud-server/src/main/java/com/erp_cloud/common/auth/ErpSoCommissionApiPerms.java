package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoCommission 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_commission:*）。
 */
@Component
public class ErpSoCommissionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_commission/page", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/tree", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/options", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/bind-values", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/{id}", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/{id}/with-children", "erp_cloud_erp_so_commission:list");
        m.put("POST /erp_so_commission/export", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/import-template", "erp_cloud_erp_so_commission:list");
        m.put("GET /erp_so_commission/import/failed", "erp_cloud_erp_so_commission:list");
        m.put("POST /erp_so_commission", "erp_cloud_erp_so_commission:add");
        m.put("PUT /erp_so_commission", "erp_cloud_erp_so_commission:edit");
        m.put("POST /erp_so_commission/import", "erp_cloud_erp_so_commission:add");
        m.put("POST /erp_so_commission/save-with-children", "erp_cloud_erp_so_commission:edit");
        m.put("DELETE /erp_so_commission/{id}", "erp_cloud_erp_so_commission:remove");
        return m;
    }
}

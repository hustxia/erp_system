package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPartner 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_partner:*）。
 */
@Component
public class ErpPartnerApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_partner/page", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/tree", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/options", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/bind-values", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/{id}", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/{id}/with-children", "erp_cloud_erp_partner:list");
        m.put("POST /erp_partner/export", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/import-template", "erp_cloud_erp_partner:list");
        m.put("GET /erp_partner/import/failed", "erp_cloud_erp_partner:list");
        m.put("POST /erp_partner", "erp_cloud_erp_partner:add");
        m.put("PUT /erp_partner", "erp_cloud_erp_partner:edit");
        m.put("POST /erp_partner/import", "erp_cloud_erp_partner:add");
        m.put("POST /erp_partner/save-with-children", "erp_cloud_erp_partner:edit");
        m.put("DELETE /erp_partner/{id}", "erp_cloud_erp_partner:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoCommissionRule 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_commission_rule:*）。
 */
@Component
public class ErpSoCommissionRuleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_commission_rule/page", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/tree", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/options", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/bind-values", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/{id}", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/{id}/with-children", "erp_cloud_erp_so_commission_rule:list");
        m.put("POST /erp_so_commission_rule/export", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/import-template", "erp_cloud_erp_so_commission_rule:list");
        m.put("GET /erp_so_commission_rule/import/failed", "erp_cloud_erp_so_commission_rule:list");
        m.put("POST /erp_so_commission_rule", "erp_cloud_erp_so_commission_rule:add");
        m.put("PUT /erp_so_commission_rule", "erp_cloud_erp_so_commission_rule:edit");
        m.put("POST /erp_so_commission_rule/import", "erp_cloud_erp_so_commission_rule:add");
        m.put("POST /erp_so_commission_rule/save-with-children", "erp_cloud_erp_so_commission_rule:edit");
        m.put("DELETE /erp_so_commission_rule/{id}", "erp_cloud_erp_so_commission_rule:remove");
        return m;
    }
}

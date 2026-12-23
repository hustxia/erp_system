package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpNumberRule 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_number_rule:*）。
 */
@Component
public class ErpNumberRuleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_number_rule/page", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/tree", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/options", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/bind-values", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/{id}", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/{id}/with-children", "erp_cloud_erp_number_rule:list");
        m.put("POST /erp_number_rule/export", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/import-template", "erp_cloud_erp_number_rule:list");
        m.put("GET /erp_number_rule/import/failed", "erp_cloud_erp_number_rule:list");
        m.put("POST /erp_number_rule", "erp_cloud_erp_number_rule:add");
        m.put("PUT /erp_number_rule", "erp_cloud_erp_number_rule:edit");
        m.put("POST /erp_number_rule/import", "erp_cloud_erp_number_rule:add");
        m.put("POST /erp_number_rule/save-with-children", "erp_cloud_erp_number_rule:edit");
        m.put("DELETE /erp_number_rule/{id}", "erp_cloud_erp_number_rule:remove");
        return m;
    }
}

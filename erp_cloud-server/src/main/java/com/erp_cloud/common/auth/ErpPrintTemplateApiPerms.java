package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpPrintTemplate 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_print_template:*）。
 */
@Component
public class ErpPrintTemplateApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_print_template/page", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/tree", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/options", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/bind-values", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/{id}", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/{id}/with-children", "erp_cloud_erp_print_template:list");
        m.put("POST /erp_print_template/export", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/import-template", "erp_cloud_erp_print_template:list");
        m.put("GET /erp_print_template/import/failed", "erp_cloud_erp_print_template:list");
        m.put("POST /erp_print_template", "erp_cloud_erp_print_template:add");
        m.put("PUT /erp_print_template", "erp_cloud_erp_print_template:edit");
        m.put("POST /erp_print_template/import", "erp_cloud_erp_print_template:add");
        m.put("POST /erp_print_template/save-with-children", "erp_cloud_erp_print_template:edit");
        m.put("DELETE /erp_print_template/{id}", "erp_cloud_erp_print_template:remove");
        return m;
    }
}

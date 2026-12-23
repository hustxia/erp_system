package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArAging 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_aging:*）。
 */
@Component
public class ErpArAgingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_aging/page", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/tree", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/options", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/bind-values", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/{id}", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/{id}/with-children", "erp_cloud_erp_ar_aging:list");
        m.put("POST /erp_ar_aging/export", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/import-template", "erp_cloud_erp_ar_aging:list");
        m.put("GET /erp_ar_aging/import/failed", "erp_cloud_erp_ar_aging:list");
        m.put("POST /erp_ar_aging", "erp_cloud_erp_ar_aging:add");
        m.put("PUT /erp_ar_aging", "erp_cloud_erp_ar_aging:edit");
        m.put("POST /erp_ar_aging/import", "erp_cloud_erp_ar_aging:add");
        m.put("POST /erp_ar_aging/save-with-children", "erp_cloud_erp_ar_aging:edit");
        m.put("DELETE /erp_ar_aging/{id}", "erp_cloud_erp_ar_aging:remove");
        return m;
    }
}

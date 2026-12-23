package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArFactor 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_factor:*）。
 */
@Component
public class ErpArFactorApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_factor/page", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/tree", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/options", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/bind-values", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/{id}", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/{id}/with-children", "erp_cloud_erp_ar_factor:list");
        m.put("POST /erp_ar_factor/export", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/import-template", "erp_cloud_erp_ar_factor:list");
        m.put("GET /erp_ar_factor/import/failed", "erp_cloud_erp_ar_factor:list");
        m.put("POST /erp_ar_factor", "erp_cloud_erp_ar_factor:add");
        m.put("PUT /erp_ar_factor", "erp_cloud_erp_ar_factor:edit");
        m.put("POST /erp_ar_factor/import", "erp_cloud_erp_ar_factor:add");
        m.put("POST /erp_ar_factor/save-with-children", "erp_cloud_erp_ar_factor:edit");
        m.put("DELETE /erp_ar_factor/{id}", "erp_cloud_erp_ar_factor:remove");
        return m;
    }
}

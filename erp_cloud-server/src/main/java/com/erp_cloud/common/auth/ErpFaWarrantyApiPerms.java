package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaWarranty 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_warranty:*）。
 */
@Component
public class ErpFaWarrantyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_warranty/page", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/tree", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/options", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/bind-values", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/{id}", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/{id}/with-children", "erp_cloud_erp_fa_warranty:list");
        m.put("POST /erp_fa_warranty/export", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/import-template", "erp_cloud_erp_fa_warranty:list");
        m.put("GET /erp_fa_warranty/import/failed", "erp_cloud_erp_fa_warranty:list");
        m.put("POST /erp_fa_warranty", "erp_cloud_erp_fa_warranty:add");
        m.put("PUT /erp_fa_warranty", "erp_cloud_erp_fa_warranty:edit");
        m.put("POST /erp_fa_warranty/import", "erp_cloud_erp_fa_warranty:add");
        m.put("POST /erp_fa_warranty/save-with-children", "erp_cloud_erp_fa_warranty:edit");
        m.put("DELETE /erp_fa_warranty/{id}", "erp_cloud_erp_fa_warranty:remove");
        return m;
    }
}

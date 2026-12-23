package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaRepair 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_repair:*）。
 */
@Component
public class ErpFaRepairApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_repair/page", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/tree", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/options", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/bind-values", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/{id}", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/{id}/with-children", "erp_cloud_erp_fa_repair:list");
        m.put("POST /erp_fa_repair/export", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/import-template", "erp_cloud_erp_fa_repair:list");
        m.put("GET /erp_fa_repair/import/failed", "erp_cloud_erp_fa_repair:list");
        m.put("POST /erp_fa_repair", "erp_cloud_erp_fa_repair:add");
        m.put("PUT /erp_fa_repair", "erp_cloud_erp_fa_repair:edit");
        m.put("POST /erp_fa_repair/import", "erp_cloud_erp_fa_repair:add");
        m.put("POST /erp_fa_repair/save-with-children", "erp_cloud_erp_fa_repair:edit");
        m.put("DELETE /erp_fa_repair/{id}", "erp_cloud_erp_fa_repair:remove");
        return m;
    }
}

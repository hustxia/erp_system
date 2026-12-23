package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaInspection 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_inspection:*）。
 */
@Component
public class ErpFaInspectionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_inspection/page", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/tree", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/options", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/bind-values", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/{id}", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/{id}/with-children", "erp_cloud_erp_fa_inspection:list");
        m.put("POST /erp_fa_inspection/export", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/import-template", "erp_cloud_erp_fa_inspection:list");
        m.put("GET /erp_fa_inspection/import/failed", "erp_cloud_erp_fa_inspection:list");
        m.put("POST /erp_fa_inspection", "erp_cloud_erp_fa_inspection:add");
        m.put("PUT /erp_fa_inspection", "erp_cloud_erp_fa_inspection:edit");
        m.put("POST /erp_fa_inspection/import", "erp_cloud_erp_fa_inspection:add");
        m.put("POST /erp_fa_inspection/save-with-children", "erp_cloud_erp_fa_inspection:edit");
        m.put("DELETE /erp_fa_inspection/{id}", "erp_cloud_erp_fa_inspection:remove");
        return m;
    }
}

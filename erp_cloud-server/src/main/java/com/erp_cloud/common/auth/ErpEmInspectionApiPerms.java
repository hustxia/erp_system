package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmInspection 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_inspection:*）。
 */
@Component
public class ErpEmInspectionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_inspection/page", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/tree", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/options", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/bind-values", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/{id}", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/{id}/with-children", "erp_cloud_erp_em_inspection:list");
        m.put("POST /erp_em_inspection/export", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/import-template", "erp_cloud_erp_em_inspection:list");
        m.put("GET /erp_em_inspection/import/failed", "erp_cloud_erp_em_inspection:list");
        m.put("POST /erp_em_inspection", "erp_cloud_erp_em_inspection:add");
        m.put("PUT /erp_em_inspection", "erp_cloud_erp_em_inspection:edit");
        m.put("POST /erp_em_inspection/import", "erp_cloud_erp_em_inspection:add");
        m.put("POST /erp_em_inspection/save-with-children", "erp_cloud_erp_em_inspection:edit");
        m.put("DELETE /erp_em_inspection/{id}", "erp_cloud_erp_em_inspection:remove");
        return m;
    }
}

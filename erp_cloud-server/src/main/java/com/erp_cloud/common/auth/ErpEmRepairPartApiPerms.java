package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmRepairPart 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_repair_part:*）。
 */
@Component
public class ErpEmRepairPartApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_repair_part/page", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/tree", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/options", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/bind-values", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/{id}", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/{id}/with-children", "erp_cloud_erp_em_repair_part:list");
        m.put("POST /erp_em_repair_part/export", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/import-template", "erp_cloud_erp_em_repair_part:list");
        m.put("GET /erp_em_repair_part/import/failed", "erp_cloud_erp_em_repair_part:list");
        m.put("POST /erp_em_repair_part", "erp_cloud_erp_em_repair_part:add");
        m.put("PUT /erp_em_repair_part", "erp_cloud_erp_em_repair_part:edit");
        m.put("POST /erp_em_repair_part/import", "erp_cloud_erp_em_repair_part:add");
        m.put("POST /erp_em_repair_part/save-with-children", "erp_cloud_erp_em_repair_part:edit");
        m.put("DELETE /erp_em_repair_part/{id}", "erp_cloud_erp_em_repair_part:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmEquipment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_equipment:*）。
 */
@Component
public class ErpEmEquipmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_equipment/page", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/tree", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/options", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/bind-values", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/{id}", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/{id}/with-children", "erp_cloud_erp_em_equipment:list");
        m.put("POST /erp_em_equipment/export", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/import-template", "erp_cloud_erp_em_equipment:list");
        m.put("GET /erp_em_equipment/import/failed", "erp_cloud_erp_em_equipment:list");
        m.put("POST /erp_em_equipment", "erp_cloud_erp_em_equipment:add");
        m.put("PUT /erp_em_equipment", "erp_cloud_erp_em_equipment:edit");
        m.put("POST /erp_em_equipment/import", "erp_cloud_erp_em_equipment:add");
        m.put("POST /erp_em_equipment/save-with-children", "erp_cloud_erp_em_equipment:edit");
        m.put("DELETE /erp_em_equipment/{id}", "erp_cloud_erp_em_equipment:remove");
        return m;
    }
}

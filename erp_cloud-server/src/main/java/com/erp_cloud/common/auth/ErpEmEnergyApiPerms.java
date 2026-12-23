package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmEnergy 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_energy:*）。
 */
@Component
public class ErpEmEnergyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_energy/page", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/tree", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/options", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/bind-values", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/{id}", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/{id}/with-children", "erp_cloud_erp_em_energy:list");
        m.put("POST /erp_em_energy/export", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/import-template", "erp_cloud_erp_em_energy:list");
        m.put("GET /erp_em_energy/import/failed", "erp_cloud_erp_em_energy:list");
        m.put("POST /erp_em_energy", "erp_cloud_erp_em_energy:add");
        m.put("PUT /erp_em_energy", "erp_cloud_erp_em_energy:edit");
        m.put("POST /erp_em_energy/import", "erp_cloud_erp_em_energy:add");
        m.put("POST /erp_em_energy/save-with-children", "erp_cloud_erp_em_energy:edit");
        m.put("DELETE /erp_em_energy/{id}", "erp_cloud_erp_em_energy:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWmsDamage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wms_damage:*）。
 */
@Component
public class ErpWmsDamageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wms_damage/page", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/tree", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/options", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/bind-values", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/{id}", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/{id}/with-children", "erp_cloud_erp_wms_damage:list");
        m.put("POST /erp_wms_damage/export", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/import-template", "erp_cloud_erp_wms_damage:list");
        m.put("GET /erp_wms_damage/import/failed", "erp_cloud_erp_wms_damage:list");
        m.put("POST /erp_wms_damage", "erp_cloud_erp_wms_damage:add");
        m.put("PUT /erp_wms_damage", "erp_cloud_erp_wms_damage:edit");
        m.put("POST /erp_wms_damage/import", "erp_cloud_erp_wms_damage:add");
        m.put("POST /erp_wms_damage/save-with-children", "erp_cloud_erp_wms_damage:edit");
        m.put("DELETE /erp_wms_damage/{id}", "erp_cloud_erp_wms_damage:remove");
        return m;
    }
}

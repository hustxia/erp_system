package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpUnitConvert 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_unit_convert:*）。
 */
@Component
public class ErpUnitConvertApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_unit_convert/page", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/tree", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/options", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/bind-values", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/{id}", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/{id}/with-children", "erp_cloud_erp_unit_convert:list");
        m.put("POST /erp_unit_convert/export", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/import-template", "erp_cloud_erp_unit_convert:list");
        m.put("GET /erp_unit_convert/import/failed", "erp_cloud_erp_unit_convert:list");
        m.put("POST /erp_unit_convert", "erp_cloud_erp_unit_convert:add");
        m.put("PUT /erp_unit_convert", "erp_cloud_erp_unit_convert:edit");
        m.put("POST /erp_unit_convert/import", "erp_cloud_erp_unit_convert:add");
        m.put("POST /erp_unit_convert/save-with-children", "erp_cloud_erp_unit_convert:edit");
        m.put("DELETE /erp_unit_convert/{id}", "erp_cloud_erp_unit_convert:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiDimension 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_dimension:*）。
 */
@Component
public class ErpBiDimensionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_dimension/page", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/tree", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/options", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/bind-values", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/{id}", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/{id}/with-children", "erp_cloud_erp_bi_dimension:list");
        m.put("POST /erp_bi_dimension/export", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/import-template", "erp_cloud_erp_bi_dimension:list");
        m.put("GET /erp_bi_dimension/import/failed", "erp_cloud_erp_bi_dimension:list");
        m.put("POST /erp_bi_dimension", "erp_cloud_erp_bi_dimension:add");
        m.put("PUT /erp_bi_dimension", "erp_cloud_erp_bi_dimension:edit");
        m.put("POST /erp_bi_dimension/import", "erp_cloud_erp_bi_dimension:add");
        m.put("POST /erp_bi_dimension/save-with-children", "erp_cloud_erp_bi_dimension:edit");
        m.put("DELETE /erp_bi_dimension/{id}", "erp_cloud_erp_bi_dimension:remove");
        return m;
    }
}

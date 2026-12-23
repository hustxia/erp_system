package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiDatasource 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_datasource:*）。
 */
@Component
public class ErpBiDatasourceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_datasource/page", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/tree", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/options", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/bind-values", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/{id}", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/{id}/with-children", "erp_cloud_erp_bi_datasource:list");
        m.put("POST /erp_bi_datasource/export", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/import-template", "erp_cloud_erp_bi_datasource:list");
        m.put("GET /erp_bi_datasource/import/failed", "erp_cloud_erp_bi_datasource:list");
        m.put("POST /erp_bi_datasource", "erp_cloud_erp_bi_datasource:add");
        m.put("PUT /erp_bi_datasource", "erp_cloud_erp_bi_datasource:edit");
        m.put("POST /erp_bi_datasource/import", "erp_cloud_erp_bi_datasource:add");
        m.put("POST /erp_bi_datasource/save-with-children", "erp_cloud_erp_bi_datasource:edit");
        m.put("DELETE /erp_bi_datasource/{id}", "erp_cloud_erp_bi_datasource:remove");
        return m;
    }
}

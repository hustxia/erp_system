package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoSample 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_sample:*）。
 */
@Component
public class ErpSoSampleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_sample/page", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/tree", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/options", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/bind-values", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/{id}", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/{id}/with-children", "erp_cloud_erp_so_sample:list");
        m.put("POST /erp_so_sample/export", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/import-template", "erp_cloud_erp_so_sample:list");
        m.put("GET /erp_so_sample/import/failed", "erp_cloud_erp_so_sample:list");
        m.put("POST /erp_so_sample", "erp_cloud_erp_so_sample:add");
        m.put("PUT /erp_so_sample", "erp_cloud_erp_so_sample:edit");
        m.put("POST /erp_so_sample/import", "erp_cloud_erp_so_sample:add");
        m.put("POST /erp_so_sample/save-with-children", "erp_cloud_erp_so_sample:edit");
        m.put("DELETE /erp_so_sample/{id}", "erp_cloud_erp_so_sample:remove");
        return m;
    }
}

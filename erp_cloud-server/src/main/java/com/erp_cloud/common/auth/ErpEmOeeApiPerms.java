package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmOee 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_oee:*）。
 */
@Component
public class ErpEmOeeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_oee/page", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/tree", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/options", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/bind-values", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/{id}", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/{id}/with-children", "erp_cloud_erp_em_oee:list");
        m.put("POST /erp_em_oee/export", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/import-template", "erp_cloud_erp_em_oee:list");
        m.put("GET /erp_em_oee/import/failed", "erp_cloud_erp_em_oee:list");
        m.put("POST /erp_em_oee", "erp_cloud_erp_em_oee:add");
        m.put("PUT /erp_em_oee", "erp_cloud_erp_em_oee:edit");
        m.put("POST /erp_em_oee/import", "erp_cloud_erp_em_oee:add");
        m.put("POST /erp_em_oee/save-with-children", "erp_cloud_erp_em_oee:edit");
        m.put("DELETE /erp_em_oee/{id}", "erp_cloud_erp_em_oee:remove");
        return m;
    }
}

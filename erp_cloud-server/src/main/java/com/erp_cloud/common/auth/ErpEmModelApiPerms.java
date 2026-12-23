package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmModel 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_model:*）。
 */
@Component
public class ErpEmModelApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_model/page", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/tree", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/options", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/bind-values", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/{id}", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/{id}/with-children", "erp_cloud_erp_em_model:list");
        m.put("POST /erp_em_model/export", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/import-template", "erp_cloud_erp_em_model:list");
        m.put("GET /erp_em_model/import/failed", "erp_cloud_erp_em_model:list");
        m.put("POST /erp_em_model", "erp_cloud_erp_em_model:add");
        m.put("PUT /erp_em_model", "erp_cloud_erp_em_model:edit");
        m.put("POST /erp_em_model/import", "erp_cloud_erp_em_model:add");
        m.put("POST /erp_em_model/save-with-children", "erp_cloud_erp_em_model:edit");
        m.put("DELETE /erp_em_model/{id}", "erp_cloud_erp_em_model:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmOeeDetail 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_oee_detail:*）。
 */
@Component
public class ErpEmOeeDetailApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_oee_detail/page", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/tree", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/options", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/bind-values", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/{id}", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/{id}/with-children", "erp_cloud_erp_em_oee_detail:list");
        m.put("POST /erp_em_oee_detail/export", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/import-template", "erp_cloud_erp_em_oee_detail:list");
        m.put("GET /erp_em_oee_detail/import/failed", "erp_cloud_erp_em_oee_detail:list");
        m.put("POST /erp_em_oee_detail", "erp_cloud_erp_em_oee_detail:add");
        m.put("PUT /erp_em_oee_detail", "erp_cloud_erp_em_oee_detail:edit");
        m.put("POST /erp_em_oee_detail/import", "erp_cloud_erp_em_oee_detail:add");
        m.put("POST /erp_em_oee_detail/save-with-children", "erp_cloud_erp_em_oee_detail:edit");
        m.put("DELETE /erp_em_oee_detail/{id}", "erp_cloud_erp_em_oee_detail:remove");
        return m;
    }
}

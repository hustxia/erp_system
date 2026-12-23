package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmConcession 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_concession:*）。
 */
@Component
public class ErpQmConcessionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_concession/page", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/tree", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/options", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/bind-values", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/{id}", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/{id}/with-children", "erp_cloud_erp_qm_concession:list");
        m.put("POST /erp_qm_concession/export", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/import-template", "erp_cloud_erp_qm_concession:list");
        m.put("GET /erp_qm_concession/import/failed", "erp_cloud_erp_qm_concession:list");
        m.put("POST /erp_qm_concession", "erp_cloud_erp_qm_concession:add");
        m.put("PUT /erp_qm_concession", "erp_cloud_erp_qm_concession:edit");
        m.put("POST /erp_qm_concession/import", "erp_cloud_erp_qm_concession:add");
        m.put("POST /erp_qm_concession/save-with-children", "erp_cloud_erp_qm_concession:edit");
        m.put("DELETE /erp_qm_concession/{id}", "erp_cloud_erp_qm_concession:remove");
        return m;
    }
}

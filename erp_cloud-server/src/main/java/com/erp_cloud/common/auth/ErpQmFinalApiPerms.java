package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmFinal 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_final:*）。
 */
@Component
public class ErpQmFinalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_final/page", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/tree", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/options", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/bind-values", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/{id}", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/{id}/with-children", "erp_cloud_erp_qm_final:list");
        m.put("POST /erp_qm_final/export", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/import-template", "erp_cloud_erp_qm_final:list");
        m.put("GET /erp_qm_final/import/failed", "erp_cloud_erp_qm_final:list");
        m.put("POST /erp_qm_final", "erp_cloud_erp_qm_final:add");
        m.put("PUT /erp_qm_final", "erp_cloud_erp_qm_final:edit");
        m.put("POST /erp_qm_final/import", "erp_cloud_erp_qm_final:add");
        m.put("POST /erp_qm_final/save-with-children", "erp_cloud_erp_qm_final:edit");
        m.put("DELETE /erp_qm_final/{id}", "erp_cloud_erp_qm_final:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQm8d 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_8d:*）。
 */
@Component
public class ErpQm8dApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_8d/page", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/tree", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/options", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/bind-values", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/{id}", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/{id}/with-children", "erp_cloud_erp_qm_8d:list");
        m.put("POST /erp_qm_8d/export", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/import-template", "erp_cloud_erp_qm_8d:list");
        m.put("GET /erp_qm_8d/import/failed", "erp_cloud_erp_qm_8d:list");
        m.put("POST /erp_qm_8d", "erp_cloud_erp_qm_8d:add");
        m.put("PUT /erp_qm_8d", "erp_cloud_erp_qm_8d:edit");
        m.put("POST /erp_qm_8d/import", "erp_cloud_erp_qm_8d:add");
        m.put("POST /erp_qm_8d/save-with-children", "erp_cloud_erp_qm_8d:edit");
        m.put("DELETE /erp_qm_8d/{id}", "erp_cloud_erp_qm_8d:remove");
        return m;
    }
}

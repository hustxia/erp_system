package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmStandard 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_standard:*）。
 */
@Component
public class ErpQmStandardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_standard/page", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/tree", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/options", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/bind-values", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/{id}", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/{id}/with-children", "erp_cloud_erp_qm_standard:list");
        m.put("POST /erp_qm_standard/export", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/import-template", "erp_cloud_erp_qm_standard:list");
        m.put("GET /erp_qm_standard/import/failed", "erp_cloud_erp_qm_standard:list");
        m.put("POST /erp_qm_standard", "erp_cloud_erp_qm_standard:add");
        m.put("PUT /erp_qm_standard", "erp_cloud_erp_qm_standard:edit");
        m.put("POST /erp_qm_standard/import", "erp_cloud_erp_qm_standard:add");
        m.put("POST /erp_qm_standard/save-with-children", "erp_cloud_erp_qm_standard:edit");
        m.put("DELETE /erp_qm_standard/{id}", "erp_cloud_erp_qm_standard:remove");
        return m;
    }
}

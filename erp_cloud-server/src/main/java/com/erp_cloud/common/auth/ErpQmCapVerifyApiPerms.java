package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmCapVerify 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_cap_verify:*）。
 */
@Component
public class ErpQmCapVerifyApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_cap_verify/page", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/tree", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/options", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/bind-values", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/{id}", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/{id}/with-children", "erp_cloud_erp_qm_cap_verify:list");
        m.put("POST /erp_qm_cap_verify/export", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/import-template", "erp_cloud_erp_qm_cap_verify:list");
        m.put("GET /erp_qm_cap_verify/import/failed", "erp_cloud_erp_qm_cap_verify:list");
        m.put("POST /erp_qm_cap_verify", "erp_cloud_erp_qm_cap_verify:add");
        m.put("PUT /erp_qm_cap_verify", "erp_cloud_erp_qm_cap_verify:edit");
        m.put("POST /erp_qm_cap_verify/import", "erp_cloud_erp_qm_cap_verify:add");
        m.put("POST /erp_qm_cap_verify/save-with-children", "erp_cloud_erp_qm_cap_verify:edit");
        m.put("DELETE /erp_qm_cap_verify/{id}", "erp_cloud_erp_qm_cap_verify:remove");
        return m;
    }
}

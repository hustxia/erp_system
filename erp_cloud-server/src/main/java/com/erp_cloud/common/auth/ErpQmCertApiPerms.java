package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmCert 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_cert:*）。
 */
@Component
public class ErpQmCertApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_cert/page", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/tree", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/options", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/bind-values", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/{id}", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/{id}/with-children", "erp_cloud_erp_qm_cert:list");
        m.put("POST /erp_qm_cert/export", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/import-template", "erp_cloud_erp_qm_cert:list");
        m.put("GET /erp_qm_cert/import/failed", "erp_cloud_erp_qm_cert:list");
        m.put("POST /erp_qm_cert", "erp_cloud_erp_qm_cert:add");
        m.put("PUT /erp_qm_cert", "erp_cloud_erp_qm_cert:edit");
        m.put("POST /erp_qm_cert/import", "erp_cloud_erp_qm_cert:add");
        m.put("POST /erp_qm_cert/save-with-children", "erp_cloud_erp_qm_cert:edit");
        m.put("DELETE /erp_qm_cert/{id}", "erp_cloud_erp_qm_cert:remove");
        return m;
    }
}

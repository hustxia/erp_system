package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmNonconform 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_nonconform:*）。
 */
@Component
public class ErpQmNonconformApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_nonconform/page", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/tree", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/options", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/bind-values", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/{id}", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/{id}/with-children", "erp_cloud_erp_qm_nonconform:list");
        m.put("POST /erp_qm_nonconform/export", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/import-template", "erp_cloud_erp_qm_nonconform:list");
        m.put("GET /erp_qm_nonconform/import/failed", "erp_cloud_erp_qm_nonconform:list");
        m.put("POST /erp_qm_nonconform", "erp_cloud_erp_qm_nonconform:add");
        m.put("PUT /erp_qm_nonconform", "erp_cloud_erp_qm_nonconform:edit");
        m.put("POST /erp_qm_nonconform/import", "erp_cloud_erp_qm_nonconform:add");
        m.put("POST /erp_qm_nonconform/save-with-children", "erp_cloud_erp_qm_nonconform:edit");
        m.put("DELETE /erp_qm_nonconform/{id}", "erp_cloud_erp_qm_nonconform:remove");
        return m;
    }
}

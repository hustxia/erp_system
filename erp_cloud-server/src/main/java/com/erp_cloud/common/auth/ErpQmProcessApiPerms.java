package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmProcess 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_process:*）。
 */
@Component
public class ErpQmProcessApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_process/page", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/tree", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/options", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/bind-values", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/{id}", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/{id}/with-children", "erp_cloud_erp_qm_process:list");
        m.put("POST /erp_qm_process/export", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/import-template", "erp_cloud_erp_qm_process:list");
        m.put("GET /erp_qm_process/import/failed", "erp_cloud_erp_qm_process:list");
        m.put("POST /erp_qm_process", "erp_cloud_erp_qm_process:add");
        m.put("PUT /erp_qm_process", "erp_cloud_erp_qm_process:edit");
        m.put("POST /erp_qm_process/import", "erp_cloud_erp_qm_process:add");
        m.put("POST /erp_qm_process/save-with-children", "erp_cloud_erp_qm_process:edit");
        m.put("DELETE /erp_qm_process/{id}", "erp_cloud_erp_qm_process:remove");
        return m;
    }
}

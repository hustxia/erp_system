package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmDefect 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_defect:*）。
 */
@Component
public class ErpQmDefectApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_defect/page", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/tree", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/options", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/bind-values", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/{id}", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/{id}/with-children", "erp_cloud_erp_qm_defect:list");
        m.put("POST /erp_qm_defect/export", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/import-template", "erp_cloud_erp_qm_defect:list");
        m.put("GET /erp_qm_defect/import/failed", "erp_cloud_erp_qm_defect:list");
        m.put("POST /erp_qm_defect", "erp_cloud_erp_qm_defect:add");
        m.put("PUT /erp_qm_defect", "erp_cloud_erp_qm_defect:edit");
        m.put("POST /erp_qm_defect/import", "erp_cloud_erp_qm_defect:add");
        m.put("POST /erp_qm_defect/save-with-children", "erp_cloud_erp_qm_defect:edit");
        m.put("DELETE /erp_qm_defect/{id}", "erp_cloud_erp_qm_defect:remove");
        return m;
    }
}

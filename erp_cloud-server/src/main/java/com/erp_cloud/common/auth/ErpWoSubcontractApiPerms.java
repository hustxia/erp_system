package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoSubcontract 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_subcontract:*）。
 */
@Component
public class ErpWoSubcontractApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_subcontract/page", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/tree", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/options", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/bind-values", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/{id}", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/{id}/with-children", "erp_cloud_erp_wo_subcontract:list");
        m.put("POST /erp_wo_subcontract/export", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/import-template", "erp_cloud_erp_wo_subcontract:list");
        m.put("GET /erp_wo_subcontract/import/failed", "erp_cloud_erp_wo_subcontract:list");
        m.put("POST /erp_wo_subcontract", "erp_cloud_erp_wo_subcontract:add");
        m.put("PUT /erp_wo_subcontract", "erp_cloud_erp_wo_subcontract:edit");
        m.put("POST /erp_wo_subcontract/import", "erp_cloud_erp_wo_subcontract:add");
        m.put("POST /erp_wo_subcontract/save-with-children", "erp_cloud_erp_wo_subcontract:edit");
        m.put("DELETE /erp_wo_subcontract/{id}", "erp_cloud_erp_wo_subcontract:remove");
        return m;
    }
}

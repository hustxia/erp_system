package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoHandover 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_handover:*）。
 */
@Component
public class ErpWoHandoverApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_handover/page", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/tree", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/options", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/bind-values", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/{id}", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/{id}/with-children", "erp_cloud_erp_wo_handover:list");
        m.put("POST /erp_wo_handover/export", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/import-template", "erp_cloud_erp_wo_handover:list");
        m.put("GET /erp_wo_handover/import/failed", "erp_cloud_erp_wo_handover:list");
        m.put("POST /erp_wo_handover", "erp_cloud_erp_wo_handover:add");
        m.put("PUT /erp_wo_handover", "erp_cloud_erp_wo_handover:edit");
        m.put("POST /erp_wo_handover/import", "erp_cloud_erp_wo_handover:add");
        m.put("POST /erp_wo_handover/save-with-children", "erp_cloud_erp_wo_handover:edit");
        m.put("DELETE /erp_wo_handover/{id}", "erp_cloud_erp_wo_handover:remove");
        return m;
    }
}

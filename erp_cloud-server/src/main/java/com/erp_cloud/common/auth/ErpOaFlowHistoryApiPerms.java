package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaFlowHistory 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_flow_history:*）。
 */
@Component
public class ErpOaFlowHistoryApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_flow_history/page", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/tree", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/options", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/bind-values", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/{id}", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/{id}/with-children", "erp_cloud_erp_oa_flow_history:list");
        m.put("POST /erp_oa_flow_history/export", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/import-template", "erp_cloud_erp_oa_flow_history:list");
        m.put("GET /erp_oa_flow_history/import/failed", "erp_cloud_erp_oa_flow_history:list");
        m.put("POST /erp_oa_flow_history", "erp_cloud_erp_oa_flow_history:add");
        m.put("PUT /erp_oa_flow_history", "erp_cloud_erp_oa_flow_history:edit");
        m.put("POST /erp_oa_flow_history/import", "erp_cloud_erp_oa_flow_history:add");
        m.put("POST /erp_oa_flow_history/save-with-children", "erp_cloud_erp_oa_flow_history:edit");
        m.put("DELETE /erp_oa_flow_history/{id}", "erp_cloud_erp_oa_flow_history:remove");
        return m;
    }
}

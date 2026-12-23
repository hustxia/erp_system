package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmDisposal 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_disposal:*）。
 */
@Component
public class ErpEmDisposalApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_disposal/page", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/tree", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/options", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/bind-values", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/{id}", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/{id}/with-children", "erp_cloud_erp_em_disposal:list");
        m.put("POST /erp_em_disposal/export", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/import-template", "erp_cloud_erp_em_disposal:list");
        m.put("GET /erp_em_disposal/import/failed", "erp_cloud_erp_em_disposal:list");
        m.put("POST /erp_em_disposal", "erp_cloud_erp_em_disposal:add");
        m.put("PUT /erp_em_disposal", "erp_cloud_erp_em_disposal:edit");
        m.put("POST /erp_em_disposal/import", "erp_cloud_erp_em_disposal:add");
        m.put("POST /erp_em_disposal/save-with-children", "erp_cloud_erp_em_disposal:edit");
        m.put("DELETE /erp_em_disposal/{id}", "erp_cloud_erp_em_disposal:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoInspect 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_inspect:*）。
 */
@Component
public class ErpWoInspectApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_inspect/page", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/tree", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/options", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/bind-values", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/{id}", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/{id}/with-children", "erp_cloud_erp_wo_inspect:list");
        m.put("POST /erp_wo_inspect/export", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/import-template", "erp_cloud_erp_wo_inspect:list");
        m.put("GET /erp_wo_inspect/import/failed", "erp_cloud_erp_wo_inspect:list");
        m.put("POST /erp_wo_inspect", "erp_cloud_erp_wo_inspect:add");
        m.put("PUT /erp_wo_inspect", "erp_cloud_erp_wo_inspect:edit");
        m.put("POST /erp_wo_inspect/import", "erp_cloud_erp_wo_inspect:add");
        m.put("POST /erp_wo_inspect/save-with-children", "erp_cloud_erp_wo_inspect:edit");
        m.put("DELETE /erp_wo_inspect/{id}", "erp_cloud_erp_wo_inspect:remove");
        return m;
    }
}

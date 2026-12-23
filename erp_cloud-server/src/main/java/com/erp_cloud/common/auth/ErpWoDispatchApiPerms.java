package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoDispatch 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_dispatch:*）。
 */
@Component
public class ErpWoDispatchApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_dispatch/page", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/tree", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/options", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/bind-values", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/{id}", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/{id}/with-children", "erp_cloud_erp_wo_dispatch:list");
        m.put("POST /erp_wo_dispatch/export", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/import-template", "erp_cloud_erp_wo_dispatch:list");
        m.put("GET /erp_wo_dispatch/import/failed", "erp_cloud_erp_wo_dispatch:list");
        m.put("POST /erp_wo_dispatch", "erp_cloud_erp_wo_dispatch:add");
        m.put("PUT /erp_wo_dispatch", "erp_cloud_erp_wo_dispatch:edit");
        m.put("POST /erp_wo_dispatch/import", "erp_cloud_erp_wo_dispatch:add");
        m.put("POST /erp_wo_dispatch/save-with-children", "erp_cloud_erp_wo_dispatch:edit");
        m.put("DELETE /erp_wo_dispatch/{id}", "erp_cloud_erp_wo_dispatch:remove");
        return m;
    }
}

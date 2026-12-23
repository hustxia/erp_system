package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoLabor 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_labor:*）。
 */
@Component
public class ErpWoLaborApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_labor/page", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/tree", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/options", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/bind-values", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/{id}", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/{id}/with-children", "erp_cloud_erp_wo_labor:list");
        m.put("POST /erp_wo_labor/export", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/import-template", "erp_cloud_erp_wo_labor:list");
        m.put("GET /erp_wo_labor/import/failed", "erp_cloud_erp_wo_labor:list");
        m.put("POST /erp_wo_labor", "erp_cloud_erp_wo_labor:add");
        m.put("PUT /erp_wo_labor", "erp_cloud_erp_wo_labor:edit");
        m.put("POST /erp_wo_labor/import", "erp_cloud_erp_wo_labor:add");
        m.put("POST /erp_wo_labor/save-with-children", "erp_cloud_erp_wo_labor:edit");
        m.put("DELETE /erp_wo_labor/{id}", "erp_cloud_erp_wo_labor:remove");
        return m;
    }
}

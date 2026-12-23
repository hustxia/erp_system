package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoShift 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_shift:*）。
 */
@Component
public class ErpWoShiftApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_shift/page", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/tree", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/options", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/bind-values", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/{id}", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/{id}/with-children", "erp_cloud_erp_wo_shift:list");
        m.put("POST /erp_wo_shift/export", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/import-template", "erp_cloud_erp_wo_shift:list");
        m.put("GET /erp_wo_shift/import/failed", "erp_cloud_erp_wo_shift:list");
        m.put("POST /erp_wo_shift", "erp_cloud_erp_wo_shift:add");
        m.put("PUT /erp_wo_shift", "erp_cloud_erp_wo_shift:edit");
        m.put("POST /erp_wo_shift/import", "erp_cloud_erp_wo_shift:add");
        m.put("POST /erp_wo_shift/save-with-children", "erp_cloud_erp_wo_shift:edit");
        m.put("DELETE /erp_wo_shift/{id}", "erp_cloud_erp_wo_shift:remove");
        return m;
    }
}

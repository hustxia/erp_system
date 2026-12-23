package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoLabel 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_label:*）。
 */
@Component
public class ErpWoLabelApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_label/page", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/tree", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/options", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/bind-values", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/{id}", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/{id}/with-children", "erp_cloud_erp_wo_label:list");
        m.put("POST /erp_wo_label/export", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/import-template", "erp_cloud_erp_wo_label:list");
        m.put("GET /erp_wo_label/import/failed", "erp_cloud_erp_wo_label:list");
        m.put("POST /erp_wo_label", "erp_cloud_erp_wo_label:add");
        m.put("PUT /erp_wo_label", "erp_cloud_erp_wo_label:edit");
        m.put("POST /erp_wo_label/import", "erp_cloud_erp_wo_label:add");
        m.put("POST /erp_wo_label/save-with-children", "erp_cloud_erp_wo_label:edit");
        m.put("DELETE /erp_wo_label/{id}", "erp_cloud_erp_wo_label:remove");
        return m;
    }
}

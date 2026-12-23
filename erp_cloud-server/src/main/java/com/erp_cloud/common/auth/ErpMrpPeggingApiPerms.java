package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpPegging 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_pegging:*）。
 */
@Component
public class ErpMrpPeggingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_pegging/page", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/tree", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/options", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/bind-values", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/{id}", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/{id}/with-children", "erp_cloud_erp_mrp_pegging:list");
        m.put("POST /erp_mrp_pegging/export", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/import-template", "erp_cloud_erp_mrp_pegging:list");
        m.put("GET /erp_mrp_pegging/import/failed", "erp_cloud_erp_mrp_pegging:list");
        m.put("POST /erp_mrp_pegging", "erp_cloud_erp_mrp_pegging:add");
        m.put("PUT /erp_mrp_pegging", "erp_cloud_erp_mrp_pegging:edit");
        m.put("POST /erp_mrp_pegging/import", "erp_cloud_erp_mrp_pegging:add");
        m.put("POST /erp_mrp_pegging/save-with-children", "erp_cloud_erp_mrp_pegging:edit");
        m.put("DELETE /erp_mrp_pegging/{id}", "erp_cloud_erp_mrp_pegging:remove");
        return m;
    }
}

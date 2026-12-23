package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpCrp 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_crp:*）。
 */
@Component
public class ErpMrpCrpApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_crp/page", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/tree", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/options", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/bind-values", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/{id}", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/{id}/with-children", "erp_cloud_erp_mrp_crp:list");
        m.put("POST /erp_mrp_crp/export", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/import-template", "erp_cloud_erp_mrp_crp:list");
        m.put("GET /erp_mrp_crp/import/failed", "erp_cloud_erp_mrp_crp:list");
        m.put("POST /erp_mrp_crp", "erp_cloud_erp_mrp_crp:add");
        m.put("PUT /erp_mrp_crp", "erp_cloud_erp_mrp_crp:edit");
        m.put("POST /erp_mrp_crp/import", "erp_cloud_erp_mrp_crp:add");
        m.put("POST /erp_mrp_crp/save-with-children", "erp_cloud_erp_mrp_crp:edit");
        m.put("DELETE /erp_mrp_crp/{id}", "erp_cloud_erp_mrp_crp:remove");
        return m;
    }
}

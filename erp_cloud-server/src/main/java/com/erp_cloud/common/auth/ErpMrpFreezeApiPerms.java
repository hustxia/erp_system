package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpFreeze 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_freeze:*）。
 */
@Component
public class ErpMrpFreezeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_freeze/page", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/tree", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/options", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/bind-values", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/{id}", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/{id}/with-children", "erp_cloud_erp_mrp_freeze:list");
        m.put("POST /erp_mrp_freeze/export", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/import-template", "erp_cloud_erp_mrp_freeze:list");
        m.put("GET /erp_mrp_freeze/import/failed", "erp_cloud_erp_mrp_freeze:list");
        m.put("POST /erp_mrp_freeze", "erp_cloud_erp_mrp_freeze:add");
        m.put("PUT /erp_mrp_freeze", "erp_cloud_erp_mrp_freeze:edit");
        m.put("POST /erp_mrp_freeze/import", "erp_cloud_erp_mrp_freeze:add");
        m.put("POST /erp_mrp_freeze/save-with-children", "erp_cloud_erp_mrp_freeze:edit");
        m.put("DELETE /erp_mrp_freeze/{id}", "erp_cloud_erp_mrp_freeze:remove");
        return m;
    }
}

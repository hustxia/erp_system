package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpException 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_exception:*）。
 */
@Component
public class ErpMrpExceptionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_exception/page", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/tree", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/options", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/bind-values", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/{id}", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/{id}/with-children", "erp_cloud_erp_mrp_exception:list");
        m.put("POST /erp_mrp_exception/export", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/import-template", "erp_cloud_erp_mrp_exception:list");
        m.put("GET /erp_mrp_exception/import/failed", "erp_cloud_erp_mrp_exception:list");
        m.put("POST /erp_mrp_exception", "erp_cloud_erp_mrp_exception:add");
        m.put("PUT /erp_mrp_exception", "erp_cloud_erp_mrp_exception:edit");
        m.put("POST /erp_mrp_exception/import", "erp_cloud_erp_mrp_exception:add");
        m.put("POST /erp_mrp_exception/save-with-children", "erp_cloud_erp_mrp_exception:edit");
        m.put("DELETE /erp_mrp_exception/{id}", "erp_cloud_erp_mrp_exception:remove");
        return m;
    }
}

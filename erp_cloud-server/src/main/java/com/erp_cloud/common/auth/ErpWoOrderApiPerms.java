package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoOrder 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_order:*）。
 */
@Component
public class ErpWoOrderApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_order/page", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/tree", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/options", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/bind-values", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/{id}", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/{id}/with-children", "erp_cloud_erp_wo_order:list");
        m.put("POST /erp_wo_order/export", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/import-template", "erp_cloud_erp_wo_order:list");
        m.put("GET /erp_wo_order/import/failed", "erp_cloud_erp_wo_order:list");
        m.put("POST /erp_wo_order", "erp_cloud_erp_wo_order:add");
        m.put("PUT /erp_wo_order", "erp_cloud_erp_wo_order:edit");
        m.put("POST /erp_wo_order/import", "erp_cloud_erp_wo_order:add");
        m.put("POST /erp_wo_order/save-with-children", "erp_cloud_erp_wo_order:edit");
        m.put("DELETE /erp_wo_order/{id}", "erp_cloud_erp_wo_order:remove");
        return m;
    }
}

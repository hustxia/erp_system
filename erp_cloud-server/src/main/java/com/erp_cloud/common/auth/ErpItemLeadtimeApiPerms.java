package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpItemLeadtime 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_item_leadtime:*）。
 */
@Component
public class ErpItemLeadtimeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_item_leadtime/page", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/tree", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/options", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/bind-values", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/{id}", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/{id}/with-children", "erp_cloud_erp_item_leadtime:list");
        m.put("POST /erp_item_leadtime/export", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/import-template", "erp_cloud_erp_item_leadtime:list");
        m.put("GET /erp_item_leadtime/import/failed", "erp_cloud_erp_item_leadtime:list");
        m.put("POST /erp_item_leadtime", "erp_cloud_erp_item_leadtime:add");
        m.put("PUT /erp_item_leadtime", "erp_cloud_erp_item_leadtime:edit");
        m.put("POST /erp_item_leadtime/import", "erp_cloud_erp_item_leadtime:add");
        m.put("POST /erp_item_leadtime/save-with-children", "erp_cloud_erp_item_leadtime:edit");
        m.put("DELETE /erp_item_leadtime/{id}", "erp_cloud_erp_item_leadtime:remove");
        return m;
    }
}

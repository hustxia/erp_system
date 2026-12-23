package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWorkcenterCapacity 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_workcenter_capacity:*）。
 */
@Component
public class ErpWorkcenterCapacityApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_workcenter_capacity/page", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/tree", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/options", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/bind-values", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/{id}", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/{id}/with-children", "erp_cloud_erp_workcenter_capacity:list");
        m.put("POST /erp_workcenter_capacity/export", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/import-template", "erp_cloud_erp_workcenter_capacity:list");
        m.put("GET /erp_workcenter_capacity/import/failed", "erp_cloud_erp_workcenter_capacity:list");
        m.put("POST /erp_workcenter_capacity", "erp_cloud_erp_workcenter_capacity:add");
        m.put("PUT /erp_workcenter_capacity", "erp_cloud_erp_workcenter_capacity:edit");
        m.put("POST /erp_workcenter_capacity/import", "erp_cloud_erp_workcenter_capacity:add");
        m.put("POST /erp_workcenter_capacity/save-with-children", "erp_cloud_erp_workcenter_capacity:edit");
        m.put("DELETE /erp_workcenter_capacity/{id}", "erp_cloud_erp_workcenter_capacity:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoMachine 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_machine:*）。
 */
@Component
public class ErpWoMachineApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_machine/page", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/tree", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/options", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/bind-values", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/{id}", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/{id}/with-children", "erp_cloud_erp_wo_machine:list");
        m.put("POST /erp_wo_machine/export", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/import-template", "erp_cloud_erp_wo_machine:list");
        m.put("GET /erp_wo_machine/import/failed", "erp_cloud_erp_wo_machine:list");
        m.put("POST /erp_wo_machine", "erp_cloud_erp_wo_machine:add");
        m.put("PUT /erp_wo_machine", "erp_cloud_erp_wo_machine:edit");
        m.put("POST /erp_wo_machine/import", "erp_cloud_erp_wo_machine:add");
        m.put("POST /erp_wo_machine/save-with-children", "erp_cloud_erp_wo_machine:edit");
        m.put("DELETE /erp_wo_machine/{id}", "erp_cloud_erp_wo_machine:remove");
        return m;
    }
}

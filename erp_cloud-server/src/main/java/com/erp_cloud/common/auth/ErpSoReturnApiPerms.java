package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoReturn 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_return:*）。
 */
@Component
public class ErpSoReturnApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_return/page", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/tree", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/options", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/bind-values", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/{id}", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/{id}/with-children", "erp_cloud_erp_so_return:list");
        m.put("POST /erp_so_return/export", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/import-template", "erp_cloud_erp_so_return:list");
        m.put("GET /erp_so_return/import/failed", "erp_cloud_erp_so_return:list");
        m.put("POST /erp_so_return", "erp_cloud_erp_so_return:add");
        m.put("PUT /erp_so_return", "erp_cloud_erp_so_return:edit");
        m.put("POST /erp_so_return/import", "erp_cloud_erp_so_return:add");
        m.put("POST /erp_so_return/save-with-children", "erp_cloud_erp_so_return:edit");
        m.put("DELETE /erp_so_return/{id}", "erp_cloud_erp_so_return:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoRemind 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_remind:*）。
 */
@Component
public class ErpSoRemindApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_remind/page", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/tree", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/options", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/bind-values", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/{id}", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/{id}/with-children", "erp_cloud_erp_so_remind:list");
        m.put("POST /erp_so_remind/export", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/import-template", "erp_cloud_erp_so_remind:list");
        m.put("GET /erp_so_remind/import/failed", "erp_cloud_erp_so_remind:list");
        m.put("POST /erp_so_remind", "erp_cloud_erp_so_remind:add");
        m.put("PUT /erp_so_remind", "erp_cloud_erp_so_remind:edit");
        m.put("POST /erp_so_remind/import", "erp_cloud_erp_so_remind:add");
        m.put("POST /erp_so_remind/save-with-children", "erp_cloud_erp_so_remind:edit");
        m.put("DELETE /erp_so_remind/{id}", "erp_cloud_erp_so_remind:remove");
        return m;
    }
}

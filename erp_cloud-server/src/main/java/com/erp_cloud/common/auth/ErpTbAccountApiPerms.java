package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbAccount 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_account:*）。
 */
@Component
public class ErpTbAccountApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_account/page", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/tree", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/options", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/bind-values", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/{id}", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/{id}/with-children", "erp_cloud_erp_tb_account:list");
        m.put("POST /erp_tb_account/export", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/import-template", "erp_cloud_erp_tb_account:list");
        m.put("GET /erp_tb_account/import/failed", "erp_cloud_erp_tb_account:list");
        m.put("POST /erp_tb_account", "erp_cloud_erp_tb_account:add");
        m.put("PUT /erp_tb_account", "erp_cloud_erp_tb_account:edit");
        m.put("POST /erp_tb_account/import", "erp_cloud_erp_tb_account:add");
        m.put("POST /erp_tb_account/save-with-children", "erp_cloud_erp_tb_account:edit");
        m.put("DELETE /erp_tb_account/{id}", "erp_cloud_erp_tb_account:remove");
        return m;
    }
}

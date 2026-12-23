package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbCash 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_cash:*）。
 */
@Component
public class ErpTbCashApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_cash/page", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/tree", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/options", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/bind-values", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/{id}", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/{id}/with-children", "erp_cloud_erp_tb_cash:list");
        m.put("POST /erp_tb_cash/export", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/import-template", "erp_cloud_erp_tb_cash:list");
        m.put("GET /erp_tb_cash/import/failed", "erp_cloud_erp_tb_cash:list");
        m.put("POST /erp_tb_cash", "erp_cloud_erp_tb_cash:add");
        m.put("PUT /erp_tb_cash", "erp_cloud_erp_tb_cash:edit");
        m.put("POST /erp_tb_cash/import", "erp_cloud_erp_tb_cash:add");
        m.put("POST /erp_tb_cash/save-with-children", "erp_cloud_erp_tb_cash:edit");
        m.put("DELETE /erp_tb_cash/{id}", "erp_cloud_erp_tb_cash:remove");
        return m;
    }
}

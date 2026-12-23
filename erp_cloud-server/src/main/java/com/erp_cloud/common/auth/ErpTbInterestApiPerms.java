package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbInterest 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_interest:*）。
 */
@Component
public class ErpTbInterestApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_interest/page", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/tree", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/options", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/bind-values", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/{id}", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/{id}/with-children", "erp_cloud_erp_tb_interest:list");
        m.put("POST /erp_tb_interest/export", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/import-template", "erp_cloud_erp_tb_interest:list");
        m.put("GET /erp_tb_interest/import/failed", "erp_cloud_erp_tb_interest:list");
        m.put("POST /erp_tb_interest", "erp_cloud_erp_tb_interest:add");
        m.put("PUT /erp_tb_interest", "erp_cloud_erp_tb_interest:edit");
        m.put("POST /erp_tb_interest/import", "erp_cloud_erp_tb_interest:add");
        m.put("POST /erp_tb_interest/save-with-children", "erp_cloud_erp_tb_interest:edit");
        m.put("DELETE /erp_tb_interest/{id}", "erp_cloud_erp_tb_interest:remove");
        return m;
    }
}

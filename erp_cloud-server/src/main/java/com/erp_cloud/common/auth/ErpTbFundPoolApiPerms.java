package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpTbFundPool 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_tb_fund_pool:*）。
 */
@Component
public class ErpTbFundPoolApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_tb_fund_pool/page", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/tree", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/options", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/bind-values", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/{id}", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/{id}/with-children", "erp_cloud_erp_tb_fund_pool:list");
        m.put("POST /erp_tb_fund_pool/export", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/import-template", "erp_cloud_erp_tb_fund_pool:list");
        m.put("GET /erp_tb_fund_pool/import/failed", "erp_cloud_erp_tb_fund_pool:list");
        m.put("POST /erp_tb_fund_pool", "erp_cloud_erp_tb_fund_pool:add");
        m.put("PUT /erp_tb_fund_pool", "erp_cloud_erp_tb_fund_pool:edit");
        m.put("POST /erp_tb_fund_pool/import", "erp_cloud_erp_tb_fund_pool:add");
        m.put("POST /erp_tb_fund_pool/save-with-children", "erp_cloud_erp_tb_fund_pool:edit");
        m.put("DELETE /erp_tb_fund_pool/{id}", "erp_cloud_erp_tb_fund_pool:remove");
        return m;
    }
}

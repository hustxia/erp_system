package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpGlProfitCenterBalance 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_gl_profit_center_balance:*）。
 */
@Component
public class ErpGlProfitCenterBalanceApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_gl_profit_center_balance/page", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/tree", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/options", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/bind-values", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/{id}", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/{id}/with-children", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("POST /erp_gl_profit_center_balance/export", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/import-template", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("GET /erp_gl_profit_center_balance/import/failed", "erp_cloud_erp_gl_profit_center_balance:list");
        m.put("POST /erp_gl_profit_center_balance", "erp_cloud_erp_gl_profit_center_balance:add");
        m.put("PUT /erp_gl_profit_center_balance", "erp_cloud_erp_gl_profit_center_balance:edit");
        m.put("POST /erp_gl_profit_center_balance/import", "erp_cloud_erp_gl_profit_center_balance:add");
        m.put("POST /erp_gl_profit_center_balance/save-with-children", "erp_cloud_erp_gl_profit_center_balance:edit");
        m.put("DELETE /erp_gl_profit_center_balance/{id}", "erp_cloud_erp_gl_profit_center_balance:remove");
        return m;
    }
}

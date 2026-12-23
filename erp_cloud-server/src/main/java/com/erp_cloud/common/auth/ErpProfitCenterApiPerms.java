package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpProfitCenter 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_profit_center:*）。
 */
@Component
public class ErpProfitCenterApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_profit_center/page", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/tree", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/options", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/bind-values", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/{id}", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/{id}/with-children", "erp_cloud_erp_profit_center:list");
        m.put("POST /erp_profit_center/export", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/import-template", "erp_cloud_erp_profit_center:list");
        m.put("GET /erp_profit_center/import/failed", "erp_cloud_erp_profit_center:list");
        m.put("POST /erp_profit_center", "erp_cloud_erp_profit_center:add");
        m.put("PUT /erp_profit_center", "erp_cloud_erp_profit_center:edit");
        m.put("POST /erp_profit_center/import", "erp_cloud_erp_profit_center:add");
        m.put("POST /erp_profit_center/save-with-children", "erp_cloud_erp_profit_center:edit");
        m.put("DELETE /erp_profit_center/{id}", "erp_cloud_erp_profit_center:remove");
        return m;
    }
}

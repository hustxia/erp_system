package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoStockin 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_stockin:*）。
 */
@Component
public class ErpWoStockinApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_stockin/page", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/tree", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/options", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/bind-values", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/{id}", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/{id}/with-children", "erp_cloud_erp_wo_stockin:list");
        m.put("POST /erp_wo_stockin/export", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/import-template", "erp_cloud_erp_wo_stockin:list");
        m.put("GET /erp_wo_stockin/import/failed", "erp_cloud_erp_wo_stockin:list");
        m.put("POST /erp_wo_stockin", "erp_cloud_erp_wo_stockin:add");
        m.put("PUT /erp_wo_stockin", "erp_cloud_erp_wo_stockin:edit");
        m.put("POST /erp_wo_stockin/import", "erp_cloud_erp_wo_stockin:add");
        m.put("POST /erp_wo_stockin/save-with-children", "erp_cloud_erp_wo_stockin:edit");
        m.put("DELETE /erp_wo_stockin/{id}", "erp_cloud_erp_wo_stockin:remove");
        return m;
    }
}

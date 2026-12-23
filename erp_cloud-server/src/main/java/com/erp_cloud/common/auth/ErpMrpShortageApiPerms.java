package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpMrpShortage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_mrp_shortage:*）。
 */
@Component
public class ErpMrpShortageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_mrp_shortage/page", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/tree", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/options", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/bind-values", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/{id}", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/{id}/with-children", "erp_cloud_erp_mrp_shortage:list");
        m.put("POST /erp_mrp_shortage/export", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/import-template", "erp_cloud_erp_mrp_shortage:list");
        m.put("GET /erp_mrp_shortage/import/failed", "erp_cloud_erp_mrp_shortage:list");
        m.put("POST /erp_mrp_shortage", "erp_cloud_erp_mrp_shortage:add");
        m.put("PUT /erp_mrp_shortage", "erp_cloud_erp_mrp_shortage:edit");
        m.put("POST /erp_mrp_shortage/import", "erp_cloud_erp_mrp_shortage:add");
        m.put("POST /erp_mrp_shortage/save-with-children", "erp_cloud_erp_mrp_shortage:edit");
        m.put("DELETE /erp_mrp_shortage/{id}", "erp_cloud_erp_mrp_shortage:remove");
        return m;
    }
}

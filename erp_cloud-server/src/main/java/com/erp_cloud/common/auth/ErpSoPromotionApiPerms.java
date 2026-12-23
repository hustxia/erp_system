package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpSoPromotion 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_so_promotion:*）。
 */
@Component
public class ErpSoPromotionApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_so_promotion/page", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/tree", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/options", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/bind-values", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/{id}", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/{id}/with-children", "erp_cloud_erp_so_promotion:list");
        m.put("POST /erp_so_promotion/export", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/import-template", "erp_cloud_erp_so_promotion:list");
        m.put("GET /erp_so_promotion/import/failed", "erp_cloud_erp_so_promotion:list");
        m.put("POST /erp_so_promotion", "erp_cloud_erp_so_promotion:add");
        m.put("PUT /erp_so_promotion", "erp_cloud_erp_so_promotion:edit");
        m.put("POST /erp_so_promotion/import", "erp_cloud_erp_so_promotion:add");
        m.put("POST /erp_so_promotion/save-with-children", "erp_cloud_erp_so_promotion:edit");
        m.put("DELETE /erp_so_promotion/{id}", "erp_cloud_erp_so_promotion:remove");
        return m;
    }
}

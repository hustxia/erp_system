package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpEmSpare 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_em_spare:*）。
 */
@Component
public class ErpEmSpareApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_em_spare/page", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/tree", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/options", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/bind-values", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/{id}", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/{id}/with-children", "erp_cloud_erp_em_spare:list");
        m.put("POST /erp_em_spare/export", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/import-template", "erp_cloud_erp_em_spare:list");
        m.put("GET /erp_em_spare/import/failed", "erp_cloud_erp_em_spare:list");
        m.put("POST /erp_em_spare", "erp_cloud_erp_em_spare:add");
        m.put("PUT /erp_em_spare", "erp_cloud_erp_em_spare:edit");
        m.put("POST /erp_em_spare/import", "erp_cloud_erp_em_spare:add");
        m.put("POST /erp_em_spare/save-with-children", "erp_cloud_erp_em_spare:edit");
        m.put("DELETE /erp_em_spare/{id}", "erp_cloud_erp_em_spare:remove");
        return m;
    }
}

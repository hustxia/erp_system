package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpFaLease 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_fa_lease:*）。
 */
@Component
public class ErpFaLeaseApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_fa_lease/page", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/tree", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/options", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/bind-values", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/{id}", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/{id}/with-children", "erp_cloud_erp_fa_lease:list");
        m.put("POST /erp_fa_lease/export", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/import-template", "erp_cloud_erp_fa_lease:list");
        m.put("GET /erp_fa_lease/import/failed", "erp_cloud_erp_fa_lease:list");
        m.put("POST /erp_fa_lease", "erp_cloud_erp_fa_lease:add");
        m.put("PUT /erp_fa_lease", "erp_cloud_erp_fa_lease:edit");
        m.put("POST /erp_fa_lease/import", "erp_cloud_erp_fa_lease:add");
        m.put("POST /erp_fa_lease/save-with-children", "erp_cloud_erp_fa_lease:edit");
        m.put("DELETE /erp_fa_lease/{id}", "erp_cloud_erp_fa_lease:remove");
        return m;
    }
}

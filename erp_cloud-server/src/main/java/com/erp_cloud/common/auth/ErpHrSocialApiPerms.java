package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrSocial 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_social:*）。
 */
@Component
public class ErpHrSocialApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_social/page", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/tree", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/options", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/bind-values", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/{id}", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/{id}/with-children", "erp_cloud_erp_hr_social:list");
        m.put("POST /erp_hr_social/export", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/import-template", "erp_cloud_erp_hr_social:list");
        m.put("GET /erp_hr_social/import/failed", "erp_cloud_erp_hr_social:list");
        m.put("POST /erp_hr_social", "erp_cloud_erp_hr_social:add");
        m.put("PUT /erp_hr_social", "erp_cloud_erp_hr_social:edit");
        m.put("POST /erp_hr_social/import", "erp_cloud_erp_hr_social:add");
        m.put("POST /erp_hr_social/save-with-children", "erp_cloud_erp_hr_social:edit");
        m.put("DELETE /erp_hr_social/{id}", "erp_cloud_erp_hr_social:remove");
        return m;
    }
}

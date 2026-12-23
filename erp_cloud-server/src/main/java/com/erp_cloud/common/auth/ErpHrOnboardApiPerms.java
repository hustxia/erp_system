package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrOnboard 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_onboard:*）。
 */
@Component
public class ErpHrOnboardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_onboard/page", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/tree", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/options", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/bind-values", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/{id}", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/{id}/with-children", "erp_cloud_erp_hr_onboard:list");
        m.put("POST /erp_hr_onboard/export", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/import-template", "erp_cloud_erp_hr_onboard:list");
        m.put("GET /erp_hr_onboard/import/failed", "erp_cloud_erp_hr_onboard:list");
        m.put("POST /erp_hr_onboard", "erp_cloud_erp_hr_onboard:add");
        m.put("PUT /erp_hr_onboard", "erp_cloud_erp_hr_onboard:edit");
        m.put("POST /erp_hr_onboard/import", "erp_cloud_erp_hr_onboard:add");
        m.put("POST /erp_hr_onboard/save-with-children", "erp_cloud_erp_hr_onboard:edit");
        m.put("DELETE /erp_hr_onboard/{id}", "erp_cloud_erp_hr_onboard:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrRecruit 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_recruit:*）。
 */
@Component
public class ErpHrRecruitApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_recruit/page", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/tree", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/options", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/bind-values", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/{id}", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/{id}/with-children", "erp_cloud_erp_hr_recruit:list");
        m.put("POST /erp_hr_recruit/export", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/import-template", "erp_cloud_erp_hr_recruit:list");
        m.put("GET /erp_hr_recruit/import/failed", "erp_cloud_erp_hr_recruit:list");
        m.put("POST /erp_hr_recruit", "erp_cloud_erp_hr_recruit:add");
        m.put("PUT /erp_hr_recruit", "erp_cloud_erp_hr_recruit:edit");
        m.put("POST /erp_hr_recruit/import", "erp_cloud_erp_hr_recruit:add");
        m.put("POST /erp_hr_recruit/save-with-children", "erp_cloud_erp_hr_recruit:edit");
        m.put("DELETE /erp_hr_recruit/{id}", "erp_cloud_erp_hr_recruit:remove");
        return m;
    }
}

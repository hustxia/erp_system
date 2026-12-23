package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrBonus 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_bonus:*）。
 */
@Component
public class ErpHrBonusApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_bonus/page", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/tree", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/options", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/bind-values", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/{id}", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/{id}/with-children", "erp_cloud_erp_hr_bonus:list");
        m.put("POST /erp_hr_bonus/export", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/import-template", "erp_cloud_erp_hr_bonus:list");
        m.put("GET /erp_hr_bonus/import/failed", "erp_cloud_erp_hr_bonus:list");
        m.put("POST /erp_hr_bonus", "erp_cloud_erp_hr_bonus:add");
        m.put("PUT /erp_hr_bonus", "erp_cloud_erp_hr_bonus:edit");
        m.put("POST /erp_hr_bonus/import", "erp_cloud_erp_hr_bonus:add");
        m.put("POST /erp_hr_bonus/save-with-children", "erp_cloud_erp_hr_bonus:edit");
        m.put("DELETE /erp_hr_bonus/{id}", "erp_cloud_erp_hr_bonus:remove");
        return m;
    }
}

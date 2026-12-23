package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrReward 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_reward:*）。
 */
@Component
public class ErpHrRewardApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_reward/page", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/tree", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/options", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/bind-values", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/{id}", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/{id}/with-children", "erp_cloud_erp_hr_reward:list");
        m.put("POST /erp_hr_reward/export", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/import-template", "erp_cloud_erp_hr_reward:list");
        m.put("GET /erp_hr_reward/import/failed", "erp_cloud_erp_hr_reward:list");
        m.put("POST /erp_hr_reward", "erp_cloud_erp_hr_reward:add");
        m.put("PUT /erp_hr_reward", "erp_cloud_erp_hr_reward:edit");
        m.put("POST /erp_hr_reward/import", "erp_cloud_erp_hr_reward:add");
        m.put("POST /erp_hr_reward/save-with-children", "erp_cloud_erp_hr_reward:edit");
        m.put("DELETE /erp_hr_reward/{id}", "erp_cloud_erp_hr_reward:remove");
        return m;
    }
}

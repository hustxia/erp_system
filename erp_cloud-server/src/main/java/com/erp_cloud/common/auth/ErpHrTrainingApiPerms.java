package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrTraining 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_training:*）。
 */
@Component
public class ErpHrTrainingApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_training/page", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/tree", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/options", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/bind-values", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/{id}", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/{id}/with-children", "erp_cloud_erp_hr_training:list");
        m.put("POST /erp_hr_training/export", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/import-template", "erp_cloud_erp_hr_training:list");
        m.put("GET /erp_hr_training/import/failed", "erp_cloud_erp_hr_training:list");
        m.put("POST /erp_hr_training", "erp_cloud_erp_hr_training:add");
        m.put("PUT /erp_hr_training", "erp_cloud_erp_hr_training:edit");
        m.put("POST /erp_hr_training/import", "erp_cloud_erp_hr_training:add");
        m.put("POST /erp_hr_training/save-with-children", "erp_cloud_erp_hr_training:edit");
        m.put("DELETE /erp_hr_training/{id}", "erp_cloud_erp_hr_training:remove");
        return m;
    }
}

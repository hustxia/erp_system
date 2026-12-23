package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrTrainingRecord 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_training_record:*）。
 */
@Component
public class ErpHrTrainingRecordApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_training_record/page", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/tree", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/options", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/bind-values", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/{id}", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/{id}/with-children", "erp_cloud_erp_hr_training_record:list");
        m.put("POST /erp_hr_training_record/export", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/import-template", "erp_cloud_erp_hr_training_record:list");
        m.put("GET /erp_hr_training_record/import/failed", "erp_cloud_erp_hr_training_record:list");
        m.put("POST /erp_hr_training_record", "erp_cloud_erp_hr_training_record:add");
        m.put("PUT /erp_hr_training_record", "erp_cloud_erp_hr_training_record:edit");
        m.put("POST /erp_hr_training_record/import", "erp_cloud_erp_hr_training_record:add");
        m.put("POST /erp_hr_training_record/save-with-children", "erp_cloud_erp_hr_training_record:edit");
        m.put("DELETE /erp_hr_training_record/{id}", "erp_cloud_erp_hr_training_record:remove");
        return m;
    }
}

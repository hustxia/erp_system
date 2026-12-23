package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiDatasetField 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_dataset_field:*）。
 */
@Component
public class ErpBiDatasetFieldApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_dataset_field/page", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/tree", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/options", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/bind-values", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/{id}", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/{id}/with-children", "erp_cloud_erp_bi_dataset_field:list");
        m.put("POST /erp_bi_dataset_field/export", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/import-template", "erp_cloud_erp_bi_dataset_field:list");
        m.put("GET /erp_bi_dataset_field/import/failed", "erp_cloud_erp_bi_dataset_field:list");
        m.put("POST /erp_bi_dataset_field", "erp_cloud_erp_bi_dataset_field:add");
        m.put("PUT /erp_bi_dataset_field", "erp_cloud_erp_bi_dataset_field:edit");
        m.put("POST /erp_bi_dataset_field/import", "erp_cloud_erp_bi_dataset_field:add");
        m.put("POST /erp_bi_dataset_field/save-with-children", "erp_cloud_erp_bi_dataset_field:edit");
        m.put("DELETE /erp_bi_dataset_field/{id}", "erp_cloud_erp_bi_dataset_field:remove");
        return m;
    }
}

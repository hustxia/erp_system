package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiDataset 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_dataset:*）。
 */
@Component
public class ErpBiDatasetApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_dataset/page", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/tree", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/options", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/bind-values", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/{id}", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/{id}/with-children", "erp_cloud_erp_bi_dataset:list");
        m.put("POST /erp_bi_dataset/export", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/import-template", "erp_cloud_erp_bi_dataset:list");
        m.put("GET /erp_bi_dataset/import/failed", "erp_cloud_erp_bi_dataset:list");
        m.put("POST /erp_bi_dataset", "erp_cloud_erp_bi_dataset:add");
        m.put("PUT /erp_bi_dataset", "erp_cloud_erp_bi_dataset:edit");
        m.put("POST /erp_bi_dataset/import", "erp_cloud_erp_bi_dataset:add");
        m.put("POST /erp_bi_dataset/save-with-children", "erp_cloud_erp_bi_dataset:edit");
        m.put("DELETE /erp_bi_dataset/{id}", "erp_cloud_erp_bi_dataset:remove");
        return m;
    }
}

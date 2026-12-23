package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmSample 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_sample:*）。
 */
@Component
public class ErpQmSampleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_sample/page", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/tree", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/options", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/bind-values", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/{id}", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/{id}/with-children", "erp_cloud_erp_qm_sample:list");
        m.put("POST /erp_qm_sample/export", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/import-template", "erp_cloud_erp_qm_sample:list");
        m.put("GET /erp_qm_sample/import/failed", "erp_cloud_erp_qm_sample:list");
        m.put("POST /erp_qm_sample", "erp_cloud_erp_qm_sample:add");
        m.put("PUT /erp_qm_sample", "erp_cloud_erp_qm_sample:edit");
        m.put("POST /erp_qm_sample/import", "erp_cloud_erp_qm_sample:add");
        m.put("POST /erp_qm_sample/save-with-children", "erp_cloud_erp_qm_sample:edit");
        m.put("DELETE /erp_qm_sample/{id}", "erp_cloud_erp_qm_sample:remove");
        return m;
    }
}

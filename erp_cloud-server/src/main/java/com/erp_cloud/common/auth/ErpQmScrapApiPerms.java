package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpQmScrap 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_qm_scrap:*）。
 */
@Component
public class ErpQmScrapApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_qm_scrap/page", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/tree", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/options", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/bind-values", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/{id}", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/{id}/with-children", "erp_cloud_erp_qm_scrap:list");
        m.put("POST /erp_qm_scrap/export", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/import-template", "erp_cloud_erp_qm_scrap:list");
        m.put("GET /erp_qm_scrap/import/failed", "erp_cloud_erp_qm_scrap:list");
        m.put("POST /erp_qm_scrap", "erp_cloud_erp_qm_scrap:add");
        m.put("PUT /erp_qm_scrap", "erp_cloud_erp_qm_scrap:edit");
        m.put("POST /erp_qm_scrap/import", "erp_cloud_erp_qm_scrap:add");
        m.put("POST /erp_qm_scrap/save-with-children", "erp_cloud_erp_qm_scrap:edit");
        m.put("DELETE /erp_qm_scrap/{id}", "erp_cloud_erp_qm_scrap:remove");
        return m;
    }
}

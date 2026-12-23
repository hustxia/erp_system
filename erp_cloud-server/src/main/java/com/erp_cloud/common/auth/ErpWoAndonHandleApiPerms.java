package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpWoAndonHandle 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_wo_andon_handle:*）。
 */
@Component
public class ErpWoAndonHandleApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_wo_andon_handle/page", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/tree", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/options", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/bind-values", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/{id}", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/{id}/with-children", "erp_cloud_erp_wo_andon_handle:list");
        m.put("POST /erp_wo_andon_handle/export", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/import-template", "erp_cloud_erp_wo_andon_handle:list");
        m.put("GET /erp_wo_andon_handle/import/failed", "erp_cloud_erp_wo_andon_handle:list");
        m.put("POST /erp_wo_andon_handle", "erp_cloud_erp_wo_andon_handle:add");
        m.put("PUT /erp_wo_andon_handle", "erp_cloud_erp_wo_andon_handle:edit");
        m.put("POST /erp_wo_andon_handle/import", "erp_cloud_erp_wo_andon_handle:add");
        m.put("POST /erp_wo_andon_handle/save-with-children", "erp_cloud_erp_wo_andon_handle:edit");
        m.put("DELETE /erp_wo_andon_handle/{id}", "erp_cloud_erp_wo_andon_handle:remove");
        return m;
    }
}

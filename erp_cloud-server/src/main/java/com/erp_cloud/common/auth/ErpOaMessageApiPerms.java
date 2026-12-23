package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaMessage 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_message:*）。
 */
@Component
public class ErpOaMessageApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_message/page", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/tree", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/options", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/bind-values", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/{id}", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/{id}/with-children", "erp_cloud_erp_oa_message:list");
        m.put("POST /erp_oa_message/export", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/import-template", "erp_cloud_erp_oa_message:list");
        m.put("GET /erp_oa_message/import/failed", "erp_cloud_erp_oa_message:list");
        m.put("POST /erp_oa_message", "erp_cloud_erp_oa_message:add");
        m.put("PUT /erp_oa_message", "erp_cloud_erp_oa_message:edit");
        m.put("POST /erp_oa_message/import", "erp_cloud_erp_oa_message:add");
        m.put("POST /erp_oa_message/save-with-children", "erp_cloud_erp_oa_message:edit");
        m.put("DELETE /erp_oa_message/{id}", "erp_cloud_erp_oa_message:remove");
        return m;
    }
}

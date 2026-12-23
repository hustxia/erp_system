package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpAttachmentType 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_attachment_type:*）。
 */
@Component
public class ErpAttachmentTypeApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_attachment_type/page", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/tree", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/options", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/bind-values", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/{id}", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/{id}/with-children", "erp_cloud_erp_attachment_type:list");
        m.put("POST /erp_attachment_type/export", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/import-template", "erp_cloud_erp_attachment_type:list");
        m.put("GET /erp_attachment_type/import/failed", "erp_cloud_erp_attachment_type:list");
        m.put("POST /erp_attachment_type", "erp_cloud_erp_attachment_type:add");
        m.put("PUT /erp_attachment_type", "erp_cloud_erp_attachment_type:edit");
        m.put("POST /erp_attachment_type/import", "erp_cloud_erp_attachment_type:add");
        m.put("POST /erp_attachment_type/save-with-children", "erp_cloud_erp_attachment_type:edit");
        m.put("DELETE /erp_attachment_type/{id}", "erp_cloud_erp_attachment_type:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaAttachment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_attachment:*）。
 */
@Component
public class ErpOaAttachmentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_attachment/page", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/tree", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/options", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/bind-values", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/{id}", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/{id}/with-children", "erp_cloud_erp_oa_attachment:list");
        m.put("POST /erp_oa_attachment/export", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/import-template", "erp_cloud_erp_oa_attachment:list");
        m.put("GET /erp_oa_attachment/import/failed", "erp_cloud_erp_oa_attachment:list");
        m.put("POST /erp_oa_attachment", "erp_cloud_erp_oa_attachment:add");
        m.put("PUT /erp_oa_attachment", "erp_cloud_erp_oa_attachment:edit");
        m.put("POST /erp_oa_attachment/import", "erp_cloud_erp_oa_attachment:add");
        m.put("POST /erp_oa_attachment/save-with-children", "erp_cloud_erp_oa_attachment:edit");
        m.put("DELETE /erp_oa_attachment/{id}", "erp_cloud_erp_oa_attachment:remove");
        return m;
    }
}

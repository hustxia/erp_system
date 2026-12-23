package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaDocumentShare 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_document_share:*）。
 */
@Component
public class ErpOaDocumentShareApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_document_share/page", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/tree", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/options", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/bind-values", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/{id}", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/{id}/with-children", "erp_cloud_erp_oa_document_share:list");
        m.put("POST /erp_oa_document_share/export", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/import-template", "erp_cloud_erp_oa_document_share:list");
        m.put("GET /erp_oa_document_share/import/failed", "erp_cloud_erp_oa_document_share:list");
        m.put("POST /erp_oa_document_share", "erp_cloud_erp_oa_document_share:add");
        m.put("PUT /erp_oa_document_share", "erp_cloud_erp_oa_document_share:edit");
        m.put("POST /erp_oa_document_share/import", "erp_cloud_erp_oa_document_share:add");
        m.put("POST /erp_oa_document_share/save-with-children", "erp_cloud_erp_oa_document_share:edit");
        m.put("DELETE /erp_oa_document_share/{id}", "erp_cloud_erp_oa_document_share:remove");
        return m;
    }
}

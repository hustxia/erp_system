package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpOaForm 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_oa_form:*）。
 */
@Component
public class ErpOaFormApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_oa_form/page", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/tree", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/options", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/bind-values", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/{id}", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/{id}/with-children", "erp_cloud_erp_oa_form:list");
        m.put("POST /erp_oa_form/export", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/import-template", "erp_cloud_erp_oa_form:list");
        m.put("GET /erp_oa_form/import/failed", "erp_cloud_erp_oa_form:list");
        m.put("POST /erp_oa_form", "erp_cloud_erp_oa_form:add");
        m.put("PUT /erp_oa_form", "erp_cloud_erp_oa_form:edit");
        m.put("POST /erp_oa_form/import", "erp_cloud_erp_oa_form:add");
        m.put("POST /erp_oa_form/save-with-children", "erp_cloud_erp_oa_form:edit");
        m.put("DELETE /erp_oa_form/{id}", "erp_cloud_erp_oa_form:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpBiComment 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_bi_comment:*）。
 */
@Component
public class ErpBiCommentApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_bi_comment/page", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/tree", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/options", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/bind-values", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/{id}", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/{id}/with-children", "erp_cloud_erp_bi_comment:list");
        m.put("POST /erp_bi_comment/export", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/import-template", "erp_cloud_erp_bi_comment:list");
        m.put("GET /erp_bi_comment/import/failed", "erp_cloud_erp_bi_comment:list");
        m.put("POST /erp_bi_comment", "erp_cloud_erp_bi_comment:add");
        m.put("PUT /erp_bi_comment", "erp_cloud_erp_bi_comment:edit");
        m.put("POST /erp_bi_comment/import", "erp_cloud_erp_bi_comment:add");
        m.put("POST /erp_bi_comment/save-with-children", "erp_cloud_erp_bi_comment:edit");
        m.put("DELETE /erp_bi_comment/{id}", "erp_cloud_erp_bi_comment:remove");
        return m;
    }
}

package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpArDunningLevel 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_ar_dunning_level:*）。
 */
@Component
public class ErpArDunningLevelApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_ar_dunning_level/page", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/tree", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/options", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/bind-values", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/{id}", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/{id}/with-children", "erp_cloud_erp_ar_dunning_level:list");
        m.put("POST /erp_ar_dunning_level/export", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/import-template", "erp_cloud_erp_ar_dunning_level:list");
        m.put("GET /erp_ar_dunning_level/import/failed", "erp_cloud_erp_ar_dunning_level:list");
        m.put("POST /erp_ar_dunning_level", "erp_cloud_erp_ar_dunning_level:add");
        m.put("PUT /erp_ar_dunning_level", "erp_cloud_erp_ar_dunning_level:edit");
        m.put("POST /erp_ar_dunning_level/import", "erp_cloud_erp_ar_dunning_level:add");
        m.put("POST /erp_ar_dunning_level/save-with-children", "erp_cloud_erp_ar_dunning_level:edit");
        m.put("DELETE /erp_ar_dunning_level/{id}", "erp_cloud_erp_ar_dunning_level:remove");
        return m;
    }
}

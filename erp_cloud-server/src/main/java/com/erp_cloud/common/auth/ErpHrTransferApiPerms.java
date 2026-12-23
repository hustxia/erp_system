package com.erp_cloud.common.auth;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * ErpHrTransfer 端点-权限映射（代码生成器随 Controller 同源生成）。
 * perms 值与菜单注册/前端 v-hasPermi 同源（erp_cloud_erp_hr_transfer:*）。
 */
@Component
public class ErpHrTransferApiPerms implements ApiPermContributor {

    @Override
    public Map<String, String> endpointPerms() {
        Map<String, String> m = new HashMap<>();
        m.put("POST /erp_hr_transfer/page", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/tree", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/options", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/bind-values", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/{id}", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/{id}/with-children", "erp_cloud_erp_hr_transfer:list");
        m.put("POST /erp_hr_transfer/export", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/import-template", "erp_cloud_erp_hr_transfer:list");
        m.put("GET /erp_hr_transfer/import/failed", "erp_cloud_erp_hr_transfer:list");
        m.put("POST /erp_hr_transfer", "erp_cloud_erp_hr_transfer:add");
        m.put("PUT /erp_hr_transfer", "erp_cloud_erp_hr_transfer:edit");
        m.put("POST /erp_hr_transfer/import", "erp_cloud_erp_hr_transfer:add");
        m.put("POST /erp_hr_transfer/save-with-children", "erp_cloud_erp_hr_transfer:edit");
        m.put("DELETE /erp_hr_transfer/{id}", "erp_cloud_erp_hr_transfer:remove");
        return m;
    }
}
